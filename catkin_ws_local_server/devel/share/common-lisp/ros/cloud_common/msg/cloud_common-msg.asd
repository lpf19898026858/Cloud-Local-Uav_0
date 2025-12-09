
(cl:in-package :asdf)

(defsystem "cloud_common-msg"
  :depends-on (:roslisp-msg-protocol :roslisp-utils )
  :components ((:file "_package")
    (:file "cloud_msg" :depends-on ("_package_cloud_msg"))
    (:file "_package_cloud_msg" :depends-on ("_package"))
    (:file "socket_data_packet_msg" :depends-on ("_package_socket_data_packet_msg"))
    (:file "_package_socket_data_packet_msg" :depends-on ("_package"))
    (:file "socket_data_packet_stamp_msg" :depends-on ("_package_socket_data_packet_stamp_msg"))
    (:file "_package_socket_data_packet_stamp_msg" :depends-on ("_package"))
  ))