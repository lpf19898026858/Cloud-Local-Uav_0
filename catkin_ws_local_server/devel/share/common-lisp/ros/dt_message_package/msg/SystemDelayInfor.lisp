; Auto-generated. Do not edit!


(cl:in-package dt_message_package-msg)


;//! \htmlinclude SystemDelayInfor.msg.html

(cl:defclass <SystemDelayInfor> (roslisp-msg-protocol:ros-message)
  ((SourceID
    :reader SourceID
    :initarg :SourceID
    :type cl:integer
    :initform 0)
   (TargetID
    :reader TargetID
    :initarg :TargetID
    :type cl:integer
    :initform 0)
   (TransforDelay
    :reader TransforDelay
    :initarg :TransforDelay
    :type cl:float
    :initform 0.0)
   (SystemDelay
    :reader SystemDelay
    :initarg :SystemDelay
    :type cl:float
    :initform 0.0))
)

(cl:defclass SystemDelayInfor (<SystemDelayInfor>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SystemDelayInfor>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SystemDelayInfor)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name dt_message_package-msg:<SystemDelayInfor> is deprecated: use dt_message_package-msg:SystemDelayInfor instead.")))

(cl:ensure-generic-function 'SourceID-val :lambda-list '(m))
(cl:defmethod SourceID-val ((m <SystemDelayInfor>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:SourceID-val is deprecated.  Use dt_message_package-msg:SourceID instead.")
  (SourceID m))

(cl:ensure-generic-function 'TargetID-val :lambda-list '(m))
(cl:defmethod TargetID-val ((m <SystemDelayInfor>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:TargetID-val is deprecated.  Use dt_message_package-msg:TargetID instead.")
  (TargetID m))

(cl:ensure-generic-function 'TransforDelay-val :lambda-list '(m))
(cl:defmethod TransforDelay-val ((m <SystemDelayInfor>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:TransforDelay-val is deprecated.  Use dt_message_package-msg:TransforDelay instead.")
  (TransforDelay m))

(cl:ensure-generic-function 'SystemDelay-val :lambda-list '(m))
(cl:defmethod SystemDelay-val ((m <SystemDelayInfor>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:SystemDelay-val is deprecated.  Use dt_message_package-msg:SystemDelay instead.")
  (SystemDelay m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SystemDelayInfor>) ostream)
  "Serializes a message object of type '<SystemDelayInfor>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'SourceID)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'SourceID)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'SourceID)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'SourceID)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'TargetID)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'TargetID)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'TargetID)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'TargetID)) ostream)
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'TransforDelay))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'SystemDelay))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SystemDelayInfor>) istream)
  "Deserializes a message object of type '<SystemDelayInfor>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'SourceID)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'SourceID)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'SourceID)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'SourceID)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'TargetID)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'TargetID)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'TargetID)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'TargetID)) (cl:read-byte istream))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'TransforDelay) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'SystemDelay) (roslisp-utils:decode-double-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SystemDelayInfor>)))
  "Returns string type for a message object of type '<SystemDelayInfor>"
  "dt_message_package/SystemDelayInfor")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SystemDelayInfor)))
  "Returns string type for a message object of type 'SystemDelayInfor"
  "dt_message_package/SystemDelayInfor")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SystemDelayInfor>)))
  "Returns md5sum for a message object of type '<SystemDelayInfor>"
  "b0ee69846c1c1bbb10e69265d42ab46a")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SystemDelayInfor)))
  "Returns md5sum for a message object of type 'SystemDelayInfor"
  "b0ee69846c1c1bbb10e69265d42ab46a")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SystemDelayInfor>)))
  "Returns full string definition for message of type '<SystemDelayInfor>"
  (cl:format cl:nil "uint32 SourceID~%uint32 TargetID~%float64 TransforDelay~%float64 SystemDelay~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SystemDelayInfor)))
  "Returns full string definition for message of type 'SystemDelayInfor"
  (cl:format cl:nil "uint32 SourceID~%uint32 TargetID~%float64 TransforDelay~%float64 SystemDelay~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SystemDelayInfor>))
  (cl:+ 0
     4
     4
     8
     8
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SystemDelayInfor>))
  "Converts a ROS message object to a list"
  (cl:list 'SystemDelayInfor
    (cl:cons ':SourceID (SourceID msg))
    (cl:cons ':TargetID (TargetID msg))
    (cl:cons ':TransforDelay (TransforDelay msg))
    (cl:cons ':SystemDelay (SystemDelay msg))
))
