;; Auto-generated. Do not edit!


(when (boundp 'dt_message_package::model_learner_info)
  (if (not (find-package "DT_MESSAGE_PACKAGE"))
    (make-package "DT_MESSAGE_PACKAGE"))
  (shadow 'model_learner_info (find-package "DT_MESSAGE_PACKAGE")))
(unless (find-package "DT_MESSAGE_PACKAGE::MODEL_LEARNER_INFO")
  (make-package "DT_MESSAGE_PACKAGE::MODEL_LEARNER_INFO"))

(in-package "ROS")
;;//! \htmlinclude model_learner_info.msg.html


(defclass dt_message_package::model_learner_info
  :super ros::object
  :slots (_system_time _theta_dim _y_dim _theta _phi _sigma _p _k _y ))

(defmethod dt_message_package::model_learner_info
  (:init
   (&key
    ((:system_time __system_time) 0.0)
    ((:theta_dim __theta_dim) 0)
    ((:y_dim __y_dim) 0)
    ((:theta __theta) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:phi __phi) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:sigma __sigma) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:p __p) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:k __k) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:y __y) (make-array 0 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _system_time (float __system_time))
   (setq _theta_dim (round __theta_dim))
   (setq _y_dim (round __y_dim))
   (setq _theta __theta)
   (setq _phi __phi)
   (setq _sigma __sigma)
   (setq _p __p)
   (setq _k __k)
   (setq _y __y)
   self)
  (:system_time
   (&optional __system_time)
   (if __system_time (setq _system_time __system_time)) _system_time)
  (:theta_dim
   (&optional __theta_dim)
   (if __theta_dim (setq _theta_dim __theta_dim)) _theta_dim)
  (:y_dim
   (&optional __y_dim)
   (if __y_dim (setq _y_dim __y_dim)) _y_dim)
  (:theta
   (&optional __theta)
   (if __theta (setq _theta __theta)) _theta)
  (:phi
   (&optional __phi)
   (if __phi (setq _phi __phi)) _phi)
  (:sigma
   (&optional __sigma)
   (if __sigma (setq _sigma __sigma)) _sigma)
  (:p
   (&optional __p)
   (if __p (setq _p __p)) _p)
  (:k
   (&optional __k)
   (if __k (setq _k __k)) _k)
  (:y
   (&optional __y)
   (if __y (setq _y __y)) _y)
  (:serialization-length
   ()
   (+
    ;; float64 _system_time
    8
    ;; uint32 _theta_dim
    4
    ;; uint32 _y_dim
    4
    ;; float32[] _theta
    (* 4    (length _theta)) 4
    ;; float32[] _phi
    (* 4    (length _phi)) 4
    ;; float32[] _sigma
    (* 4    (length _sigma)) 4
    ;; float32[] _p
    (* 4    (length _p)) 4
    ;; float32[] _k
    (* 4    (length _k)) 4
    ;; float32[] _y
    (* 4    (length _y)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64 _system_time
       (sys::poke _system_time (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; uint32 _theta_dim
       (write-long _theta_dim s)
     ;; uint32 _y_dim
       (write-long _y_dim s)
     ;; float32[] _theta
     (write-long (length _theta) s)
     (dotimes (i (length _theta))
       (sys::poke (elt _theta i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _phi
     (write-long (length _phi) s)
     (dotimes (i (length _phi))
       (sys::poke (elt _phi i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _sigma
     (write-long (length _sigma) s)
     (dotimes (i (length _sigma))
       (sys::poke (elt _sigma i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _p
     (write-long (length _p) s)
     (dotimes (i (length _p))
       (sys::poke (elt _p i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _k
     (write-long (length _k) s)
     (dotimes (i (length _k))
       (sys::poke (elt _k i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _y
     (write-long (length _y) s)
     (dotimes (i (length _y))
       (sys::poke (elt _y i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64 _system_time
     (setq _system_time (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; uint32 _theta_dim
     (setq _theta_dim (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _y_dim
     (setq _y_dim (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; float32[] _theta
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _theta (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _theta i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _phi
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _phi (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _phi i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _sigma
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _sigma (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _sigma i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _p
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _p (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _p i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _k
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _k (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _k i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _y
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _y (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _y i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;;
   self)
  )

(setf (get dt_message_package::model_learner_info :md5sum-) "aee39e2615b9283a245814859406f118")
(setf (get dt_message_package::model_learner_info :datatype-) "dt_message_package/model_learner_info")
(setf (get dt_message_package::model_learner_info :definition-)
      "float64 system_time
uint32 theta_dim
uint32 y_dim
float32[] theta
float32[] phi
float32[] sigma
float32[] p
float32[] k
float32[] y

")



(provide :dt_message_package/model_learner_info "aee39e2615b9283a245814859406f118")


