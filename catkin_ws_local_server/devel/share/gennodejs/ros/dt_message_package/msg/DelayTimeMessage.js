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

class DelayTimeMessage {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.send_time = null;
      this.recv_time = null;
      this.transfor_time = null;
      this.data_size = null;
    }
    else {
      if (initObj.hasOwnProperty('send_time')) {
        this.send_time = initObj.send_time
      }
      else {
        this.send_time = 0;
      }
      if (initObj.hasOwnProperty('recv_time')) {
        this.recv_time = initObj.recv_time
      }
      else {
        this.recv_time = 0;
      }
      if (initObj.hasOwnProperty('transfor_time')) {
        this.transfor_time = initObj.transfor_time
      }
      else {
        this.transfor_time = 0;
      }
      if (initObj.hasOwnProperty('data_size')) {
        this.data_size = initObj.data_size
      }
      else {
        this.data_size = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type DelayTimeMessage
    // Serialize message field [send_time]
    bufferOffset = _serializer.uint64(obj.send_time, buffer, bufferOffset);
    // Serialize message field [recv_time]
    bufferOffset = _serializer.uint64(obj.recv_time, buffer, bufferOffset);
    // Serialize message field [transfor_time]
    bufferOffset = _serializer.uint64(obj.transfor_time, buffer, bufferOffset);
    // Serialize message field [data_size]
    bufferOffset = _serializer.uint32(obj.data_size, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type DelayTimeMessage
    let len;
    let data = new DelayTimeMessage(null);
    // Deserialize message field [send_time]
    data.send_time = _deserializer.uint64(buffer, bufferOffset);
    // Deserialize message field [recv_time]
    data.recv_time = _deserializer.uint64(buffer, bufferOffset);
    // Deserialize message field [transfor_time]
    data.transfor_time = _deserializer.uint64(buffer, bufferOffset);
    // Deserialize message field [data_size]
    data.data_size = _deserializer.uint32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 28;
  }

  static datatype() {
    // Returns string type for a message object
    return 'dt_message_package/DelayTimeMessage';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '71ff0773ab340c482cfdc5666a8e2ea1';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    uint64 send_time
    uint64 recv_time
    uint64 transfor_time
    uint32 data_size
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new DelayTimeMessage(null);
    if (msg.send_time !== undefined) {
      resolved.send_time = msg.send_time;
    }
    else {
      resolved.send_time = 0
    }

    if (msg.recv_time !== undefined) {
      resolved.recv_time = msg.recv_time;
    }
    else {
      resolved.recv_time = 0
    }

    if (msg.transfor_time !== undefined) {
      resolved.transfor_time = msg.transfor_time;
    }
    else {
      resolved.transfor_time = 0
    }

    if (msg.data_size !== undefined) {
      resolved.data_size = msg.data_size;
    }
    else {
      resolved.data_size = 0
    }

    return resolved;
    }
};

module.exports = DelayTimeMessage;
