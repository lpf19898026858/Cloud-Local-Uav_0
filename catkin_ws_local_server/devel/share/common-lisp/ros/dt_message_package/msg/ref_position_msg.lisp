; Auto-generated. Do not edit!


(cl:in-package dt_message_package-msg)


;//! \htmlinclude ref_position_msg.msg.html

(cl:defclass <ref_position_msg> (roslisp-msg-protocol:ros-message)
  ((ref_position_x
    :reader ref_position_x
    :initarg :ref_position_x
    :type cl:float
    :initform 0.0)
   (ref_position_y
    :reader ref_position_y
    :initarg :ref_position_y
    :type cl:float
    :initform 0.0)
   (ref_position_z
    :reader ref_position_z
    :initarg :ref_position_z
    :type cl:float
    :initform 0.0))
)

(cl:defclass ref_position_msg (<ref_position_msg>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ref_position_msg>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ref_position_msg)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name dt_message_package-msg:<ref_position_msg> is deprecated: use dt_message_package-msg:ref_position_msg instead.")))

(cl:ensure-generic-function 'ref_position_x-val :lambda-list '(m))
(cl:defmethod ref_position_x-val ((m <ref_position_msg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:ref_position_x-val is deprecated.  Use dt_message_package-msg:ref_position_x instead.")
  (ref_position_x m))

(cl:ensure-generic-function 'ref_position_y-val :lambda-list '(m))
(cl:defmethod ref_position_y-val ((m <ref_position_msg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:ref_position_y-val is deprecated.  Use dt_message_package-msg:ref_position_y instead.")
  (ref_position_y m))

(cl:ensure-generic-function 'ref_position_z-val :lambda-list '(m))
(cl:defmethod ref_position_z-val ((m <ref_position_msg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:ref_position_z-val is deprecated.  Use dt_message_package-msg:ref_position_z instead.")
  (ref_position_z m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ref_position_msg>) ostream)
  "Serializes a message object of type '<ref_position_msg>"
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'ref_position_x))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'ref_position_y))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'ref_position_z))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ref_position_msg>) istream)
  "Deserializes a message object of type '<ref_position_msg>"
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'ref_position_x) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'ref_position_y) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'ref_position_z) (roslisp-utils:decode-double-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ref_position_msg>)))
  "Returns string type for a message object of type '<ref_position_msg>"
  "dt_message_package/ref_position_msg")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ref_position_msg)))
  "Returns string type for a message object of type 'ref_position_msg"
  "dt_message_package/ref_position_msg")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ref_position_msg>)))
  "Returns md5sum for a message object of type '<ref_position_msg>"
  "4406f2ff2ed2740a446d1c1795d4eb87")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ref_position_msg)))
  "Returns md5sum for a message object of type 'ref_position_msg"
  "4406f2ff2ed2740a446d1c1795d4eb87")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ref_position_msg>)))
  "Returns full string definition for message of type '<ref_position_msg>"
  (cl:format cl:nil "float64 ref_position_x~%float64 ref_position_y~%float64 ref_position_z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ref_position_msg)))
  "Returns full string definition for message of type 'ref_position_msg"
  (cl:format cl:nil "float64 ref_position_x~%float64 ref_position_y~%float64 ref_position_z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ref_position_msg>))
  (cl:+ 0
     8
     8
     8
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ref_position_msg>))
  "Converts a ROS message object to a list"
  (cl:list 'ref_position_msg
    (cl:cons ':ref_position_x (ref_position_x msg))
    (cl:cons ':ref_position_y (ref_position_y msg))
    (cl:cons ':ref_position_z (ref_position_z msg))
))
