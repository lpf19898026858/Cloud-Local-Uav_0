;; Auto-generated. Do not edit!


(when (boundp 'cloud_common::socket_data_packet_stamp_msg)
  (if (not (find-package "CLOUD_COMMON"))
    (make-package "CLOUD_COMMON"))
  (shadow 'socket_data_packet_stamp_msg (find-package "CLOUD_COMMON")))
(unless (find-package "CLOUD_COMMON::SOCKET_DATA_PACKET_STAMP_MSG")
  (make-package "CLOUD_COMMON::SOCKET_DATA_PACKET_STAMP_MSG"))

(in-package "ROS")
;;//! \htmlinclude socket_data_packet_stamp_msg.msg.html


(defclass cloud_common::socket_data_packet_stamp_msg
  :super ros::object
  :slots (_TargetID _SourceID _MessageID _TimeStamp _MessageData ))

(defmethod cloud_common::socket_data_packet_stamp_msg
  (:init
   (&key
    ((:TargetID __TargetID) 0)
    ((:SourceID __SourceID) 0)
    ((:MessageID __MessageID) 0)
    ((:TimeStamp __TimeStamp) 0.0)
    ((:MessageData __MessageData) "")
    )
   (send-super :init)
   (setq _TargetID (round __TargetID))
   (setq _SourceID (round __SourceID))
   (setq _MessageID (round __MessageID))
   (setq _TimeStamp (float __TimeStamp))
   (setq _MessageData (string __MessageData))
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
  (:TimeStamp
   (&optional __TimeStamp)
   (if __TimeStamp (setq _TimeStamp __TimeStamp)) _TimeStamp)
  (:MessageData
   (&optional __MessageData)
   (if __MessageData (setq _MessageData __MessageData)) _MessageData)
  (:serialization-length
   ()
   (+
    ;; uint32 _TargetID
    4
    ;; uint32 _SourceID
    4
    ;; uint32 _MessageID
    4
    ;; float64 _TimeStamp
    8
    ;; string _MessageData
    4 (length _MessageData)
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
     ;; float64 _TimeStamp
       (sys::poke _TimeStamp (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; string _MessageData
       (write-long (length _MessageData) s) (princ _MessageData s)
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
   ;; float64 _TimeStamp
     (setq _TimeStamp (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; string _MessageData
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _MessageData (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get cloud_common::socket_data_packet_stamp_msg :md5sum-) "0c2ddca8ea33ca202e5e2f38b3f3b693")
(setf (get cloud_common::socket_data_packet_stamp_msg :datatype-) "cloud_common/socket_data_packet_stamp_msg")
(setf (get cloud_common::socket_data_packet_stamp_msg :definition-)
      "uint32 TargetID
uint32 SourceID
uint32 MessageID
float64 TimeStamp
string MessageData

")



(provide :cloud_common/socket_data_packet_stamp_msg "0c2ddca8ea33ca202e5e2f38b3f3b693")


