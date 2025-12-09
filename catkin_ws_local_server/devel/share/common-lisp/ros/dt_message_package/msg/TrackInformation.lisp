; Auto-generated. Do not edit!


(cl:in-package dt_message_package-msg)


;//! \htmlinclude TrackInformation.msg.html

(cl:defclass <TrackInformation> (roslisp-msg-protocol:ros-message)
  ((tracker_x
    :reader tracker_x
    :initarg :tracker_x
    :type cl:integer
    :initform 0)
   (tracker_y
    :reader tracker_y
    :initarg :tracker_y
    :type cl:integer
    :initform 0)
   (tracker_width
    :reader tracker_width
    :initarg :tracker_width
    :type cl:integer
    :initform 0)
   (tracker_heigh
    :reader tracker_heigh
    :initarg :tracker_heigh
    :type cl:integer
    :initform 0)
   (tracker_area
    :reader tracker_area
    :initarg :tracker_area
    :type cl:integer
    :initform 0)
   (origin_width
    :reader origin_width
    :initarg :origin_width
    :type cl:integer
    :initform 0)
   (origin_heigh
    :reader origin_heigh
    :initarg :origin_heigh
    :type cl:integer
    :initform 0)
   (origin_area
    :reader origin_area
    :initarg :origin_area
    :type cl:integer
    :initform 0))
)

(cl:defclass TrackInformation (<TrackInformation>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <TrackInformation>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'TrackInformation)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name dt_message_package-msg:<TrackInformation> is deprecated: use dt_message_package-msg:TrackInformation instead.")))

(cl:ensure-generic-function 'tracker_x-val :lambda-list '(m))
(cl:defmethod tracker_x-val ((m <TrackInformation>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:tracker_x-val is deprecated.  Use dt_message_package-msg:tracker_x instead.")
  (tracker_x m))

(cl:ensure-generic-function 'tracker_y-val :lambda-list '(m))
(cl:defmethod tracker_y-val ((m <TrackInformation>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:tracker_y-val is deprecated.  Use dt_message_package-msg:tracker_y instead.")
  (tracker_y m))

(cl:ensure-generic-function 'tracker_width-val :lambda-list '(m))
(cl:defmethod tracker_width-val ((m <TrackInformation>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:tracker_width-val is deprecated.  Use dt_message_package-msg:tracker_width instead.")
  (tracker_width m))

(cl:ensure-generic-function 'tracker_heigh-val :lambda-list '(m))
(cl:defmethod tracker_heigh-val ((m <TrackInformation>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:tracker_heigh-val is deprecated.  Use dt_message_package-msg:tracker_heigh instead.")
  (tracker_heigh m))

(cl:ensure-generic-function 'tracker_area-val :lambda-list '(m))
(cl:defmethod tracker_area-val ((m <TrackInformation>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:tracker_area-val is deprecated.  Use dt_message_package-msg:tracker_area instead.")
  (tracker_area m))

(cl:ensure-generic-function 'origin_width-val :lambda-list '(m))
(cl:defmethod origin_width-val ((m <TrackInformation>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:origin_width-val is deprecated.  Use dt_message_package-msg:origin_width instead.")
  (origin_width m))

(cl:ensure-generic-function 'origin_heigh-val :lambda-list '(m))
(cl:defmethod origin_heigh-val ((m <TrackInformation>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:origin_heigh-val is deprecated.  Use dt_message_package-msg:origin_heigh instead.")
  (origin_heigh m))

(cl:ensure-generic-function 'origin_area-val :lambda-list '(m))
(cl:defmethod origin_area-val ((m <TrackInformation>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader dt_message_package-msg:origin_area-val is deprecated.  Use dt_message_package-msg:origin_area instead.")
  (origin_area m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <TrackInformation>) ostream)
  "Serializes a message object of type '<TrackInformation>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'tracker_x)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'tracker_x)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'tracker_x)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'tracker_x)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'tracker_y)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'tracker_y)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'tracker_y)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'tracker_y)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'tracker_width)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'tracker_width)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'tracker_width)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'tracker_width)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'tracker_heigh)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'tracker_heigh)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'tracker_heigh)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'tracker_heigh)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'tracker_area)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'tracker_area)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'tracker_area)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'tracker_area)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'origin_width)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'origin_width)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'origin_width)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'origin_width)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'origin_heigh)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'origin_heigh)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'origin_heigh)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'origin_heigh)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'origin_area)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'origin_area)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'origin_area)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'origin_area)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <TrackInformation>) istream)
  "Deserializes a message object of type '<TrackInformation>"
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'tracker_x)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'tracker_x)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'tracker_x)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'tracker_x)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'tracker_y)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'tracker_y)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'tracker_y)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'tracker_y)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'tracker_width)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'tracker_width)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'tracker_width)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'tracker_width)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'tracker_heigh)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'tracker_heigh)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'tracker_heigh)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'tracker_heigh)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'tracker_area)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'tracker_area)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'tracker_area)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'tracker_area)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'origin_width)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'origin_width)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'origin_width)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'origin_width)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'origin_heigh)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'origin_heigh)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'origin_heigh)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'origin_heigh)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 0) (cl:slot-value msg 'origin_area)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) (cl:slot-value msg 'origin_area)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) (cl:slot-value msg 'origin_area)) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) (cl:slot-value msg 'origin_area)) (cl:read-byte istream))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<TrackInformation>)))
  "Returns string type for a message object of type '<TrackInformation>"
  "dt_message_package/TrackInformation")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'TrackInformation)))
  "Returns string type for a message object of type 'TrackInformation"
  "dt_message_package/TrackInformation")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<TrackInformation>)))
  "Returns md5sum for a message object of type '<TrackInformation>"
  "b6fadc05d9069d349fbeaabd8f51c6d1")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'TrackInformation)))
  "Returns md5sum for a message object of type 'TrackInformation"
  "b6fadc05d9069d349fbeaabd8f51c6d1")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<TrackInformation>)))
  "Returns full string definition for message of type '<TrackInformation>"
  (cl:format cl:nil "uint32 tracker_x~%uint32 tracker_y~%uint32 tracker_width~%uint32 tracker_heigh~%uint32 tracker_area~%uint32 origin_width~%uint32 origin_heigh~%uint32 origin_area~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'TrackInformation)))
  "Returns full string definition for message of type 'TrackInformation"
  (cl:format cl:nil "uint32 tracker_x~%uint32 tracker_y~%uint32 tracker_width~%uint32 tracker_heigh~%uint32 tracker_area~%uint32 origin_width~%uint32 origin_heigh~%uint32 origin_area~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <TrackInformation>))
  (cl:+ 0
     4
     4
     4
     4
     4
     4
     4
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <TrackInformation>))
  "Converts a ROS message object to a list"
  (cl:list 'TrackInformation
    (cl:cons ':tracker_x (tracker_x msg))
    (cl:cons ':tracker_y (tracker_y msg))
    (cl:cons ':tracker_width (tracker_width msg))
    (cl:cons ':tracker_heigh (tracker_heigh msg))
    (cl:cons ':tracker_area (tracker_area msg))
    (cl:cons ':origin_width (origin_width msg))
    (cl:cons ':origin_heigh (origin_heigh msg))
    (cl:cons ':origin_area (origin_area msg))
))
