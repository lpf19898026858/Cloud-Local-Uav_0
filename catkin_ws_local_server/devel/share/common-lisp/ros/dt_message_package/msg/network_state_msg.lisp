; Auto-generated. Do not edit!


(cl:in-package dt_message_package-msg)


;//! \htmlinclude network_state_msg.msg.html

(cl:defclass <network_state_msg> (roslisp-msg-protocol:ros-message)
  ((connection_state
    :reader connection_state
    :initarg :connection_state
    :type cl:string
    :initform "")
   (work_state
    :reader work_state
    :initarg :work_state
    :type cl:string
    :initform ""))
)

(cl:defclass network_state_msg (<network_state_msg>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <network_state_msg>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'network_state_msg)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name dt_message_package-msg:<network_state_msg> is deprecated: use dt_message_package-msg:network_state_msg instead.")))

(cl:ensure-generic-function 'connection_state-val :lambda-list '(m))
(cl:defmethod connection_state-val ((m <network_state_msg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:connection_state-val is deprecated.  Use dt_message_package-msg:connection_state instead.")
  (connection_state m))

(cl:ensure-generic-function 'work_state-val :lambda-list '(m))
(cl:defmethod work_state-val ((m <network_state_msg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:work_state-val is deprecated.  Use dt_message_package-msg:work_state instead.")
  (work_state m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <network_state_msg>) ostream)
  "Serializes a message object of type '<network_state_msg>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'connection_state))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'connection_state))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'work_state))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'work_state))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <network_state_msg>) istream)
  "Deserializes a message object of type '<network_state_msg>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'connection_state) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'connection_state) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'work_state) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'work_state) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<network_state_msg>)))
  "Returns string type for a message object of type '<network_state_msg>"
  "dt_message_package/network_state_msg")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'network_state_msg)))
  "Returns string type for a message object of type 'network_state_msg"
  "dt_message_package/network_state_msg")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<network_state_msg>)))
  "Returns md5sum for a message object of type '<network_state_msg>"
  "67b7a2efd7928aa876d0b1978f584cef")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'network_state_msg)))
  "Returns md5sum for a message object of type 'network_state_msg"
  "67b7a2efd7928aa876d0b1978f584cef")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<network_state_msg>)))
  "Returns full string definition for message of type '<network_state_msg>"
  (cl:format cl:nil "string connection_state~%string work_state~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'network_state_msg)))
  "Returns full string definition for message of type 'network_state_msg"
  (cl:format cl:nil "string connection_state~%string work_state~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <network_state_msg>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'connection_state))
     4 (cl:length (cl:slot-value msg 'work_state))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <network_state_msg>))
  "Converts a ROS message object to a list"
  (cl:list 'network_state_msg
    (cl:cons ':connection_state (connection_state msg))
    (cl:cons ':work_state (work_state msg))
))
