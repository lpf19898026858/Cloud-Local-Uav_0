;; Auto-generated. Do not edit!


(when (boundp 'dt_message_package::StateStructMessage)
  (if (not (find-package "DT_MESSAGE_PACKAGE"))
    (make-package "DT_MESSAGE_PACKAGE"))
  (shadow 'StateStructMessage (find-package "DT_MESSAGE_PACKAGE")))
(unless (find-package "DT_MESSAGE_PACKAGE::STATESTRUCTMESSAGE")
  (make-package "DT_MESSAGE_PACKAGE::STATESTRUCTMESSAGE"))

(in-package "ROS")
;;//! \htmlinclude StateStructMessage.msg.html


(defclass dt_message_package::StateStructMessage
  :super ros::object
  :slots (_timeStamp _position_x _position_y _position_z _velocity_x _velocity_y _velocity_z ))

(defmethod dt_message_package::StateStructMessage
  (:init
   (&key
    ((:timeStamp __timeStamp) 0.0)
    ((:position_x __position_x) 0.0)
    ((:position_y __position_y) 0.0)
    ((:position_z __position_z) 0.0)
    ((:velocity_x __velocity_x) 0.0)
    ((:velocity_y __velocity_y) 0.0)
    ((:velocity_z __velocity_z) 0.0)
    )
   (send-super :init)
   (setq _timeStamp (float __timeStamp))
   (setq _position_x (float __position_x))
   (setq _position_y (float __position_y))
   (setq _position_z (float __position_z))
   (setq _velocity_x (float __velocity_x))
   (setq _velocity_y (float __velocity_y))
   (setq _velocity_z (float __velocity_z))
   self)
  (:timeStamp
   (&optional __timeStamp)
   (if __timeStamp (setq _timeStamp __timeStamp)) _timeStamp)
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
  (:serialization-length
   ()
   (+
    ;; float64 _timeStamp
    8
    ;; float32 _position_x
    4
    ;; float32 _position_y
    4
    ;; float32 _position_z
    4
    ;; float32 _velocity_x
    4
    ;; float32 _velocity_y
    4
    ;; float32 _velocity_z
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64 _timeStamp
       (sys::poke _timeStamp (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float32 _position_x
       (sys::poke _position_x (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _position_y
       (sys::poke _position_y (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _position_z
       (sys::poke _position_z (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _velocity_x
       (sys::poke _velocity_x (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _velocity_y
       (sys::poke _velocity_y (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _velocity_z
       (sys::poke _velocity_z (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64 _timeStamp
     (setq _timeStamp (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float32 _position_x
     (setq _position_x (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _position_y
     (setq _position_y (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _position_z
     (setq _position_z (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _velocity_x
     (setq _velocity_x (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _velocity_y
     (setq _velocity_y (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _velocity_z
     (setq _velocity_z (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get dt_message_package::StateStructMessage :md5sum-) "ebd1c239c0d82a2ff69c2abe9f854bab")
(setf (get dt_message_package::StateStructMessage :datatype-) "dt_message_package/StateStructMessage")
(setf (get dt_message_package::StateStructMessage :definition-)
      "float64 timeStamp
float32 position_x
float32 position_y
float32 position_z
float32 velocity_x
float32 velocity_y
float32 velocity_z

")



(provide :dt_message_package/StateStructMessage "ebd1c239c0d82a2ff69c2abe9f854bab")


