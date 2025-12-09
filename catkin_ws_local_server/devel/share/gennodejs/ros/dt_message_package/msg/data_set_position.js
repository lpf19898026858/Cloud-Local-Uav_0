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

class data_set_position {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.send_times = null;
      this.recv_times = null;
      this.position_x = null;
      this.position_y = null;
      this.position_z = null;
    }
    else {
      if (initObj.hasOwnProperty('send_times')) {
        this.send_times = initObj.send_times
      }
      else {
        this.send_times = 0.0;
      }
      if (initObj.hasOwnProperty('recv_times')) {
        this.recv_times = initObj.recv_times
      }
      else {
        this.recv_times = 0.0;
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
    // Serializes a message object of type data_set_position
    // Serialize message field [send_times]
    bufferOffset = _serializer.float64(obj.send_times, buffer, bufferOffset);
    // Serialize message field [recv_times]
    bufferOffset = _serializer.float64(obj.recv_times, buffer, bufferOffset);
    // Serialize message field [position_x]
    bufferOffset = _serializer.float64(obj.position_x, buffer, bufferOffset);
    // Serialize message field [position_y]
    bufferOffset = _serializer.float64(obj.position_y, buffer, bufferOffset);
    // Serialize message field [position_z]
    bufferOffset = _serializer.float64(obj.position_z, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type data_set_position
    let len;
    let data = new data_set_position(null);
    // Deserialize message field [send_times]
    data.send_times = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [recv_times]
    data.recv_times = _deserializer.float64(buffer, bufferOffset);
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
    return 'dt_message_package/data_set_position';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '89715c3b1f1ef97cbdfe037f853ee061';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    float64 send_times
    float64 recv_times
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
    const resolved = new data_set_position(null);
    if (msg.send_times !== undefined) {
      resolved.send_times = msg.send_times;
    }
    else {
      resolved.send_times = 0.0
    }

    if (msg.recv_times !== undefined) {
      resolved.recv_times = msg.recv_times;
    }
    else {
      resolved.recv_times = 0.0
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

module.exports = data_set_position;
