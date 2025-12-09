; Auto-generated. Do not edit!


(cl:in-package dt_message_package-msg)


;//! \htmlinclude state_predictor_info.msg.html

(cl:defclass <state_predictor_info> (roslisp-msg-protocol:ros-message)
  ((system_time
    :reader system_time
    :initarg :system_time
    :type cl:float
    :initform 0.0)
   (predict_window
    :reader predict_window
    :initarg :predict_window
    :type cl:integer
    :initform 0)
   (max_predict_data_window
    :reader max_predict_data_window
    :initarg :max_predict_data_window
    :type cl:integer
    :initform 0)
   (min_predict_data_window
    :reader min_predict_data_window
    :initarg :min_predict_data_window
    :type cl:integer
    :initform 0)
   (predict_time_dt_x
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
    :initform 0.0)
   (predict_data_x_window
    :reader predict_data_x_window
    :initarg :predict_data_x_window
    :type cl:integer
    :initform 0)
   (predict_data_y_window
    :reader predict_data_y_window
    :initarg :predict_data_y_window
    :type cl:integer
    :initform 0)
   (predict_data_z_window
    :reader predict_data_z_window
    :initarg :predict_data_z_window
    :type cl:integer
    :initform 0)
   (x_event_id
    :reader x_event_id
    :initarg :x_event_id
    :type cl:integer
    :initform 0)
   (y_event_id
    :reader y_event_id
    :initarg :y_event_id
    :type cl:integer
    :initform 0)
   (z_event_id
    :reader z_event_id
    :initarg :z_event_id
    :type cl:integer
    :initform 0)
   (queue_check_error
    :reader queue_check_error
    :initarg :queue_check_error
    :type cl:float
    :initform 0.0)
   (max_velocity_x
    :reader max_velocity_x
    :initarg :max_velocity_x
    :type cl:float
    :initform 0.0)
   (max_velocity_y
    :reader max_velocity_y
    :initarg :max_velocity_y
    :type cl:float
    :initform 0.0)
   (max_velocity_z
    :reader max_velocity_z
    :initarg :max_velocity_z
    :type cl:float
    :initform 0.0)
   (running_data_x_t
    :reader running_data_x_t
    :initarg :running_data_x_t
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0))
   (running_data_y_t
    :reader running_data_y_t
    :initarg :running_data_y_t
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0))
   (running_data_z_t
    :reader running_data_z_t
    :initarg :running_data_z_t
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0))
   (running_data_x
    :reader running_data_x
    :initarg :running_data_x
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0))
   (running_data_y
    :reader running_data_y
    :initarg :running_data_y
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0))
   (running_data_z
    :reader running_data_z
    :initarg :running_data_z
    :type (cl:vector cl:float)
   :initform (cl:make-array 0 :element-type 'cl:float :initial-element 0.0)))
)

(cl:defclass state_predictor_info (<state_predictor_info>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <state_predictor_info>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'state_predictor_info)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name dt_message_package-msg:<state_predictor_info> is deprecated: use dt_message_package-msg:state_predictor_info instead.")))

(cl:ensure-generic-function 'system_time-val :lambda-list '(m))
(cl:defmethod system_time-val ((m <state_predictor_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:system_time-val is deprecated.  Use dt_message_package-msg:system_time instead.")
  (system_time m))

(cl:ensure-generic-function 'predict_window-val :lambda-list '(m))
(cl:defmethod predict_window-val ((m <state_predictor_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:predict_window-val is deprecated.  Use dt_message_package-msg:predict_window instead.")
  (predict_window m))

(cl:ensure-generic-function 'max_predict_data_window-val :lambda-list '(m))
(cl:defmethod max_predict_data_window-val ((m <state_predictor_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:max_predict_data_window-val is deprecated.  Use dt_message_package-msg:max_predict_data_window instead.")
  (max_predict_data_window m))

(cl:ensure-generic-function 'min_predict_data_window-val :lambda-list '(m))
(cl:defmethod min_predict_data_window-val ((m <state_predictor_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:min_predict_data_window-val is deprecated.  Use dt_message_package-msg:min_predict_data_window instead.")
  (min_predict_data_window m))

(cl:ensure-generic-function 'predict_time_dt_x-val :lambda-list '(m))
(cl:defmethod predict_time_dt_x-val ((m <state_predictor_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:predict_time_dt_x-val is deprecated.  Use dt_message_package-msg:predict_time_dt_x instead.")
  (predict_time_dt_x m))

(cl:ensure-generic-function 'predict_time_dt_y-val :lambda-list '(m))
(cl:defmethod predict_time_dt_y-val ((m <state_predictor_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:predict_time_dt_y-val is deprecated.  Use dt_message_package-msg:predict_time_dt_y instead.")
  (predict_time_dt_y m))

(cl:ensure-generic-function 'predict_time_dt_z-val :lambda-list '(m))
(cl:defmethod predict_time_dt_z-val ((m <state_predictor_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:predict_time_dt_z-val is deprecated.  Use dt_message_package-msg:predict_time_dt_z instead.")
  (predict_time_dt_z m))

(cl:ensure-generic-function 'predict_data_x_window-val :lambda-list '(m))
(cl:defmethod predict_data_x_window-val ((m <state_predictor_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:predict_data_x_window-val is deprecated.  Use dt_message_package-msg:predict_data_x_window instead.")
  (predict_data_x_window m))

(cl:ensure-generic-function 'predict_data_y_window-val :lambda-list '(m))
(cl:defmethod predict_data_y_window-val ((m <state_predictor_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:predict_data_y_window-val is deprecated.  Use dt_message_package-msg:predict_data_y_window instead.")
  (predict_data_y_window m))

(cl:ensure-generic-function 'predict_data_z_window-val :lambda-list '(m))
(cl:defmethod predict_data_z_window-val ((m <state_predictor_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:predict_data_z_window-val is deprecated.  Use dt_message_package-msg:predict_data_z_window instead.")
  (predict_data_z_window m))

(cl:ensure-generic-function 'x_event_id-val :lambda-list '(m))
(cl:defmethod x_event_id-val ((m <state_predictor_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:x_event_id-val is deprecated.  Use dt_message_package-msg:x_event_id instead.")
  (x_event_id m))

(cl:ensure-generic-function 'y_event_id-val :lambda-list '(m))
(cl:defmethod y_event_id-val ((m <state_predictor_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:y_event_id-val is deprecated.  Use dt_message_package-msg:y_event_id instead.")
  (y_event_id m))

(cl:ensure-generic-function 'z_event_id-val :lambda-list '(m))
(cl:defmethod z_event_id-val ((m <state_predictor_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:z_event_id-val is deprecated.  Use dt_message_package-msg:z_event_id instead.")
  (z_event_id m))

(cl:ensure-generic-function 'queue_check_error-val :lambda-list '(m))
(cl:defmethod queue_check_error-val ((m <state_predictor_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:queue_check_error-val is deprecated.  Use dt_message_package-msg:queue_check_error instead.")
  (queue_check_error m))

(cl:ensure-generic-function 'max_velocity_x-val :lambda-list '(m))
(cl:defmethod max_velocity_x-val ((m <state_predictor_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:max_velocity_x-val is deprecated.  Use dt_message_package-msg:max_velocity_x instead.")
  (max_velocity_x m))

(cl:ensure-generic-function 'max_velocity_y-val :lambda-list '(m))
(cl:defmethod max_velocity_y-val ((m <state_predictor_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:max_velocity_y-val is deprecated.  Use dt_message_package-msg:max_velocity_y instead.")
  (max_velocity_y m))

(cl:ensure-generic-function 'max_velocity_z-val :lambda-list '(m))
(cl:defmethod max_velocity_z-val ((m <state_predictor_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:max_velocity_z-val is deprecated.  Use dt_message_package-msg:max_velocity_z instead.")
  (max_velocity_z m))

(cl:ensure-generic-function 'running_data_x_t-val :lambda-list '(m))
(cl:defmethod running_data_x_t-val ((m <state_predictor_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:running_data_x_t-val is deprecated.  Use dt_message_package-msg:running_data_x_t instead.")
  (running_data_x_t m))

(cl:ensure-generic-function 'running_data_y_t-val :lambda-list '(m))
(cl:defmethod running_data_y_t-val ((m <state_predictor_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:running_data_y_t-val is deprecated.  Use dt_message_package-msg:running_data_y_t instead.")
  (running_data_y_t m))

(cl:ensure-generic-function 'running_data_z_t-val :lambda-list '(m))
(cl:defmethod running_data_z_t-val ((m <state_predictor_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:running_data_z_t-val is deprecated.  Use dt_message_package-msg:running_data_z_t instead.")
  (running_data_z_t m))

(cl:ensure-generic-function 'running_data_x-val :lambda-list '(m))
(cl:defmethod running_data_x-val ((m <state_predictor_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:running_data_x-val is deprecated.  Use dt_message_package-msg:running_data_x instead.")
  (running_data_x m))

(cl:ensure-generic-function 'running_data_y-val :lambda-list '(m))
(cl:defmethod running_data_y-val ((m <state_predictor_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:running_data_y-val is deprecated.  Use dt_message_package-msg:running_data_y instead.")
  (running_data_y m))

(cl:ensure-generic-function 'running_data_z-val :lambda-list '(m))
(cl:defmethod running_data_z-val ((m <state_predictor_info>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:running_data_z-val is deprecated.  Use dt_message_package-msg:running_data_z instead.")
  (running_data_z m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <state_predictor_info>) ostream)
  "Serializes a message object of type '<state_predictor_info>"
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'system_time))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'predict_window)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'predict_window)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'predict_window)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'predict_window)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'max_predict_data_window)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'max_predict_data_window)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'max_predict_data_window)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'max_predict_data_window)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'min_predict_data_window)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'min_predict_data_window)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'min_predict_data_window)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'min_predict_data_window)) ostream)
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
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'predict_data_x_window)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'predict_data_x_window)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'predict_data_x_window)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'predict_data_x_window)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'predict_data_y_window)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'predict_data_y_window)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'predict_data_y_window)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'predict_data_y_window)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'predict_data_z_window)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'predict_data_z_window)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'predict_data_z_window)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'predict_data_z_window)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'x_event_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'x_event_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'x_event_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'x_event_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'y_event_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'y_event_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'y_event_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'y_event_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'z_event_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'z_event_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'z_event_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'z_event_id)) ostream)
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'queue_check_error))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'max_velocity_x))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'max_velocity_y))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'max_velocity_z))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'running_data_x_t))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'running_data_x_t))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'running_data_y_t))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'running_data_y_t))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'running_data_z_t))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'running_data_z_t))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'running_data_x))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'running_data_x))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'running_data_y))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'running_data_y))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'running_data_z))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((bits (roslisp-utils:encode-single-float-bits ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)))
   (cl:slot-value msg 'running_data_z))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <state_predictor_info>) istream)
  "Deserializes a message object of type '<state_predictor_info>"
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'system_time) (roslisp-utils:decode-double-float-bits bits)))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'predict_window)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'predict_window)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'predict_window)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'predict_window)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'max_predict_data_window)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'max_predict_data_window)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'max_predict_data_window)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'max_predict_data_window)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'min_predict_data_window)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'min_predict_data_window)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'min_predict_data_window)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'min_predict_data_window)) (cl:read-byte istream))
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
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'predict_data_x_window)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'predict_data_x_window)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'predict_data_x_window)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'predict_data_x_window)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'predict_data_y_window)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'predict_data_y_window)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'predict_data_y_window)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'predict_data_y_window)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'predict_data_z_window)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'predict_data_z_window)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'predict_data_z_window)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'predict_data_z_window)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'x_event_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'x_event_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'x_event_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'x_event_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'y_event_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'y_event_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'y_event_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'y_event_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'z_event_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'z_event_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'z_event_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'z_event_id)) (cl:read-byte istream))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'queue_check_error) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'max_velocity_x) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'max_velocity_y) (roslisp-utils:decode-single-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'max_velocity_z) (roslisp-utils:decode-single-float-bits bits)))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'running_data_x_t) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'running_data_x_t)))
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
  (cl:setf (cl:slot-value msg 'running_data_y_t) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'running_data_y_t)))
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
  (cl:setf (cl:slot-value msg 'running_data_z_t) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'running_data_z_t)))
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
  (cl:setf (cl:slot-value msg 'running_data_x) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'running_data_x)))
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
  (cl:setf (cl:slot-value msg 'running_data_y) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'running_data_y)))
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
  (cl:setf (cl:slot-value msg 'running_data_z) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'running_data_z)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:aref vals i) (roslisp-utils:decode-single-float-bits bits))))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<state_predictor_info>)))
  "Returns string type for a message object of type '<state_predictor_info>"
  "dt_message_package/state_predictor_info")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'state_predictor_info)))
  "Returns string type for a message object of type 'state_predictor_info"
  "dt_message_package/state_predictor_info")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<state_predictor_info>)))
  "Returns md5sum for a message object of type '<state_predictor_info>"
  "8d79ff34b6f1a16be7125f3b0c63da13")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'state_predictor_info)))
  "Returns md5sum for a message object of type 'state_predictor_info"
  "8d79ff34b6f1a16be7125f3b0c63da13")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<state_predictor_info>)))
  "Returns full string definition for message of type '<state_predictor_info>"
  (cl:format cl:nil "float64 system_time~%uint32 predict_window~%uint32 max_predict_data_window~%uint32 min_predict_data_window~%float64 predict_time_dt_x~%float64 predict_time_dt_y~%float64 predict_time_dt_z~%uint32 predict_data_x_window~%uint32 predict_data_y_window~%uint32 predict_data_z_window~%uint32 x_event_id~%uint32 y_event_id~%uint32 z_event_id~%float32 queue_check_error~%float32 max_velocity_x~%float32 max_velocity_y~%float32 max_velocity_z~%float32[] running_data_x_t~%float32[] running_data_y_t~%float32[] running_data_z_t~%float32[] running_data_x~%float32[] running_data_y~%float32[] running_data_z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'state_predictor_info)))
  "Returns full string definition for message of type 'state_predictor_info"
  (cl:format cl:nil "float64 system_time~%uint32 predict_window~%uint32 max_predict_data_window~%uint32 min_predict_data_window~%float64 predict_time_dt_x~%float64 predict_time_dt_y~%float64 predict_time_dt_z~%uint32 predict_data_x_window~%uint32 predict_data_y_window~%uint32 predict_data_z_window~%uint32 x_event_id~%uint32 y_event_id~%uint32 z_event_id~%float32 queue_check_error~%float32 max_velocity_x~%float32 max_velocity_y~%float32 max_velocity_z~%float32[] running_data_x_t~%float32[] running_data_y_t~%float32[] running_data_z_t~%float32[] running_data_x~%float32[] running_data_y~%float32[] running_data_z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <state_predictor_info>))
  (cl:+ 0
     8
     4
     4
     4
     8
     8
     8
     4
     4
     4
     4
     4
     4
     4
     4
     4
     4
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'running_data_x_t) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'running_data_y_t) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'running_data_z_t) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'running_data_x) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'running_data_y) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'running_data_z) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4)))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <state_predictor_info>))
  "Converts a ROS message object to a list"
  (cl:list 'state_predictor_info
    (cl:cons ':system_time (system_time msg))
    (cl:cons ':predict_window (predict_window msg))
    (cl:cons ':max_predict_data_window (max_predict_data_window msg))
    (cl:cons ':min_predict_data_window (min_predict_data_window msg))
    (cl:cons ':predict_time_dt_x (predict_time_dt_x msg))
    (cl:cons ':predict_time_dt_y (predict_time_dt_y msg))
    (cl:cons ':predict_time_dt_z (predict_time_dt_z msg))
    (cl:cons ':predict_data_x_window (predict_data_x_window msg))
    (cl:cons ':predict_data_y_window (predict_data_y_window msg))
    (cl:cons ':predict_data_z_window (predict_data_z_window msg))
    (cl:cons ':x_event_id (x_event_id msg))
    (cl:cons ':y_event_id (y_event_id msg))
    (cl:cons ':z_event_id (z_event_id msg))
    (cl:cons ':queue_check_error (queue_check_error msg))
    (cl:cons ':max_velocity_x (max_velocity_x msg))
    (cl:cons ':max_velocity_y (max_velocity_y msg))
    (cl:cons ':max_velocity_z (max_velocity_z msg))
    (cl:cons ':running_data_x_t (running_data_x_t msg))
    (cl:cons ':running_data_y_t (running_data_y_t msg))
    (cl:cons ':running_data_z_t (running_data_z_t msg))
    (cl:cons ':running_data_x (running_data_x msg))
    (cl:cons ':running_data_y (running_data_y msg))
    (cl:cons ':running_data_z (running_data_z msg))
))
