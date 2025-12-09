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

class object_predict_position {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.current_time = null;
      this.current_position_x = null;
      this.current_position_y = null;
      this.current_position_z = null;
      this.times = null;
      this.position_xs = null;
      this.position_ys = null;
      this.position_zs = null;
    }
    else {
      if (initObj.hasOwnProperty('current_time')) {
        this.current_time = initObj.current_time
      }
      else {
        this.current_time = 0.0;
      }
      if (initObj.hasOwnProperty('current_position_x')) {
        this.current_position_x = initObj.current_position_x
      }
      else {
        this.current_position_x = 0.0;
      }
      if (initObj.hasOwnProperty('current_position_y')) {
        this.current_position_y = initObj.current_position_y
      }
      else {
        this.current_position_y = 0.0;
      }
      if (initObj.hasOwnProperty('current_position_z')) {
        this.current_position_z = initObj.current_position_z
      }
      else {
        this.current_position_z = 0.0;
      }
      if (initObj.hasOwnProperty('times')) {
        this.times = initObj.times
      }
      else {
        this.times = [];
      }
      if (initObj.hasOwnProperty('position_xs')) {
        this.position_xs = initObj.position_xs
      }
      else {
        this.position_xs = [];
      }
      if (initObj.hasOwnProperty('position_ys')) {
        this.position_ys = initObj.position_ys
      }
      else {
        this.position_ys = [];
      }
      if (initObj.hasOwnProperty('position_zs')) {
        this.position_zs = initObj.position_zs
      }
      else {
        this.position_zs = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type object_predict_position
    // Serialize message field [current_time]
    bufferOffset = _serializer.float64(obj.current_time, buffer, bufferOffset);
    // Serialize message field [current_position_x]
    bufferOffset = _serializer.float32(obj.current_position_x, buffer, bufferOffset);
    // Serialize message field [current_position_y]
    bufferOffset = _serializer.float32(obj.current_position_y, buffer, bufferOffset);
    // Serialize message field [current_position_z]
    bufferOffset = _serializer.float32(obj.current_position_z, buffer, bufferOffset);
    // Serialize message field [times]
    bufferOffset = _arraySerializer.float32(obj.times, buffer, bufferOffset, null);
    // Serialize message field [position_xs]
    bufferOffset = _arraySerializer.float32(obj.position_xs, buffer, bufferOffset, null);
    // Serialize message field [position_ys]
    bufferOffset = _arraySerializer.float32(obj.position_ys, buffer, bufferOffset, null);
    // Serialize message field [position_zs]
    bufferOffset = _arraySerializer.float32(obj.position_zs, buffer, bufferOffset, null);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type object_predict_position
    let len;
    let data = new object_predict_position(null);
    // Deserialize message field [current_time]
    data.current_time = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [current_position_x]
    data.current_position_x = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [current_position_y]
    data.current_position_y = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [current_position_z]
    data.current_position_z = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [times]
    data.times = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [position_xs]
    data.position_xs = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [position_ys]
    data.position_ys = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [position_zs]
    data.position_zs = _arrayDeserializer.float32(buffer, bufferOffset, null)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += 4 * object.times.length;
    length += 4 * object.position_xs.length;
    length += 4 * object.position_ys.length;
    length += 4 * object.position_zs.length;
    return length + 36;
  }

  static datatype() {
    // Returns string type for a message object
    return 'dt_message_package/object_predict_position';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '982638b86ba73156a9040b48f5ac0627';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    float64 current_time
    float32 current_position_x
    float32 current_position_y
    float32 current_position_z
    float32[] times
    float32[] position_xs
    float32[] position_ys
    float32[] position_zs
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new object_predict_position(null);
    if (msg.current_time !== undefined) {
      resolved.current_time = msg.current_time;
    }
    else {
      resolved.current_time = 0.0
    }

    if (msg.current_position_x !== undefined) {
      resolved.current_position_x = msg.current_position_x;
    }
    else {
      resolved.current_position_x = 0.0
    }

    if (msg.current_position_y !== undefined) {
      resolved.current_position_y = msg.current_position_y;
    }
    else {
      resolved.current_position_y = 0.0
    }

    if (msg.current_position_z !== undefined) {
      resolved.current_position_z = msg.current_position_z;
    }
    else {
      resolved.current_position_z = 0.0
    }

    if (msg.times !== undefined) {
      resolved.times = msg.times;
    }
    else {
      resolved.times = []
    }

    if (msg.position_xs !== undefined) {
      resolved.position_xs = msg.position_xs;
    }
    else {
      resolved.position_xs = []
    }

    if (msg.position_ys !== undefined) {
      resolved.position_ys = msg.position_ys;
    }
    else {
      resolved.position_ys = []
    }

    if (msg.position_zs !== undefined) {
      resolved.position_zs = msg.position_zs;
    }
    else {
      resolved.position_zs = []
    }

    return resolved;
    }
};

module.exports = object_predict_position;
