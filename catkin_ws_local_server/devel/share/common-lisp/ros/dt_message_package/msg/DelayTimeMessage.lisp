; Auto-generated. Do not edit!


(cl:in-package dt_message_package-msg)


;//! \htmlinclude DelayTimeMessage.msg.html

(cl:defclass <DelayTimeMessage> (roslisp-msg-protocol:ros-message)
  ((send_time
    :reader send_time
    :initarg :send_time
    :type cl:integer
    :initform 0)
   (recv_time
    :reader recv_time
    :initarg :recv_time
    :type cl:integer
    :initform 0)
   (transfor_time
    :reader transfor_time
    :initarg :transfor_time
    :type cl:integer
    :initform 0)
   (data_size
    :reader data_size
    :initarg :data_size
    :type cl:integer
    :initform 0))
)

(cl:defclass DelayTimeMessage (<DelayTimeMessage>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <DelayTimeMessage>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'DelayTimeMessage)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name dt_message_package-msg:<DelayTimeMessage> is deprecated: use dt_message_package-msg:DelayTimeMessage instead.")))

(cl:ensure-generic-function 'send_time-val :lambda-list '(m))
(cl:defmethod send_time-val ((m <DelayTimeMessage>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:send_time-val is deprecated.  Use dt_message_package-msg:send_time instead.")
  (send_time m))

(cl:ensure-generic-function 'recv_time-val :lambda-list '(m))
(cl:defmethod recv_time-val ((m <DelayTimeMessage>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:recv_time-val is deprecated.  Use dt_message_package-msg:recv_time instead.")
  (recv_time m))

(cl:ensure-generic-function 'transfor_time-val :lambda-list '(m))
(cl:defmethod transfor_time-val ((m <DelayTimeMessage>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:transfor_time-val is deprecated.  Use dt_message_package-msg:transfor_time instead.")
  (transfor_time m))

(cl:ensure-generic-function 'data_size-val :lambda-list '(m))
(cl:defmethod data_size-val ((m <DelayTimeMessage>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:data_size-val is deprecated.  Use dt_message_package-msg:data_size instead.")
  (data_size m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <DelayTimeMessage>) ostream)
  "Serializes a message object of type '<DelayTimeMessage>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'send_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'send_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'send_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'send_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'send_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'send_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'send_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'send_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'recv_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'recv_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'recv_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'recv_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'recv_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'recv_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'recv_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'recv_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'transfor_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'transfor_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'transfor_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'transfor_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'transfor_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'transfor_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'transfor_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'transfor_time)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'data_size)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'data_size)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'data_size)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'data_size)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <DelayTimeMessage>) istream)
  "Deserializes a message object of type '<DelayTimeMessage>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'send_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'send_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'send_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'send_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'send_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'send_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'send_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'send_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'recv_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'recv_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'recv_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'recv_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'recv_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'recv_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'recv_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'recv_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'transfor_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'transfor_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'transfor_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'transfor_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 32) (cl:slot-value msg 'transfor_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 40) (cl:slot-value msg 'transfor_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 48) (cl:slot-value msg 'transfor_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 56) (cl:slot-value msg 'transfor_time)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'data_size)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'data_size)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'data_size)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'data_size)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<DelayTimeMessage>)))
  "Returns string type for a message object of type '<DelayTimeMessage>"
  "dt_message_package/DelayTimeMessage")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'DelayTimeMessage)))
  "Returns string type for a message object of type 'DelayTimeMessage"
  "dt_message_package/DelayTimeMessage")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<DelayTimeMessage>)))
  "Returns md5sum for a message object of type '<DelayTimeMessage>"
  "71ff0773ab340c482cfdc5666a8e2ea1")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'DelayTimeMessage)))
  "Returns md5sum for a message object of type 'DelayTimeMessage"
  "71ff0773ab340c482cfdc5666a8e2ea1")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<DelayTimeMessage>)))
  "Returns full string definition for message of type '<DelayTimeMessage>"
  (cl:format cl:nil "uint64 send_time~%uint64 recv_time~%uint64 transfor_time~%uint32 data_size~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'DelayTimeMessage)))
  "Returns full string definition for message of type 'DelayTimeMessage"
  (cl:format cl:nil "uint64 send_time~%uint64 recv_time~%uint64 transfor_time~%uint32 data_size~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <DelayTimeMessage>))
  (cl:+ 0
     8
     8
     8
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <DelayTimeMessage>))
  "Converts a ROS message object to a list"
  (cl:list 'DelayTimeMessage
    (cl:cons ':send_time (send_time msg))
    (cl:cons ':recv_time (recv_time msg))
    (cl:cons ':transfor_time (transfor_time msg))
    (cl:cons ':data_size (data_size msg))
))
