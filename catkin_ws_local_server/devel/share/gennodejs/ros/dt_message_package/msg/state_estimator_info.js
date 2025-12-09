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

class state_estimator_info {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.system_time = null;
      this.state_dim = null;
      this.observe_dim = null;
      this.input_dim = null;
      this.model_err = null;
      this.measure_err = null;
      this.X = null;
      this.X_Predict = null;
      this.A = null;
      this.B = null;
      this.U = null;
      this.Y = null;
      this.H = null;
      this.P = null;
      this.K = null;
      this.Q = null;
      this.R = null;
    }
    else {
      if (initObj.hasOwnProperty('system_time')) {
        this.system_time = initObj.system_time
      }
      else {
        this.system_time = 0.0;
      }
      if (initObj.hasOwnProperty('state_dim')) {
        this.state_dim = initObj.state_dim
      }
      else {
        this.state_dim = 0;
      }
      if (initObj.hasOwnProperty('observe_dim')) {
        this.observe_dim = initObj.observe_dim
      }
      else {
        this.observe_dim = 0;
      }
      if (initObj.hasOwnProperty('input_dim')) {
        this.input_dim = initObj.input_dim
      }
      else {
        this.input_dim = 0;
      }
      if (initObj.hasOwnProperty('model_err')) {
        this.model_err = initObj.model_err
      }
      else {
        this.model_err = 0.0;
      }
      if (initObj.hasOwnProperty('measure_err')) {
        this.measure_err = initObj.measure_err
      }
      else {
        this.measure_err = 0.0;
      }
      if (initObj.hasOwnProperty('X')) {
        this.X = initObj.X
      }
      else {
        this.X = [];
      }
      if (initObj.hasOwnProperty('X_Predict')) {
        this.X_Predict = initObj.X_Predict
      }
      else {
        this.X_Predict = [];
      }
      if (initObj.hasOwnProperty('A')) {
        this.A = initObj.A
      }
      else {
        this.A = [];
      }
      if (initObj.hasOwnProperty('B')) {
        this.B = initObj.B
      }
      else {
        this.B = [];
      }
      if (initObj.hasOwnProperty('U')) {
        this.U = initObj.U
      }
      else {
        this.U = [];
      }
      if (initObj.hasOwnProperty('Y')) {
        this.Y = initObj.Y
      }
      else {
        this.Y = [];
      }
      if (initObj.hasOwnProperty('H')) {
        this.H = initObj.H
      }
      else {
        this.H = [];
      }
      if (initObj.hasOwnProperty('P')) {
        this.P = initObj.P
      }
      else {
        this.P = [];
      }
      if (initObj.hasOwnProperty('K')) {
        this.K = initObj.K
      }
      else {
        this.K = [];
      }
      if (initObj.hasOwnProperty('Q')) {
        this.Q = initObj.Q
      }
      else {
        this.Q = [];
      }
      if (initObj.hasOwnProperty('R')) {
        this.R = initObj.R
      }
      else {
        this.R = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type state_estimator_info
    // Serialize message field [system_time]
    bufferOffset = _serializer.float64(obj.system_time, buffer, bufferOffset);
    // Serialize message field [state_dim]
    bufferOffset = _serializer.uint32(obj.state_dim, buffer, bufferOffset);
    // Serialize message field [observe_dim]
    bufferOffset = _serializer.uint32(obj.observe_dim, buffer, bufferOffset);
    // Serialize message field [input_dim]
    bufferOffset = _serializer.uint32(obj.input_dim, buffer, bufferOffset);
    // Serialize message field [model_err]
    bufferOffset = _serializer.float32(obj.model_err, buffer, bufferOffset);
    // Serialize message field [measure_err]
    bufferOffset = _serializer.float32(obj.measure_err, buffer, bufferOffset);
    // Serialize message field [X]
    bufferOffset = _arraySerializer.float32(obj.X, buffer, bufferOffset, null);
    // Serialize message field [X_Predict]
    bufferOffset = _arraySerializer.float32(obj.X_Predict, buffer, bufferOffset, null);
    // Serialize message field [A]
    bufferOffset = _arraySerializer.float32(obj.A, buffer, bufferOffset, null);
    // Serialize message field [B]
    bufferOffset = _arraySerializer.float32(obj.B, buffer, bufferOffset, null);
    // Serialize message field [U]
    bufferOffset = _arraySerializer.float32(obj.U, buffer, bufferOffset, null);
    // Serialize message field [Y]
    bufferOffset = _arraySerializer.float32(obj.Y, buffer, bufferOffset, null);
    // Serialize message field [H]
    bufferOffset = _arraySerializer.float32(obj.H, buffer, bufferOffset, null);
    // Serialize message field [P]
    bufferOffset = _arraySerializer.float32(obj.P, buffer, bufferOffset, null);
    // Serialize message field [K]
    bufferOffset = _arraySerializer.float32(obj.K, buffer, bufferOffset, null);
    // Serialize message field [Q]
    bufferOffset = _arraySerializer.float32(obj.Q, buffer, bufferOffset, null);
    // Serialize message field [R]
    bufferOffset = _arraySerializer.float32(obj.R, buffer, bufferOffset, null);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type state_estimator_info
    let len;
    let data = new state_estimator_info(null);
    // Deserialize message field [system_time]
    data.system_time = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [state_dim]
    data.state_dim = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [observe_dim]
    data.observe_dim = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [input_dim]
    data.input_dim = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [model_err]
    data.model_err = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [measure_err]
    data.measure_err = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [X]
    data.X = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [X_Predict]
    data.X_Predict = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [A]
    data.A = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [B]
    data.B = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [U]
    data.U = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [Y]
    data.Y = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [H]
    data.H = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [P]
    data.P = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [K]
    data.K = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [Q]
    data.Q = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [R]
    data.R = _arrayDeserializer.float32(buffer, bufferOffset, null)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += 4 * object.X.length;
    length += 4 * object.X_Predict.length;
    length += 4 * object.A.length;
    length += 4 * object.B.length;
    length += 4 * object.U.length;
    length += 4 * object.Y.length;
    length += 4 * object.H.length;
    length += 4 * object.P.length;
    length += 4 * object.K.length;
    length += 4 * object.Q.length;
    length += 4 * object.R.length;
    return length + 72;
  }

  static datatype() {
    // Returns string type for a message object
    return 'dt_message_package/state_estimator_info';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '52a885b35ac75c711c9676cb3ba885dc';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    float64 system_time
    uint32 state_dim
    uint32 observe_dim
    uint32 input_dim
    float32 model_err
    float32 measure_err
    float32[] X
    float32[] X_Predict
    float32[] A
    float32[] B
    float32[] U
    float32[] Y
    float32[] H
    float32[] P
    float32[] K
    float32[] Q
    float32[] R
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new state_estimator_info(null);
    if (msg.system_time !== undefined) {
      resolved.system_time = msg.system_time;
    }
    else {
      resolved.system_time = 0.0
    }

    if (msg.state_dim !== undefined) {
      resolved.state_dim = msg.state_dim;
    }
    else {
      resolved.state_dim = 0
    }

    if (msg.observe_dim !== undefined) {
      resolved.observe_dim = msg.observe_dim;
    }
    else {
      resolved.observe_dim = 0
    }

    if (msg.input_dim !== undefined) {
      resolved.input_dim = msg.input_dim;
    }
    else {
      resolved.input_dim = 0
    }

    if (msg.model_err !== undefined) {
      resolved.model_err = msg.model_err;
    }
    else {
      resolved.model_err = 0.0
    }

    if (msg.measure_err !== undefined) {
      resolved.measure_err = msg.measure_err;
    }
    else {
      resolved.measure_err = 0.0
    }

    if (msg.X !== undefined) {
      resolved.X = msg.X;
    }
    else {
      resolved.X = []
    }

    if (msg.X_Predict !== undefined) {
      resolved.X_Predict = msg.X_Predict;
    }
    else {
      resolved.X_Predict = []
    }

    if (msg.A !== undefined) {
      resolved.A = msg.A;
    }
    else {
      resolved.A = []
    }

    if (msg.B !== undefined) {
      resolved.B = msg.B;
    }
    else {
      resolved.B = []
    }

    if (msg.U !== undefined) {
      resolved.U = msg.U;
    }
    else {
      resolved.U = []
    }

    if (msg.Y !== undefined) {
      resolved.Y = msg.Y;
    }
    else {
      resolved.Y = []
    }

    if (msg.H !== undefined) {
      resolved.H = msg.H;
    }
    else {
      resolved.H = []
    }

    if (msg.P !== undefined) {
      resolved.P = msg.P;
    }
    else {
      resolved.P = []
    }

    if (msg.K !== undefined) {
      resolved.K = msg.K;
    }
    else {
      resolved.K = []
    }

    if (msg.Q !== undefined) {
      resolved.Q = msg.Q;
    }
    else {
      resolved.Q = []
    }

    if (msg.R !== undefined) {
      resolved.R = msg.R;
    }
    else {
      resolved.R = []
    }

    return resolved;
    }
};

module.exports = state_estimator_info;
