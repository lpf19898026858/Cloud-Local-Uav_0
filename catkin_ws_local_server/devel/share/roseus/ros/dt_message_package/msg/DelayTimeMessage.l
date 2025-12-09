;; Auto-generated. Do not edit!


(when (boundp 'dt_message_package::DelayTimeMessage)
  (if (not (find-package "DT_MESSAGE_PACKAGE"))
    (make-package "DT_MESSAGE_PACKAGE"))
  (shadow 'DelayTimeMessage (find-package "DT_MESSAGE_PACKAGE")))
(unless (find-package "DT_MESSAGE_PACKAGE::DELAYTIMEMESSAGE")
  (make-package "DT_MESSAGE_PACKAGE::DELAYTIMEMESSAGE"))

(in-package "ROS")
;;//! \htmlinclude DelayTimeMessage.msg.html


(defclass dt_message_package::DelayTimeMessage
  :super ros::object
  :slots (_send_time _recv_time _transfor_time _data_size ))

(defmethod dt_message_package::DelayTimeMessage
  (:init
   (&key
    ((:send_time __send_time) 0)
    ((:recv_time __recv_time) 0)
    ((:transfor_time __transfor_time) 0)
    ((:data_size __data_size) 0)
    )
   (send-super :init)
   (setq _send_time (round __send_time))
   (setq _recv_time (round __recv_time))
   (setq _transfor_time (round __transfor_time))
   (setq _data_size (round __data_size))
   self)
  (:send_time
   (&optional __send_time)
   (if __send_time (setq _send_time __send_time)) _send_time)
  (:recv_time
   (&optional __recv_time)
   (if __recv_time (setq _recv_time __recv_time)) _recv_time)
  (:transfor_time
   (&optional __transfor_time)
   (if __transfor_time (setq _transfor_time __transfor_time)) _transfor_time)
  (:data_size
   (&optional __data_size)
   (if __data_size (setq _data_size __data_size)) _data_size)
  (:serialization-length
   ()
   (+
    ;; uint64 _send_time
    8
    ;; uint64 _recv_time
    8
    ;; uint64 _transfor_time
    8
    ;; uint32 _data_size
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint64 _send_time
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _send_time (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _send_time) (= (length (_send_time . bv)) 2)) ;; bignum
              (write-long (ash (elt (_send_time . bv) 0) 0) s)
              (write-long (ash (elt (_send_time . bv) 1) -1) s))
             ((and (class _send_time) (= (length (_send_time . bv)) 1)) ;; big1
              (write-long (elt (_send_time . bv) 0) s)
              (write-long (if (>= _send_time 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _send_time s)(write-long (if (>= _send_time 0) 0 #xffffffff) s)))
     ;; uint64 _recv_time
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _recv_time (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _recv_time) (= (length (_recv_time . bv)) 2)) ;; bignum
              (write-long (ash (elt (_recv_time . bv) 0) 0) s)
              (write-long (ash (elt (_recv_time . bv) 1) -1) s))
             ((and (class _recv_time) (= (length (_recv_time . bv)) 1)) ;; big1
              (write-long (elt (_recv_time . bv) 0) s)
              (write-long (if (>= _recv_time 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _recv_time s)(write-long (if (>= _recv_time 0) 0 #xffffffff) s)))
     ;; uint64 _transfor_time
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _transfor_time (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _transfor_time) (= (length (_transfor_time . bv)) 2)) ;; bignum
              (write-long (ash (elt (_transfor_time . bv) 0) 0) s)
              (write-long (ash (elt (_transfor_time . bv) 1) -1) s))
             ((and (class _transfor_time) (= (length (_transfor_time . bv)) 1)) ;; big1
              (write-long (elt (_transfor_time . bv) 0) s)
              (write-long (if (>= _transfor_time 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _transfor_time s)(write-long (if (>= _transfor_time 0) 0 #xffffffff) s)))
     ;; uint32 _data_size
       (write-long _data_size s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint64 _send_time
     
#+(or :alpha :irix6 :x86_64)
      (setf _send_time (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _send_time (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;; uint64 _recv_time
     
#+(or :alpha :irix6 :x86_64)
      (setf _recv_time (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _recv_time (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;; uint64 _transfor_time
     
#+(or :alpha :irix6 :x86_64)
      (setf _transfor_time (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _transfor_time (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;; uint32 _data_size
     (setq _data_size (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get dt_message_package::DelayTimeMessage :md5sum-) "71ff0773ab340c482cfdc5666a8e2ea1")
(setf (get dt_message_package::DelayTimeMessage :datatype-) "dt_message_package/DelayTimeMessage")
(setf (get dt_message_package::DelayTimeMessage :definition-)
      "uint64 send_time
uint64 recv_time
uint64 transfor_time
uint32 data_size

")



(provide :dt_message_package/DelayTimeMessage "71ff0773ab340c482cfdc5666a8e2ea1")


