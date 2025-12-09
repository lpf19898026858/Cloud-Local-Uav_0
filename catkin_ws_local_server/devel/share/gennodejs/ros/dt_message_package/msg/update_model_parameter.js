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

class update_model_parameter {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.b1 = null;
      this.b2 = null;
      this.b3 = null;
      this.b4 = null;
      this.b5 = null;
      this.b6 = null;
      this.b7 = null;
      this.b8 = null;
      this.b9 = null;
      this.wx = null;
      this.wy = null;
      this.wz = null;
    }
    else {
      if (initObj.hasOwnProperty('b1')) {
        this.b1 = initObj.b1
      }
      else {
        this.b1 = 0.0;
      }
      if (initObj.hasOwnProperty('b2')) {
        this.b2 = initObj.b2
      }
      else {
        this.b2 = 0.0;
      }
      if (initObj.hasOwnProperty('b3')) {
        this.b3 = initObj.b3
      }
      else {
        this.b3 = 0.0;
      }
      if (initObj.hasOwnProperty('b4')) {
        this.b4 = initObj.b4
      }
      else {
        this.b4 = 0.0;
      }
      if (initObj.hasOwnProperty('b5')) {
        this.b5 = initObj.b5
      }
      else {
        this.b5 = 0.0;
      }
      if (initObj.hasOwnProperty('b6')) {
        this.b6 = initObj.b6
      }
      else {
        this.b6 = 0.0;
      }
      if (initObj.hasOwnProperty('b7')) {
        this.b7 = initObj.b7
      }
      else {
        this.b7 = 0.0;
      }
      if (initObj.hasOwnProperty('b8')) {
        this.b8 = initObj.b8
      }
      else {
        this.b8 = 0.0;
      }
      if (initObj.hasOwnProperty('b9')) {
        this.b9 = initObj.b9
      }
      else {
        this.b9 = 0.0;
      }
      if (initObj.hasOwnProperty('wx')) {
        this.wx = initObj.wx
      }
      else {
        this.wx = 0.0;
      }
      if (initObj.hasOwnProperty('wy')) {
        this.wy = initObj.wy
      }
      else {
        this.wy = 0.0;
      }
      if (initObj.hasOwnProperty('wz')) {
        this.wz = initObj.wz
      }
      else {
        this.wz = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type update_model_parameter
    // Serialize message field [b1]
    bufferOffset = _serializer.float64(obj.b1, buffer, bufferOffset);
    // Serialize message field [b2]
    bufferOffset = _serializer.float64(obj.b2, buffer, bufferOffset);
    // Serialize message field [b3]
    bufferOffset = _serializer.float64(obj.b3, buffer, bufferOffset);
    // Serialize message field [b4]
    bufferOffset = _serializer.float64(obj.b4, buffer, bufferOffset);
    // Serialize message field [b5]
    bufferOffset = _serializer.float64(obj.b5, buffer, bufferOffset);
    // Serialize message field [b6]
    bufferOffset = _serializer.float64(obj.b6, buffer, bufferOffset);
    // Serialize message field [b7]
    bufferOffset = _serializer.float64(obj.b7, buffer, bufferOffset);
    // Serialize message field [b8]
    bufferOffset = _serializer.float64(obj.b8, buffer, bufferOffset);
    // Serialize message field [b9]
    bufferOffset = _serializer.float64(obj.b9, buffer, bufferOffset);
    // Serialize message field [wx]
    bufferOffset = _serializer.float64(obj.wx, buffer, bufferOffset);
    // Serialize message field [wy]
    bufferOffset = _serializer.float64(obj.wy, buffer, bufferOffset);
    // Serialize message field [wz]
    bufferOffset = _serializer.float64(obj.wz, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type update_model_parameter
    let len;
    let data = new update_model_parameter(null);
    // Deserialize message field [b1]
    data.b1 = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [b2]
    data.b2 = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [b3]
    data.b3 = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [b4]
    data.b4 = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [b5]
    data.b5 = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [b6]
    data.b6 = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [b7]
    data.b7 = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [b8]
    data.b8 = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [b9]
    data.b9 = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [wx]
    data.wx = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [wy]
    data.wy = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [wz]
    data.wz = _deserializer.float64(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 96;
  }

  static datatype() {
    // Returns string type for a message object
    return 'dt_message_package/update_model_parameter';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'f19cd3768ebcf6a2a257de25632b78c7';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    float64 b1
    float64 b2
    float64 b3
    float64 b4
    float64 b5
    float64 b6
    float64 b7
    float64 b8
    float64 b9
    float64 wx
    float64 wy
    float64 wz
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new update_model_parameter(null);
    if (msg.b1 !== undefined) {
      resolved.b1 = msg.b1;
    }
    else {
      resolved.b1 = 0.0
    }

    if (msg.b2 !== undefined) {
      resolved.b2 = msg.b2;
    }
    else {
      resolved.b2 = 0.0
    }

    if (msg.b3 !== undefined) {
      resolved.b3 = msg.b3;
    }
    else {
      resolved.b3 = 0.0
    }

    if (msg.b4 !== undefined) {
      resolved.b4 = msg.b4;
    }
    else {
      resolved.b4 = 0.0
    }

    if (msg.b5 !== undefined) {
      resolved.b5 = msg.b5;
    }
    else {
      resolved.b5 = 0.0
    }

    if (msg.b6 !== undefined) {
      resolved.b6 = msg.b6;
    }
    else {
      resolved.b6 = 0.0
    }

    if (msg.b7 !== undefined) {
      resolved.b7 = msg.b7;
    }
    else {
      resolved.b7 = 0.0
    }

    if (msg.b8 !== undefined) {
      resolved.b8 = msg.b8;
    }
    else {
      resolved.b8 = 0.0
    }

    if (msg.b9 !== undefined) {
      resolved.b9 = msg.b9;
    }
    else {
      resolved.b9 = 0.0
    }

    if (msg.wx !== undefined) {
      resolved.wx = msg.wx;
    }
    else {
      resolved.wx = 0.0
    }

    if (msg.wy !== undefined) {
      resolved.wy = msg.wy;
    }
    else {
      resolved.wy = 0.0
    }

    if (msg.wz !== undefined) {
      resolved.wz = msg.wz;
    }
    else {
      resolved.wz = 0.0
    }

    return resolved;
    }
};

module.exports = update_model_parameter;
