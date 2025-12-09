;; Auto-generated. Do not edit!


(when (boundp 'dt_message_package::data_set_position)
  (if (not (find-package "DT_MESSAGE_PACKAGE"))
    (make-package "DT_MESSAGE_PACKAGE"))
  (shadow 'data_set_position (find-package "DT_MESSAGE_PACKAGE")))
(unless (find-package "DT_MESSAGE_PACKAGE::DATA_SET_POSITION")
  (make-package "DT_MESSAGE_PACKAGE::DATA_SET_POSITION"))

(in-package "ROS")
;;//! \htmlinclude data_set_position.msg.html


(defclass dt_message_package::data_set_position
  :super ros::object
  :slots (_send_times _recv_times _position_x _position_y _position_z ))

(defmethod dt_message_package::data_set_position
  (:init
   (&key
    ((:send_times __send_times) 0.0)
    ((:recv_times __recv_times) 0.0)
    ((:position_x __position_x) 0.0)
    ((:position_y __position_y) 0.0)
    ((:position_z __position_z) 0.0)
    )
   (send-super :init)
   (setq _send_times (float __send_times))
   (setq _recv_times (float __recv_times))
   (setq _position_x (float __position_x))
   (setq _position_y (float __position_y))
   (setq _position_z (float __position_z))
   self)
  (:send_times
   (&optional __send_times)
   (if __send_times (setq _send_times __send_times)) _send_times)
  (:recv_times
   (&optional __recv_times)
   (if __recv_times (setq _recv_times __recv_times)) _recv_times)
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
    ;; float64 _send_times
    8
    ;; float64 _recv_times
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
     ;; float64 _send_times
       (sys::poke _send_times (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _recv_times
       (sys::poke _recv_times (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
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
   ;; float64 _send_times
     (setq _send_times (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _recv_times
     (setq _recv_times (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _position_x
     (setq _position_x (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _position_y
     (setq _position_y (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _position_z
     (setq _position_z (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(setf (get dt_message_package::data_set_position :md5sum-) "89715c3b1f1ef97cbdfe037f853ee061")
(setf (get dt_message_package::data_set_position :datatype-) "dt_message_package/data_set_position")
(setf (get dt_message_package::data_set_position :definition-)
      "float64 send_times
float64 recv_times
float64 position_x
float64 position_y
float64 position_z

")



(provide :dt_message_package/data_set_position "89715c3b1f1ef97cbdfe037f853ee061")


