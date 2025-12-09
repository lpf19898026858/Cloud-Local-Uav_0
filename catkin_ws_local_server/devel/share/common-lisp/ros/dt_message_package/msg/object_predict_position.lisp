; Auto-generated. Do not edit!


(cl:in-package dt_message_package-msg)


;//! \htmlinclude object_predict_position.msg.html

(cl:defclass <object_predict_position> (roslisp-msg-protocol:ros-message)
  ((current_time
    :reader current_time
    :initarg :current_time
    :type cl:float
    :initform 0.0)
   (current_position_x
    :reader current_position_x
    :initarg :current_position_x
    :type cl:float
    :initform 0.0)
   (current_position_y
    :reader current_position_y
    :initarg :current_position_y
    :type cl:float
    :initform 0.0)
   (current_position_z
    :reader current_position_z
    :initarg :current_position_z
    :type cl:float
    :initform 0.0)
   (times
    :reader times
    :initarg :times
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0))
   (position_xs
    :reader position_xs
    :initarg :position_xs
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0))
   (position_ys
    :reader position_ys
    :initarg :position_ys
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0))
   (position_zs
    :reader position_zs
    :initarg :position_zs
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0)))
)

(cl:defclass object_predict_position (<object_predict_position>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <object_predict_position>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'object_predict_position)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name dt_message_package-msg:<object_predict_position> is deprecated: use dt_message_package-msg:object_predict_position instead.")))

(cl:ensure-generic-function 'current_time-val :lambda-list '(m))
(cl:defmethod current_time-val ((m <object_predict_position>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:current_time-val is deprecated.  Use dt_message_package-msg:current_time instead.")
  (current_time m))

(cl:ensure-generic-function 'current_position_x-val :lambda-list '(m))
(cl:defmethod current_position_x-val ((m <object_predict_position>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:current_position_x-val is deprecated.  Use dt_message_package-msg:current_position_x instead.")
  (current_position_x m))

(cl:ensure-generic-function 'current_position_y-val :lambda-list '(m))
(cl:defmethod current_position_y-val ((m <object_predict_position>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:current_position_y-val is deprecated.  Use dt_message_package-msg:current_position_y instead.")
  (current_position_y m))

(cl:ensure-generic-function 'current_position_z-val :lambda-list '(m))
(cl:defmethod current_position_z-val ((m <object_predict_position>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:current_position_z-val is deprecated.  Use dt_message_package-msg:current_position_z instead.")
  (current_position_z m))

(cl:ensure-generic-function 'times-val :lambda-list '(m))
(cl:defmethod times-val ((m <object_predict_position>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:times-val is deprecated.  Use dt_message_package-msg:times instead.")
  (times m))

(cl:ensure-generic-function 'position_xs-val :lambda-list '(m))
(cl:defmethod position_xs-val ((m <object_predict_position>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:position_xs-val is deprecated.  Use dt_message_package-msg:position_xs instead.")
  (position_xs m))

(cl:ensure-generic-function 'position_ys-val :lambda-list '(m))
(cl:defmethod position_ys-val ((m <object_predict_position>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:position_ys-val is deprecated.  Use dt_message_package-msg:position_ys instead.")
  (position_ys m))

(cl:ensure-generic-function 'position_zs-val :lambda-list '(m))
(cl:defmethod position_zs-val ((m <object_predict_position>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:position_zs-val is deprecated.  Use dt_message_package-msg:position_zs instead.")
  (position_zs m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <object_predict_position>) ostream)
  "Serializes a message object of type '<object_predict_position>"
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'current_time))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'current_position_x))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'current_position_y))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'current_position_z))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'times))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'times))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'position_xs))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'position_xs))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'position_ys))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'position_ys))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'position_zs))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'position_zs))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <object_predict_position>) istream)
  "Deserializes a message object of type '<object_predict_position>"
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'current_time) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'current_position_x) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'current_position_y) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'current_position_z) (roslisp-utils:decode-single-float-bits bits)))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'times) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'times)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits))))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'position_xs) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'position_xs)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits))))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'position_ys) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'position_ys)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits))))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'position_zs) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'position_zs)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits))))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<object_predict_position>)))
  "Returns string type for a message object of type '<object_predict_position>"
  "dt_message_package/object_predict_position")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'object_predict_position)))
  "Returns string type for a message object of type 'object_predict_position"
  "dt_message_package/object_predict_position")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<object_predict_position>)))
  "Returns md5sum for a message object of type '<object_predict_position>"
  "982638b86ba73156a9040b48f5ac0627")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'object_predict_position)))
  "Returns md5sum for a message object of type 'object_predict_position"
  "982638b86ba73156a9040b48f5ac0627")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<object_predict_position>)))
  "Returns full string definition for message of type '<object_predict_position>"
  (cl:format cl:nil "float64 current_time~%float32 current_position_x~%float32 current_position_y~%float32 current_position_z~%float32[] times~%float32[] position_xs~%float32[] position_ys~%float32[] position_zs~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'object_predict_position)))
  "Returns full string definition for message of type 'object_predict_position"
  (cl:format cl:nil "float64 current_time~%float32 current_position_x~%float32 current_position_y~%float32 current_position_z~%float32[] times~%float32[] position_xs~%float32[] position_ys~%float32[] position_zs~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <object_predict_position>))
  (cl:+ 0
     8
     4
     4
     4
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'times) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'position_xs) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'position_ys) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'position_zs) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <object_predict_position>))
  "Converts a ROS message object to a list"
  (cl:list 'object_predict_position
    (cl:cons ':current_time (current_time msg))
    (cl:cons ':current_position_x (current_position_x msg))
    (cl:cons ':current_position_y (current_position_y msg))
    (cl:cons ':current_position_z (current_position_z msg))
    (cl:cons ':times (times msg))
    (cl:cons ':position_xs (position_xs msg))
    (cl:cons ':position_ys (position_ys msg))
    (cl:cons ':position_zs (position_zs msg))
))
