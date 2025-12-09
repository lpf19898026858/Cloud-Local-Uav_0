;; Auto-generated. Do not edit!


(when (boundp 'dt_message_package::TrajectoryPredictionMessage)
  (if (not (find-package "DT_MESSAGE_PACKAGE"))
    (make-package "DT_MESSAGE_PACKAGE"))
  (shadow 'TrajectoryPredictionMessage (find-package "DT_MESSAGE_PACKAGE")))
(unless (find-package "DT_MESSAGE_PACKAGE::TRAJECTORYPREDICTIONMESSAGE")
  (make-package "DT_MESSAGE_PACKAGE::TRAJECTORYPREDICTIONMESSAGE"))

(in-package "ROS")
;;//! \htmlinclude TrajectoryPredictionMessage.msg.html


(defclass dt_message_package::TrajectoryPredictionMessage
  :super ros::object
  :slots (_prediction_x _prediction_y _prediction_z ))

(defmethod dt_message_package::TrajectoryPredictionMessage
  (:init
   (&key
    ((:prediction_x __prediction_x) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:prediction_y __prediction_y) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:prediction_z __prediction_z) (make-array 0 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _prediction_x __prediction_x)
   (setq _prediction_y __prediction_y)
   (setq _prediction_z __prediction_z)
   self)
  (:prediction_x
   (&optional __prediction_x)
   (if __prediction_x (setq _prediction_x __prediction_x)) _prediction_x)
  (:prediction_y
   (&optional __prediction_y)
   (if __prediction_y (setq _prediction_y __prediction_y)) _prediction_y)
  (:prediction_z
   (&optional __prediction_z)
   (if __prediction_z (setq _prediction_z __prediction_z)) _prediction_z)
  (:serialization-length
   ()
   (+
    ;; float32[] _prediction_x
    (* 4    (length _prediction_x)) 4
    ;; float32[] _prediction_y
    (* 4    (length _prediction_y)) 4
    ;; float32[] _prediction_z
    (* 4    (length _prediction_z)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float32[] _prediction_x
     (write-long (length _prediction_x) s)
     (dotimes (i (length _prediction_x))
       (sys::poke (elt _prediction_x i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _prediction_y
     (write-long (length _prediction_y) s)
     (dotimes (i (length _prediction_y))
       (sys::poke (elt _prediction_y i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _prediction_z
     (write-long (length _prediction_z) s)
     (dotimes (i (length _prediction_z))
       (sys::poke (elt _prediction_z i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float32[] _prediction_x
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _prediction_x (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _prediction_x i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _prediction_y
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _prediction_y (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _prediction_y i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _prediction_z
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _prediction_z (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _prediction_z i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;;
   self)
  )

(setf (get dt_message_package::TrajectoryPredictionMessage :md5sum-) "275b377334caa27ad247f02a8250e982")
(setf (get dt_message_package::TrajectoryPredictionMessage :datatype-) "dt_message_package/TrajectoryPredictionMessage")
(setf (get dt_message_package::TrajectoryPredictionMessage :definition-)
      "float32[] prediction_x
float32[] prediction_y
float32[] prediction_z

")



(provide :dt_message_package/TrajectoryPredictionMessage "275b377334caa27ad247f02a8250e982")


