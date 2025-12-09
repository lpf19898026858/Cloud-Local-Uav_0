;; Auto-generated. Do not edit!


(when (boundp 'cloud_common::socket_data_packet_msg)
  (if (not (find-package "CLOUD_COMMON"))
    (make-package "CLOUD_COMMON"))
  (shadow 'socket_data_packet_msg (find-package "CLOUD_COMMON")))
(unless (find-package "CLOUD_COMMON::SOCKET_DATA_PACKET_MSG")
  (make-package "CLOUD_COMMON::SOCKET_DATA_PACKET_MSG"))

(in-package "ROS")
;;//! \htmlinclude socket_data_packet_msg.msg.html


(defclass cloud_common::socket_data_packet_msg
  :super ros::object
  :slots (_data_packet_from _data_packet_to _data_packet_type _data ))

(defmethod cloud_common::socket_data_packet_msg
  (:init
   (&key
    ((:data_packet_from __data_packet_from) 0)
    ((:data_packet_to __data_packet_to) 0)
    ((:data_packet_type __data_packet_type) 0)
    ((:data __data) "")
    )
   (send-super :init)
   (setq _data_packet_from (round __data_packet_from))
   (setq _data_packet_to (round __data_packet_to))
   (setq _data_packet_type (round __data_packet_type))
   (setq _data (string __data))
   self)
  (:data_packet_from
   (&optional __data_packet_from)
   (if __data_packet_from (setq _data_packet_from __data_packet_from)) _data_packet_from)
  (:data_packet_to
   (&optional __data_packet_to)
   (if __data_packet_to (setq _data_packet_to __data_packet_to)) _data_packet_to)
  (:data_packet_type
   (&optional __data_packet_type)
   (if __data_packet_type (setq _data_packet_type __data_packet_type)) _data_packet_type)
  (:data
   (&optional __data)
   (if __data (setq _data __data)) _data)
  (:serialization-length
   ()
   (+
    ;; uint8 _data_packet_from
    1
    ;; uint8 _data_packet_to
    1
    ;; uint8 _data_packet_type
    1
    ;; string _data
    4 (length _data)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; uint8 _data_packet_from
       (write-byte _data_packet_from s)
     ;; uint8 _data_packet_to
       (write-byte _data_packet_to s)
     ;; uint8 _data_packet_type
       (write-byte _data_packet_type s)
     ;; string _data
       (write-long (length _data) s) (princ _data s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; uint8 _data_packet_from
     (setq _data_packet_from (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _data_packet_to
     (setq _data_packet_to (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; uint8 _data_packet_type
     (setq _data_packet_type (sys::peek buf ptr- :char)) (incf ptr- 1)
   ;; string _data
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _data (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(setf (get cloud_common::socket_data_packet_msg :md5sum-) "82652981ef2f468db82c89de2c9f98b6")
(setf (get cloud_common::socket_data_packet_msg :datatype-) "cloud_common/socket_data_packet_msg")
(setf (get cloud_common::socket_data_packet_msg :definition-)
      "uint8 data_packet_from
uint8 data_packet_to
uint8 data_packet_type
string data

")



(provide :cloud_common/socket_data_packet_msg "82652981ef2f468db82c89de2c9f98b6")


