;; Auto-generated. Do not edit!


(when (boundp 'dt_message_package::object_predict_position)
  (if (not (find-package "DT_MESSAGE_PACKAGE"))
    (make-package "DT_MESSAGE_PACKAGE"))
  (shadow 'object_predict_position (find-package "DT_MESSAGE_PACKAGE")))
(unless (find-package "DT_MESSAGE_PACKAGE::OBJECT_PREDICT_POSITION")
  (make-package "DT_MESSAGE_PACKAGE::OBJECT_PREDICT_POSITION"))

(in-package "ROS")
;;//! \htmlinclude object_predict_position.msg.html


(defclass dt_message_package::object_predict_position
  :super ros::object
  :slots (_current_time _current_position_x _current_position_y _current_position_z _times _position_xs _position_ys _position_zs ))

(defmethod dt_message_package::object_predict_position
  (:init
   (&key
    ((:current_time __current_time) 0.0)
    ((:current_position_x __current_position_x) 0.0)
    ((:current_position_y __current_position_y) 0.0)
    ((:current_position_z __current_position_z) 0.0)
    ((:times __times) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:position_xs __position_xs) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:position_ys __position_ys) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:position_zs __position_zs) (make-array 0 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _current_time (float __current_time))
   (setq _current_position_x (float __current_position_x))
   (setq _current_position_y (float __current_position_y))
   (setq _current_position_z (float __current_position_z))
   (setq _times __times)
   (setq _position_xs __position_xs)
   (setq _position_ys __position_ys)
   (setq _position_zs __position_zs)
   self)
  (:current_time
   (&optional __current_time)
   (if __current_time (setq _current_time __current_time)) _current_time)
  (:current_position_x
   (&optional __current_position_x)
   (if __current_position_x (setq _current_position_x __current_position_x)) _current_position_x)
  (:current_position_y
   (&optional __current_position_y)
   (if __current_position_y (setq _current_position_y __current_position_y)) _current_position_y)
  (:current_position_z
   (&optional __current_position_z)
   (if __current_position_z (setq _current_position_z __current_position_z)) _current_position_z)
  (:times
   (&optional __times)
   (if __times (setq _times __times)) _times)
  (:position_xs
   (&optional __position_xs)
   (if __position_xs (setq _position_xs __position_xs)) _position_xs)
  (:position_ys
   (&optional __position_ys)
   (if __position_ys (setq _position_ys __position_ys)) _position_ys)
  (:position_zs
   (&optional __position_zs)
   (if __position_zs (setq _position_zs __position_zs)) _position_zs)
  (:serialization-length
   ()
   (+
    ;; float64 _current_time
    8
    ;; float32 _current_position_x
    4
    ;; float32 _current_position_y
    4
    ;; float32 _current_position_z
    4
    ;; float32[] _times
    (* 4    (length _times)) 4
    ;; float32[] _position_xs
    (* 4    (length _position_xs)) 4
    ;; float32[] _position_ys
    (* 4    (length _position_ys)) 4
    ;; float32[] _position_zs
    (* 4    (length _position_zs)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64 _current_time
       (sys::poke _current_time (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float32 _current_position_x
       (sys::poke _current_position_x (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _current_position_y
       (sys::poke _current_position_y (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _current_position_z
       (sys::poke _current_position_z (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32[] _times
     (write-long (length _times) s)
     (dotimes (i (length _times))
       (sys::poke (elt _times i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _position_xs
     (write-long (length _position_xs) s)
     (dotimes (i (length _position_xs))
       (sys::poke (elt _position_xs i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _position_ys
     (write-long (length _position_ys) s)
     (dotimes (i (length _position_ys))
       (sys::poke (elt _position_ys i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _position_zs
     (write-long (length _position_zs) s)
     (dotimes (i (length _position_zs))
       (sys::poke (elt _position_zs i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64 _current_time
     (setq _current_time (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float32 _current_position_x
     (setq _current_position_x (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _current_position_y
     (setq _current_position_y (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _current_position_z
     (setq _current_position_z (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32[] _times
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _times (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _times i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _position_xs
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _position_xs (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _position_xs i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _position_ys
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _position_ys (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _position_ys i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _position_zs
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _position_zs (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _position_zs i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;;
   self)
  )

(setf (get dt_message_package::object_predict_position :md5sum-) "982638b86ba73156a9040b48f5ac0627")
(setf (get dt_message_package::object_predict_position :datatype-) "dt_message_package/object_predict_position")
(setf (get dt_message_package::object_predict_position :definition-)
      "float64 current_time
float32 current_position_x
float32 current_position_y
float32 current_position_z
float32[] times
float32[] position_xs
float32[] position_ys
float32[] position_zs

")



(provide :dt_message_package/object_predict_position "982638b86ba73156a9040b48f5ac0627")


