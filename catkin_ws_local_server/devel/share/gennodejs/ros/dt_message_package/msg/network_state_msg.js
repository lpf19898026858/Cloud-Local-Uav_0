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

class network_state_msg {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.connection_state = null;
      this.work_state = null;
    }
    else {
      if (initObj.hasOwnProperty('connection_state')) {
        this.connection_state = initObj.connection_state
      }
      else {
        this.connection_state = '';
      }
      if (initObj.hasOwnProperty('work_state')) {
        this.work_state = initObj.work_state
      }
      else {
        this.work_state = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type network_state_msg
    // Serialize message field [connection_state]
    bufferOffset = _serializer.string(obj.connection_state, buffer, bufferOffset);
    // Serialize message field [work_state]
    bufferOffset = _serializer.string(obj.work_state, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type network_state_msg
    let len;
    let data = new network_state_msg(null);
    // Deserialize message field [connection_state]
    data.connection_state = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [work_state]
    data.work_state = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.connection_state);
    length += _getByteLength(object.work_state);
    return length + 8;
  }

  static datatype() {
    // Returns string type for a message object
    return 'dt_message_package/network_state_msg';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '67b7a2efd7928aa876d0b1978f584cef';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    string connection_state
    string work_state
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new network_state_msg(null);
    if (msg.connection_state !== undefined) {
      resolved.connection_state = msg.connection_state;
    }
    else {
      resolved.connection_state = ''
    }

    if (msg.work_state !== undefined) {
      resolved.work_state = msg.work_state;
    }
    else {
      resolved.work_state = ''
    }

    return resolved;
    }
};

module.exports = network_state_msg;
