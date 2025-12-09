; Auto-generated. Do not edit!


(cl:in-package cloud_common-msg)


;//! \htmlinclude socket_data_packet_stamp_msg.msg.html

(cl:defclass <socket_data_packet_stamp_msg> (roslisp-msg-protocol:ros-message)
  ((TargetID
    :reader TargetID
    :initarg :TargetID
    :type cl:integer
    :initform 0)
   (SourceID
    :reader SourceID
    :initarg :SourceID
    :type cl:integer
    :initform 0)
   (MessageID
    :reader MessageID
    :initarg :MessageID
    :type cl:integer
    :initform 0)
   (TimeStamp
    :reader TimeStamp
    :initarg :TimeStamp
    :type cl:float
    :initform 0.0)
   (MessageData
    :reader MessageData
    :initarg :MessageData
    :type cl:string
    :initform ""))
)

(cl:defclass socket_data_packet_stamp_msg (<socket_data_packet_stamp_msg>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <socket_data_packet_stamp_msg>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'socket_data_packet_stamp_msg)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name cloud_common-msg:<socket_data_packet_stamp_msg> is deprecated: use cloud_common-msg:socket_data_packet_stamp_msg instead.")))

(cl:ensure-generic-function 'TargetID-val :lambda-list '(m))
(cl:defmethod TargetID-val ((m <socket_data_packet_stamp_msg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader cloud_common-msg:TargetID-val is deprecated.  Use cloud_common-msg:TargetID instead.")
  (TargetID m))

(cl:ensure-generic-function 'SourceID-val :lambda-list '(m))
(cl:defmethod SourceID-val ((m <socket_data_packet_stamp_msg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader cloud_common-msg:SourceID-val is deprecated.  Use cloud_common-msg:SourceID instead.")
  (SourceID m))

(cl:ensure-generic-function 'MessageID-val :lambda-list '(m))
(cl:defmethod MessageID-val ((m <socket_data_packet_stamp_msg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader cloud_common-msg:MessageID-val is deprecated.  Use cloud_common-msg:MessageID instead.")
  (MessageID m))

(cl:ensure-generic-function 'TimeStamp-val :lambda-list '(m))
(cl:defmethod TimeStamp-val ((m <socket_data_packet_stamp_msg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader cloud_common-msg:TimeStamp-val is deprecated.  Use cloud_common-msg:TimeStamp instead.")
  (TimeStamp m))

(cl:ensure-generic-function 'MessageData-val :lambda-list '(m))
(cl:defmethod MessageData-val ((m <socket_data_packet_stamp_msg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader cloud_common-msg:MessageData-val is deprecated.  Use cloud_common-msg:MessageData instead.")
  (MessageData m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <socket_data_packet_stamp_msg>) ostream)
  "Serializes a message object of type '<socket_data_packet_stamp_msg>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'TargetID)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'TargetID)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'TargetID)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'TargetID)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'SourceID)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'SourceID)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'SourceID)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'SourceID)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'MessageID)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'MessageID)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'MessageID)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'MessageID)) ostream)
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'TimeStamp))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'MessageData))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'MessageData))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <socket_data_packet_stamp_msg>) istream)
  "Deserializes a message object of type '<socket_data_packet_stamp_msg>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'TargetID)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'TargetID)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'TargetID)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'TargetID)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'SourceID)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'SourceID)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'SourceID)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'SourceID)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'MessageID)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'MessageID)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'MessageID)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'MessageID)) (cl:read-byte istream))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'TimeStamp) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'MessageData) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'MessageData) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<socket_data_packet_stamp_msg>)))
  "Returns string type for a message object of type '<socket_data_packet_stamp_msg>"
  "cloud_common/socket_data_packet_stamp_msg")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'socket_data_packet_stamp_msg)))
  "Returns string type for a message object of type 'socket_data_packet_stamp_msg"
  "cloud_common/socket_data_packet_stamp_msg")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<socket_data_packet_stamp_msg>)))
  "Returns md5sum for a message object of type '<socket_data_packet_stamp_msg>"
  "0c2ddca8ea33ca202e5e2f38b3f3b693")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'socket_data_packet_stamp_msg)))
  "Returns md5sum for a message object of type 'socket_data_packet_stamp_msg"
  "0c2ddca8ea33ca202e5e2f38b3f3b693")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<socket_data_packet_stamp_msg>)))
  "Returns full string definition for message of type '<socket_data_packet_stamp_msg>"
  (cl:format cl:nil "uint32 TargetID~%uint32 SourceID~%uint32 MessageID~%float64 TimeStamp~%string MessageData~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'socket_data_packet_stamp_msg)))
  "Returns full string definition for message of type 'socket_data_packet_stamp_msg"
  (cl:format cl:nil "uint32 TargetID~%uint32 SourceID~%uint32 MessageID~%float64 TimeStamp~%string MessageData~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <socket_data_packet_stamp_msg>))
  (cl:+ 0
     4
     4
     4
     8
     4 (cl:length (cl:slot-value msg 'MessageData))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <socket_data_packet_stamp_msg>))
  "Converts a ROS message object to a list"
  (cl:list 'socket_data_packet_stamp_msg
    (cl:cons ':TargetID (TargetID msg))
    (cl:cons ':SourceID (SourceID msg))
    (cl:cons ':MessageID (MessageID msg))
    (cl:cons ':TimeStamp (TimeStamp msg))
    (cl:cons ':MessageData (MessageData msg))
))
