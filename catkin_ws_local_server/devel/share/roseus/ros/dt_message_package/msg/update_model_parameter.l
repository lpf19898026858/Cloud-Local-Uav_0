;; Auto-generated. Do not edit!


(when (boundp 'dt_message_package::update_model_parameter)
  (if (not (find-package "DT_MESSAGE_PACKAGE"))
    (make-package "DT_MESSAGE_PACKAGE"))
  (shadow 'update_model_parameter (find-package "DT_MESSAGE_PACKAGE")))
(unless (find-package "DT_MESSAGE_PACKAGE::UPDATE_MODEL_PARAMETER")
  (make-package "DT_MESSAGE_PACKAGE::UPDATE_MODEL_PARAMETER"))

(in-package "ROS")
;;//! \htmlinclude update_model_parameter.msg.html


(defclass dt_message_package::update_model_parameter
  :super ros::object
  :slots (_b1 _b2 _b3 _b4 _b5 _b6 _b7 _b8 _b9 _wx _wy _wz ))

(defmethod dt_message_package::update_model_parameter
  (:init
   (&key
    ((:b1 __b1) 0.0)
    ((:b2 __b2) 0.0)
    ((:b3 __b3) 0.0)
    ((:b4 __b4) 0.0)
    ((:b5 __b5) 0.0)
    ((:b6 __b6) 0.0)
    ((:b7 __b7) 0.0)
    ((:b8 __b8) 0.0)
    ((:b9 __b9) 0.0)
    ((:wx __wx) 0.0)
    ((:wy __wy) 0.0)
    ((:wz __wz) 0.0)
    )
   (send-super :init)
   (setq _b1 (float __b1))
   (setq _b2 (float __b2))
   (setq _b3 (float __b3))
   (setq _b4 (float __b4))
   (setq _b5 (float __b5))
   (setq _b6 (float __b6))
   (setq _b7 (float __b7))
   (setq _b8 (float __b8))
   (setq _b9 (float __b9))
   (setq _wx (float __wx))
   (setq _wy (float __wy))
   (setq _wz (float __wz))
   self)
  (:b1
   (&optional __b1)
   (if __b1 (setq _b1 __b1)) _b1)
  (:b2
   (&optional __b2)
   (if __b2 (setq _b2 __b2)) _b2)
  (:b3
   (&optional __b3)
   (if __b3 (setq _b3 __b3)) _b3)
  (:b4
   (&optional __b4)
   (if __b4 (setq _b4 __b4)) _b4)
  (:b5
   (&optional __b5)
   (if __b5 (setq _b5 __b5)) _b5)
  (:b6
   (&optional __b6)
   (if __b6 (setq _b6 __b6)) _b6)
  (:b7
   (&optional __b7)
   (if __b7 (setq _b7 __b7)) _b7)
  (:b8
   (&optional __b8)
   (if __b8 (setq _b8 __b8)) _b8)
  (:b9
   (&optional __b9)
   (if __b9 (setq _b9 __b9)) _b9)
  (:wx
   (&optional __wx)
   (if __wx (setq _wx __wx)) _wx)
  (:wy
   (&optional __wy)
   (if __wy (setq _wy __wy)) _wy)
  (:wz
   (&optional __wz)
   (if __wz (setq _wz __wz)) _wz)
  (:serialization-length
   ()
   (+
    ;; float64 _b1
    8
    ;; float64 _b2
    8
    ;; float64 _b3
    8
    ;; float64 _b4
    8
    ;; float64 _b5
    8
    ;; float64 _b6
    8
    ;; float64 _b7
    8
    ;; float64 _b8
    8
    ;; float64 _b9
    8
    ;; float64 _wx
    8
    ;; float64 _wy
    8
    ;; float64 _wz
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64 _b1
       (sys::poke _b1 (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _b2
       (sys::poke _b2 (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _b3
       (sys::poke _b3 (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _b4
       (sys::poke _b4 (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _b5
       (sys::poke _b5 (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _b6
       (sys::poke _b6 (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _b7
       (sys::poke _b7 (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _b8
       (sys::poke _b8 (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _b9
       (sys::poke _b9 (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _wx
       (sys::poke _wx (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _wy
       (sys::poke _wy (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _wz
       (sys::poke _wz (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64 _b1
     (setq _b1 (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _b2
     (setq _b2 (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _b3
     (setq _b3 (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _b4
     (setq _b4 (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _b5
     (setq _b5 (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _b6
     (setq _b6 (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _b7
     (setq _b7 (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _b8
     (setq _b8 (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _b9
     (setq _b9 (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _wx
     (setq _wx (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _wy
     (setq _wy (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _wz
     (setq _wz (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(setf (get dt_message_package::update_model_parameter :md5sum-) "f19cd3768ebcf6a2a257de25632b78c7")
(setf (get dt_message_package::update_model_parameter :datatype-) "dt_message_package/update_model_parameter")
(setf (get dt_message_package::update_model_parameter :definition-)
      "float64 b1
float64 b2
float64 b3
float64 b4
float64 b5
float64 b6
float64 b7
float64 b8
float64 b9
float64 wx
float64 wy
float64 wz

")



(provide :dt_message_package/update_model_parameter "f19cd3768ebcf6a2a257de25632b78c7")


