;; Auto-generated. Do not edit!


(when (boundp 'dt_message_package::CloudMessage)
  (if (not (find-package "DT_MESSAGE_PACKAGE"))
    (make-package "DT_MESSAGE_PACKAGE"))
  (shadow 'CloudMessage (find-package "DT_MESSAGE_PACKAGE")))
(unless (find-package "DT_MESSAGE_PACKAGE::CLOUDMESSAGE")
  (make-package "DT_MESSAGE_PACKAGE::CLOUDMESSAGE"))

(in-package "ROS")
;;//! \htmlinclude CloudMessage.msg.html


(defclass dt_message_package::CloudMessage
  :super ros::object
  :slots (_TargetID _SourceID _MessageID _MessageData _TimeStamp ))

(defmethod dt_message_package::CloudMessage
  (:init
   (&key
    ((:TargetID __TargetID) 0)
    ((:SourceID __SourceID) 0)
    ((:MessageID __MessageID) 0)
    ((:MessageData __MessageData) "")
    ((:TimeStamp __TimeStamp) 0.0)
    )
   (send-super :init)
   (setq _TargetID (round __TargetID))
   (setq _SourceID (round __SourceID))
   (setq _MessageID (round __MessageID))
   (setq _MessageData (string __MessageData))
   (setq _TimeStamp (float __TimeStamp))
   self)
  (:TargetID
   (&optional __TargetID)
   (if __TargetID (setq _TargetID __TargetID)) _TargetID)
  (:SourceID
   (&optional __SourceID)
   (if __SourceID (setq _SourceID __SourceID)) _SourceID)
  (:MessageID
   (&optional __MessageID)
   (if __MessageID (setq _MessageID __MessageID)) _MessageID)
  (:MessageData
   (&optional __MessageData)
   (if __MessageData (setq _MessageData __MessageData)) _MessageData)
  (:TimeStamp
   (&optional __TimeStamp)
   (if __TimeStamp (setq _TimeStamp __TimeStamp)) _TimeStamp)
  (:serialization-length
   ()
   (+
    ;; uint32 _TargetID
    4
    ;; uint32 _SourceID
    4
    ;; uint32 _MessageID
    4
    ;; string _MessageData
    4 (length _MessageData)
    ;; float64 _TimeStamp
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint32 _TargetID
       (write-long _TargetID s)
     ;; uint32 _SourceID
       (write-long _SourceID s)
     ;; uint32 _MessageID
       (write-long _MessageID s)
     ;; string _MessageData
       (write-long (length _MessageData) s) (princ _MessageData s)
     ;; float64 _TimeStamp
       (sys::poke _TimeStamp (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint32 _TargetID
     (setq _TargetID (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _SourceID
     (setq _SourceID (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _MessageID
     (setq _MessageID (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; string _MessageData
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _MessageData (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; float64 _TimeStamp
     (setq _TimeStamp (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(setf (get dt_message_package::CloudMessage :md5sum-) "e37c5ba8234838edc25a0c71c3cc72fb")
(setf (get dt_message_package::CloudMessage :datatype-) "dt_message_package/CloudMessage")
(setf (get dt_message_package::CloudMessage :definition-)
      "uint32 TargetID
uint32 SourceID
uint32 MessageID
string MessageData
float64 TimeStamp

")



(provide :dt_message_package/CloudMessage "e37c5ba8234838edc25a0c71c3cc72fb")


