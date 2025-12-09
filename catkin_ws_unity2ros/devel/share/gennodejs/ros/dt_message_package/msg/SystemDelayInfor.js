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

class SystemDelayInfor {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.SourceID = null;
      this.TargetID = null;
      this.TransforDelay = null;
      this.SystemDelay = null;
    }
    else {
      if (initObj.hasOwnProperty('SourceID')) {
        this.SourceID = initObj.SourceID
      }
      else {
        this.SourceID = 0;
      }
      if (initObj.hasOwnProperty('TargetID')) {
        this.TargetID = initObj.TargetID
      }
      else {
        this.TargetID = 0;
      }
      if (initObj.hasOwnProperty('TransforDelay')) {
        this.TransforDelay = initObj.TransforDelay
      }
      else {
        this.TransforDelay = 0.0;
      }
      if (initObj.hasOwnProperty('SystemDelay')) {
        this.SystemDelay = initObj.SystemDelay
      }
      else {
        this.SystemDelay = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type SystemDelayInfor
    // Serialize message field [SourceID]
    bufferOffset = _serializer.uint32(obj.SourceID, buffer, bufferOffset);
    // Serialize message field [TargetID]
    bufferOffset = _serializer.uint32(obj.TargetID, buffer, bufferOffset);
    // Serialize message field [TransforDelay]
    bufferOffset = _serializer.float64(obj.TransforDelay, buffer, bufferOffset);
    // Serialize message field [SystemDelay]
    bufferOffset = _serializer.float64(obj.SystemDelay, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type SystemDelayInfor
    let len;
    let data = new SystemDelayInfor(null);
    // Deserialize message field [SourceID]
    data.SourceID = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [TargetID]
    data.TargetID = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [TransforDelay]
    data.TransforDelay = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [SystemDelay]
    data.SystemDelay = _deserializer.float64(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 24;
  }

  static datatype() {
    // Returns string type for a message object
    return 'dt_message_package/SystemDelayInfor';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'b0ee69846c1c1bbb10e69265d42ab46a';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    uint32 SourceID
    uint32 TargetID
    float64 TransforDelay
    float64 SystemDelay
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new SystemDelayInfor(null);
    if (msg.SourceID !== undefined) {
      resolved.SourceID = msg.SourceID;
    }
    else {
      resolved.SourceID = 0
    }

    if (msg.TargetID !== undefined) {
      resolved.TargetID = msg.TargetID;
    }
    else {
      resolved.TargetID = 0
    }

    if (msg.TransforDelay !== undefined) {
      resolved.TransforDelay = msg.TransforDelay;
    }
    else {
      resolved.TransforDelay = 0.0
    }

    if (msg.SystemDelay !== undefined) {
      resolved.SystemDelay = msg.SystemDelay;
    }
    else {
      resolved.SystemDelay = 0.0
    }

    return resolved;
    }
};

module.exports = SystemDelayInfor;
