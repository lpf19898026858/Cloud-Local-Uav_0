; Auto-generated. Do not edit!


(cl:in-package dt_message_package-msg)


;//! \htmlinclude mission_point_next_msg.msg.html

(cl:defclass <mission_point_next_msg> (roslisp-msg-protocol:ros-message)
  ((next_point
    :reader next_point
    :initarg :next_point
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass mission_point_next_msg (<mission_point_next_msg>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <mission_point_next_msg>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'mission_point_next_msg)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name dt_message_package-msg:<mission_point_next_msg> is deprecated: use dt_message_package-msg:mission_point_next_msg instead.")))

(cl:ensure-generic-function 'next_point-val :lambda-list '(m))
(cl:defmethod next_point-val ((m <mission_point_next_msg>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:next_point-val is deprecated.  Use dt_message_package-msg:next_point instead.")
  (next_point m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <mission_point_next_msg>) ostream)
  "Serializes a message object of type '<mission_point_next_msg>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'next_point) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <mission_point_next_msg>) istream)
  "Deserializes a message object of type '<mission_point_next_msg>"
    (cl:setf (cl:slot-value msg 'next_point) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<mission_point_next_msg>)))
  "Returns string type for a message object of type '<mission_point_next_msg>"
  "dt_message_package/mission_point_next_msg")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'mission_point_next_msg)))
  "Returns string type for a message object of type 'mission_point_next_msg"
  "dt_message_package/mission_point_next_msg")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<mission_point_next_msg>)))
  "Returns md5sum for a message object of type '<mission_point_next_msg>"
  "c9d0911af3b01b51b58285251739a95f")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'mission_point_next_msg)))
  "Returns md5sum for a message object of type 'mission_point_next_msg"
  "c9d0911af3b01b51b58285251739a95f")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<mission_point_next_msg>)))
  "Returns full string definition for message of type '<mission_point_next_msg>"
  (cl:format cl:nil "bool next_point~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'mission_point_next_msg)))
  "Returns full string definition for message of type 'mission_point_next_msg"
  (cl:format cl:nil "bool next_point~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <mission_point_next_msg>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <mission_point_next_msg>))
  "Converts a ROS message object to a list"
  (cl:list 'mission_point_next_msg
    (cl:cons ':next_point (next_point msg))
))
