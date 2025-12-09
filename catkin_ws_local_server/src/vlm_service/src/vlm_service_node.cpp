#include <ros/ros.h>
#include <sensor_msgs/Image.h>
#include <nlohmann/json.hpp>
#include "vlm_service/DescribeScene.h"
#include <cv_bridge/cv_bridge.h>
#include <image_transport/image_transport.h>
#include <opencv2/highgui/highgui.hpp>
#include <opencv2/opencv.hpp>
#include <curl/curl.h>
#include <string>
#include <vector>
#include <mutex>
#include <cppcodec/base64_rfc4648.hpp> // 使用这个库进行Base64编码，因为它更健壮
#include <algorithm>
#include <fstream>

using json = nlohmann::json;

// 豆包（火山引擎Ark）的API地址
const std::string VLM_API_ENDPOINT = "https://ark.cn-beijing.volces.com/api/v3/chat/completions";

// libcurl 回调函数：将 HTTP 响应写入 std::string
size_t WriteCallback(void* contents, size_t size, size_t nmemb, void* userp) {
    ((std::string*)userp)->append((char*)contents, size * nmemb);
    return size * nmemb;
}

class VlmServiceNode {
public:
    VlmServiceNode() :it_(nh){

        // 从参数服务器获取API Key
        nh.getParam("doubao_api_key", api_key_);
        if (api_key_.empty()) {
            ROS_FATAL("Doubao API Key not found in parameter server! Shutting down.");
            ros::shutdown();
        }

        // 订阅相机图像话题，只保留最新的一张
        image_sub_ = nh.subscribe("/camera/image_raw", 1, &VlmServiceNode::imageCallback, this);

        // 创建Service Server
        describe_service_ = nh.advertiseService("/vision_service/describe_scene", &VlmServiceNode::handleDescribeScene, this);

        ROS_INFO("VLM Service Node (for Doubao-VLM) is ready. Waiting for images and service calls.");
    }

private:
    ros::NodeHandle nh;
    ros::Subscriber image_sub_;
    ros::ServiceServer describe_service_;
    std::string api_key_;
    sensor_msgs::ImageConstPtr latest_image_; // 存储最新的图像消息
    image_transport::ImageTransport it_;
    std::mutex image_mutex_; // Protects access to latest_image_

    // 回调函数：存储最新的图像
    void imageCallback(const sensor_msgs::ImageConstPtr& msg) {
         std::lock_guard<std::mutex> lock(image_mutex_);
        latest_image_ = msg;
    }

    // 服务处理函数
    bool handleDescribeScene(vlm_service::DescribeScene::Request &req,
                             vlm_service::DescribeScene::Response &res) {
        //ROS_INFO_STREAM("Received describe_scene request with prompt: '" << req.prompt << "'");
	    sensor_msgs::ImageConstPtr current_image;
        {
            std::lock_guard<std::mutex> lock(image_mutex_);
            if (!latest_image_) {
                ROS_WARN("No image received yet. Cannot describe scene.");
                res.success = false;
                res.description = "Error: No image data available.";
                return true;
            }
            current_image = latest_image_;
        }

        try {
            // 将ROS图像转换为OpenCV图像
            cv_bridge::CvImagePtr cv_ptr;
            try {
                cv_ptr = cv_bridge::toCvCopy(current_image, sensor_msgs::image_encodings::BGR8);
            } catch (cv_bridge::Exception& e) {
                ROS_ERROR("cv_bridge exception: %s", e.what());
                res.success = false;
                res.description = "Error converting image format.";
                return true;
            }

            // 将OpenCV图像编码为JPEG并转换为Base64
            std::vector<unsigned char> image_data;
            if (!cv::imencode(".jpg", cv_ptr->image, image_data, {cv::IMWRITE_JPEG_QUALITY, 85})) {
                ROS_ERROR("Failed to encode image to JPG.");
                res.success = false;
                res.description = "Error encoding image for VLM.";
                return true;
            }

            if (image_data.empty()) {
                ROS_ERROR("Encoded image data is EMPTY!");
                res.success = false;
                res.description = "Error: Encoded image data is empty.";
                return true;
            }

            // 使用 cppcodec 进行 Base64 编码，这个库通常比手动实现更可靠
            std::string base64_encoded_image = cppcodec::base64_rfc4648::encode(image_data);

            //ROS_INFO("Image encoded to base64 (using cppcodec). Size: %zu bytes", base64_encoded_image.length());

            // --- 调用 Doubao-VLM API ---
            std::string vlm_response = callDoubaoVLMAPI(base64_encoded_image, req.prompt);
            if (vlm_response.empty()) {
                ROS_ERROR("Doubao-VLM API call failed or returned empty response.");
                res.success = false;
                res.description = "Error: Failed to get description from Doubao-VLM.";
                return true;
            }

            // 解析Doubao-VLM的响应
            try {
                json response_json = json::parse(vlm_response);
                if (response_json.contains("choices") && response_json["choices"].is_array() &&
                    !response_json["choices"].empty() &&
                    response_json["choices"][0].contains("message") &&
                    response_json["choices"][0]["message"].contains("content")) {

                    res.description = response_json["choices"][0]["message"]["content"].get<std::string>();
                    res.success = true;
                    ROS_INFO("Doubao-VLM returned success. Description length: %zu", res.description.length());
                } else {
                    ROS_ERROR("Doubao-VLM response format error: %s", vlm_response.c_str());
                    res.success = false;
                    res.description = "Error: Doubao-VLM returned an unparseable response.";
                }
            } catch (const json::parse_error& e) {
                ROS_ERROR("JSON parse error: %s. Response: '%s'", e.what(), vlm_response.c_str());
                res.success = false;
                res.description = "Error: Doubao-VLM returned malformed JSON.";
            }

        } catch (const std::exception& e) {
            ROS_ERROR("Exception in describeSceneCallback: %s", e.what());
            res.success = false;
            res.description = std::string("An unexpected error occurred: ") + e.what();
        }

        return true;
    }

    std::string callDoubaoVLMAPI(const std::string& base64_image, const std::string& prompt) {
        CURL *curl;
        CURLcode res_code;
        std::string read_buffer;

        curl = curl_easy_init();
        if (curl) {
            // 构建请求体
            json text_content = {
                {"type", "text"},
                {"text", prompt}
            };
            json image_content = {
                {"type", "image_url"},
                {"image_url",
                {{"url", "data:image/jpeg;base64," + base64_image}
                }}
            };

            json content_array = json::array();
            content_array.push_back(text_content);
            content_array.push_back(image_content);

            json request_body = {
                // 这个模型ID是你在火山引擎Ark平台部署的VLM服务的Endpoint ID
                {"model", "ep-20250704170325-qb2ls"},
                {"messages", {
                    {
                        {"role", "user"},
                        {"content", content_array}
                    }
                }},
                {"stream", false},
                {"max_tokens", 2048}
            };
            std::string request_body_str = request_body.dump();
            //ROS_INFO("Doubao-VLM Request Body: %s", request_body_str.c_str()); // 打印请求体以供调试

            struct curl_slist *headers = NULL;
            headers = curl_slist_append(headers, "Content-Type: application/json");
            headers = curl_slist_append(headers, ("Authorization: Bearer " + api_key_).c_str());

            curl_easy_setopt(curl, CURLOPT_URL, VLM_API_ENDPOINT.c_str());
            curl_easy_setopt(curl, CURLOPT_HTTPHEADER, headers);

            // 这是发送POST数据的核心 ***
            curl_easy_setopt(curl, CURLOPT_POST, 1L); // 明确设置为POST请求
            curl_easy_setopt(curl, CURLOPT_POSTFIELDS, request_body_str.c_str());
            curl_easy_setopt(curl, CURLOPT_POSTFIELDSIZE, request_body_str.length());

            curl_easy_setopt(curl, CURLOPT_WRITEFUNCTION, WriteCallback);
            curl_easy_setopt(curl, CURLOPT_WRITEDATA, &read_buffer);

            // SSL 验证禁用设置 
            curl_easy_setopt(curl, CURLOPT_SSL_VERIFYPEER, 0L);
            curl_easy_setopt(curl, CURLOPT_SSL_VERIFYHOST, 0L);

            // 保持 CURL 详细日志，方便调试
            curl_easy_setopt(curl, CURLOPT_VERBOSE, 1L);

            ROS_INFO("Calling Doubao-VLM API...");
            res_code = curl_easy_perform(curl);

            if (res_code != CURLE_OK) {
                ROS_ERROR("curl_easy_perform() failed: %s", curl_easy_strerror(res_code));
                curl_slist_free_all(headers);
                curl_easy_cleanup(curl);
                return "";
            }

            long http_code = 0;
            curl_easy_getinfo(curl, CURLINFO_RESPONSE_CODE, &http_code);
            if (http_code != 200) {
                ROS_ERROR("Doubao-VLM API returned HTTP %ld. Response: '%s'", http_code, read_buffer.c_str());
                curl_slist_free_all(headers);
                curl_easy_cleanup(curl);
                return "";
            }

            curl_slist_free_all(headers);
            curl_easy_cleanup(curl);
        } else {
            ROS_ERROR("Failed to initialize cURL.");
            return "";
        }
        return read_buffer;
    }
};


int main(int argc, char** argv) {
    ros::init(argc, argv, "vlm_service_node");
    VlmServiceNode node;
    ros::spin();
    return 0;
}
