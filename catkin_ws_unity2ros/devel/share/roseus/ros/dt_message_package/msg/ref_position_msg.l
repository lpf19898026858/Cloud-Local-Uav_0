;; Auto-generated. Do not edit!


(when (boundp 'dt_message_package::ref_position_msg)
  (if (not (find-package "DT_MESSAGE_PACKAGE"))
    (make-package "DT_MESSAGE_PACKAGE"))
  (shadow 'ref_position_msg (find-package "DT_MESSAGE_PACKAGE")))
(unless (find-package "DT_MESSAGE_PACKAGE::REF_POSITION_MSG")
  (make-package "DT_MESSAGE_PACKAGE::REF_POSITION_MSG"))

(in-package "ROS")
;;//! \htmlinclude ref_position_msg.msg.html


(defclass dt_message_package::ref_position_msg
  :super ros::object
  :slots (_ref_position_x _ref_position_y _ref_position_z ))

(defmethod dt_message_package::ref_position_msg
  (:init
   (&key
    ((:ref_position_x __ref_position_x) 0.0)
    ((:ref_position_y __ref_position_y) 0.0)
    ((:ref_position_z __ref_position_z) 0.0)
    )
   (send-super :init)
   (setq _ref_position_x (float __ref_position_x))
   (setq _ref_position_y (float __ref_position_y))
   (setq _ref_position_z (float __ref_position_z))
   self)
  (:ref_position_x
   (&optional __ref_position_x)
   (if __ref_position_x (setq _ref_position_x __ref_position_x)) _ref_position_x)
  (:ref_position_y
   (&optional __ref_position_y)
   (if __ref_position_y (setq _ref_position_y __ref_position_y)) _ref_position_y)
  (:ref_position_z
   (&optional __ref_position_z)
   (if __ref_position_z (setq _ref_position_z __ref_position_z)) _ref_position_z)
  (:serialization-length
   ()
   (+
    ;; float64 _ref_position_x
    8
    ;; float64 _ref_position_y
    8
    ;; float64 _ref_position_z
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64 _ref_position_x
       (sys::poke _ref_position_x (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _ref_position_y
       (sys::poke _ref_position_y (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _ref_position_z
       (sys::poke _ref_position_z (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64 _ref_position_x
     (setq _ref_position_x (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _ref_position_y
     (setq _ref_position_y (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _ref_position_z
     (setq _ref_position_z (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(setf (get dt_message_package::ref_position_msg :md5sum-) "4406f2ff2ed2740a446d1c1795d4eb87")
(setf (get dt_message_package::ref_position_msg :datatype-) "dt_message_package/ref_position_msg")
(setf (get dt_message_package::ref_position_msg :definition-)
      "float64 ref_position_x
float64 ref_position_y
float64 ref_position_z

")



(provide :dt_message_package/ref_position_msg "4406f2ff2ed2740a446d1c1795d4eb87")


