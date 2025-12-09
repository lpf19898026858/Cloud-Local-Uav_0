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

class RectMessage {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.x = null;
      this.y = null;
      this.width = null;
      this.heigh = null;
    }
    else {
      if (initObj.hasOwnProperty('x')) {
        this.x = initObj.x
      }
      else {
        this.x = 0;
      }
      if (initObj.hasOwnProperty('y')) {
        this.y = initObj.y
      }
      else {
        this.y = 0;
      }
      if (initObj.hasOwnProperty('width')) {
        this.width = initObj.width
      }
      else {
        this.width = 0;
      }
      if (initObj.hasOwnProperty('heigh')) {
        this.heigh = initObj.heigh
      }
      else {
        this.heigh = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type RectMessage
    // Serialize message field [x]
    bufferOffset = _serializer.uint8(obj.x, buffer, bufferOffset);
    // Serialize message field [y]
    bufferOffset = _serializer.uint8(obj.y, buffer, bufferOffset);
    // Serialize message field [width]
    bufferOffset = _serializer.uint8(obj.width, buffer, bufferOffset);
    // Serialize message field [heigh]
    bufferOffset = _serializer.uint8(obj.heigh, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type RectMessage
    let len;
    let data = new RectMessage(null);
    // Deserialize message field [x]
    data.x = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [y]
    data.y = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [width]
    data.width = _deserializer.uint8(buffer, bufferOffset);
    // Deserialize message field [heigh]
    data.heigh = _deserializer.uint8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 4;
  }

  static datatype() {
    // Returns string type for a message object
    return 'dt_message_package/RectMessage';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'ad662ad72d17ed89cf005104ebfcb16d';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    uint8 x
    uint8 y
    uint8 width
    uint8 heigh
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new RectMessage(null);
    if (msg.x !== undefined) {
      resolved.x = msg.x;
    }
    else {
      resolved.x = 0
    }

    if (msg.y !== undefined) {
      resolved.y = msg.y;
    }
    else {
      resolved.y = 0
    }

    if (msg.width !== undefined) {
      resolved.width = msg.width;
    }
    else {
      resolved.width = 0
    }

    if (msg.heigh !== undefined) {
      resolved.heigh = msg.heigh;
    }
    else {
      resolved.heigh = 0
    }

    return resolved;
    }
};

module.exports = RectMessage;
