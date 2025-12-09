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

class TrajectoryPredictionMessage {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.prediction_x = null;
      this.prediction_y = null;
      this.prediction_z = null;
    }
    else {
      if (initObj.hasOwnProperty('prediction_x')) {
        this.prediction_x = initObj.prediction_x
      }
      else {
        this.prediction_x = [];
      }
      if (initObj.hasOwnProperty('prediction_y')) {
        this.prediction_y = initObj.prediction_y
      }
      else {
        this.prediction_y = [];
      }
      if (initObj.hasOwnProperty('prediction_z')) {
        this.prediction_z = initObj.prediction_z
      }
      else {
        this.prediction_z = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type TrajectoryPredictionMessage
    // Serialize message field [prediction_x]
    bufferOffset = _arraySerializer.float32(obj.prediction_x, buffer, bufferOffset, null);
    // Serialize message field [prediction_y]
    bufferOffset = _arraySerializer.float32(obj.prediction_y, buffer, bufferOffset, null);
    // Serialize message field [prediction_z]
    bufferOffset = _arraySerializer.float32(obj.prediction_z, buffer, bufferOffset, null);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type TrajectoryPredictionMessage
    let len;
    let data = new TrajectoryPredictionMessage(null);
    // Deserialize message field [prediction_x]
    data.prediction_x = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [prediction_y]
    data.prediction_y = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [prediction_z]
    data.prediction_z = _arrayDeserializer.float32(buffer, bufferOffset, null)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += 4 * object.prediction_x.length;
    length += 4 * object.prediction_y.length;
    length += 4 * object.prediction_z.length;
    return length + 12;
  }

  static datatype() {
    // Returns string type for a message object
    return 'dt_message_package/TrajectoryPredictionMessage';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '275b377334caa27ad247f02a8250e982';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    float32[] prediction_x
    float32[] prediction_y
    float32[] prediction_z
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new TrajectoryPredictionMessage(null);
    if (msg.prediction_x !== undefined) {
      resolved.prediction_x = msg.prediction_x;
    }
    else {
      resolved.prediction_x = []
    }

    if (msg.prediction_y !== undefined) {
      resolved.prediction_y = msg.prediction_y;
    }
    else {
      resolved.prediction_y = []
    }

    if (msg.prediction_z !== undefined) {
      resolved.prediction_z = msg.prediction_z;
    }
    else {
      resolved.prediction_z = []
    }

    return resolved;
    }
};

module.exports = TrajectoryPredictionMessage;
