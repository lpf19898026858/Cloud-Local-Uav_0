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

class predict_time_dt {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.predict_time_dt_x = null;
      this.predict_time_dt_y = null;
      this.predict_time_dt_z = null;
    }
    else {
      if (initObj.hasOwnProperty('predict_time_dt_x')) {
        this.predict_time_dt_x = initObj.predict_time_dt_x
      }
      else {
        this.predict_time_dt_x = 0.0;
      }
      if (initObj.hasOwnProperty('predict_time_dt_y')) {
        this.predict_time_dt_y = initObj.predict_time_dt_y
      }
      else {
        this.predict_time_dt_y = 0.0;
      }
      if (initObj.hasOwnProperty('predict_time_dt_z')) {
        this.predict_time_dt_z = initObj.predict_time_dt_z
      }
      else {
        this.predict_time_dt_z = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type predict_time_dt
    // Serialize message field [predict_time_dt_x]
    bufferOffset = _serializer.float64(obj.predict_time_dt_x, buffer, bufferOffset);
    // Serialize message field [predict_time_dt_y]
    bufferOffset = _serializer.float64(obj.predict_time_dt_y, buffer, bufferOffset);
    // Serialize message field [predict_time_dt_z]
    bufferOffset = _serializer.float64(obj.predict_time_dt_z, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type predict_time_dt
    let len;
    let data = new predict_time_dt(null);
    // Deserialize message field [predict_time_dt_x]
    data.predict_time_dt_x = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [predict_time_dt_y]
    data.predict_time_dt_y = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [predict_time_dt_z]
    data.predict_time_dt_z = _deserializer.float64(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 24;
  }

  static datatype() {
    // Returns string type for a message object
    return 'dt_message_package/predict_time_dt';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'f7f5d58fcd7eb569868179e0708f3c22';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    float64 predict_time_dt_x
    float64 predict_time_dt_y
    float64 predict_time_dt_z
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new predict_time_dt(null);
    if (msg.predict_time_dt_x !== undefined) {
      resolved.predict_time_dt_x = msg.predict_time_dt_x;
    }
    else {
      resolved.predict_time_dt_x = 0.0
    }

    if (msg.predict_time_dt_y !== undefined) {
      resolved.predict_time_dt_y = msg.predict_time_dt_y;
    }
    else {
      resolved.predict_time_dt_y = 0.0
    }

    if (msg.predict_time_dt_z !== undefined) {
      resolved.predict_time_dt_z = msg.predict_time_dt_z;
    }
    else {
      resolved.predict_time_dt_z = 0.0
    }

    return resolved;
    }
};

module.exports = predict_time_dt;
