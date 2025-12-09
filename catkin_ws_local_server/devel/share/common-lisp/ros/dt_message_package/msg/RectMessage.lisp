; Auto-generated. Do not edit!


(cl:in-package dt_message_package-msg)


;//! \htmlinclude RectMessage.msg.html

(cl:defclass <RectMessage> (roslisp-msg-protocol:ros-message)
  ((x
    :reader x
    :initarg :x
    :type cl:fixnum
    :initform 0)
   (y
    :reader y
    :initarg :y
    :type cl:fixnum
    :initform 0)
   (width
    :reader width
    :initarg :width
    :type cl:fixnum
    :initform 0)
   (heigh
    :reader heigh
    :initarg :heigh
    :type cl:fixnum
    :initform 0))
)

(cl:defclass RectMessage (<RectMessage>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <RectMessage>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'RectMessage)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name dt_message_package-msg:<RectMessage> is deprecated: use dt_message_package-msg:RectMessage instead.")))

(cl:ensure-generic-function 'x-val :lambda-list '(m))
(cl:defmethod x-val ((m <RectMessage>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:x-val is deprecated.  Use dt_message_package-msg:x instead.")
  (x m))

(cl:ensure-generic-function 'y-val :lambda-list '(m))
(cl:defmethod y-val ((m <RectMessage>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:y-val is deprecated.  Use dt_message_package-msg:y instead.")
  (y m))

(cl:ensure-generic-function 'width-val :lambda-list '(m))
(cl:defmethod width-val ((m <RectMessage>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:width-val is deprecated.  Use dt_message_package-msg:width instead.")
  (width m))

(cl:ensure-generic-function 'heigh-val :lambda-list '(m))
(cl:defmethod heigh-val ((m <RectMessage>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:heigh-val is deprecated.  Use dt_message_package-msg:heigh instead.")
  (heigh m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <RectMessage>) ostream)
  "Serializes a message object of type '<RectMessage>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'x)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'y)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'width)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'heigh)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <RectMessage>) istream)
  "Deserializes a message object of type '<RectMessage>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'x)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'y)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'width)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'heigh)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<RectMessage>)))
  "Returns string type for a message object of type '<RectMessage>"
  "dt_message_package/RectMessage")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'RectMessage)))
  "Returns string type for a message object of type 'RectMessage"
  "dt_message_package/RectMessage")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<RectMessage>)))
  "Returns md5sum for a message object of type '<RectMessage>"
  "ad662ad72d17ed89cf005104ebfcb16d")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'RectMessage)))
  "Returns md5sum for a message object of type 'RectMessage"
  "ad662ad72d17ed89cf005104ebfcb16d")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<RectMessage>)))
  "Returns full string definition for message of type '<RectMessage>"
  (cl:format cl:nil "uint8 x~%uint8 y~%uint8 width~%uint8 heigh~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'RectMessage)))
  "Returns full string definition for message of type 'RectMessage"
  (cl:format cl:nil "uint8 x~%uint8 y~%uint8 width~%uint8 heigh~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <RectMessage>))
  (cl:+ 0
     1
     1
     1
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <RectMessage>))
  "Converts a ROS message object to a list"
  (cl:list 'RectMessage
    (cl:cons ':x (x msg))
    (cl:cons ':y (y msg))
    (cl:cons ':width (width msg))
    (cl:cons ':heigh (heigh msg))
))
