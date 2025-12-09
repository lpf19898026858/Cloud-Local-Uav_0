// Auto-generated. Do not edit!

// (in-package cloud_common.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class socket_data_packet_stamp_msg {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.TargetID = null;
      this.SourceID = null;
      this.MessageID = null;
      this.TimeStamp = null;
      this.MessageData = null;
    }
    else {
      if (initObj.hasOwnProperty('TargetID')) {
        this.TargetID = initObj.TargetID
      }
      else {
        this.TargetID = 0;
      }
      if (initObj.hasOwnProperty('SourceID')) {
        this.SourceID = initObj.SourceID
      }
      else {
        this.SourceID = 0;
      }
      if (initObj.hasOwnProperty('MessageID')) {
        this.MessageID = initObj.MessageID
      }
      else {
        this.MessageID = 0;
      }
      if (initObj.hasOwnProperty('TimeStamp')) {
        this.TimeStamp = initObj.TimeStamp
      }
      else {
        this.TimeStamp = 0.0;
      }
      if (initObj.hasOwnProperty('MessageData')) {
        this.MessageData = initObj.MessageData
      }
      else {
        this.MessageData = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type socket_data_packet_stamp_msg
    // Serialize message field [TargetID]
    bufferOffset = _serializer.uint32(obj.TargetID, buffer, bufferOffset);
    // Serialize message field [SourceID]
    bufferOffset = _serializer.uint32(obj.SourceID, buffer, bufferOffset);
    // Serialize message field [MessageID]
    bufferOffset = _serializer.uint32(obj.MessageID, buffer, bufferOffset);
    // Serialize message field [TimeStamp]
    bufferOffset = _serializer.float64(obj.TimeStamp, buffer, bufferOffset);
    // Serialize message field [MessageData]
    bufferOffset = _serializer.string(obj.MessageData, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type socket_data_packet_stamp_msg
    let len;
    let data = new socket_data_packet_stamp_msg(null);
    // Deserialize message field [TargetID]
    data.TargetID = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [SourceID]
    data.SourceID = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [MessageID]
    data.MessageID = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [TimeStamp]
    data.TimeStamp = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [MessageData]
    data.MessageData = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.MessageData);
    return length + 24;
  }

  static datatype() {
    // Returns string type for a message object
    return 'cloud_common/socket_data_packet_stamp_msg';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '0c2ddca8ea33ca202e5e2f38b3f3b693';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    uint32 TargetID
    uint32 SourceID
    uint32 MessageID
    float64 TimeStamp
    string MessageData
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new socket_data_packet_stamp_msg(null);
    if (msg.TargetID !== undefined) {
      resolved.TargetID = msg.TargetID;
    }
    else {
      resolved.TargetID = 0
    }

    if (msg.SourceID !== undefined) {
      resolved.SourceID = msg.SourceID;
    }
    else {
      resolved.SourceID = 0
    }

    if (msg.MessageID !== undefined) {
      resolved.MessageID = msg.MessageID;
    }
    else {
      resolved.MessageID = 0
    }

    if (msg.TimeStamp !== undefined) {
      resolved.TimeStamp = msg.TimeStamp;
    }
    else {
      resolved.TimeStamp = 0.0
    }

    if (msg.MessageData !== undefined) {
      resolved.MessageData = msg.MessageData;
    }
    else {
      resolved.MessageData = ''
    }

    return resolved;
    }
};

module.exports = socket_data_packet_stamp_msg;
