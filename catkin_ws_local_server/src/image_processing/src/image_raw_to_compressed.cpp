#include <ros/ros.h>
#include <sensor_msgs/Image.h>
#include <sensor_msgs/CompressedImage.h>
#include <cv_bridge/cv_bridge.h> // 用于ROS图像消息和OpenCV图像之间转换
#include <opencv2/highgui/highgui.hpp> // 用于图像编码/解码 (imencode)

ros::Publisher compressed_image_pub;

void imageRawCallback(const sensor_msgs::Image::ConstPtr& msg)
{
    // 1. 将 sensor_msgs::Image 转换为 cv::Mat
    // 目标编码 BGR8 是 OpenCV 处理彩色图像的常见格式
    cv_bridge::CvImagePtr cv_ptr;
    try
    {
        // toCvShare 可以更高效地共享内存（如果可能），避免复制
        // 如果msg->encoding是rgb8，toCvCopy(msg, "bgr8") 会进行颜色空间转换
        // 如果msg->encoding已经是bgr8，toCvCopy(msg, "bgr8") 会直接复制
        cv_ptr = cv_bridge::toCvCopy(msg, sensor_msgs::image_encodings::BGR8);
    }
    catch (cv_bridge::Exception& e)
    {
        ROS_ERROR("cv_bridge exception: %s", e.what());
        return;
    }

    // 检查图像是否有效
    if (cv_ptr->image.empty())
    {
        ROS_WARN("Received empty image or failed to convert.");
        return;
    }

    // --- 解决图像颠倒问题的关键行 ---
    cv::Mat flipped_image;
    cv::flip(cv_ptr->image, flipped_image, 0); // 0 代表垂直翻转
    // 2. 将 cv::Mat 压缩为 JPEG 格式
    sensor_msgs::CompressedImage compressed_msg;
    compressed_msg.header = msg->header; // 保留原始头信息（时间戳、帧ID）
    compressed_msg.format = "jpeg"; // 设置压缩格式

    // 压缩参数：这里设置 JPEG 质量为 80 (0-100)
    // 质量越高，文件越大，质量越好
    // 质量越低，文件越小，质量越差，但更省带宽
    std::vector<int> compression_params;
    compression_params.push_back(cv::IMWRITE_JPEG_QUALITY);
    compression_params.push_back(80); // 可以根据需求调整质量

    // 使用 OpenCV 的 imencode 将 cv::Mat 编码为 JPEG 字节流
    // compressed_msg.data 将被填充
    cv::imencode(".jpg", flipped_image, compressed_msg.data, compression_params);

    if (compressed_msg.data.empty())
    {
        ROS_ERROR("Failed to encode image to JPEG.");
        return;
    }

    // 3. 发布压缩后的图像
    compressed_image_pub.publish(compressed_msg);
}

int main(int argc, char** argv)
{
    ros::init(argc, argv, "image_raw_to_compressed_bridge");
    ros::NodeHandle nh;

    // 订阅 Unity 发布的话题（原始图像）
    // 注意：确保 Unity 发布的是 sensor_msgs/Image 且 encoding 是 rgb8 或 bgr8
    ros::Subscriber sub = nh.subscribe("/camera/image_raw", 1, imageRawCallback);

    // 发布压缩后的图像到新话题，供 UI 使用
    compressed_image_pub = nh.advertise<sensor_msgs::CompressedImage>("/camera/image_raw/compressed_ui", 1);

    ROS_INFO("Image Raw to Compressed Bridge Node started.");
    ROS_INFO("Subscribing to: /camera/image_raw (sensor_msgs/Image)");
    ROS_INFO("Publishing to:  /camera/image_raw/compressed_ui (sensor_msgs/CompressedImage)");

    ros::spin(); // 保持节点运行，处理回调
    return 0;
}
