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

class ref_position_msg {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.ref_position_x = null;
      this.ref_position_y = null;
      this.ref_position_z = null;
    }
    else {
      if (initObj.hasOwnProperty('ref_position_x')) {
        this.ref_position_x = initObj.ref_position_x
      }
      else {
        this.ref_position_x = 0.0;
      }
      if (initObj.hasOwnProperty('ref_position_y')) {
        this.ref_position_y = initObj.ref_position_y
      }
      else {
        this.ref_position_y = 0.0;
      }
      if (initObj.hasOwnProperty('ref_position_z')) {
        this.ref_position_z = initObj.ref_position_z
      }
      else {
        this.ref_position_z = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type ref_position_msg
    // Serialize message field [ref_position_x]
    bufferOffset = _serializer.float64(obj.ref_position_x, buffer, bufferOffset);
    // Serialize message field [ref_position_y]
    bufferOffset = _serializer.float64(obj.ref_position_y, buffer, bufferOffset);
    // Serialize message field [ref_position_z]
    bufferOffset = _serializer.float64(obj.ref_position_z, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type ref_position_msg
    let len;
    let data = new ref_position_msg(null);
    // Deserialize message field [ref_position_x]
    data.ref_position_x = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [ref_position_y]
    data.ref_position_y = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [ref_position_z]
    data.ref_position_z = _deserializer.float64(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 24;
  }

  static datatype() {
    // Returns string type for a message object
    return 'dt_message_package/ref_position_msg';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '4406f2ff2ed2740a446d1c1795d4eb87';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    float64 ref_position_x
    float64 ref_position_y
    float64 ref_position_z
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new ref_position_msg(null);
    if (msg.ref_position_x !== undefined) {
      resolved.ref_position_x = msg.ref_position_x;
    }
    else {
      resolved.ref_position_x = 0.0
    }

    if (msg.ref_position_y !== undefined) {
      resolved.ref_position_y = msg.ref_position_y;
    }
    else {
      resolved.ref_position_y = 0.0
    }

    if (msg.ref_position_z !== undefined) {
      resolved.ref_position_z = msg.ref_position_z;
    }
    else {
      resolved.ref_position_z = 0.0
    }

    return resolved;
    }
};

module.exports = ref_position_msg;
