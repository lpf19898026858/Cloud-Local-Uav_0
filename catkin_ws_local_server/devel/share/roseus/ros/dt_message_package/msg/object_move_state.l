;; Auto-generated. Do not edit!


(when (boundp 'dt_message_package::object_move_state)
  (if (not (find-package "DT_MESSAGE_PACKAGE"))
    (make-package "DT_MESSAGE_PACKAGE"))
  (shadow 'object_move_state (find-package "DT_MESSAGE_PACKAGE")))
(unless (find-package "DT_MESSAGE_PACKAGE::OBJECT_MOVE_STATE")
  (make-package "DT_MESSAGE_PACKAGE::OBJECT_MOVE_STATE"))

(in-package "ROS")
;;//! \htmlinclude object_move_state.msg.html


(defclass dt_message_package::object_move_state
  :super ros::object
  :slots (_curren_time _position_x _position_y _position_z _velocity_x _velocity_y _velocity_z _acceleration_x _acceleration_y _acceleration_z ))

(defmethod dt_message_package::object_move_state
  (:init
   (&key
    ((:curren_time __curren_time) 0.0)
    ((:position_x __position_x) 0.0)
    ((:position_y __position_y) 0.0)
    ((:position_z __position_z) 0.0)
    ((:velocity_x __velocity_x) 0.0)
    ((:velocity_y __velocity_y) 0.0)
    ((:velocity_z __velocity_z) 0.0)
    ((:acceleration_x __acceleration_x) 0.0)
    ((:acceleration_y __acceleration_y) 0.0)
    ((:acceleration_z __acceleration_z) 0.0)
    )
   (send-super :init)
   (setq _curren_time (float __curren_time))
   (setq _position_x (float __position_x))
   (setq _position_y (float __position_y))
   (setq _position_z (float __position_z))
   (setq _velocity_x (float __velocity_x))
   (setq _velocity_y (float __velocity_y))
   (setq _velocity_z (float __velocity_z))
   (setq _acceleration_x (float __acceleration_x))
   (setq _acceleration_y (float __acceleration_y))
   (setq _acceleration_z (float __acceleration_z))
   self)
  (:curren_time
   (&optional __curren_time)
   (if __curren_time (setq _curren_time __curren_time)) _curren_time)
  (:position_x
   (&optional __position_x)
   (if __position_x (setq _position_x __position_x)) _position_x)
  (:position_y
   (&optional __position_y)
   (if __position_y (setq _position_y __position_y)) _position_y)
  (:position_z
   (&optional __position_z)
   (if __position_z (setq _position_z __position_z)) _position_z)
  (:velocity_x
   (&optional __velocity_x)
   (if __velocity_x (setq _velocity_x __velocity_x)) _velocity_x)
  (:velocity_y
   (&optional __velocity_y)
   (if __velocity_y (setq _velocity_y __velocity_y)) _velocity_y)
  (:velocity_z
   (&optional __velocity_z)
   (if __velocity_z (setq _velocity_z __velocity_z)) _velocity_z)
  (:acceleration_x
   (&optional __acceleration_x)
   (if __acceleration_x (setq _acceleration_x __acceleration_x)) _acceleration_x)
  (:acceleration_y
   (&optional __acceleration_y)
   (if __acceleration_y (setq _acceleration_y __acceleration_y)) _acceleration_y)
  (:acceleration_z
   (&optional __acceleration_z)
   (if __acceleration_z (setq _acceleration_z __acceleration_z)) _acceleration_z)
  (:serialization-length
   ()
   (+
    ;; float64 _curren_time
    8
    ;; float64 _position_x
    8
    ;; float64 _position_y
    8
    ;; float64 _position_z
    8
    ;; float64 _velocity_x
    8
    ;; float64 _velocity_y
    8
    ;; float64 _velocity_z
    8
    ;; float64 _acceleration_x
    8
    ;; float64 _acceleration_y
    8
    ;; float64 _acceleration_z
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64 _curren_time
       (sys::poke _curren_time (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _position_x
       (sys::poke _position_x (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _position_y
       (sys::poke _position_y (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _position_z
       (sys::poke _position_z (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _velocity_x
       (sys::poke _velocity_x (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _velocity_y
       (sys::poke _velocity_y (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _velocity_z
       (sys::poke _velocity_z (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _acceleration_x
       (sys::poke _acceleration_x (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _acceleration_y
       (sys::poke _acceleration_y (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _acceleration_z
       (sys::poke _acceleration_z (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64 _curren_time
     (setq _curren_time (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _position_x
     (setq _position_x (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _position_y
     (setq _position_y (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _position_z
     (setq _position_z (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _velocity_x
     (setq _velocity_x (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _velocity_y
     (setq _velocity_y (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _velocity_z
     (setq _velocity_z (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _acceleration_x
     (setq _acceleration_x (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _acceleration_y
     (setq _acceleration_y (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _acceleration_z
     (setq _acceleration_z (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(setf (get dt_message_package::object_move_state :md5sum-) "20576b7079780fc7b33ac3c62419d36f")
(setf (get dt_message_package::object_move_state :datatype-) "dt_message_package/object_move_state")
(setf (get dt_message_package::object_move_state :definition-)
      "float64 curren_time
float64 position_x
float64 position_y
float64 position_z
float64 velocity_x
float64 velocity_y
float64 velocity_z
float64 acceleration_x
float64 acceleration_y
float64 acceleration_z

")



(provide :dt_message_package/object_move_state "20576b7079780fc7b33ac3c62419d36f")


