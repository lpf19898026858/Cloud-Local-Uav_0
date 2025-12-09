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

class TrackInformation {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.tracker_x = null;
      this.tracker_y = null;
      this.tracker_width = null;
      this.tracker_heigh = null;
      this.tracker_area = null;
      this.origin_width = null;
      this.origin_heigh = null;
      this.origin_area = null;
    }
    else {
      if (initObj.hasOwnProperty('tracker_x')) {
        this.tracker_x = initObj.tracker_x
      }
      else {
        this.tracker_x = 0;
      }
      if (initObj.hasOwnProperty('tracker_y')) {
        this.tracker_y = initObj.tracker_y
      }
      else {
        this.tracker_y = 0;
      }
      if (initObj.hasOwnProperty('tracker_width')) {
        this.tracker_width = initObj.tracker_width
      }
      else {
        this.tracker_width = 0;
      }
      if (initObj.hasOwnProperty('tracker_heigh')) {
        this.tracker_heigh = initObj.tracker_heigh
      }
      else {
        this.tracker_heigh = 0;
      }
      if (initObj.hasOwnProperty('tracker_area')) {
        this.tracker_area = initObj.tracker_area
      }
      else {
        this.tracker_area = 0;
      }
      if (initObj.hasOwnProperty('origin_width')) {
        this.origin_width = initObj.origin_width
      }
      else {
        this.origin_width = 0;
      }
      if (initObj.hasOwnProperty('origin_heigh')) {
        this.origin_heigh = initObj.origin_heigh
      }
      else {
        this.origin_heigh = 0;
      }
      if (initObj.hasOwnProperty('origin_area')) {
        this.origin_area = initObj.origin_area
      }
      else {
        this.origin_area = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type TrackInformation
    // Serialize message field [tracker_x]
    bufferOffset = _serializer.uint32(obj.tracker_x, buffer, bufferOffset);
    // Serialize message field [tracker_y]
    bufferOffset = _serializer.uint32(obj.tracker_y, buffer, bufferOffset);
    // Serialize message field [tracker_width]
    bufferOffset = _serializer.uint32(obj.tracker_width, buffer, bufferOffset);
    // Serialize message field [tracker_heigh]
    bufferOffset = _serializer.uint32(obj.tracker_heigh, buffer, bufferOffset);
    // Serialize message field [tracker_area]
    bufferOffset = _serializer.uint32(obj.tracker_area, buffer, bufferOffset);
    // Serialize message field [origin_width]
    bufferOffset = _serializer.uint32(obj.origin_width, buffer, bufferOffset);
    // Serialize message field [origin_heigh]
    bufferOffset = _serializer.uint32(obj.origin_heigh, buffer, bufferOffset);
    // Serialize message field [origin_area]
    bufferOffset = _serializer.uint32(obj.origin_area, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type TrackInformation
    let len;
    let data = new TrackInformation(null);
    // Deserialize message field [tracker_x]
    data.tracker_x = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [tracker_y]
    data.tracker_y = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [tracker_width]
    data.tracker_width = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [tracker_heigh]
    data.tracker_heigh = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [tracker_area]
    data.tracker_area = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [origin_width]
    data.origin_width = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [origin_heigh]
    data.origin_heigh = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [origin_area]
    data.origin_area = _deserializer.uint32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 32;
  }

  static datatype() {
    // Returns string type for a message object
    return 'dt_message_package/TrackInformation';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'b6fadc05d9069d349fbeaabd8f51c6d1';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    uint32 tracker_x
    uint32 tracker_y
    uint32 tracker_width
    uint32 tracker_heigh
    uint32 tracker_area
    uint32 origin_width
    uint32 origin_heigh
    uint32 origin_area
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new TrackInformation(null);
    if (msg.tracker_x !== undefined) {
      resolved.tracker_x = msg.tracker_x;
    }
    else {
      resolved.tracker_x = 0
    }

    if (msg.tracker_y !== undefined) {
      resolved.tracker_y = msg.tracker_y;
    }
    else {
      resolved.tracker_y = 0
    }

    if (msg.tracker_width !== undefined) {
      resolved.tracker_width = msg.tracker_width;
    }
    else {
      resolved.tracker_width = 0
    }

    if (msg.tracker_heigh !== undefined) {
      resolved.tracker_heigh = msg.tracker_heigh;
    }
    else {
      resolved.tracker_heigh = 0
    }

    if (msg.tracker_area !== undefined) {
      resolved.tracker_area = msg.tracker_area;
    }
    else {
      resolved.tracker_area = 0
    }

    if (msg.origin_width !== undefined) {
      resolved.origin_width = msg.origin_width;
    }
    else {
      resolved.origin_width = 0
    }

    if (msg.origin_heigh !== undefined) {
      resolved.origin_heigh = msg.origin_heigh;
    }
    else {
      resolved.origin_heigh = 0
    }

    if (msg.origin_area !== undefined) {
      resolved.origin_area = msg.origin_area;
    }
    else {
      resolved.origin_area = 0
    }

    return resolved;
    }
};

module.exports = TrackInformation;
