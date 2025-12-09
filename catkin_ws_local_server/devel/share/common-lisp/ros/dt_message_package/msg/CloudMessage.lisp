; Auto-generated. Do not edit!


(cl:in-package dt_message_package-msg)


;//! \htmlinclude CloudMessage.msg.html

(cl:defclass <CloudMessage> (roslisp-msg-protocol:ros-message)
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
   (MessageData
    :reader MessageData
    :initarg :MessageData
    :type cl:string
    :initform "")
   (TimeStamp
    :reader TimeStamp
    :initarg :TimeStamp
    :type cl:float
    :initform 0.0))
)

(cl:defclass CloudMessage (<CloudMessage>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <CloudMessage>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'CloudMessage)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name dt_message_package-msg:<CloudMessage> is deprecated: use dt_message_package-msg:CloudMessage instead.")))

(cl:ensure-generic-function 'TargetID-val :lambda-list '(m))
(cl:defmethod TargetID-val ((m <CloudMessage>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:TargetID-val is deprecated.  Use dt_message_package-msg:TargetID instead.")
  (TargetID m))

(cl:ensure-generic-function 'SourceID-val :lambda-list '(m))
(cl:defmethod SourceID-val ((m <CloudMessage>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:SourceID-val is deprecated.  Use dt_message_package-msg:SourceID instead.")
  (SourceID m))

(cl:ensure-generic-function 'MessageID-val :lambda-list '(m))
(cl:defmethod MessageID-val ((m <CloudMessage>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:MessageID-val is deprecated.  Use dt_message_package-msg:MessageID instead.")
  (MessageID m))

(cl:ensure-generic-function 'MessageData-val :lambda-list '(m))
(cl:defmethod MessageData-val ((m <CloudMessage>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:MessageData-val is deprecated.  Use dt_message_package-msg:MessageData instead.")
  (MessageData m))

(cl:ensure-generic-function 'TimeStamp-val :lambda-list '(m))
(cl:defmethod TimeStamp-val ((m <CloudMessage>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:TimeStamp-val is deprecated.  Use dt_message_package-msg:TimeStamp instead.")
  (TimeStamp m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <CloudMessage>) ostream)
  "Serializes a message object of type '<CloudMessage>"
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
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'MessageData))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'MessageData))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'TimeStamp))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <CloudMessage>) istream)
  "Deserializes a message object of type '<CloudMessage>"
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
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'MessageData) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'MessageData) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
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
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<CloudMessage>)))
  "Returns string type for a message object of type '<CloudMessage>"
  "dt_message_package/CloudMessage")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'CloudMessage)))
  "Returns string type for a message object of type 'CloudMessage"
  "dt_message_package/CloudMessage")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<CloudMessage>)))
  "Returns md5sum for a message object of type '<CloudMessage>"
  "e37c5ba8234838edc25a0c71c3cc72fb")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'CloudMessage)))
  "Returns md5sum for a message object of type 'CloudMessage"
  "e37c5ba8234838edc25a0c71c3cc72fb")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<CloudMessage>)))
  "Returns full string definition for message of type '<CloudMessage>"
  (cl:format cl:nil "uint32 TargetID~%uint32 SourceID~%uint32 MessageID~%string MessageData~%float64 TimeStamp~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'CloudMessage)))
  "Returns full string definition for message of type 'CloudMessage"
  (cl:format cl:nil "uint32 TargetID~%uint32 SourceID~%uint32 MessageID~%string MessageData~%float64 TimeStamp~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <CloudMessage>))
  (cl:+ 0
     4
     4
     4
     4 (cl:length (cl:slot-value msg 'MessageData))
     8
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <CloudMessage>))
  "Converts a ROS message object to a list"
  (cl:list 'CloudMessage
    (cl:cons ':TargetID (TargetID msg))
    (cl:cons ':SourceID (SourceID msg))
    (cl:cons ':MessageID (MessageID msg))
    (cl:cons ':MessageData (MessageData msg))
    (cl:cons ':TimeStamp (TimeStamp msg))
))
