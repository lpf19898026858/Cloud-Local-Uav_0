;; Auto-generated. Do not edit!


(when (boundp 'vlm_service::DescribeScene)
  (if (not (find-package "VLM_SERVICE"))
    (make-package "VLM_SERVICE"))
  (shadow 'DescribeScene (find-package "VLM_SERVICE")))
(unless (find-package "VLM_SERVICE::DESCRIBESCENE")
  (make-package "VLM_SERVICE::DESCRIBESCENE"))
(unless (find-package "VLM_SERVICE::DESCRIBESCENEREQUEST")
  (make-package "VLM_SERVICE::DESCRIBESCENEREQUEST"))
(unless (find-package "VLM_SERVICE::DESCRIBESCENERESPONSE")
  (make-package "VLM_SERVICE::DESCRIBESCENERESPONSE"))

(in-package "ROS")





(defclass vlm_service::DescribeSceneRequest
  :super ros::object
  :slots (_prompt ))

(defmethod vlm_service::DescribeSceneRequest
  (:init
   (&key
    ((:prompt __prompt) "")
    )
   (send-super :init)
   (setq _prompt (string __prompt))
   self)
  (:prompt
   (&optional __prompt)
   (if __prompt (setq _prompt __prompt)) _prompt)
  (:serialization-length
   ()
   (+
    ;; string _prompt
    4 (length _prompt)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _prompt
       (write-long (length _prompt) s) (princ _prompt s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _prompt
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _prompt (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass vlm_service::DescribeSceneResponse
  :super ros::object
  :slots (_success _description ))

(defmethod vlm_service::DescribeSceneResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:description __description) "")
    )
   (send-super :init)
   (setq _success __success)
   (setq _description (string __description))
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:description
   (&optional __description)
   (if __description (setq _description __description)) _description)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _description
    4 (length _description)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _description
       (write-long (length _description) s) (princ _description s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _description
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _description (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass vlm_service::DescribeScene
  :super ros::object
  :slots ())

(setf (get vlm_service::DescribeScene :md5sum-) "6e5262845a7827e9cb9fad4b9e9b3bca")
(setf (get vlm_service::DescribeScene :datatype-) "vlm_service/DescribeScene")
(setf (get vlm_service::DescribeScene :request) vlm_service::DescribeSceneRequest)
(setf (get vlm_service::DescribeScene :response) vlm_service::DescribeSceneResponse)

(defmethod vlm_service::DescribeSceneRequest
  (:response () (instance vlm_service::DescribeSceneResponse :init)))

(setf (get vlm_service::DescribeSceneRequest :md5sum-) "6e5262845a7827e9cb9fad4b9e9b3bca")
(setf (get vlm_service::DescribeSceneRequest :datatype-) "vlm_service/DescribeSceneRequest")
(setf (get vlm_service::DescribeSceneRequest :definition-)
      "# Request part (can be empty if we always use the latest image)
string prompt  # 允许调用者指定一个问题，例如 \"Is the window open?\"
---
# Response part
bool success   # 指示VLM调用是否成功
string description # VLM返回的文本描述

")

(setf (get vlm_service::DescribeSceneResponse :md5sum-) "6e5262845a7827e9cb9fad4b9e9b3bca")
(setf (get vlm_service::DescribeSceneResponse :datatype-) "vlm_service/DescribeSceneResponse")
(setf (get vlm_service::DescribeSceneResponse :definition-)
      "# Request part (can be empty if we always use the latest image)
string prompt  # 允许调用者指定一个问题，例如 \"Is the window open?\"
---
# Response part
bool success   # 指示VLM调用是否成功
string description # VLM返回的文本描述

")



(provide :vlm_service/DescribeScene "6e5262845a7827e9cb9fad4b9e9b3bca")


