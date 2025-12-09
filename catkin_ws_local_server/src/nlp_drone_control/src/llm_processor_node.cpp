#include "nlp_drone_control/llm_processor_node.h" // Include the corresponding header file

// Constructor implementation
LLMProcessorNode::LLMProcessorNode():_drone_state(GROUNDED) {
    ros::NodeHandle nh;
    ROS_INFO("LLM Processor Node (C++) is running.");

    nh.getParam("deepseek_api_key", api_key_);
    if (api_key_ == "") {
        ROS_WARN("API Key not set! Please set the 'deepseek_api_key' parameter.");
    }
    std::string prompt_file_path;
    nh.getParam("system_prompt_file", prompt_file_path);
    
    std::ifstream prompt_file(prompt_file_path);
    if (prompt_file.is_open()) {
        std::stringstream buffer;
        buffer << prompt_file.rdbuf();
        system_prompt_content_ = buffer.str();
        prompt_file.close();
        ROS_INFO_STREAM("Successfully loaded system prompt from: " << prompt_file_path);
    } else {
        ROS_ERROR_STREAM("Failed to open system prompt file: " << prompt_file_path);
        // 如果文件无法打开，设置一个默认的、可能不完整的提示，或者直接退出
        system_prompt_content_ = "You are an expert drone control assistant."; // Fallback
    }
    
    _current_pose.pose.position.x = 0.0;
    _current_pose.pose.position.y = 0.0;
    _current_pose.pose.position.z = 0.0; // 确保初始Z值为0

    cmd_vel_pub_ = nh.advertise<geometry_msgs::Twist>("/cmd_vel", 10);
    nlp_feedback_pub_ = nh.advertise<std_msgs::String>("/nlp_feedback", 10);
    nlp_command_sub_ = nh.subscribe("/nlp_command", 1, &LLMProcessorNode::nlpCommandCallback, this);
    
    _current_pose_sub_ = nh.subscribe("/V_UAV_0/local_server/current_pose", 1, &LLMProcessorNode::currentPoseCallback, this);
    // 假设 /current_pose 话题的频率较低或只需最新值，故queue_size设为1
    // 如果位置更新频率很高且需要处理所有历史消息，可适当增大 queue_size

   //Load Points of Interest from ROS parameters ---
    XmlRpc::XmlRpcValue poi_list;
    if (nh.getParam("points_of_interest", poi_list)) {
        ROS_INFO("Loading Points of Interest...");
        if (poi_list.getType() == XmlRpc::XmlRpcValue::TypeStruct) {
            for (XmlRpc::XmlRpcValue::iterator it = poi_list.begin(); it != poi_list.end(); ++it) {
                std::string poi_name = it->first;
                XmlRpc::XmlRpcValue& coords = it->second;
                if (coords.getType() == XmlRpc::XmlRpcValue::TypeStruct) {
                    geometry_msgs::Point p;
                    try {
                        // Explicitly cast XmlRpcValue to double and add checks for member existence
                        if (coords.hasMember("x") && coords["x"].getType() == XmlRpc::XmlRpcValue::TypeDouble) {
                            p.x = static_cast<double>(coords["x"]);
                        } else { ROS_WARN_STREAM("POI '" << poi_name << "' missing or invalid 'x' coordinate. Using 0.0."); p.x = 0.0;}
                        if (coords.hasMember("y") && coords["y"].getType() == XmlRpc::XmlRpcValue::TypeDouble) {
                            p.y = static_cast<double>(coords["y"]);
                        } else { ROS_WARN_STREAM("POI '" << poi_name << "' missing or invalid 'y' coordinate. Using 0.0."); p.y = 0.0;}
                        if (coords.hasMember("z") && coords["z"].getType() == XmlRpc::XmlRpcValue::TypeDouble) {
                            p.z = static_cast<double>(coords["z"]);
                        } else { ROS_WARN_STREAM("POI '" << poi_name << "' missing or invalid 'z' coordinate. Using 0.0."); p.z = 0.0;}
                        
                        _pois[poi_name] = p;
                        ROS_INFO_STREAM("Loaded POI: " << poi_name << " at (" << p.x << ", " << p.y << ", " << p.z << ")");
                    } catch (XmlRpc::XmlRpcException& e) {
                        ROS_ERROR_STREAM("Error parsing coordinates for POI '" << poi_name << "': " << e.getMessage());
                    }
                } else {
                    ROS_WARN_STREAM("POI '" << poi_name << "' has invalid coordinate format (not a struct).");
                }
            }
        } else {
            ROS_WARN("Parameter 'points_of_interest' is not a dictionary/struct.");
        }
    } else {
        ROS_WARN("No 'points_of_interest' found in ROS parameters. Make sure your YAML is loaded via a launch file.");
    }
	//初始化service client
   describe_scene_client_ = nh.serviceClient<vlm_service::DescribeScene>("/vision_service/describe_scene");
   ROS_INFO("Waiting for VLM service to be available...");
   describe_scene_client_.waitForExistence(); // 程序会在这里暂停，直到VLM服务节点启动
   ROS_INFO("VLM service is available.");

    ROS_INFO("Ready to receive NLP commands on /nlp_command topic.");
}

// streamCallback implementation
bool LLMProcessorNode::streamCallback(const std::string& chunk) {
    std::stringstream ss(chunk);
    std::string line;

    while (std::getline(ss, line)) {
        if (line.rfind("data: ", 0) == 0) {
            std::string data_str = line.substr(6);

            if (data_str == "[DONE]") {
                return true;
            }

            try {
                json delta_json = json::parse(data_str);
                if (delta_json["choices"][0].contains("delta")) {
                    const auto& delta = delta_json["choices"][0]["delta"];

                    if (delta.contains("content") && delta["content"].is_string()) {
                        std::string text_part = delta["content"];
                        // The original code commented this out, so we keep it that way for consistency,
                        // but it means accumulated_text_response_ won't contain the full text.
                        // accumulated_text_response_ += text_part;
                        publishFeedback("LLM: " + text_part);
                    }

                    if (delta.contains("tool_calls")) {
                        for (const auto& tool_call_part : delta["tool_calls"]) {
                            int index = tool_call_part["index"];
                            if (accumulated_tool_calls_.size() <= index) {
                                accumulated_tool_calls_.push_back(json::object());
                            }
                            // Ensure the "function" key exists before accessing its sub-keys
                            if (!accumulated_tool_calls_[index].contains("function")) {
                                accumulated_tool_calls_[index]["function"] = json::object();
                            }
                            if (tool_call_part["function"].contains("name")) {
                                accumulated_tool_calls_[index]["function"]["name"] = tool_call_part["function"]["name"];
                            }
                            if (tool_call_part["function"].contains("arguments")) {
                                if (!accumulated_tool_calls_[index]["function"].contains("arguments")) {
                                    accumulated_tool_calls_[index]["function"]["arguments"] = "";
                                }
                                accumulated_tool_calls_[index]["function"]["arguments"] = accumulated_tool_calls_[index]["function"]["arguments"].get<std::string>() + tool_call_part["function"]["arguments"].get<std::string>();
                            }
                        }
                    }
                }
            } catch (const json::exception& e) {
                ROS_WARN_STREAM("JSON parsing error in stream chunk: " << e.what() << " | Chunk: " << data_str);
            }
        }
    }
    return true; 
}

void LLMProcessorNode::nlpCommandCallback(const std_msgs::String::ConstPtr& msg) {
    std::string user_command = msg->data;
    ROS_INFO_STREAM("Received NLP command: '" << user_command << "'");

    // Publish a clear session start marker
    publishFeedback("LLM_STREAM_START"); 
    
    accumulated_text_response_.clear();
    accumulated_tool_calls_ = json::array();
    
        // --- NEW: Dynamically build POI information for the system prompt ---
    std::string poi_info_str = "";
    if (!_pois.empty()) {
        poi_info_str += "Available Points of Interest (POIs) with their coordinates:\n";
        for (const auto& pair : _pois) {
            poi_info_str += "- " + pair.first + " (x:" + std::to_string(pair.second.x) + ", y:" + std::to_string(pair.second.y) + ", z:" + std::to_string(pair.second.z) + ")\n";
        }
        // 示例中假设_pois["window_1"]存在，实际使用时需要检查
        // 为了安全，你可以改为一个通用的提示，或者确保 POI 存在
        std::string window1_coords = "";
        if (_pois.count("window_1")) { // 检查 "window_1" 是否存在
            window1_coords = "go_to_waypoint(" + std::to_string(_pois["window_1"].x) + ", " + std::to_string(_pois["window_1"].y) + ", " + std::to_string(_pois["window_1"].z) + ")";
        } else {
            window1_coords = "go_to_waypoint(X, Y, Z)"; // Fallback example
        }
        poi_info_str += "When planning routes using `go_to_waypoint`, **always use the exact x, y, and z coordinates provided for the named POIs**. For example, to go to 'window_1', you *must* generate: `go_to_waypoint(" + std::to_string(_pois["window_1"].x) + ", " + std::to_string(_pois["window_1"].y) + ", " + std::to_string(_pois["window_1"].z) + ")`. If a POI's Z coordinate is too low for safe flight (e.g., 0.1 for charging station), increase it to a safe hover altitude (e.g., 1.5m or 2.0m) *before* performing perception tasks, then return to the exact POI Z for landing. The drone's current Z coordinate is " + std::to_string(_current_pose.pose.position.z) + ".\n";
    } else {
        poi_info_str = "No specific Points of Interest are currently defined. You can only use absolute coordinates for navigation.\n";
    }
       // 拼接最终的系统提示
    std::string final_system_prompt = system_prompt_content_;
    if (!poi_info_str.empty()) { // 假设 poi_info 是一个已有的变量或函数
        final_system_prompt += "\n" + poi_info_str; // 在原有Prompt后添加POI信息
    }
    
    

    json request_body = {
    {"model", "deepseek-chat"},
    {"messages", {        
        {
{"role", "system"},
{"content",
   final_system_prompt
}
},
            {
                {"role", "user"},
                {"content", user_command}
            }
        }},
        {"tools", getToolDefinitions()},
        {"tool_choice", "auto"},
        {"stream", true},
        {"temperature",0.0}
    };
    
    // The lambda signature now perfectly matches the compiler's expectation for cpr::WriteCallback.
    cpr::WriteCallback write_callback{[this](const std::string_view& data, intptr_t userdata) -> bool {
        (void)userdata; // Suppress unused parameter warning
        return this->streamCallback(std::string(data)); // Convert std::string_view to std::string
    }};

    cpr::Response r = cpr::Post(
        cpr::Url{"https://api.deepseek.com/chat/completions"},
        cpr::Header{{"Authorization", "Bearer " + api_key_},
                    {"Content-Type", "application/json"}},
        cpr::Body{request_body.dump()},
        write_callback
    );

    if (r.status_code == 200) {
        ROS_INFO("Stream finished.");

        if (!accumulated_tool_calls_.empty()) {
            ROS_INFO_STREAM("Total tool calls accumulated: " << accumulated_tool_calls_.size());
            for (const auto& tool_call : accumulated_tool_calls_) {
                std::string tool_name = tool_call["function"]["name"];
                // Tool arguments might be incomplete if streaming stopped mid-argument,
                // so we add a check for valid JSON parse.
                json tool_input;
                try {
                    tool_input = json::parse(tool_call["function"]["arguments"].get<std::string>());
                } catch (const json::exception& e) {
                    ROS_ERROR_STREAM("Failed to parse tool arguments: " << e.what() << ". Incomplete arguments: " << tool_call["function"]["arguments"].get<std::string>());
                    publishFeedback("Error: Incomplete tool arguments from LLM. Please try again.");
                    continue; // Skip execution if arguments are invalid
                }
                
                ROS_INFO_STREAM("Executing final tool call: " << tool_name << " with input: " << tool_input.dump());
                std::string result_msg = "";
                if (tool_name == "pub_twist_seq") {
                    std::vector<double> linear;
                    std::vector<double> angular;
                    double duration = 0.0;
                    if (tool_input.contains("linear") && tool_input["linear"].is_array()) linear = tool_input["linear"].get<std::vector<double>>();
                    if (tool_input.contains("angular") && tool_input["angular"].is_array()) angular = tool_input["angular"].get<std::vector<double>>();
                    if (tool_input.contains("duration") && tool_input["duration"].is_number()) duration = tool_input["duration"].get<double>();
                    
                    //if (linear.size() == 3 && angular.size() == 3 && duration > 0) {
                        result_msg = pubTwistSeq(linear, angular, duration);
                        //publishFeedback(result); // Provide feedback after tool execution
                    }
                    else if(tool_name=="takeoff")
                    {
                    result_msg=takeoff_action();
                    }
                    else if(tool_name=="land")
                    {
                    result_msg=land_action();
                    } 
                    else if (tool_name == "hover_at_altitude") { 
                    if (tool_input.contains("altitude") && tool_input["altitude"].is_number()) {
                        result_msg = hover_at_altitude_action(tool_input["altitude"].get<double>());
                    } else {
                        result_msg = "Error: 'altitude' parameter missing for hover_at_altitude.";
                    }
                } else if (tool_name == "go_to_waypoint") { 
                    if (tool_input.contains("x") && tool_input["x"].is_number() &&
                        tool_input.contains("y") && tool_input["y"].is_number() &&
                        tool_input.contains("z") && tool_input["z"].is_number()) {
                        result_msg = go_to_waypoint_action(
                            tool_input["x"].get<double>(),
                            tool_input["y"].get<double>(),
                            tool_input["z"].get<double>()
                        );
                    } else {
                        result_msg = "Error: Missing x, y, or z parameters for go_to_waypoint.";
                    }
                }
               // --- NEW: Handle perception tool calls ---
                else if (tool_name == "look_around") {
                    result_msg = look_around_action();
                } else if (tool_name == "describe_scene") {
                    result_msg = describe_scene_action();
                } else if (tool_name == "find_object") {
                    if (tool_input.contains("object_name") && tool_input["object_name"].is_string()) {
                        result_msg = find_object_action(tool_input["object_name"].get<std::string>());
                    } else {
                        result_msg = "Error: 'object_name' parameter missing for find_object.";
                    }
                }
                    else {
                    result_msg = "Unknown tool: " + tool_name;
                    ROS_WARN_STREAM(result_msg);
                    }
         	    publishFeedback("LLM: " + result_msg);
                    }
     
        } else if (!accumulated_text_response_.empty()) {
            // This path will rarely be hit with current streamCallback implementation
            // because text is published incrementally.
            ROS_INFO_STREAM("Final LLM response (accumulated): " << accumulated_text_response_);
            publishFeedback("LLM completed: " + accumulated_text_response_);
        } else {
            ROS_WARN("Stream ended but no content or tool call was produced.");
            publishFeedback("LLM finished without a clear action.");
        }

    } else {
        ROS_ERROR_STREAM("LLM API request failed with status " << r.status_code << ": " << r.text);
        publishFeedback("Error: LLM API request failed. Status: " + std::to_string(r.status_code));
    }
}

// getToolDefinitions implementation
json LLMProcessorNode::getToolDefinitions() {
    return json::parse(R"([
        {
            "type": "function",
            "function": {
                "name": "pub_twist_seq",
                "description": "Continuously publish a velocity command for a specific duration. Use for commands like 'fly forward for 2 seconds'.",
                "parameters": {
                    "type": "object",
                    "properties": {
                        "linear": {
                            "type": "array", 
                            "items": {"type": "number"}, 
                            "description": "Linear velocity as an array of 3 numbers [x, y, z] in m/s. X is forward(+)/backward(-), Y is left(+)/right(-), Z is up(+)/down(-). Example: For 'fly forward at 0.5m/s', use [0.5, 0.0, 0.0]."
                        },
                        "angular": {
                            "type": "array", 
                            "items": {"type": "number"}, 
                            "description": "Angular velocity as an array of 3 numbers [roll, pitch, yaw] in rad/s. Yaw (the 3rd number) is for turning left(+)/right(-). Example: For 'turn left at 0.8rad/s', use [0.0, 0.0, 0.8]."
                        },
                        "duration": {
                            "type": "number", 
                            "description": "Duration to publish the command in seconds. Example: 3.0"
                        }
                    },
                    "required": ["linear", "angular", "duration"]
                }
            }
        },
        {
            "type": "function",
            "function": {
                "name": "takeoff",
                "description": "Initiates the takeoff sequence to a standard hover altitude. Use to start a flight.",
                "parameters": {"type": "object", "properties": {}} 
            }
        },
        { 
            "type": "function",
            "function": {
                "name": "land",
                "description": "Initiates the landing sequence from the current position.",
                "parameters": {"type": "object", "properties": {}} 
            }
        },
        {
            "type": "function",
            "function": {
                "name": "hover_at_altitude",
                "description": "Adjusts the drone's altitude to a specified height and then hovers. Drone must be in HOVERING or FLYING state.",
                "parameters": {
                    "type": "object",
                    "properties": {
                        "altitude": {
                            "type": "number",
                            "description": "The target altitude in meters (Z coordinate)."
                        }
                    },
                    "required": ["altitude"]
                }
            }
        },
        {
            "type": "function",
            "function": {
                "name": "go_to_waypoint",
                "description": "Commands the drone to fly to a specific 3D coordinate (x, y, z) in meters and then hover. Drone must be in HOVERING or FLYING state.",
                "parameters": {
                    "type": "object",
                    "properties": {
                        "x": { "type": "number", "description": "Target X coordinate in meters." },
                        "y": { "type": "number", "description": "Target Y coordinate in meters." },
                        "z": { "type": "number", "description": "Target Z coordinate in meters." }
                    },
                    "required": ["x", "y", "z"]
                }
            }
        },
        {
            "type": "function",
            "function": {
                "name": "look_around",
                "description": "Commands the drone to slowly rotate 360 degrees around its Z-axis (yaw) to observe the surroundings. Drone must be in HOVERING or FLYING state.",
                "parameters": {"type": "object", "properties": {}}
            }
        },
        {
            "type": "function",
            "function": {
                "name": "describe_scene",
                "description": "Captures an image from the drone's camera, sends it to a visual AI model, and returns a textual description of the scene. *Note: This tool is a placeholder, and its output is simulated. Actual integration with a visual perception system is required.*",
                "parameters": {"type": "object", "properties": {"prompt": {
                            "type": "string",
                            "description": "Optional: A specific instruction for what to describe (e.g., 'Describe objects and colors')."
                        }}}
            }
        },
        {
            "type": "function",
            "function": {
                "name": "find_object",
                "description": "Uses an object detection model to search for a specific object in the drone's current field of view. Returns detection results (e.g., 'Found [object_name] at [location]' or 'Object not found'). *Note: This tool is a placeholder, and its output is simulated. Actual integration with an object detection system (e.g., YOLO) is required.*",
                "parameters": {
                    "type": "object",
                    "properties": {
                        "object_name": {
                            "type": "string",
                            "description": "The name of the object to search for (e.g., 'door', 'fire extinguisher', 'person')."
                        }
                    },
                    "required": ["object_name"]
                }
            }
        }
    ])");
}

// pubTwistSeq implementation
std::string LLMProcessorNode::pubTwistSeq(const std::vector<double>& linear, const std::vector<double>& angular, double duration) {
    geometry_msgs::Twist twist_msg;
    twist_msg.linear.x = linear.size() > 0 ? linear[0] : 0.0;
    twist_msg.linear.y = linear.size() > 1 ? linear[1] : 0.0;
    twist_msg.linear.z = linear.size() > 2 ? linear[2] : 0.0;
    twist_msg.angular.x = angular.size() > 0 ? angular[0] : 0.0;
    twist_msg.angular.y = angular.size() > 1 ? angular[1] : 0.0;
    twist_msg.angular.z = angular.size() > 2 ? angular[2] : 0.0;

    ros::Rate rate(50); // Publish at 50 Hz
    ros::Time start_time = ros::Time::now();

    ROS_INFO_STREAM("Publishing Twist for " << duration << " seconds...");
    std::string feedback_message = "Moving drone: Linear=[" + std::to_string(twist_msg.linear.x) + ", " + 
                                   std::to_string(twist_msg.linear.y) + ", " + std::to_string(twist_msg.linear.z) + "], " +
                                   "Angular=[" + std::to_string(twist_msg.angular.x) + ", " + 
                                   std::to_string(twist_msg.angular.y) + ", " + std::to_string(twist_msg.angular.z) + "], " +
                                   "Duration=" + std::to_string(duration) + "s.";
    publishFeedback(feedback_message); // Publish immediate feedback about the action

    while (ros::Time::now() - start_time < ros::Duration(duration) && ros::ok()) {
        cmd_vel_pub_.publish(twist_msg);
        ros::spinOnce(); // Allow ROS callbacks to process (important if other nodes are involved)
        rate.sleep();
    }

    geometry_msgs::Twist stop_msg; // All zeros
    ROS_INFO("Finished publishing sequence, now sending stop command for a short duration...");

    ros::Time stop_start_time = ros::Time::now();
    while (ros::Time::now() - stop_start_time < ros::Duration(0.5) && ros::ok()) { // Publish stop for 0.5 seconds
        cmd_vel_pub_.publish(stop_msg);
        ros::spinOnce();
        rate.sleep();
    }

    ROS_INFO("Stop command sent. Move command executed.");
    return "Move command executed.";
}

// publishFeedback implementation
void LLMProcessorNode::publishFeedback(const std::string& text) {
    std_msgs::String msg;
    msg.data = text;
    nlp_feedback_pub_.publish(msg);
}
void LLMProcessorNode::currentPoseCallback(const geometry_msgs::PoseStamped::ConstPtr& msg) {
    _current_pose = *msg; // 更新当前姿态
    // ROS_INFO_THROTTLE(1, "Drone Z: %.2f", _current_pose.pose.position.z); // 可选：每秒打印一次高度，用于调试
}

// 辅助函数：发布停止命令
void LLMProcessorNode::publishStopCommand() {
    geometry_msgs::Twist stop_msg; // 默认所有速度为0
    cmd_vel_pub_.publish(stop_msg);
}

std::string LLMProcessorNode::takeoff_action() {
    if (_drone_state != GROUNDED) {
        publishFeedback("Error: Drone is not on the ground. Current state: " + std::string(magic_enum::enum_name(_drone_state)));
        //return;
    }

    publishFeedback("Initiating takeoff sequence...");
    _drone_state = TAKING_OFF;
    ROS_INFO("Drone state changed to TAKING_OFF.");

    geometry_msgs::Twist takeoff_twist;
    takeoff_twist.linear.z = 0.5; // 向上速度 0.5 m/s
    
    const double TARGET_ALTITUDE = 1.5; // 目标起飞高度 1.5 米 (0.5 m/s * 3 seconds)
    const double ALTITUDE_TOLERANCE = 0.1; // 高度误差容忍度
    ros::Rate rate(50); // 50 Hz 控制频率

    // 循环发布起飞命令直到达到目标高度
    ros::Time start_time = ros::Time::now();
    ros::Duration timeout(10.0); // 10秒超时，防止无限循环
    while (ros::ok() && _current_pose.pose.position.z < TARGET_ALTITUDE - ALTITUDE_TOLERANCE && (ros::Time::now() - start_time) < timeout) {
        cmd_vel_pub_.publish(takeoff_twist);
        ros::spinOnce(); // 处理ROS回调
        rate.sleep();
    }

    // 停止上升
    publishStopCommand();
    
    // 检查是否达到高度
    if (_current_pose.pose.position.z >= TARGET_ALTITUDE - ALTITUDE_TOLERANCE) {
        _drone_state = HOVERING; // 切换状态到悬停
        publishFeedback("Drone has reached hover altitude and is now HOVERING.");
        ROS_INFO("Drone state changed to HOVERING. Current Z: %.2f", _current_pose.pose.position.z);
        return "Takeoff successful, drone is hovering.";
    } else {
        _drone_state = GROUNDED; // 回到地面状态，或者更细致的故障状态
        publishFeedback("Error: Takeoff failed to reach target altitude or timed out. Current Z: " + std::to_string(_current_pose.pose.position.z));
        return " Takeoff failed.";
    }
}

std::string LLMProcessorNode::land_action() {
    if (_drone_state == GROUNDED) {
        publishFeedback("Error: Drone is already on the ground.");
        return "Drone is already on the ground.";
    }

    publishFeedback("Initiating landing sequence...");
    _drone_state = LANDING;
    ROS_INFO("Drone state changed to LANDING.");

    geometry_msgs::Twist land_twist;
    land_twist.linear.z = -0.3; // 向下速度 0.3 m/s

    const double GROUND_ALTITUDE_THRESHOLD = 0.1; // 距离地面0.1米视为已降落
    ros::Rate rate(50); // 50 Hz 控制频率
    ros::Time start_time = ros::Time::now();
    ros::Duration timeout(20.0); // 20秒超时，防止无限循环 (取决于起飞高度)

    while (ros::ok() && _current_pose.pose.position.z > GROUND_ALTITUDE_THRESHOLD && (ros::Time::now() - start_time) < timeout) {
        cmd_vel_pub_.publish(land_twist);
        ros::spinOnce(); // 处理ROS回调
        rate.sleep();
    }

    // 停止下降
    publishStopCommand();

    // 检查是否已降落
    if (_current_pose.pose.position.z <= GROUND_ALTITUDE_THRESHOLD) {
        _drone_state = GROUNDED; // 切换状态到地面
        publishFeedback("Drone has successfully landed and is now GROUNDED.");
        ROS_INFO("Drone state changed to GROUNDED. Final Z: %.2f", _current_pose.pose.position.z);
        return "Landing successful, drone is grounded.";
    } else {
        // 如果未能在阈值内降落，可能卡住或超时
        _drone_state = HOVERING; // 视为仍悬停
        publishFeedback("Error: Landing failed or timed out. Drone might still be in air. Current Z: " + std::to_string(_current_pose.pose.position.z));
        ROS_ERROR("Landing failed or timed out. Current Z: %.2f", _current_pose.pose.position.z);
        return "Landing failed.";
    }
}

// LLMProcessorNode::hover_at_altitude_action 实现
std::string LLMProcessorNode::hover_at_altitude_action(double target_altitude) {
    if (_drone_state == GROUNDED || _drone_state == TAKING_OFF || _drone_state == LANDING) {
        publishFeedback("Error: Drone must be airborne (HOVERING or FLYING) to change altitude. Current state: " + std::string(magic_enum::enum_name(_drone_state)));
        return "Drone not in suitable state for altitude change.";
    }

    publishFeedback("Adjusting altitude to " + std::to_string(target_altitude) + "m...");
    ROS_INFO_STREAM("Adjusting altitude to " << target_altitude << "m.");

    geometry_msgs::Twist vertical_twist;
    ros::Rate rate(50); 
    ros::Time start_time = ros::Time::now();
    ros::Duration timeout(20.0); // 20秒超时

    const double ALTITUDE_TOLERANCE = 0.1; // 高度误差容忍度
    const double VERTICAL_SPEED = 0.3; // 垂直移动速度
    bool reached_target = false; // Add this flag
    while (ros::ok() && (ros::Time::now() - start_time) < timeout) {
        double current_z = _current_pose.pose.position.z;

        if (std::abs(current_z - target_altitude) < ALTITUDE_TOLERANCE) {
            // 达到目标高度，发布停止命令并悬停
            publishStopCommand();
            _drone_state = HOVERING; // 切换状态为悬停
            publishFeedback("Drone has reached " + std::to_string(target_altitude) + "m and is HOVERING.");
            ROS_INFO("Drone has reached target altitude. Current Z: %.2f", current_z);
            reached_target = true; // Set flag
            break; // Exit loop
        } else if (current_z < target_altitude) {
            vertical_twist.linear.z = VERTICAL_SPEED; // 上升
        } else {
            vertical_twist.linear.z = -VERTICAL_SPEED; // 下降
        }
        
        cmd_vel_pub_.publish(vertical_twist);
        ros::spinOnce(); // 处理ROS回调以更新_current_pose
        rate.sleep();
    }

    if (!reached_target) { // Check flag after loop
        publishStopCommand();
        _drone_state = HOVERING; 
        publishFeedback("Error: Failed to reach target altitude " + std::to_string(target_altitude) + "m or timed out. Current Z: " + std::to_string(_current_pose.pose.position.z));
        ROS_ERROR("Failed to reach target altitude or timed out. Current Z: %.2f", _current_pose.pose.position.z);
        return "Failed to hover at " + std::to_string(target_altitude) + "m.";
    }
    return "Hovered at " + std::to_string(target_altitude) + "m."; // Success return
}

// LLMProcessorNode::go_to_waypoint_action 实现
std::string LLMProcessorNode::go_to_waypoint_action(double target_x, double target_y, double target_z) {
    if (_drone_state == GROUNDED || _drone_state == TAKING_OFF || _drone_state == LANDING) {
        publishFeedback("Error: Drone must be airborne (HOVERING or FLYING) to go to a waypoint. Current state: " + std::string(magic_enum::enum_name(_drone_state)));
        return " Drone not in suitable state for waypoint navigation.";
    }

    publishFeedback("Moving to waypoint: (" + std::to_string(target_x) + ", " + std::to_string(target_y) + ", " + std::to_string(target_z) + ")m...");
    //ROS_INFO_STREAM("Moving to waypoint: (" << target_x << ", " << target_y << ", " << target_z << ")m.");

    _drone_state = FLYING; // 切换状态为飞行

    geometry_msgs::Twist move_twist;
    ros::Rate rate(50); // 50 Hz 控制频率
    ros::Time start_time = ros::Time::now();
    ros::Duration timeout(60.0); // 60秒超时，防止无限循环（取决于距离）

    const double XY_TOLERANCE = 0.2; // XY 平面误差容忍度
    const double Z_TOLERANCE = 0.1; // Z 高度误差容忍度
    const double SPEED_XY = 0.5; // XY 移动速度
    const double SPEED_Z = 0.3; // Z 移动速度 (垂直调整速度)
    bool reached_target = false; // Add this flag
    while (ros::ok() && (ros::Time::now() - start_time) < timeout) {
        double current_x = _current_pose.pose.position.x;
        double current_y = _current_pose.pose.position.y;
        double current_z = _current_pose.pose.position.z;

        double dx = target_x - current_x;
        double dy = target_y - current_y;
        double dz = target_z - current_z;

        // 计算到目标点的欧几里得距离
        double dist_xy = std::sqrt(dx * dx + dy * dy);
        double dist_z = std::abs(dz);

        if (dist_xy < XY_TOLERANCE && dist_z < Z_TOLERANCE) {
            // 达到目标点，发布停止命令并悬停
            publishStopCommand();
            _drone_state = HOVERING; // 切换状态为悬停
            publishFeedback("Drone has reached waypoint (" + std::to_string(target_x) + ", " + std::to_string(target_y) + ", " + std::to_string(target_z) + ")m and is now HOVERING.");
            ROS_INFO("Drone has reached target waypoint. Current Pose: (%.2f, %.2f, %.2f)", current_x, current_y, current_z);
            reached_target = true; // Set flag
            break; // Exit loop
        }

        // 计算XY方向速度
        if (dist_xy > XY_TOLERANCE) {
            move_twist.linear.x = SPEED_XY * (dx / dist_xy); // 按比例调整速度
            move_twist.linear.y = SPEED_XY * (dy / dist_xy);
        } else {
            move_twist.linear.x = 0.0;
            move_twist.linear.y = 0.0;
        }

        // 计算Z方向速度
        if (dist_z > Z_TOLERANCE) {
            move_twist.linear.z = SPEED_Z * (dz > 0 ? 1 : -1);
        } else {
            move_twist.linear.z = 0.0;
        }

        cmd_vel_pub_.publish(move_twist);
        ros::spinOnce(); // 处理ROS回调以更新_current_pose
        rate.sleep();
    }

     if (!reached_target) { // Check flag after loop
        publishStopCommand();
        _drone_state = HOVERING;
        publishFeedback("Error: Failed to reach waypoint or timed out. Current Pose: (" + std::to_string(_current_pose.pose.position.x) + ", " + std::to_string(_current_pose.pose.position.y) + ", " + std::to_string(_current_pose.pose.position.z) + ")m.");
        //ROS_ERROR("Failed to reach waypoint or timed out. Current Pose: (%.2f, %.2f, %.2f)", _current_pose.pose.position.x, _current_pose.pose.position.y, _current_pose.pose.position.z);
        return "Failed to reach waypoint.";
    }
    return "Reached waypoint (" + std::to_string(target_x) + ", " + std::to_string(target_y) + ", " + std::to_string(target_z) + ")."; // Success return
}
// --- NEW: Perception Tool Implementations ---

// look_around_action implementation
std::string LLMProcessorNode::look_around_action() {
    if (_drone_state == GROUNDED || _drone_state == TAKING_OFF || _drone_state == LANDING) {
        publishFeedback("Error: Drone must be airborne (HOVERING or FLYING) to look around. Current state: " + std::string(magic_enum::enum_name(_drone_state)));
        return "Drone not in suitable state to look around.";
    }

    publishFeedback("Drone is performing a 360-degree rotation to look around...");
    ROS_INFO("Executing look_around: 360-degree yaw rotation.");

    // Define parameters for rotation
    const double ANGULAR_Z_SPEED = 0.3; // rad/s (approx 17 deg/s), adjust for desired rotation speed
    const double DURATION = 2 * M_PI / ANGULAR_Z_SPEED; // Time to complete 360 degrees (2*PI radians)

    // Use the existing pubTwistSeq functionality to perform the rotation
    // Linear velocities are zero, only angular.z is active
    return pubTwistSeq({0.0, 0.0, 0.0}, {0.0, 0.0, ANGULAR_Z_SPEED}, DURATION);
}

// describe_scene_action implementation (Placeholder for future vision LLM integration)
std::string LLMProcessorNode::describe_scene_action() {
    publishFeedback("Requesting scene description from vision service...");
    //ROS_INFO("Calling /vision_service/describe_scene...");

    vlm_service::DescribeScene srv;
    // (可选) 如果你想让LLM的规划结果影响VLM的问题，可以设置prompt
    // 例如 srv.request.prompt = "Is the machine running?";
    srv.request.prompt = "Describe the scene from a maintenance perspective. Note any potential issues.";

    if (describe_scene_client_.call(srv)) {
        if (srv.response.success) {
            ROS_INFO_STREAM("Received description: " << srv.response.description);
            // 将从服务收到的描述返回给LLM规划器
            return srv.response.description;
        } else {
            //ROS_ERROR_STREAM("Vision service failed to describe scene: " << srv.response.description);
            return "Error: The vision service failed to process the image.";
        }
    } else {
        //ROS_ERROR("Failed to call service /vision_service/describe_scene. Is the VLM node running?");
        return "Error: Could not connect to the vision service.";
    }
    // In a real scenario, this would:
    // 1. Subscribe to an image topic or capture an image.
    // 2. Encode the image (e.g., base64).
    // 3. Send the image to a visual LLM (e.g., GPT-4V, DeepSeek-VL) via an API call.
    // 4. Return the description received from the visual LLM.
    // For now, return a fixed or simulated response.
}

// find_object_action implementation (Placeholder for future object detection integration)
std::string LLMProcessorNode::find_object_action(const std::string& object_name) {
    publishFeedback("Attempting to find object: " + object_name + "...");
    ROS_WARN_STREAM("find_object tool is a placeholder. Object detection model integration (e.g., YOLO) is required for actual functionality. Searching for: " << object_name);
    // In a real scenario, this would:
    // 1. Subscribe to an image topic.
    // 2. Pass the image to an object detection node/model (e.g., YOLO ROS node).
    // 3. Process the detection results to see if 'object_name' is found.
    // 4. Return a detailed result (e.g., object location, confidence).
    // For now, return a simulated response based on the object name.
    if (object_name == "window" || object_name == "machine_A" || object_name == "charging_station") {
        return "Simulated: Found " + object_name + " in the current view.";
    } else {
        return "Simulated: " + object_name + " not found in the current view.";
    }
}
// --- END NEW PERCEPTION TOOL IMPLEMENTATIONS ---

// Main function (remains in the .cpp file, outside the class)
int main(int argc, char** argv) {
    ros::init(argc, argv, "llm_processor_node");
    LLMProcessorNode node;
    ros::spin(); // Keeps the node running and processes callbacks
    return 0;
}
