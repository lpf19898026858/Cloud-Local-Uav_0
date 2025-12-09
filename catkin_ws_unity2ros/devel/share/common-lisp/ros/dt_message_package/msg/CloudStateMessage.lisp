; Auto-generated. Do not edit!


(cl:in-package dt_message_package-msg)


;//! \htmlinclude CloudStateMessage.msg.html

(cl:defclass <CloudStateMessage> (roslisp-msg-protocol:ros-message)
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

(cl:defclass CloudStateMessage (<CloudStateMessage>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <CloudStateMessage>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'CloudStateMessage)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name dt_message_package-msg:<CloudStateMessage> is deprecated: use dt_message_package-msg:CloudStateMessage instead.")))

(cl:ensure-generic-function 'connection_state-val :lambda-list '(m))
(cl:defmethod connection_state-val ((m <CloudStateMessage>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:connection_state-val is deprecated.  Use dt_message_package-msg:connection_state instead.")
  (connection_state m))

(cl:ensure-generic-function 'work_state-val :lambda-list '(m))
(cl:defmethod work_state-val ((m <CloudStateMessage>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:work_state-val is deprecated.  Use dt_message_package-msg:work_state instead.")
  (work_state m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <CloudStateMessage>) ostream)
  "Serializes a message object of type '<CloudStateMessage>"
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
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <CloudStateMessage>) istream)
  "Deserializes a message object of type '<CloudStateMessage>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<CloudStateMessage>)))
  "Returns string type for a message object of type '<CloudStateMessage>"
  "dt_message_package/CloudStateMessage")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'CloudStateMessage)))
  "Returns string type for a message object of type 'CloudStateMessage"
  "dt_message_package/CloudStateMessage")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<CloudStateMessage>)))
  "Returns md5sum for a message object of type '<CloudStateMessage>"
  "67b7a2efd7928aa876d0b1978f584cef")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'CloudStateMessage)))
  "Returns md5sum for a message object of type 'CloudStateMessage"
  "67b7a2efd7928aa876d0b1978f584cef")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<CloudStateMessage>)))
  "Returns full string definition for message of type '<CloudStateMessage>"
  (cl:format cl:nil "string connection_state~%string work_state~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'CloudStateMessage)))
  "Returns full string definition for message of type 'CloudStateMessage"
  (cl:format cl:nil "string connection_state~%string work_state~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <CloudStateMessage>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'connection_state))
     4 (cl:length (cl:slot-value msg 'work_state))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <CloudStateMessage>))
  "Converts a ROS message object to a list"
  (cl:list 'CloudStateMessage
    (cl:cons ':connection_state (connection_state msg))
    (cl:cons ':work_state (work_state msg))
))
