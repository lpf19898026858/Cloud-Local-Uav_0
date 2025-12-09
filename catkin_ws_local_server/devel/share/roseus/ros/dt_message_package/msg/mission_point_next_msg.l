;; Auto-generated. Do not edit!


(when (boundp 'dt_message_package::mission_point_next_msg)
  (if (not (find-package "DT_MESSAGE_PACKAGE"))
    (make-package "DT_MESSAGE_PACKAGE"))
  (shadow 'mission_point_next_msg (find-package "DT_MESSAGE_PACKAGE")))
(unless (find-package "DT_MESSAGE_PACKAGE::MISSION_POINT_NEXT_MSG")
  (make-package "DT_MESSAGE_PACKAGE::MISSION_POINT_NEXT_MSG"))

(in-package "ROS")
;;//! \htmlinclude mission_point_next_msg.msg.html


(defclass dt_message_package::mission_point_next_msg
  :super ros::object
  :slots (_next_point ))

(defmethod dt_message_package::mission_point_next_msg
  (:init
   (&key
    ((:next_point __next_point) nil)
    )
   (send-super :init)
   (setq _next_point __next_point)
   self)
  (:next_point
   (&optional (__next_point :null))
   (if (not (eq __next_point :null)) (setq _next_point __next_point)) _next_point)
  (:serialization-length
   ()
   (+
    ;; bool _next_point
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _next_point
       (if _next_point (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _next_point
     (setq _next_point (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(setf (get dt_message_package::mission_point_next_msg :md5sum-) "c9d0911af3b01b51b58285251739a95f")
(setf (get dt_message_package::mission_point_next_msg :datatype-) "dt_message_package/mission_point_next_msg")
(setf (get dt_message_package::mission_point_next_msg :definition-)
      "bool next_point

")



(provide :dt_message_package/mission_point_next_msg "c9d0911af3b01b51b58285251739a95f")


