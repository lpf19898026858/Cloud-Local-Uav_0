
(cl:in-package :asdf)

(defsystem "vlm_service-srv"
  :depends-on (:roslisp-msg-protocol :roslisp-utils )
  :components ((:file "_package")
    (:file "DescribeScene" :depends-on ("_package_DescribeScene"))
    (:file "_package_DescribeScene" :depends-on ("_package"))
  ))