#ifndef LLM_PROCESSOR_NODE_H
#define LLM_PROCESSOR_NODE_H

// Standard C++ Library Includes
#include <string>       // For std::string
#include <vector>       // For std::vector
#include <sstream>      // For std::stringstream (used in streamCallback)
#include <string_view>  // For std::string_view (used in cpr::WriteCallback)

// ROS Includes
#include <ros/ros.h>
#include <std_msgs/String.h>
#include <geometry_msgs/Twist.h>
#include <geometry_msgs/PoseStamped.h>
#include <fstream> // For file operations
#include <sstream> // For string streams
#include <ros/package.h>

// External Library Includes
#include <cpr/cpr.h>        // For cpr library functionality
#include <nlohmann/json.hpp> // For JSON parsing and manipulation
#include "nlp_drone_control/magic_enum.hpp"

// Add these includes for XmlRpcValue if you choose to load POIs from YAML
#include <XmlRpcValue.h>
#include <XmlRpcException.h>
#include <map> // For POIs
#include <cmath> // For M_PI (defines mathematical constants like PI)
#include "vlm_service/DescribeScene.h"

// Alias for nlohmann::json for convenience
using json = nlohmann::json;

    //无人机状态枚举
enum DroneState {
    GROUNDED,   // 在地面
    TAKING_OFF, // 正在起飞
    HOVERING,   // 在空中悬停
    FLYING,     // 正在飞行（但不是起飞或降落过程中）
    LANDING     // 正在降落
};
class LLMProcessorNode {
public:
    LLMProcessorNode();

private:
    ros::Publisher cmd_vel_pub_;
    ros::Publisher nlp_feedback_pub_;
    ros::Subscriber _current_pose_sub_; 
    ros::Subscriber nlp_command_sub_;

    DroneState _drone_state; // 当前无人机状态
    geometry_msgs::PoseStamped _current_pose; // 存储无人机当前姿态
    std::string system_prompt_content_;
    
    std::string api_key_;    // API Key for the LLM service
    // Member variables to accumulate LLM response data
    std::string accumulated_text_response_; // Not directly used for publishing anymore, but good for debugging
    json accumulated_tool_calls_;           // Stores parsed tool calls from LLM stream

      // --- NEW: Map to store Points of Interest ---
    std::map<std::string, geometry_msgs::Point> _pois;
    ros::ServiceClient describe_scene_client_; // 添加Service Client成员
    
    bool streamCallback(const std::string& chunk);
    void nlpCommandCallback(const std_msgs::String::ConstPtr& msg);
    json getToolDefinitions();
    void publishFeedback(const std::string& text); 
    void currentPoseCallback(const geometry_msgs::PoseStamped::ConstPtr& msg);
    void publishStopCommand();
    //无人机动作函数
    std::string pubTwistSeq(const std::vector<double>& linear, const std::vector<double>& angular, double duration);
    std::string takeoff_action();
    std::string land_action();
    std::string hover_at_altitude_action(double target_altitude);
    std::string go_to_waypoint_action(double x, double y, double z);

        // --- NEW: Perception Tools ---
    std::string look_around_action();
    std::string describe_scene_action(); // Placeholder for vision LLM integration
    std::string find_object_action(const std::string& object_name); // Placeholder for object detection integration
  
};

#endif // LLM_PROCESSOR_NODE_H
