;; Auto-generated. Do not edit!


(when (boundp 'dt_message_package::object_move_position)
  (if (not (find-package "DT_MESSAGE_PACKAGE"))
    (make-package "DT_MESSAGE_PACKAGE"))
  (shadow 'object_move_position (find-package "DT_MESSAGE_PACKAGE")))
(unless (find-package "DT_MESSAGE_PACKAGE::OBJECT_MOVE_POSITION")
  (make-package "DT_MESSAGE_PACKAGE::OBJECT_MOVE_POSITION"))

(in-package "ROS")
;;//! \htmlinclude object_move_position.msg.html


(defclass dt_message_package::object_move_position
  :super ros::object
  :slots (_time_stamp_ms _position_x _position_y _position_z ))

(defmethod dt_message_package::object_move_position
  (:init
   (&key
    ((:time_stamp_ms __time_stamp_ms) 0.0)
    ((:position_x __position_x) 0.0)
    ((:position_y __position_y) 0.0)
    ((:position_z __position_z) 0.0)
    )
   (send-super :init)
   (setq _time_stamp_ms (float __time_stamp_ms))
   (setq _position_x (float __position_x))
   (setq _position_y (float __position_y))
   (setq _position_z (float __position_z))
   self)
  (:time_stamp_ms
   (&optional __time_stamp_ms)
   (if __time_stamp_ms (setq _time_stamp_ms __time_stamp_ms)) _time_stamp_ms)
  (:position_x
   (&optional __position_x)
   (if __position_x (setq _position_x __position_x)) _position_x)
  (:position_y
   (&optional __position_y)
   (if __position_y (setq _position_y __position_y)) _position_y)
  (:position_z
   (&optional __position_z)
   (if __position_z (setq _position_z __position_z)) _position_z)
  (:serialization-length
   ()
   (+
    ;; float64 _time_stamp_ms
    8
    ;; float64 _position_x
    8
    ;; float64 _position_y
    8
    ;; float64 _position_z
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64 _time_stamp_ms
       (sys::poke _time_stamp_ms (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _position_x
       (sys::poke _position_x (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _position_y
       (sys::poke _position_y (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _position_z
       (sys::poke _position_z (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64 _time_stamp_ms
     (setq _time_stamp_ms (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _position_x
     (setq _position_x (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _position_y
     (setq _position_y (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _position_z
     (setq _position_z (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(setf (get dt_message_package::object_move_position :md5sum-) "9f7750f7ebb3204010c51ac0d1f4c458")
(setf (get dt_message_package::object_move_position :datatype-) "dt_message_package/object_move_position")
(setf (get dt_message_package::object_move_position :definition-)
      "float64 time_stamp_ms
float64 position_x
float64 position_y
float64 position_z

")



(provide :dt_message_package/object_move_position "9f7750f7ebb3204010c51ac0d1f4c458")


