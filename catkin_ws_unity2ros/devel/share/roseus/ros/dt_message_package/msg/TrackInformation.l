;; Auto-generated. Do not edit!


(when (boundp 'dt_message_package::TrackInformation)
  (if (not (find-package "DT_MESSAGE_PACKAGE"))
    (make-package "DT_MESSAGE_PACKAGE"))
  (shadow 'TrackInformation (find-package "DT_MESSAGE_PACKAGE")))
(unless (find-package "DT_MESSAGE_PACKAGE::TRACKINFORMATION")
  (make-package "DT_MESSAGE_PACKAGE::TRACKINFORMATION"))

(in-package "ROS")
;;//! \htmlinclude TrackInformation.msg.html


(defclass dt_message_package::TrackInformation
  :super ros::object
  :slots (_tracker_x _tracker_y _tracker_width _tracker_heigh _tracker_area _origin_width _origin_heigh _origin_area ))

(defmethod dt_message_package::TrackInformation
  (:init
   (&key
    ((:tracker_x __tracker_x) 0)
    ((:tracker_y __tracker_y) 0)
    ((:tracker_width __tracker_width) 0)
    ((:tracker_heigh __tracker_heigh) 0)
    ((:tracker_area __tracker_area) 0)
    ((:origin_width __origin_width) 0)
    ((:origin_heigh __origin_heigh) 0)
    ((:origin_area __origin_area) 0)
    )
   (send-super :init)
   (setq _tracker_x (round __tracker_x))
   (setq _tracker_y (round __tracker_y))
   (setq _tracker_width (round __tracker_width))
   (setq _tracker_heigh (round __tracker_heigh))
   (setq _tracker_area (round __tracker_area))
   (setq _origin_width (round __origin_width))
   (setq _origin_heigh (round __origin_heigh))
   (setq _origin_area (round __origin_area))
   self)
  (:tracker_x
   (&optional __tracker_x)
   (if __tracker_x (setq _tracker_x __tracker_x)) _tracker_x)
  (:tracker_y
   (&optional __tracker_y)
   (if __tracker_y (setq _tracker_y __tracker_y)) _tracker_y)
  (:tracker_width
   (&optional __tracker_width)
   (if __tracker_width (setq _tracker_width __tracker_width)) _tracker_width)
  (:tracker_heigh
   (&optional __tracker_heigh)
   (if __tracker_heigh (setq _tracker_heigh __tracker_heigh)) _tracker_heigh)
  (:tracker_area
   (&optional __tracker_area)
   (if __tracker_area (setq _tracker_area __tracker_area)) _tracker_area)
  (:origin_width
   (&optional __origin_width)
   (if __origin_width (setq _origin_width __origin_width)) _origin_width)
  (:origin_heigh
   (&optional __origin_heigh)
   (if __origin_heigh (setq _origin_heigh __origin_heigh)) _origin_heigh)
  (:origin_area
   (&optional __origin_area)
   (if __origin_area (setq _origin_area __origin_area)) _origin_area)
  (:serialization-length
   ()
   (+
    ;; uint32 _tracker_x
    4
    ;; uint32 _tracker_y
    4
    ;; uint32 _tracker_width
    4
    ;; uint32 _tracker_heigh
    4
    ;; uint32 _tracker_area
    4
    ;; uint32 _origin_width
    4
    ;; uint32 _origin_heigh
    4
    ;; uint32 _origin_area
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint32 _tracker_x
       (write-long _tracker_x s)
     ;; uint32 _tracker_y
       (write-long _tracker_y s)
     ;; uint32 _tracker_width
       (write-long _tracker_width s)
     ;; uint32 _tracker_heigh
       (write-long _tracker_heigh s)
     ;; uint32 _tracker_area
       (write-long _tracker_area s)
     ;; uint32 _origin_width
       (write-long _origin_width s)
     ;; uint32 _origin_heigh
       (write-long _origin_heigh s)
     ;; uint32 _origin_area
       (write-long _origin_area s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint32 _tracker_x
     (setq _tracker_x (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _tracker_y
     (setq _tracker_y (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _tracker_width
     (setq _tracker_width (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _tracker_heigh
     (setq _tracker_heigh (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _tracker_area
     (setq _tracker_area (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _origin_width
     (setq _origin_width (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _origin_heigh
     (setq _origin_heigh (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; uint32 _origin_area
     (setq _origin_area (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get dt_message_package::TrackInformation :md5sum-) "b6fadc05d9069d349fbeaabd8f51c6d1")
(setf (get dt_message_package::TrackInformation :datatype-) "dt_message_package/TrackInformation")
(setf (get dt_message_package::TrackInformation :definition-)
      "uint32 tracker_x
uint32 tracker_y
uint32 tracker_width
uint32 tracker_heigh
uint32 tracker_area
uint32 origin_width
uint32 origin_heigh
uint32 origin_area


")



(provide :dt_message_package/TrackInformation "b6fadc05d9069d349fbeaabd8f51c6d1")


