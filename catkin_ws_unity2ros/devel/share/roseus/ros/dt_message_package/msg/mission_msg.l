;; Auto-generated. Do not edit!


(when (boundp 'dt_message_package::mission_msg)
  (if (not (find-package "DT_MESSAGE_PACKAGE"))
    (make-package "DT_MESSAGE_PACKAGE"))
  (shadow 'mission_msg (find-package "DT_MESSAGE_PACKAGE")))
(unless (find-package "DT_MESSAGE_PACKAGE::MISSION_MSG")
  (make-package "DT_MESSAGE_PACKAGE::MISSION_MSG"))

(in-package "ROS")
;;//! \htmlinclude mission_msg.msg.html


(defclass dt_message_package::mission_msg
  :super ros::object
  :slots (_mission_state _mission_id ))

(defmethod dt_message_package::mission_msg
  (:init
   (&key
    ((:mission_state __mission_state) nil)
    ((:mission_id __mission_id) 0)
    )
   (send-super :init)
   (setq _mission_state __mission_state)
   (setq _mission_id (round __mission_id))
   self)
  (:mission_state
   (&optional (__mission_state :null))
   (if (not (eq __mission_state :null)) (setq _mission_state __mission_state)) _mission_state)
  (:mission_id
   (&optional __mission_id)
   (if __mission_id (setq _mission_id __mission_id)) _mission_id)
  (:serialization-length
   ()
   (+
    ;; bool _mission_state
    1
    ;; uint32 _mission_id
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _mission_state
       (if _mission_state (write-byte -1 s) (write-byte 0 s))
     ;; uint32 _mission_id
       (write-long _mission_id s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _mission_state
     (setq _mission_state (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; uint32 _mission_id
     (setq _mission_id (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get dt_message_package::mission_msg :md5sum-) "d99ca4c5f39a298ded9445d0ed9b06ad")
(setf (get dt_message_package::mission_msg :datatype-) "dt_message_package/mission_msg")
(setf (get dt_message_package::mission_msg :definition-)
      "bool mission_state
uint32 mission_id

")



(provide :dt_message_package/mission_msg "d99ca4c5f39a298ded9445d0ed9b06ad")


