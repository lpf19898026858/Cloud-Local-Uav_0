;; Auto-generated. Do not edit!


(when (boundp 'dt_message_package::state_estimator_info)
  (if (not (find-package "DT_MESSAGE_PACKAGE"))
    (make-package "DT_MESSAGE_PACKAGE"))
  (shadow 'state_estimator_info (find-package "DT_MESSAGE_PACKAGE")))
(unless (find-package "DT_MESSAGE_PACKAGE::STATE_ESTIMATOR_INFO")
  (make-package "DT_MESSAGE_PACKAGE::STATE_ESTIMATOR_INFO"))

(in-package "ROS")
;;//! \htmlinclude state_estimator_info.msg.html


(defclass dt_message_package::state_estimator_info
  :super ros::object
  :slots (_system_time _state_dim _observe_dim _input_dim _model_err _measure_err _X _X_Predict _A _B _U _Y _H _P _K _Q _R ))

(defmethod dt_message_package::state_estimator_info
  (:init
   (&key
    ((:system_time __system_time) 0.0)
    ((:state_dim __state_dim) 0)
    ((:observe_dim __observe_dim) 0)
    ((:input_dim __input_dim) 0)
    ((:model_err __model_err) 0.0)
    ((:measure_err __measure_err) 0.0)
    ((:X __X) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:X_Predict __X_Predict) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:A __A) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:B __B) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:U __U) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:Y __Y) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:H __H) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:P __P) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:K __K) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:Q __Q) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:R __R) (make-array 0 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _system_time (float __system_time))
   (setq _state_dim (round __state_dim))
   (setq _observe_dim (round __observe_dim))
   (setq _input_dim (round __input_dim))
   (setq _model_err (float __model_err))
   (setq _measure_err (float __measure_err))
   (setq _X __X)
   (setq _X_Predict __X_Predict)
   (setq _A __A)
   (setq _B __B)
   (setq _U __U)
   (setq _Y __Y)
   (setq _H __H)
   (setq _P __P)
   (setq _K __K)
   (setq _Q __Q)
   (setq _R __R)
   self)
  (:system_time
   (&optional __system_time)
   (if __system_time (setq _system_time __system_time)) _system_time)
  (:state_dim
   (&optional __state_dim)
   (if __state_dim (setq _state_dim __state_dim)) _state_dim)
  (:observe_dim
   (&optional __observe_dim)
   (if __observe_dim (setq _observe_dim __observe_dim)) _observe_dim)
  (:input_dim
   (&optional __input_dim)
   (if __input_dim (setq _input_dim __input_dim)) _input_dim)
  (:model_err
   (&optional __model_err)
   (if __model_err (setq _model_err __model_err)) _model_err)
  (:measure_err
   (&optional __measure_err)
   (if __measure_err (setq _measure_err __measure_err)) _measure_err)
  (:X
   (&optional __X)
   (if __X (setq _X __X)) _X)
  (:X_Predict
   (&optional __X_Predict)
   (if __X_Predict (setq _X_Predict __X_Predict)) _X_Predict)
  (:A
   (&optional __A)
   (if __A (setq _A __A)) _A)
  (:B
   (&optional __B)
   (if __B (setq _B __B)) _B)
  (:U
   (&optional __U)
   (if __U (setq _U __U)) _U)
  (:Y
   (&optional __Y)
   (if __Y (setq _Y __Y)) _Y)
  (:H
   (&optional __H)
   (if __H (setq _H __H)) _H)
  (:P
   (&optional __P)
   (if __P (setq _P __P)) _P)
  (:K
   (&optional __K)
   (if __K (setq _K __K)) _K)
  (:Q
   (&optional __Q)
   (if __Q (setq _Q __Q)) _Q)
  (:R
   (&optional __R)
   (if __R (setq _R __R)) _R)
  (:serialization-length
   ()
   (+
    ;; float64 _system_time
    8
    ;; uint32 _state_dim
    4
    ;; uint32 _observe_dim
    4
    ;; uint32 _input_dim
    4
    ;; float32 _model_err
    4
    ;; float32 _measure_err
    4
    ;; float32[] _X
    (* 4    (length _X)) 4
    ;; float32[] _X_Predict
    (* 4    (length _X_Predict)) 4
    ;; float32[] _A
    (* 4    (length _A)) 4
    ;; float32[] _B
    (* 4    (length _B)) 4
    ;; float32[] _U
    (* 4    (length _U)) 4
    ;; float32[] _Y
    (* 4    (length _Y)) 4
    ;; float32[] _H
    (* 4    (length _H)) 4
    ;; float32[] _P
    (* 4    (length _P)) 4
    ;; float32[] _K
    (* 4    (length _K)) 4
    ;; float32[] _Q
    (* 4    (length _Q)) 4
    ;; float32[] _R
    (* 4    (length _R)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64 _system_time
       (sys::poke _system_time (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; uint32 _state_dim
       (write-long _state_dim s)
     ;; uint32 _observe_dim
       (write-long _observe_dim s)
     ;; uint32 _input_dim
       (write-long _input_dim s)
     ;; float32 _model_err
       (sys::poke _model_err (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32 _measure_err
       (sys::poke _measure_err (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; float32[] _X
     (write-long (length _X) s)
     (dotimes (i (length _X))
       (sys::poke (elt _X i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _X_Predict
     (write-long (length _X_Predict) s)
     (dotimes (i (length _X_Predict))
       (sys::poke (elt _X_Predict i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _A
     (write-long (length _A) s)
     (dotimes (i (length _A))
       (sys::poke (elt _A i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _B
     (write-long (length _B) s)
     (dotimes (i (length _B))
       (sys::poke (elt _B i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _U
     (write-long (length _U) s)
     (dotimes (i (length _U))
       (sys::poke (elt _U i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _Y
     (write-long (length _Y) s)
     (dotimes (i (length _Y))
       (sys::poke (elt _Y i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _H
     (write-long (length _H) s)
     (dotimes (i (length _H))
       (sys::poke (elt _H i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _P
     (write-long (length _P) s)
     (dotimes (i (length _P))
       (sys::poke (elt _P i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _K
     (write-long (length _K) s)
     (dotimes (i (length _K))
       (sys::poke (elt _K i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _Q
     (write-long (length _Q) s)
     (dotimes (i (length _Q))
       (sys::poke (elt _Q i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; float32[] _R
     (write-long (length _R) s)
     (dotimes (i (length _R))
       (sys::poke (elt _R i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64 _system_time
     (setq _system_time (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; uint32 _state_dim
     (setq _state_dim (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _observe_dim
     (setq _observe_dim (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _input_dim
     (setq _input_dim (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; float32 _model_err
     (setq _model_err (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32 _measure_err
     (setq _measure_err (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; float32[] _X
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _X (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _X i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _X_Predict
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _X_Predict (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _X_Predict i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _A
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _A (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _A i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _B
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _B (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _B i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _U
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _U (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _U i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _Y
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _Y (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _Y i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _H
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _H (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _H i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _P
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _P (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _P i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _K
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _K (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _K i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _Q
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _Q (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _Q i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;; float32[] _R
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _R (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _R i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     ))
   ;;
   self)
  )

(setf (get dt_message_package::state_estimator_info :md5sum-) "52a885b35ac75c711c9676cb3ba885dc")
(setf (get dt_message_package::state_estimator_info :datatype-) "dt_message_package/state_estimator_info")
(setf (get dt_message_package::state_estimator_info :definition-)
      "float64 system_time
uint32 state_dim
uint32 observe_dim
uint32 input_dim
float32 model_err
float32 measure_err
float32[] X
float32[] X_Predict
float32[] A
float32[] B
float32[] U
float32[] Y
float32[] H
float32[] P
float32[] K
float32[] Q
float32[] R

")



(provide :dt_message_package/state_estimator_info "52a885b35ac75c711c9676cb3ba885dc")


