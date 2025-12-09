;; Auto-generated. Do not edit!


(when (boundp 'dt_message_package::state_predictor_info)
  (if (not (find-package "DT_MESSAGE_PACKAGE"))
    (make-package "DT_MESSAGE_PACKAGE"))
  (shadow 'state_predictor_info (find-package "DT_MESSAGE_PACKAGE")))
(unless (find-package "DT_MESSAGE_PACKAGE::STATE_PREDICTOR_INFO")
  (make-package "DT_MESSAGE_PACKAGE::STATE_PREDICTOR_INFO"))

(in-package "ROS")
;;//! \htmlinclude state_predictor_info.msg.html


(defclass dt_message_package::state_predictor_info
  :super ros::object
  :slots (_system_time _predict_window _max_predict_data_window _min_predict_data_window _predict_time_dt_x _predict_time_dt_y _predict_time_dt_z _predict_data_x_window _predict_data_y_window _predict_data_z_window _x_event_id _y_event_id _z_event_id _queue_check_error _max_velocity_x _max_velocity_y _max_velocity_z _running_data_x_t _running_data_y_t _running_data_z_t _running_data_x _running_data_y _running_data_z ))

(defmethod dt_message_package::state_predictor_info
  (:init
   (&key
    ((:system_time __system_time) 0.0)
    ((:predict_window __predict_window) 0)
    ((:max_predict_data_window __max_predict_data_window) 0)
    ((:min_predict_data_window __min_predict_data_window) 0)
    ((:predict_time_dt_x __predict_time_dt_x) 0.0)
    ((:predict_time_dt_y __predict_time_dt_y) 0.0)
    ((:predict_time_dt_z __predict_time_dt_z) 0.0)
    ((:predict_data_x_window __predict_data_x_window) 0)
    ((:predict_data_y_window __predict_data_y_window) 0)
    ((:predict_data_z_window __predict_data_z_window) 0)
    ((:x_event_id __x_event_id) 0)
    ((:y_event_id __y_event_id) 0)
    ((:z_event_id __z_event_id) 0)
    ((:queue_check_error __queue_check_error) 0.0)
    ((:max_velocity_x __max_velocity_x) 0.0)
    ((:max_velocity_y __max_velocity_y) 0.0)
    ((:max_velocity_z __max_velocity_z) 0.0)
    ((:running_data_x_t __running_data_x_t) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:running_data_y_t __running_data_y_t) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:running_data_z_t __running_data_z_t) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:running_data_x __running_data_x) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:running_data_y __running_data_y) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:running_data_z __running_data_z) (make-array 0 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _system_time (float __system_time))
   (setq _predict_window (round __predict_window))
   (setq _max_predict_data_window (round __max_predict_data_window))
   (setq _min_predict_data_window (round __min_predict_data_window))
   (setq _predict_time_dt_x (float __predict_time_dt_x))
   (setq _predict_time_dt_y (float __predict_time_dt_y))
   (setq _predict_time_dt_z (float __predict_time_dt_z))
   (setq _predict_data_x_window (round __predict_data_x_window))
   (setq _predict_data_y_window (round __predict_data_y_window))
   (setq _predict_data_z_window (round __predict_data_z_window))
   (setq _x_event_id (round __x_event_id))
   (setq _y_event_id (round __y_event_id))
   (setq _z_event_id (round __z_event_id))
   (setq _queue_check_error (float __queue_check_error))
   (setq _max_velocity_x (float __max_velocity_x))
   (setq _max_velocity_y (float __max_velocity_y))
   (setq _max_velocity_z (float __max_velocity_z))
   (setq _running_data_x_t __running_data_x_t)
   (setq _running_data_y_t __running_data_y_t)
   (setq _running_data_z_t __running_data_z_t)
   (setq _running_data_x __running_data_x)
   (setq _running_data_y __running_data_y)
   (setq _running_data_z __running_data_z)
   self)
  (:system_time
   (&optional __system_time)
   (if __system_time (setq _system_time __system_time)) _system_time)
  (:predict_window
   (&optional __predict_window)
   (if __predict_window (setq _predict_window __predict_window)) _predict_window)
  (:max_predict_data_window
   (&optional __max_predict_data_window)
   (if __max_predict_data_window (setq _max_predict_data_window __max_predict_data_window)) _max_predict_data_window)
  (:min_predict_data_window
   (&optional __min_predict_data_window)
   (if __min_predict_data_window (setq _min_predict_data_window __min_predict_data_window)) _min_predict_data_window)
  (:predict_time_dt_x
   (&optional __predict_time_dt_x)
   (if __predict_time_dt_x (setq _predict_time_dt_x __predict_time_dt_x)) _predict_time_dt_x)
  (:predict_time_dt_y
   (&optional __predict_time_dt_y)
   (if __predict_time_dt_y (setq _predict_time_dt_y __predict_time_dt_y)) _predict_time_dt_y)
  (:predict_time_dt_z
   (&optional __predict_time_dt_z)
   (if __predict_time_dt_z (setq _predict_time_dt_z __predict_time_dt_z)) _predict_time_dt_z)
  (:predict_data_x_window
   (&optional __predict_data_x_window)
   (if __predict_data_x_window (setq _predict_data_x_window __predict_data_x_window)) _predict_data_x_window)
  (:predict_data_y_window
   (&optional __predict_data_y_window)
   (if __predict_data_y_window (setq _predict_data_y_window __predict_data_y_window)) _predict_data_y_window)
  (:predict_data_z_window
   (&optional __predict_data_z_window)
   (if __predict_data_z_window (setq _predict_data_z_window __predict_data_z_window)) _predict_data_z_window)
  (:x_event_id
   (&optional __x_event_id)
   (if __x_event_id (setq _x_event_id __x_event_id)) _x_event_id)
  (:y_event_id
   (&optional __y_event_id)
   (if __y_event_id (setq _y_event_id __y_event_id)) _y_event_id)
  (:z_event_id
   (&optional __z_event_id)
   (if __z_event_id (setq _z_event_id __z_event_id)) _z_event_id)
  (:queue_check_error
   (&optional __queue_check_error)
   (if __queue_check_error (setq _queue_check_error __queue_check_error)) _queue_check_error)
  (:max_velocity_x
   (&optional __max_velocity_x)
   (if __max_velocity_x (setq _max_velocity_x __max_velocity_x)) _max_velocity_x)
  (:max_velocity_y
   (&optional __max_velocity_y)
   (if __max_velocity_y (setq _max_velocity_y __max_velocity_y)) _max_velocity_y)
  (:max_velocity_z
   (&optional __max_velocity_z)
   (if __max_velocity_z (setq _max_velocity_z __max_velocity_z)) _max_velocity_z)
  (:running_data_x_t
   (&optional __running_data_x_t)
   (if __running_data_x_t (setq _running_data_x_t __running_data_x_t)) _running_data_x_t)
  (:running_data_y_t
   (&optional __running_data_y_t)
   (if __running_data_y_t (setq _running_data_y_t __running_data_y_t)) _running_data_y_t)
  (:running_data_z_t
   (&optional __running_data_z_t)
   (if __running_data_z_t (setq _running_data_z_t __running_data_z_t)) _running_data_z_t)
  (:running_data_x
   (&optional __running_data_x)
   (if __running_data_x (setq _running_data_x __running_data_x)) _running_data_x)
  (:running_data_y
   (&optional __running_data_y)
   (if __running_data_y (setq _running_data_y __running_data_y)) _running_data_y)
  (:running_data_z
   (&optional __running_data_z)
   (if __running_data_z (setq _running_data_z __running_data_z)) _running_data_z)
  (:serialization-length
   ()
   (+
    ;; float64 _system_time
    8
    ;; uint32 _predict_window
    4
    ;; uint32 _max_predict_data_window
    4
    ;; uint32 _min_predict_data_window
    4
    ;; float64 _predict_time_dt_x
    8
    ;; float64 _predict_time_dt_y
    8
    ;; float64 _predict_time_dt_z
    8
    ;; uint32 _predict_data_x_window
    4
    ;; uint32 _predict_data_y_window
    4
    ;; uint32 _predict_data_z_window
    4
    ;; uint32 _x_event_id
    4
    ;; uint32 _y_event_id
    4
    ;; uint32 _z_event_id
    4
    ;; float32 _queue_check_error
    4
    ;; float32 _max_velocity_x
    4
    ;; float32 _max_velocity_y
    4
    ;; float32 _max_velocity_z
    4
    ;; float32[] _running_data_x_t
    (* 4    (length _running_data_x_t)) 4
    ;; float32[] _running_data_y_t
    (* 4    (length _running_data_y_t)) 4
    ;; float32[] _running_data_z_t
    (* 4    (length _running_data_z_t)) 4
    ;; float32[] _running_data_x
    (* 4    (length _running_data_x)) 4
    ;; float32[] _running_data_y
    (* 4    (length _running_data_y)) 4
    ;; float32[] _running_data_z
    (* 4    (length _running_data_z)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64 _system_time
       (sys::poke _system_time (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; uint32 _predict_window
       (write-long _predict_window s)
     ;; uint32 _max_predict_data_window
       (write-long _max_predict_data_window s)
     ;; uint32 _min_predict_data_window
       (write-long _min_predict_data_window s)
     ;; float64 _predict_time_dt_x
       (sys::poke _predict_time_dt_x (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _predict_time_dt_y
       (sys::poke _predict_time_dt_y (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _predict_time_dt_z
       (sys::poke _predict_time_dt_z (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; uint32 _predict_data_x_window
       (write-long _predict_data_x_window s)
     ;; uint32 _predict_data_y_window
       (write-long _predict_data_y_window s)
     ;; uint32 _predict_data_z_window
       (write-long _predict_data_z_window s)
     ;; uint32 _x_event_id
       (write-long _x_event_id s)
     ;; uint32 _y_event_id
       (write-long _y_event_id s)
     ;; uint32 _z_event_id
       (write-long _z_event_id s)
     ;; float32 _queue_check_error
       (sys::poke _queue_check_error (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _max_velocity_x
       (sys::poke _max_velocity_x (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _max_velocity_y
       (sys::poke _max_velocity_y (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _max_velocity_z
       (sys::poke _max_velocity_z (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32[] _running_data_x_t
     (write-long (length _running_data_x_t) s)
     (dotimes (i (length _running_data_x_t))
       (sys::poke (elt _running_data_x_t i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _running_data_y_t
     (write-long (length _running_data_y_t) s)
     (dotimes (i (length _running_data_y_t))
       (sys::poke (elt _running_data_y_t i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _running_data_z_t
     (write-long (length _running_data_z_t) s)
     (dotimes (i (length _running_data_z_t))
       (sys::poke (elt _running_data_z_t i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _running_data_x
     (write-long (length _running_data_x) s)
     (dotimes (i (length _running_data_x))
       (sys::poke (elt _running_data_x i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _running_data_y
     (write-long (length _running_data_y) s)
     (dotimes (i (length _running_data_y))
       (sys::poke (elt _running_data_y i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _running_data_z
     (write-long (length _running_data_z) s)
     (dotimes (i (length _running_data_z))
       (sys::poke (elt _running_data_z i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64 _system_time
     (setq _system_time (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; uint32 _predict_window
     (setq _predict_window (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _max_predict_data_window
     (setq _max_predict_data_window (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _min_predict_data_window
     (setq _min_predict_data_window (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; float64 _predict_time_dt_x
     (setq _predict_time_dt_x (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _predict_time_dt_y
     (setq _predict_time_dt_y (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _predict_time_dt_z
     (setq _predict_time_dt_z (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; uint32 _predict_data_x_window
     (setq _predict_data_x_window (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _predict_data_y_window
     (setq _predict_data_y_window (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _predict_data_z_window
     (setq _predict_data_z_window (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _x_event_id
     (setq _x_event_id (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _y_event_id
     (setq _y_event_id (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _z_event_id
     (setq _z_event_id (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; float32 _queue_check_error
     (setq _queue_check_error (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _max_velocity_x
     (setq _max_velocity_x (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _max_velocity_y
     (setq _max_velocity_y (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _max_velocity_z
     (setq _max_velocity_z (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32[] _running_data_x_t
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _running_data_x_t (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _running_data_x_t i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _running_data_y_t
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _running_data_y_t (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _running_data_y_t i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _running_data_z_t
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _running_data_z_t (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _running_data_z_t i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _running_data_x
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _running_data_x (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _running_data_x i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _running_data_y
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _running_data_y (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _running_data_y i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _running_data_z
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _running_data_z (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _running_data_z i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;;
   self)
  )

(setf (get dt_message_package::state_predictor_info :md5sum-) "8d79ff34b6f1a16be7125f3b0c63da13")
(setf (get dt_message_package::state_predictor_info :datatype-) "dt_message_package/state_predictor_info")
(setf (get dt_message_package::state_predictor_info :definition-)
      "float64 system_time
uint32 predict_window
uint32 max_predict_data_window
uint32 min_predict_data_window
float64 predict_time_dt_x
float64 predict_time_dt_y
float64 predict_time_dt_z
uint32 predict_data_x_window
uint32 predict_data_y_window
uint32 predict_data_z_window
uint32 x_event_id
uint32 y_event_id
uint32 z_event_id
float32 queue_check_error
float32 max_velocity_x
float32 max_velocity_y
float32 max_velocity_z
float32[] running_data_x_t
float32[] running_data_y_t
float32[] running_data_z_t
float32[] running_data_x
float32[] running_data_y
float32[] running_data_z

")



(provide :dt_message_package/state_predictor_info "8d79ff34b6f1a16be7125f3b0c63da13")


