;; Auto-generated. Do not edit!


(when (boundp 'dt_message_package::SystemDelayInfor)
  (if (not (find-package "DT_MESSAGE_PACKAGE"))
    (make-package "DT_MESSAGE_PACKAGE"))
  (shadow 'SystemDelayInfor (find-package "DT_MESSAGE_PACKAGE")))
(unless (find-package "DT_MESSAGE_PACKAGE::SYSTEMDELAYINFOR")
  (make-package "DT_MESSAGE_PACKAGE::SYSTEMDELAYINFOR"))

(in-package "ROS")
;;//! \htmlinclude SystemDelayInfor.msg.html


(defclass dt_message_package::SystemDelayInfor
  :super ros::object
  :slots (_SourceID _TargetID _TransforDelay _SystemDelay ))

(defmethod dt_message_package::SystemDelayInfor
  (:init
   (&key
    ((:SourceID __SourceID) 0)
    ((:TargetID __TargetID) 0)
    ((:TransforDelay __TransforDelay) 0.0)
    ((:SystemDelay __SystemDelay) 0.0)
    )
   (send-super :init)
   (setq _SourceID (round __SourceID))
   (setq _TargetID (round __TargetID))
   (setq _TransforDelay (float __TransforDelay))
   (setq _SystemDelay (float __SystemDelay))
   self)
  (:SourceID
   (&optional __SourceID)
   (if __SourceID (setq _SourceID __SourceID)) _SourceID)
  (:TargetID
   (&optional __TargetID)
   (if __TargetID (setq _TargetID __TargetID)) _TargetID)
  (:TransforDelay
   (&optional __TransforDelay)
   (if __TransforDelay (setq _TransforDelay __TransforDelay)) _TransforDelay)
  (:SystemDelay
   (&optional __SystemDelay)
   (if __SystemDelay (setq _SystemDelay __SystemDelay)) _SystemDelay)
  (:serialization-length
   ()
   (+
    ;; uint32 _SourceID
    4
    ;; uint32 _TargetID
    4
    ;; float64 _TransforDelay
    8
    ;; float64 _SystemDelay
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint32 _SourceID
       (write-long _SourceID s)
     ;; uint32 _TargetID
       (write-long _TargetID s)
     ;; float64 _TransforDelay
       (sys::poke _TransforDelay (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _SystemDelay
       (sys::poke _SystemDelay (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint32 _SourceID
     (setq _SourceID (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _TargetID
     (setq _TargetID (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; float64 _TransforDelay
     (setq _TransforDelay (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _SystemDelay
     (setq _SystemDelay (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(setf (get dt_message_package::SystemDelayInfor :md5sum-) "b0ee69846c1c1bbb10e69265d42ab46a")
(setf (get dt_message_package::SystemDelayInfor :datatype-) "dt_message_package/SystemDelayInfor")
(setf (get dt_message_package::SystemDelayInfor :definition-)
      "uint32 SourceID
uint32 TargetID
float64 TransforDelay
float64 SystemDelay

")



(provide :dt_message_package/SystemDelayInfor "b0ee69846c1c1bbb10e69265d42ab46a")


