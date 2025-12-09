/*
© Guangdong University of Technology,
© The Laboratory of Intelligent Decision and Cooperative Control,
© 2021-2022,
© Author: Yuanlin Yang (yongwang0808@163.com)

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at
<http://www.apache.org/licenses/LICENSE-2.0>.
Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
*/
#include "../include/dt_mission/mission_point.h"

mission_point::mission_point()
{
  ros::NodeHandle nh("~");
  XmlRpc::XmlRpcValue ref_state_params;
  nh.param<std::string>("yawl_file_name",_file_name,"ref_uav_state");
  nh.getParam(_file_name, ref_state_params);
  _ref_state_vector.resize(ref_state_params.size());
  _mission_count = _ref_state_vector.size();
  std::cout<<"The All Mission Points Number: "<<_ref_state_vector.size()<<std::endl;
  for(size_t i = 0; i<ref_state_params.size(); ++i)
  {
    _ref_state_vector.at(i).x     = ref_state_params[i]["x"];
    _ref_state_vector.at(i).y    = ref_state_params[i]["y"];
    _ref_state_vector.at(i).z     = ref_state_params[i]["z"];
    _ref_state_vector.at(i).yaw     = ref_state_params[i]["yaw"];
    // std::cout<<ref_state_vector.at(i).x<<std::endl;
  }
  nh.getParam("mission_point_err",_mission_point_err);
  nh.getParam("mission_start_sub_topic",_mission_start_sub_topic);
  nh.getParam("mission_change_type",_mission_change_type);
  nh.getParam("feeback_sub_topic",_feedback_sub_topic);
  nh.getParam("next_mission_point_sub_topic",_next_mission_point_sub_topic);
  nh.getParam("mission_point_pub_topic",_mission_point_pub_topic);
  nh.getParam("circle_run",_is_circle_run);
  //nh.getParam("mission_control_id_pub_topic",_mission_control_id_pub_topic);
  nh.getParam("mission_system_init_sub_topic",_mission_system_init_sub_topic);

  nh.getParam("local_machine_local_position_pub_topic",_local_machine_local_position_pub_topic);
  nh.getParam("local_machine_global_position_pub_topic",_local_machine_global_position_pub_topic);
  nh.getParam("local_machine_velocity_pub_topic",_local_machine_velocity_pub_topic);
  nh.getParam("local_machine_control_apply_pub_topic",_local_machine_control_apply_pub_topic);
  nh.getParam("local_machine_target_cmd_type_pub_topic",_local_machine_target_cmd_type_pub_topic);

  _is_mission = false;
  _is_first_run =false;
  _is_mission_change = true;
  _curr_mission_id = 0;
  
  _init_x = _ref_state_vector.at(0).x;
  _init_y = _ref_state_vector.at(0).y;
  _init_z = _ref_state_vector.at(0).z;

  _ref_point_pub = nh.advertise<geometry_msgs::PoseStamped>(_mission_point_pub_topic,1);
  _feedback_point_sub = nh.subscribe(_feedback_sub_topic, 1, &mission_point::feedback_sub_cb,this);
  _mission_start_sub = nh.subscribe(_mission_start_sub_topic,1,&mission_point::mission_start_cb,this);
  _mission_change_sub = nh.subscribe(_next_mission_point_sub_topic,1,&mission_point::next_mission_point_cb,this);
  _mission_init_sub= nh.subscribe(_mission_system_init_sub_topic,1,&mission_point::mission_system_init_cb,this);

  _local_machine_local_position_pub = nh.advertise<geometry_msgs::PoseStamped>(_local_machine_local_position_pub_topic,1);
  _local_machine_global_position_pub = nh.advertise<geographic_msgs::GeoPoseStamped>(_local_machine_global_position_pub_topic,1);
  _local_machine_velocity_pub = nh.advertise<geometry_msgs::TwistStamped>(_local_machine_velocity_pub_topic,1);
  _local_machine_control_apply_pub = nh.advertise<std_msgs::Bool>(_local_machine_control_apply_pub_topic,1);
  _local_machine_target_cmd_type_pub = nh.advertise<std_msgs::Int8>(_local_machine_target_cmd_type_pub_topic,1);
  //_mission_control_id_pub = nh.advertise<std_msgs::Int8>(_mission_control_id_pub_topic,1);
}

void mission_point::feedback_sub_cb(const geometry_msgs::PoseStampedConstPtr &msg)
{
  //std::cout<<"mission_count"<<_mission_count<<std::endl;
  //std::cout<<"_cur_mission_id"<<_curr_mission_id<<std::endl;
  if(_is_mission&&_curr_mission_id<_mission_count-1)
  {
   // std::cout<<"is mission and _curr_mission_id<_mission_count-1"<<std::endl;
    //std::cout<<_is_first_run<<std::endl;
    //_is_first_run=true;
    if(_is_first_run)
    {
      std::cout<<"is first run"<<std::endl;
      _is_first_run = false;
      geometry_msgs::PoseStamped pose_msg;
      pose_msg.pose.position.x = _init_x;
      pose_msg.pose.position.y = _init_y;
      pose_msg.pose.position.z = _init_z;
      _curr_mission_id = 0;
      _ref_point_pub.publish(pose_msg);
      std_msgs::Int8 cmd_type_msg;
      cmd_type_msg.data = 1;
      _local_machine_target_cmd_type_pub.publish(cmd_type_msg);
      _local_machine_local_position_pub.publish(pose_msg);
    }
    else
    {
      if(_mission_change_type == 0)
      {
        //std::cout<<"mission change type ==0"<<std::endl;
        if(abs(_ref_state_vector.at(_curr_mission_id).x - msg.get()->pose.position.x)<=_mission_point_err&&
           abs(_ref_state_vector.at(_curr_mission_id).y - msg.get()->pose.position.y)<=_mission_point_err&&
           abs(_ref_state_vector.at(_curr_mission_id).z - msg.get()->pose.position.z)<=_mission_point_err)
        {
          //std::cout<<"can publish msg"<<std::endl;
          _curr_mission_id ++;
          geometry_msgs::PoseStamped pose_msg;
          pose_msg.pose.position.x = _ref_state_vector.at(_curr_mission_id).x;
          pose_msg.pose.position.y = _ref_state_vector.at(_curr_mission_id).y;
          pose_msg.pose.position.z = _ref_state_vector.at(_curr_mission_id).z;
          _ref_point_pub.publish(pose_msg);
          std_msgs::Int8 cmd_type_msg;
          cmd_type_msg.data = 1;
          _local_machine_target_cmd_type_pub.publish(cmd_type_msg);
          _local_machine_local_position_pub.publish(pose_msg);

        }
      }
      else
      {
        //_is_mission_change
        if(_is_mission_change)
        {
         //std::cout<<"is mission change"<<std::endl;
          geometry_msgs::PoseStamped pose_msg;
          pose_msg.pose.position.x = _ref_state_vector.at(_curr_mission_id).x;
          pose_msg.pose.position.y = _ref_state_vector.at(_curr_mission_id).y;
          pose_msg.pose.position.z = _ref_state_vector.at(_curr_mission_id).z;
          _curr_mission_id ++;// 使用ROS_INFO宏输出调试信息
          ROS_INFO("Pose position x: %f, y: %f, z: %f", pose_msg.pose.position.x, pose_msg.pose.position.y, pose_msg.pose.position.z);
          _ref_point_pub.publish(pose_msg);
          std_msgs::Int8 cmd_type_msg;
          cmd_type_msg.data = 1;
          _local_machine_target_cmd_type_pub.publish(cmd_type_msg);
          _local_machine_local_position_pub.publish(pose_msg);
          std::cout<<_is_mission_change<<std::endl;
          //_is_mission_change = false;
        }
      }
    }
  }
  else
  {
    //std::cout<<"not to _is_mission&&_curr_mission_id<_mission_count-1"<<std::endl;
    //std::cout<<"_is_mission_change:"<<_is_mission_change<<std::endl;
    //std::cout<<"_is_mission:"<<_is_mission<<std::endl;
    //std::cout<<"_curr_mission_id:"<<_curr_mission_id<<std::endl;
    if(_curr_mission_id == _mission_count-1)
    {
     if(_is_circle_run == 1)
     {
       _curr_mission_id = 0;
     }
    }
  }
}

void mission_point::next_mission_point_cb(const std_msgs::BoolConstPtr &msg)
{
  _is_mission_change = msg.get()->data;
}

void mission_point::mission_start_cb(const dt_message_package::mission_msgConstPtr &msg)
{
  //_is_mission = msg.get()->mission_state;
  //std::cout<<"change _curr_mission_id to"<<_curr_mission_id<<std::endl;
  _curr_mission_id=msg.get()->mission_id;
  //std_msgs::Bool start_msg;
  //start_msg.data = _is_mission;
  //_local_machine_control_apply_pub.publish(start_msg);
  //std_msgs::Int8 cmd_mission_id;
  //cmd_mission_id.data=_curr_mission_id;
  //_mission_control_id_pub.publish(cmd_mission_id);
  
}
void mission_point::mission_system_init_cb(const std_msgs::BoolConstPtr &msg)
{
  _is_mission = msg.get()->data;
  //_curr_mission_id=msg.get()->mission_id;
  std_msgs::Bool start_msg;
  start_msg.data = _is_mission;
  _local_machine_control_apply_pub.publish(start_msg);
}
