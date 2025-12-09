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

class mission_msg {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.mission_state = null;
      this.mission_id = null;
    }
    else {
      if (initObj.hasOwnProperty('mission_state')) {
        this.mission_state = initObj.mission_state
      }
      else {
        this.mission_state = false;
      }
      if (initObj.hasOwnProperty('mission_id')) {
        this.mission_id = initObj.mission_id
      }
      else {
        this.mission_id = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type mission_msg
    // Serialize message field [mission_state]
    bufferOffset = _serializer.bool(obj.mission_state, buffer, bufferOffset);
    // Serialize message field [mission_id]
    bufferOffset = _serializer.uint32(obj.mission_id, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type mission_msg
    let len;
    let data = new mission_msg(null);
    // Deserialize message field [mission_state]
    data.mission_state = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [mission_id]
    data.mission_id = _deserializer.uint32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 5;
  }

  static datatype() {
    // Returns string type for a message object
    return 'dt_message_package/mission_msg';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'd99ca4c5f39a298ded9445d0ed9b06ad';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool mission_state
    uint32 mission_id
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new mission_msg(null);
    if (msg.mission_state !== undefined) {
      resolved.mission_state = msg.mission_state;
    }
    else {
      resolved.mission_state = false
    }

    if (msg.mission_id !== undefined) {
      resolved.mission_id = msg.mission_id;
    }
    else {
      resolved.mission_id = 0
    }

    return resolved;
    }
};

module.exports = mission_msg;
