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

class model_learner_info {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.system_time = null;
      this.theta_dim = null;
      this.y_dim = null;
      this.theta = null;
      this.phi = null;
      this.sigma = null;
      this.p = null;
      this.k = null;
      this.y = null;
    }
    else {
      if (initObj.hasOwnProperty('system_time')) {
        this.system_time = initObj.system_time
      }
      else {
        this.system_time = 0.0;
      }
      if (initObj.hasOwnProperty('theta_dim')) {
        this.theta_dim = initObj.theta_dim
      }
      else {
        this.theta_dim = 0;
      }
      if (initObj.hasOwnProperty('y_dim')) {
        this.y_dim = initObj.y_dim
      }
      else {
        this.y_dim = 0;
      }
      if (initObj.hasOwnProperty('theta')) {
        this.theta = initObj.theta
      }
      else {
        this.theta = [];
      }
      if (initObj.hasOwnProperty('phi')) {
        this.phi = initObj.phi
      }
      else {
        this.phi = [];
      }
      if (initObj.hasOwnProperty('sigma')) {
        this.sigma = initObj.sigma
      }
      else {
        this.sigma = [];
      }
      if (initObj.hasOwnProperty('p')) {
        this.p = initObj.p
      }
      else {
        this.p = [];
      }
      if (initObj.hasOwnProperty('k')) {
        this.k = initObj.k
      }
      else {
        this.k = [];
      }
      if (initObj.hasOwnProperty('y')) {
        this.y = initObj.y
      }
      else {
        this.y = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type model_learner_info
    // Serialize message field [system_time]
    bufferOffset = _serializer.float64(obj.system_time, buffer, bufferOffset);
    // Serialize message field [theta_dim]
    bufferOffset = _serializer.uint32(obj.theta_dim, buffer, bufferOffset);
    // Serialize message field [y_dim]
    bufferOffset = _serializer.uint32(obj.y_dim, buffer, bufferOffset);
    // Serialize message field [theta]
    bufferOffset = _arraySerializer.float32(obj.theta, buffer, bufferOffset, null);
    // Serialize message field [phi]
    bufferOffset = _arraySerializer.float32(obj.phi, buffer, bufferOffset, null);
    // Serialize message field [sigma]
    bufferOffset = _arraySerializer.float32(obj.sigma, buffer, bufferOffset, null);
    // Serialize message field [p]
    bufferOffset = _arraySerializer.float32(obj.p, buffer, bufferOffset, null);
    // Serialize message field [k]
    bufferOffset = _arraySerializer.float32(obj.k, buffer, bufferOffset, null);
    // Serialize message field [y]
    bufferOffset = _arraySerializer.float32(obj.y, buffer, bufferOffset, null);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type model_learner_info
    let len;
    let data = new model_learner_info(null);
    // Deserialize message field [system_time]
    data.system_time = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [theta_dim]
    data.theta_dim = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [y_dim]
    data.y_dim = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [theta]
    data.theta = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [phi]
    data.phi = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [sigma]
    data.sigma = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [p]
    data.p = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [k]
    data.k = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [y]
    data.y = _arrayDeserializer.float32(buffer, bufferOffset, null)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += 4 * object.theta.length;
    length += 4 * object.phi.length;
    length += 4 * object.sigma.length;
    length += 4 * object.p.length;
    length += 4 * object.k.length;
    length += 4 * object.y.length;
    return length + 40;
  }

  static datatype() {
    // Returns string type for a message object
    return 'dt_message_package/model_learner_info';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'aee39e2615b9283a245814859406f118';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    float64 system_time
    uint32 theta_dim
    uint32 y_dim
    float32[] theta
    float32[] phi
    float32[] sigma
    float32[] p
    float32[] k
    float32[] y
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new model_learner_info(null);
    if (msg.system_time !== undefined) {
      resolved.system_time = msg.system_time;
    }
    else {
      resolved.system_time = 0.0
    }

    if (msg.theta_dim !== undefined) {
      resolved.theta_dim = msg.theta_dim;
    }
    else {
      resolved.theta_dim = 0
    }

    if (msg.y_dim !== undefined) {
      resolved.y_dim = msg.y_dim;
    }
    else {
      resolved.y_dim = 0
    }

    if (msg.theta !== undefined) {
      resolved.theta = msg.theta;
    }
    else {
      resolved.theta = []
    }

    if (msg.phi !== undefined) {
      resolved.phi = msg.phi;
    }
    else {
      resolved.phi = []
    }

    if (msg.sigma !== undefined) {
      resolved.sigma = msg.sigma;
    }
    else {
      resolved.sigma = []
    }

    if (msg.p !== undefined) {
      resolved.p = msg.p;
    }
    else {
      resolved.p = []
    }

    if (msg.k !== undefined) {
      resolved.k = msg.k;
    }
    else {
      resolved.k = []
    }

    if (msg.y !== undefined) {
      resolved.y = msg.y;
    }
    else {
      resolved.y = []
    }

    return resolved;
    }
};

module.exports = model_learner_info;
