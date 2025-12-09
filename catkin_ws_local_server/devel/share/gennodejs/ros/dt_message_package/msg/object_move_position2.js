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

class object_move_position2 {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.delay_time_ms = null;
      this.time_stamp_ms = null;
      this.position_x = null;
      this.position_y = null;
      this.position_z = null;
    }
    else {
      if (initObj.hasOwnProperty('delay_time_ms')) {
        this.delay_time_ms = initObj.delay_time_ms
      }
      else {
        this.delay_time_ms = 0.0;
      }
      if (initObj.hasOwnProperty('time_stamp_ms')) {
        this.time_stamp_ms = initObj.time_stamp_ms
      }
      else {
        this.time_stamp_ms = 0.0;
      }
      if (initObj.hasOwnProperty('position_x')) {
        this.position_x = initObj.position_x
      }
      else {
        this.position_x = 0.0;
      }
      if (initObj.hasOwnProperty('position_y')) {
        this.position_y = initObj.position_y
      }
      else {
        this.position_y = 0.0;
      }
      if (initObj.hasOwnProperty('position_z')) {
        this.position_z = initObj.position_z
      }
      else {
        this.position_z = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type object_move_position2
    // Serialize message field [delay_time_ms]
    bufferOffset = _serializer.float64(obj.delay_time_ms, buffer, bufferOffset);
    // Serialize message field [time_stamp_ms]
    bufferOffset = _serializer.float64(obj.time_stamp_ms, buffer, bufferOffset);
    // Serialize message field [position_x]
    bufferOffset = _serializer.float64(obj.position_x, buffer, bufferOffset);
    // Serialize message field [position_y]
    bufferOffset = _serializer.float64(obj.position_y, buffer, bufferOffset);
    // Serialize message field [position_z]
    bufferOffset = _serializer.float64(obj.position_z, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type object_move_position2
    let len;
    let data = new object_move_position2(null);
    // Deserialize message field [delay_time_ms]
    data.delay_time_ms = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [time_stamp_ms]
    data.time_stamp_ms = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [position_x]
    data.position_x = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [position_y]
    data.position_y = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [position_z]
    data.position_z = _deserializer.float64(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 40;
  }

  static datatype() {
    // Returns string type for a message object
    return 'dt_message_package/object_move_position2';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'b303d23d036e66853af159aa720cf3d0';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    float64 delay_time_ms
    float64 time_stamp_ms
    float64 position_x
    float64 position_y
    float64 position_z
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new object_move_position2(null);
    if (msg.delay_time_ms !== undefined) {
      resolved.delay_time_ms = msg.delay_time_ms;
    }
    else {
      resolved.delay_time_ms = 0.0
    }

    if (msg.time_stamp_ms !== undefined) {
      resolved.time_stamp_ms = msg.time_stamp_ms;
    }
    else {
      resolved.time_stamp_ms = 0.0
    }

    if (msg.position_x !== undefined) {
      resolved.position_x = msg.position_x;
    }
    else {
      resolved.position_x = 0.0
    }

    if (msg.position_y !== undefined) {
      resolved.position_y = msg.position_y;
    }
    else {
      resolved.position_y = 0.0
    }

    if (msg.position_z !== undefined) {
      resolved.position_z = msg.position_z;
    }
    else {
      resolved.position_z = 0.0
    }

    return resolved;
    }
};

module.exports = object_move_position2;
