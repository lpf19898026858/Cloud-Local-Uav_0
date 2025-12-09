; Auto-generated. Do not edit!


(cl:in-package vlm_service-srv)


;//! \htmlinclude DescribeScene-request.msg.html

(cl:defclass <DescribeScene-request> (roslisp-msg-protocol:ros-message)
  ((prompt
    :reader prompt
    :initarg :prompt
    :type cl:string
    :initform ""))
)

(cl:defclass DescribeScene-request (<DescribeScene-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <DescribeScene-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'DescribeScene-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name vlm_service-srv:<DescribeScene-request> is deprecated: use vlm_service-srv:DescribeScene-request instead.")))

(cl:ensure-generic-function 'prompt-val :lambda-list '(m))
(cl:defmethod prompt-val ((m <DescribeScene-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader vlm_service-srv:prompt-val is deprecated.  Use vlm_service-srv:prompt instead.")
  (prompt m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <DescribeScene-request>) ostream)
  "Serializes a message object of type '<DescribeScene-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'prompt))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'prompt))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <DescribeScene-request>) istream)
  "Deserializes a message object of type '<DescribeScene-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'prompt) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'prompt) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<DescribeScene-request>)))
  "Returns string type for a service object of type '<DescribeScene-request>"
  "vlm_service/DescribeSceneRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'DescribeScene-request)))
  "Returns string type for a service object of type 'DescribeScene-request"
  "vlm_service/DescribeSceneRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<DescribeScene-request>)))
  "Returns md5sum for a message object of type '<DescribeScene-request>"
  "6e5262845a7827e9cb9fad4b9e9b3bca")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'DescribeScene-request)))
  "Returns md5sum for a message object of type 'DescribeScene-request"
  "6e5262845a7827e9cb9fad4b9e9b3bca")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<DescribeScene-request>)))
  "Returns full string definition for message of type '<DescribeScene-request>"
  (cl:format cl:nil "# Request part (can be empty if we always use the latest image)~%string prompt  # 允许调用者指定一个问题，例如 \"Is the window open?\"~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'DescribeScene-request)))
  "Returns full string definition for message of type 'DescribeScene-request"
  (cl:format cl:nil "# Request part (can be empty if we always use the latest image)~%string prompt  # 允许调用者指定一个问题，例如 \"Is the window open?\"~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <DescribeScene-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'prompt))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <DescribeScene-request>))
  "Converts a ROS message object to a list"
  (cl:list 'DescribeScene-request
    (cl:cons ':prompt (prompt msg))
))
;//! \htmlinclude DescribeScene-response.msg.html

(cl:defclass <DescribeScene-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil)
   (description
    :reader description
    :initarg :description
    :type cl:string
    :initform ""))
)

(cl:defclass DescribeScene-response (<DescribeScene-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <DescribeScene-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'DescribeScene-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name vlm_service-srv:<DescribeScene-response> is deprecated: use vlm_service-srv:DescribeScene-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <DescribeScene-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader vlm_service-srv:success-val is deprecated.  Use vlm_service-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'description-val :lambda-list '(m))
(cl:defmethod description-val ((m <DescribeScene-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader vlm_service-srv:description-val is deprecated.  Use vlm_service-srv:description instead.")
  (description m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <DescribeScene-response>) ostream)
  "Serializes a message object of type '<DescribeScene-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'description))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'description))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <DescribeScene-response>) istream)
  "Deserializes a message object of type '<DescribeScene-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'description) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'description) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<DescribeScene-response>)))
  "Returns string type for a service object of type '<DescribeScene-response>"
  "vlm_service/DescribeSceneResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'DescribeScene-response)))
  "Returns string type for a service object of type 'DescribeScene-response"
  "vlm_service/DescribeSceneResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<DescribeScene-response>)))
  "Returns md5sum for a message object of type '<DescribeScene-response>"
  "6e5262845a7827e9cb9fad4b9e9b3bca")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'DescribeScene-response)))
  "Returns md5sum for a message object of type 'DescribeScene-response"
  "6e5262845a7827e9cb9fad4b9e9b3bca")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<DescribeScene-response>)))
  "Returns full string definition for message of type '<DescribeScene-response>"
  (cl:format cl:nil "# Response part~%bool success   # 指示VLM调用是否成功~%string description # VLM返回的文本描述~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'DescribeScene-response)))
  "Returns full string definition for message of type 'DescribeScene-response"
  (cl:format cl:nil "# Response part~%bool success   # 指示VLM调用是否成功~%string description # VLM返回的文本描述~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <DescribeScene-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'description))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <DescribeScene-response>))
  "Converts a ROS message object to a list"
  (cl:list 'DescribeScene-response
    (cl:cons ':success (success msg))
    (cl:cons ':description (description msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'DescribeScene)))
  'DescribeScene-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'DescribeScene)))
  'DescribeScene-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'DescribeScene)))
  "Returns string type for a service object of type '<DescribeScene>"
  "vlm_service/DescribeScene")