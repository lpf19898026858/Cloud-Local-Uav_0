// Auto-generated. Do not edit!

// (in-package cloud_common.msg)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------

class socket_data_packet_msg {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.data_packet_from = null;
      this.data_packet_to = null;
      this.data_packet_type = null;
      this.data = null;
    }
    else {
      if (initObj.hasOwnProperty('data_packet_from')) {
        this.data_packet_from = initObj.data_packet_from
      }
      else {
        this.data_packet_from = 0;
      }
      if (initObj.hasOwnProperty('data_packet_to')) {
        this.data_packet_to = initObj.data_packet_to
      }
      else {
        this.data_packet_to = 0;
      }
      if (initObj.hasOwnProperty('data_packet_type')) {
        this.data_packet_type = initObj.data_packet_type
      }
      else {
        this.data_packet_type = 0;
      }
      if (initObj.hasOwnProperty('data')) {
        this.data = initObj.data
      }
      else {
        this.data = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type socket_data_packet_msg
    // Serialize message field [data_packet_from]
    bufferOffset = _serializer.uint8(obj.data_packet_from, buffer, bufferOffset);
    // Serialize message field [data_packet_to]
    bufferOffset = _serializer.uint8(obj.data_packet_to, buffer, bufferOffset);
    // Serialize message field [data_packet_type]
    bufferOffset = _serializer.uint8(obj.data_packet_type, buffer, bufferOffset);
    // Serialize message field [data]
    bufferOffset = _serializer.string(obj.data, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type socket_data_packet_msg
    let len;
    let data = new socket_data_packet_msg(null);
    // Deserialize message field [data_packet_from]
    data.data_packet_from = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [data_packet_to]
    data.data_packet_to = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [data_packet_type]
    data.data_packet_type = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [data]
    data.data = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.data);
    return length + 7;
  }

  static datatype() {
    // Returns string type for a message object
    return 'cloud_common/socket_data_packet_msg';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '82652981ef2f468db82c89de2c9f98b6';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    uint8 data_packet_from
    uint8 data_packet_to
    uint8 data_packet_type
    string data
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new socket_data_packet_msg(null);
    if (msg.data_packet_from !== undefined) {
      resolved.data_packet_from = msg.data_packet_from;
    }
    else {
      resolved.data_packet_from = 0
    }

    if (msg.data_packet_to !== undefined) {
      resolved.data_packet_to = msg.data_packet_to;
    }
    else {
      resolved.data_packet_to = 0
    }

    if (msg.data_packet_type !== undefined) {
      resolved.data_packet_type = msg.data_packet_type;
    }
    else {
      resolved.data_packet_type = 0
    }

    if (msg.data !== undefined) {
      resolved.data = msg.data;
    }
    else {
      resolved.data = ''
    }

    return resolved;
    }
};

module.exports = socket_data_packet_msg;
