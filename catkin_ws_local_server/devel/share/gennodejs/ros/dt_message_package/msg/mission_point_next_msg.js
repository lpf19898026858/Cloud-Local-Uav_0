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

class mission_point_next_msg {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.next_point = null;
    }
    else {
      if (initObj.hasOwnProperty('next_point')) {
        this.next_point = initObj.next_point
      }
      else {
        this.next_point = false;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type mission_point_next_msg
    // Serialize message field [next_point]
    bufferOffset = _serializer.bool(obj.next_point, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type mission_point_next_msg
    let len;
    let data = new mission_point_next_msg(null);
    // Deserialize message field [next_point]
    data.next_point = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 1;
  }

  static datatype() {
    // Returns string type for a message object
    return 'dt_message_package/mission_point_next_msg';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'c9d0911af3b01b51b58285251739a95f';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool next_point
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new mission_point_next_msg(null);
    if (msg.next_point !== undefined) {
      resolved.next_point = msg.next_point;
    }
    else {
      resolved.next_point = false
    }

    return resolved;
    }
};

module.exports = mission_point_next_msg;
