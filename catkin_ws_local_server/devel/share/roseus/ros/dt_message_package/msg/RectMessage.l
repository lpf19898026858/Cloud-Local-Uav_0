;; Auto-generated. Do not edit!


(when (boundp 'dt_message_package::RectMessage)
  (if (not (find-package "DT_MESSAGE_PACKAGE"))
    (make-package "DT_MESSAGE_PACKAGE"))
  (shadow 'RectMessage (find-package "DT_MESSAGE_PACKAGE")))
(unless (find-package "DT_MESSAGE_PACKAGE::RECTMESSAGE")
  (make-package "DT_MESSAGE_PACKAGE::RECTMESSAGE"))

(in-package "ROS")
;;//! \htmlinclude RectMessage.msg.html


(defclass dt_message_package::RectMessage
  :super ros::object
  :slots (_x _y _width _heigh ))

(defmethod dt_message_package::RectMessage
  (:init
   (&key
    ((:x __x) 0)
    ((:y __y) 0)
    ((:width __width) 0)
    ((:heigh __heigh) 0)
    )
   (send-super :init)
   (setq _x (round __x))
   (setq _y (round __y))
   (setq _width (round __width))
   (setq _heigh (round __heigh))
   self)
  (:x
   (&optional __x)
   (if __x (setq _x __x)) _x)
  (:y
   (&optional __y)
   (if __y (setq _y __y)) _y)
  (:width
   (&optional __width)
   (if __width (setq _width __width)) _width)
  (:heigh
   (&optional __heigh)
   (if __heigh (setq _heigh __heigh)) _heigh)
  (:serialization-length
   ()
   (+
    ;; uint8 _x
    1
    ;; uint8 _y
    1
    ;; uint8 _width
    1
    ;; uint8 _heigh
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _x
       (write-byte _x s)
     ;; uint8 _y
       (write-byte _y s)
     ;; uint8 _width
       (write-byte _width s)
     ;; uint8 _heigh
       (write-byte _heigh s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _x
     (setq _x (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _y
     (setq _y (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _width
     (setq _width (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _heigh
     (setq _heigh (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;;
   self)
  )

(setf (get dt_message_package::RectMessage :md5sum-) "ad662ad72d17ed89cf005104ebfcb16d")
(setf (get dt_message_package::RectMessage :datatype-) "dt_message_package/RectMessage")
(setf (get dt_message_package::RectMessage :definition-)
      "uint8 x
uint8 y
uint8 width
uint8 heigh


")



(provide :dt_message_package/RectMessage "ad662ad72d17ed89cf005104ebfcb16d")


