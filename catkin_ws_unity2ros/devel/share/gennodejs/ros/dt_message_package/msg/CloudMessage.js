// Auto-generated. Do not edit!

// (in-package dt_message_package.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class CloudMessage {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.TargetID = null;
      this.SourceID = null;
      this.MessageID = null;
      this.MessageData = null;
      this.TimeStamp = null;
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
      if (initObj.hasOwnProperty('MessageData')) {
        this.MessageData = initObj.MessageData
      }
      else {
        this.MessageData = '';
      }
      if (initObj.hasOwnProperty('TimeStamp')) {
        this.TimeStamp = initObj.TimeStamp
      }
      else {
        this.TimeStamp = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type CloudMessage
    // Serialize message field [TargetID]
    bufferOffset = _serializer.uint32(obj.TargetID, buffer, bufferOffset);
    // Serialize message field [SourceID]
    bufferOffset = _serializer.uint32(obj.SourceID, buffer, bufferOffset);
    // Serialize message field [MessageID]
    bufferOffset = _serializer.uint32(obj.MessageID, buffer, bufferOffset);
    // Serialize message field [MessageData]
    bufferOffset = _serializer.string(obj.MessageData, buffer, bufferOffset);
    // Serialize message field [TimeStamp]
    bufferOffset = _serializer.float64(obj.TimeStamp, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type CloudMessage
    let len;
    let data = new CloudMessage(null);
    // Deserialize message field [TargetID]
    data.TargetID = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [SourceID]
    data.SourceID = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [MessageID]
    data.MessageID = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [MessageData]
    data.MessageData = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [TimeStamp]
    data.TimeStamp = _deserializer.float64(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.MessageData);
    return length + 24;
  }

  static datatype() {
    // Returns string type for a message object
    return 'dt_message_package/CloudMessage';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'e37c5ba8234838edc25a0c71c3cc72fb';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    uint32 TargetID
    uint32 SourceID
    uint32 MessageID
    string MessageData
    float64 TimeStamp
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new CloudMessage(null);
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

    if (msg.MessageData !== undefined) {
      resolved.MessageData = msg.MessageData;
    }
    else {
      resolved.MessageData = ''
    }

    if (msg.TimeStamp !== undefined) {
      resolved.TimeStamp = msg.TimeStamp;
    }
    else {
      resolved.TimeStamp = 0.0
    }

    return resolved;
    }
};

module.exports = CloudMessage;
