; Auto-generated. Do not edit!


(cl:in-package dt_message_package-msg)


;//! \htmlinclude mission_msg.msg.html

(cl:defclass <mission_msg> (roslisp-msg-protocol:ros-message)
  ((mission_state
    :reader mission_state
    :initarg :mission_state
    :type cl:boolean
    :initform cl:nil)
   (mission_id
    :reader mission_id
    :initarg :mission_id
    :type cl:integer
    :initform 0))
)

(cl:defclass mission_msg (<mission_msg>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <mission_msg>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'mission_msg)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name dt_message_package-msg:<mission_msg> is deprecated: use dt_message_package-msg:mission_msg instead.")))

(cl:ensure-generic-function 'mission_state-val :lambda-list '(m))
(cl:defmethod mission_state-val ((m <mission_msg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:mission_state-val is deprecated.  Use dt_message_package-msg:mission_state instead.")
  (mission_state m))

(cl:ensure-generic-function 'mission_id-val :lambda-list '(m))
(cl:defmethod mission_id-val ((m <mission_msg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:mission_id-val is deprecated.  Use dt_message_package-msg:mission_id instead.")
  (mission_id m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <mission_msg>) ostream)
  "Serializes a message object of type '<mission_msg>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'mission_state) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'mission_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'mission_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'mission_id)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'mission_id)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <mission_msg>) istream)
  "Deserializes a message object of type '<mission_msg>"
    (cl:setf (cl:slot-value msg 'mission_state) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'mission_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'mission_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'mission_id)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'mission_id)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<mission_msg>)))
  "Returns string type for a message object of type '<mission_msg>"
  "dt_message_package/mission_msg")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'mission_msg)))
  "Returns string type for a message object of type 'mission_msg"
  "dt_message_package/mission_msg")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<mission_msg>)))
  "Returns md5sum for a message object of type '<mission_msg>"
  "d99ca4c5f39a298ded9445d0ed9b06ad")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'mission_msg)))
  "Returns md5sum for a message object of type 'mission_msg"
  "d99ca4c5f39a298ded9445d0ed9b06ad")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<mission_msg>)))
  "Returns full string definition for message of type '<mission_msg>"
  (cl:format cl:nil "bool mission_state~%uint32 mission_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'mission_msg)))
  "Returns full string definition for message of type 'mission_msg"
  (cl:format cl:nil "bool mission_state~%uint32 mission_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <mission_msg>))
  (cl:+ 0
     1
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <mission_msg>))
  "Converts a ROS message object to a list"
  (cl:list 'mission_msg
    (cl:cons ':mission_state (mission_state msg))
    (cl:cons ':mission_id (mission_id msg))
))
