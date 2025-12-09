;; Auto-generated. Do not edit!


(when (boundp 'dt_message_package::predict_time_dt)
  (if (not (find-package "DT_MESSAGE_PACKAGE"))
    (make-package "DT_MESSAGE_PACKAGE"))
  (shadow 'predict_time_dt (find-package "DT_MESSAGE_PACKAGE")))
(unless (find-package "DT_MESSAGE_PACKAGE::PREDICT_TIME_DT")
  (make-package "DT_MESSAGE_PACKAGE::PREDICT_TIME_DT"))

(in-package "ROS")
;;//! \htmlinclude predict_time_dt.msg.html


(defclass dt_message_package::predict_time_dt
  :super ros::object
  :slots (_predict_time_dt_x _predict_time_dt_y _predict_time_dt_z ))

(defmethod dt_message_package::predict_time_dt
  (:init
   (&key
    ((:predict_time_dt_x __predict_time_dt_x) 0.0)
    ((:predict_time_dt_y __predict_time_dt_y) 0.0)
    ((:predict_time_dt_z __predict_time_dt_z) 0.0)
    )
   (send-super :init)
   (setq _predict_time_dt_x (float __predict_time_dt_x))
   (setq _predict_time_dt_y (float __predict_time_dt_y))
   (setq _predict_time_dt_z (float __predict_time_dt_z))
   self)
  (:predict_time_dt_x
   (&optional __predict_time_dt_x)
   (if __predict_time_dt_x (setq _predict_time_dt_x __predict_time_dt_x)) _predict_time_dt_x)
  (:predict_time_dt_y
   (&optional __predict_time_dt_y)
   (if __predict_time_dt_y (setq _predict_time_dt_y __predict_time_dt_y)) _predict_time_dt_y)
  (:predict_time_dt_z
   (&optional __predict_time_dt_z)
   (if __predict_time_dt_z (setq _predict_time_dt_z __predict_time_dt_z)) _predict_time_dt_z)
  (:serialization-length
   ()
   (+
    ;; float64 _predict_time_dt_x
    8
    ;; float64 _predict_time_dt_y
    8
    ;; float64 _predict_time_dt_z
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64 _predict_time_dt_x
       (sys::poke _predict_time_dt_x (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _predict_time_dt_y
       (sys::poke _predict_time_dt_y (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _predict_time_dt_z
       (sys::poke _predict_time_dt_z (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64 _predict_time_dt_x
     (setq _predict_time_dt_x (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _predict_time_dt_y
     (setq _predict_time_dt_y (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _predict_time_dt_z
     (setq _predict_time_dt_z (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(setf (get dt_message_package::predict_time_dt :md5sum-) "f7f5d58fcd7eb569868179e0708f3c22")
(setf (get dt_message_package::predict_time_dt :datatype-) "dt_message_package/predict_time_dt")
(setf (get dt_message_package::predict_time_dt :definition-)
      "float64 predict_time_dt_x
float64 predict_time_dt_y
float64 predict_time_dt_z

")



(provide :dt_message_package/predict_time_dt "f7f5d58fcd7eb569868179e0708f3c22")


