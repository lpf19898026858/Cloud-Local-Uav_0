; Auto-generated. Do not edit!


(cl:in-package dt_message_package-msg)


;//! \htmlinclude predict_time_dt.msg.html

(cl:defclass <predict_time_dt> (roslisp-msg-protocol:ros-message)
  ((predict_time_dt_x
    :reader predict_time_dt_x
    :initarg :predict_time_dt_x
    :type cl:float
    :initform 0.0)
   (predict_time_dt_y
    :reader predict_time_dt_y
    :initarg :predict_time_dt_y
    :type cl:float
    :initform 0.0)
   (predict_time_dt_z
    :reader predict_time_dt_z
    :initarg :predict_time_dt_z
    :type cl:float
    :initform 0.0))
)

(cl:defclass predict_time_dt (<predict_time_dt>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <predict_time_dt>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'predict_time_dt)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name dt_message_package-msg:<predict_time_dt> is deprecated: use dt_message_package-msg:predict_time_dt instead.")))

(cl:ensure-generic-function 'predict_time_dt_x-val :lambda-list '(m))
(cl:defmethod predict_time_dt_x-val ((m <predict_time_dt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:predict_time_dt_x-val is deprecated.  Use dt_message_package-msg:predict_time_dt_x instead.")
  (predict_time_dt_x m))

(cl:ensure-generic-function 'predict_time_dt_y-val :lambda-list '(m))
(cl:defmethod predict_time_dt_y-val ((m <predict_time_dt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:predict_time_dt_y-val is deprecated.  Use dt_message_package-msg:predict_time_dt_y instead.")
  (predict_time_dt_y m))

(cl:ensure-generic-function 'predict_time_dt_z-val :lambda-list '(m))
(cl:defmethod predict_time_dt_z-val ((m <predict_time_dt>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:predict_time_dt_z-val is deprecated.  Use dt_message_package-msg:predict_time_dt_z instead.")
  (predict_time_dt_z m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <predict_time_dt>) ostream)
  "Serializes a message object of type '<predict_time_dt>"
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'predict_time_dt_x))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'predict_time_dt_y))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'predict_time_dt_z))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <predict_time_dt>) istream)
  "Deserializes a message object of type '<predict_time_dt>"
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'predict_time_dt_x) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'predict_time_dt_y) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'predict_time_dt_z) (roslisp-utils:decode-double-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<predict_time_dt>)))
  "Returns string type for a message object of type '<predict_time_dt>"
  "dt_message_package/predict_time_dt")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'predict_time_dt)))
  "Returns string type for a message object of type 'predict_time_dt"
  "dt_message_package/predict_time_dt")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<predict_time_dt>)))
  "Returns md5sum for a message object of type '<predict_time_dt>"
  "f7f5d58fcd7eb569868179e0708f3c22")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'predict_time_dt)))
  "Returns md5sum for a message object of type 'predict_time_dt"
  "f7f5d58fcd7eb569868179e0708f3c22")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<predict_time_dt>)))
  "Returns full string definition for message of type '<predict_time_dt>"
  (cl:format cl:nil "float64 predict_time_dt_x~%float64 predict_time_dt_y~%float64 predict_time_dt_z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'predict_time_dt)))
  "Returns full string definition for message of type 'predict_time_dt"
  (cl:format cl:nil "float64 predict_time_dt_x~%float64 predict_time_dt_y~%float64 predict_time_dt_z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <predict_time_dt>))
  (cl:+ 0
     8
     8
     8
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <predict_time_dt>))
  "Converts a ROS message object to a list"
  (cl:list 'predict_time_dt
    (cl:cons ':predict_time_dt_x (predict_time_dt_x msg))
    (cl:cons ':predict_time_dt_y (predict_time_dt_y msg))
    (cl:cons ':predict_time_dt_z (predict_time_dt_z msg))
))
