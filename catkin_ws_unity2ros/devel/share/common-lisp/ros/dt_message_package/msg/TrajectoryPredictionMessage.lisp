; Auto-generated. Do not edit!


(cl:in-package dt_message_package-msg)


;//! \htmlinclude TrajectoryPredictionMessage.msg.html

(cl:defclass <TrajectoryPredictionMessage> (roslisp-msg-protocol:ros-message)
  ((prediction_x
    :reader prediction_x
    :initarg :prediction_x
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0))
   (prediction_y
    :reader prediction_y
    :initarg :prediction_y
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0))
   (prediction_z
    :reader prediction_z
    :initarg :prediction_z
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0)))
)

(cl:defclass TrajectoryPredictionMessage (<TrajectoryPredictionMessage>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <TrajectoryPredictionMessage>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'TrajectoryPredictionMessage)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name dt_message_package-msg:<TrajectoryPredictionMessage> is deprecated: use dt_message_package-msg:TrajectoryPredictionMessage instead.")))

(cl:ensure-generic-function 'prediction_x-val :lambda-list '(m))
(cl:defmethod prediction_x-val ((m <TrajectoryPredictionMessage>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:prediction_x-val is deprecated.  Use dt_message_package-msg:prediction_x instead.")
  (prediction_x m))

(cl:ensure-generic-function 'prediction_y-val :lambda-list '(m))
(cl:defmethod prediction_y-val ((m <TrajectoryPredictionMessage>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:prediction_y-val is deprecated.  Use dt_message_package-msg:prediction_y instead.")
  (prediction_y m))

(cl:ensure-generic-function 'prediction_z-val :lambda-list '(m))
(cl:defmethod prediction_z-val ((m <TrajectoryPredictionMessage>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:prediction_z-val is deprecated.  Use dt_message_package-msg:prediction_z instead.")
  (prediction_z m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <TrajectoryPredictionMessage>) ostream)
  "Serializes a message object of type '<TrajectoryPredictionMessage>"
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'prediction_x))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'prediction_x))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'prediction_y))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'prediction_y))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'prediction_z))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'prediction_z))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <TrajectoryPredictionMessage>) istream)
  "Deserializes a message object of type '<TrajectoryPredictionMessage>"
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'prediction_x) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'prediction_x)))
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
  (cl:setf (cl:slot-value msg 'prediction_y) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'prediction_y)))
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
  (cl:setf (cl:slot-value msg 'prediction_z) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'prediction_z)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits))))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<TrajectoryPredictionMessage>)))
  "Returns string type for a message object of type '<TrajectoryPredictionMessage>"
  "dt_message_package/TrajectoryPredictionMessage")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'TrajectoryPredictionMessage)))
  "Returns string type for a message object of type 'TrajectoryPredictionMessage"
  "dt_message_package/TrajectoryPredictionMessage")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<TrajectoryPredictionMessage>)))
  "Returns md5sum for a message object of type '<TrajectoryPredictionMessage>"
  "275b377334caa27ad247f02a8250e982")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'TrajectoryPredictionMessage)))
  "Returns md5sum for a message object of type 'TrajectoryPredictionMessage"
  "275b377334caa27ad247f02a8250e982")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<TrajectoryPredictionMessage>)))
  "Returns full string definition for message of type '<TrajectoryPredictionMessage>"
  (cl:format cl:nil "float32[] prediction_x~%float32[] prediction_y~%float32[] prediction_z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'TrajectoryPredictionMessage)))
  "Returns full string definition for message of type 'TrajectoryPredictionMessage"
  (cl:format cl:nil "float32[] prediction_x~%float32[] prediction_y~%float32[] prediction_z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <TrajectoryPredictionMessage>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'prediction_x) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'prediction_y) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'prediction_z) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <TrajectoryPredictionMessage>))
  "Converts a ROS message object to a list"
  (cl:list 'TrajectoryPredictionMessage
    (cl:cons ':prediction_x (prediction_x msg))
    (cl:cons ':prediction_y (prediction_y msg))
    (cl:cons ':prediction_z (prediction_z msg))
))
