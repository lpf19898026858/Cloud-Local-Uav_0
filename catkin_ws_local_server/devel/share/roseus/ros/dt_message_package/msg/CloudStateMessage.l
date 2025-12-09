;; Auto-generated. Do not edit!


(when (boundp 'dt_message_package::CloudStateMessage)
  (if (not (find-package "DT_MESSAGE_PACKAGE"))
    (make-package "DT_MESSAGE_PACKAGE"))
  (shadow 'CloudStateMessage (find-package "DT_MESSAGE_PACKAGE")))
(unless (find-package "DT_MESSAGE_PACKAGE::CLOUDSTATEMESSAGE")
  (make-package "DT_MESSAGE_PACKAGE::CLOUDSTATEMESSAGE"))

(in-package "ROS")
;;//! \htmlinclude CloudStateMessage.msg.html


(defclass dt_message_package::CloudStateMessage
  :super ros::object
  :slots (_connection_state _work_state ))

(defmethod dt_message_package::CloudStateMessage
  (:init
   (&key
    ((:connection_state __connection_state) "")
    ((:work_state __work_state) "")
    )
   (send-super :init)
   (setq _connection_state (string __connection_state))
   (setq _work_state (string __work_state))
   self)
  (:connection_state
   (&optional __connection_state)
   (if __connection_state (setq _connection_state __connection_state)) _connection_state)
  (:work_state
   (&optional __work_state)
   (if __work_state (setq _work_state __work_state)) _work_state)
  (:serialization-length
   ()
   (+
    ;; string _connection_state
    4 (length _connection_state)
    ;; string _work_state
    4 (length _work_state)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _connection_state
       (write-long (length _connection_state) s) (princ _connection_state s)
     ;; string _work_state
       (write-long (length _work_state) s) (princ _work_state s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _connection_state
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _connection_state (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _work_state
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _work_state (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get dt_message_package::CloudStateMessage :md5sum-) "67b7a2efd7928aa876d0b1978f584cef")
(setf (get dt_message_package::CloudStateMessage :datatype-) "dt_message_package/CloudStateMessage")
(setf (get dt_message_package::CloudStateMessage :definition-)
      "string connection_state
string work_state

")



(provide :dt_message_package/CloudStateMessage "67b7a2efd7928aa876d0b1978f584cef")


