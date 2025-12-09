; Auto-generated. Do not edit!


(cl:in-package cloud_common-msg)


;//! \htmlinclude socket_data_packet_msg.msg.html

(cl:defclass <socket_data_packet_msg> (roslisp-msg-protocol:ros-message)
  ((data_packet_from
    :reader data_packet_from
    :initarg :data_packet_from
    :type cl:fixnum
    :initform 0)
   (data_packet_to
    :reader data_packet_to
    :initarg :data_packet_to
    :type cl:fixnum
    :initform 0)
   (data_packet_type
    :reader data_packet_type
    :initarg :data_packet_type
    :type cl:fixnum
    :initform 0)
   (data
    :reader data
    :initarg :data
    :type cl:string
    :initform ""))
)

(cl:defclass socket_data_packet_msg (<socket_data_packet_msg>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <socket_data_packet_msg>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'socket_data_packet_msg)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name cloud_common-msg:<socket_data_packet_msg> is deprecated: use cloud_common-msg:socket_data_packet_msg instead.")))

(cl:ensure-generic-function 'data_packet_from-val :lambda-list '(m))
(cl:defmethod data_packet_from-val ((m <socket_data_packet_msg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader cloud_common-msg:data_packet_from-val is deprecated.  Use cloud_common-msg:data_packet_from instead.")
  (data_packet_from m))

(cl:ensure-generic-function 'data_packet_to-val :lambda-list '(m))
(cl:defmethod data_packet_to-val ((m <socket_data_packet_msg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader cloud_common-msg:data_packet_to-val is deprecated.  Use cloud_common-msg:data_packet_to instead.")
  (data_packet_to m))

(cl:ensure-generic-function 'data_packet_type-val :lambda-list '(m))
(cl:defmethod data_packet_type-val ((m <socket_data_packet_msg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader cloud_common-msg:data_packet_type-val is deprecated.  Use cloud_common-msg:data_packet_type instead.")
  (data_packet_type m))

(cl:ensure-generic-function 'data-val :lambda-list '(m))
(cl:defmethod data-val ((m <socket_data_packet_msg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader cloud_common-msg:data-val is deprecated.  Use cloud_common-msg:data instead.")
  (data m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <socket_data_packet_msg>) ostream)
  "Serializes a message object of type '<socket_data_packet_msg>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'data_packet_from)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'data_packet_to)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'data_packet_type)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'data))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'data))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <socket_data_packet_msg>) istream)
  "Deserializes a message object of type '<socket_data_packet_msg>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'data_packet_from)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'data_packet_to)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'data_packet_type)) (cl:read-byte istream))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'data) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'data) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<socket_data_packet_msg>)))
  "Returns string type for a message object of type '<socket_data_packet_msg>"
  "cloud_common/socket_data_packet_msg")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'socket_data_packet_msg)))
  "Returns string type for a message object of type 'socket_data_packet_msg"
  "cloud_common/socket_data_packet_msg")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<socket_data_packet_msg>)))
  "Returns md5sum for a message object of type '<socket_data_packet_msg>"
  "82652981ef2f468db82c89de2c9f98b6")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'socket_data_packet_msg)))
  "Returns md5sum for a message object of type 'socket_data_packet_msg"
  "82652981ef2f468db82c89de2c9f98b6")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<socket_data_packet_msg>)))
  "Returns full string definition for message of type '<socket_data_packet_msg>"
  (cl:format cl:nil "uint8 data_packet_from~%uint8 data_packet_to~%uint8 data_packet_type~%string data~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'socket_data_packet_msg)))
  "Returns full string definition for message of type 'socket_data_packet_msg"
  (cl:format cl:nil "uint8 data_packet_from~%uint8 data_packet_to~%uint8 data_packet_type~%string data~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <socket_data_packet_msg>))
  (cl:+ 0
     1
     1
     1
     4 (cl:length (cl:slot-value msg 'data))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <socket_data_packet_msg>))
  "Converts a ROS message object to a list"
  (cl:list 'socket_data_packet_msg
    (cl:cons ':data_packet_from (data_packet_from msg))
    (cl:cons ':data_packet_to (data_packet_to msg))
    (cl:cons ':data_packet_type (data_packet_type msg))
    (cl:cons ':data (data msg))
))
