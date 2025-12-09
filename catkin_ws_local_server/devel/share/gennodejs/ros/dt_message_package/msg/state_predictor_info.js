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

class state_predictor_info {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.system_time = null;
      this.predict_window = null;
      this.max_predict_data_window = null;
      this.min_predict_data_window = null;
      this.predict_time_dt_x = null;
      this.predict_time_dt_y = null;
      this.predict_time_dt_z = null;
      this.predict_data_x_window = null;
      this.predict_data_y_window = null;
      this.predict_data_z_window = null;
      this.x_event_id = null;
      this.y_event_id = null;
      this.z_event_id = null;
      this.queue_check_error = null;
      this.max_velocity_x = null;
      this.max_velocity_y = null;
      this.max_velocity_z = null;
      this.running_data_x_t = null;
      this.running_data_y_t = null;
      this.running_data_z_t = null;
      this.running_data_x = null;
      this.running_data_y = null;
      this.running_data_z = null;
    }
    else {
      if (initObj.hasOwnProperty('system_time')) {
        this.system_time = initObj.system_time
      }
      else {
        this.system_time = 0.0;
      }
      if (initObj.hasOwnProperty('predict_window')) {
        this.predict_window = initObj.predict_window
      }
      else {
        this.predict_window = 0;
      }
      if (initObj.hasOwnProperty('max_predict_data_window')) {
        this.max_predict_data_window = initObj.max_predict_data_window
      }
      else {
        this.max_predict_data_window = 0;
      }
      if (initObj.hasOwnProperty('min_predict_data_window')) {
        this.min_predict_data_window = initObj.min_predict_data_window
      }
      else {
        this.min_predict_data_window = 0;
      }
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
      if (initObj.hasOwnProperty('predict_data_x_window')) {
        this.predict_data_x_window = initObj.predict_data_x_window
      }
      else {
        this.predict_data_x_window = 0;
      }
      if (initObj.hasOwnProperty('predict_data_y_window')) {
        this.predict_data_y_window = initObj.predict_data_y_window
      }
      else {
        this.predict_data_y_window = 0;
      }
      if (initObj.hasOwnProperty('predict_data_z_window')) {
        this.predict_data_z_window = initObj.predict_data_z_window
      }
      else {
        this.predict_data_z_window = 0;
      }
      if (initObj.hasOwnProperty('x_event_id')) {
        this.x_event_id = initObj.x_event_id
      }
      else {
        this.x_event_id = 0;
      }
      if (initObj.hasOwnProperty('y_event_id')) {
        this.y_event_id = initObj.y_event_id
      }
      else {
        this.y_event_id = 0;
      }
      if (initObj.hasOwnProperty('z_event_id')) {
        this.z_event_id = initObj.z_event_id
      }
      else {
        this.z_event_id = 0;
      }
      if (initObj.hasOwnProperty('queue_check_error')) {
        this.queue_check_error = initObj.queue_check_error
      }
      else {
        this.queue_check_error = 0.0;
      }
      if (initObj.hasOwnProperty('max_velocity_x')) {
        this.max_velocity_x = initObj.max_velocity_x
      }
      else {
        this.max_velocity_x = 0.0;
      }
      if (initObj.hasOwnProperty('max_velocity_y')) {
        this.max_velocity_y = initObj.max_velocity_y
      }
      else {
        this.max_velocity_y = 0.0;
      }
      if (initObj.hasOwnProperty('max_velocity_z')) {
        this.max_velocity_z = initObj.max_velocity_z
      }
      else {
        this.max_velocity_z = 0.0;
      }
      if (initObj.hasOwnProperty('running_data_x_t')) {
        this.running_data_x_t = initObj.running_data_x_t
      }
      else {
        this.running_data_x_t = [];
      }
      if (initObj.hasOwnProperty('running_data_y_t')) {
        this.running_data_y_t = initObj.running_data_y_t
      }
      else {
        this.running_data_y_t = [];
      }
      if (initObj.hasOwnProperty('running_data_z_t')) {
        this.running_data_z_t = initObj.running_data_z_t
      }
      else {
        this.running_data_z_t = [];
      }
      if (initObj.hasOwnProperty('running_data_x')) {
        this.running_data_x = initObj.running_data_x
      }
      else {
        this.running_data_x = [];
      }
      if (initObj.hasOwnProperty('running_data_y')) {
        this.running_data_y = initObj.running_data_y
      }
      else {
        this.running_data_y = [];
      }
      if (initObj.hasOwnProperty('running_data_z')) {
        this.running_data_z = initObj.running_data_z
      }
      else {
        this.running_data_z = [];
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type state_predictor_info
    // Serialize message field [system_time]
    bufferOffset = _serializer.float64(obj.system_time, buffer, bufferOffset);
    // Serialize message field [predict_window]
    bufferOffset = _serializer.uint32(obj.predict_window, buffer, bufferOffset);
    // Serialize message field [max_predict_data_window]
    bufferOffset = _serializer.uint32(obj.max_predict_data_window, buffer, bufferOffset);
    // Serialize message field [min_predict_data_window]
    bufferOffset = _serializer.uint32(obj.min_predict_data_window, buffer, bufferOffset);
    // Serialize message field [predict_time_dt_x]
    bufferOffset = _serializer.float64(obj.predict_time_dt_x, buffer, bufferOffset);
    // Serialize message field [predict_time_dt_y]
    bufferOffset = _serializer.float64(obj.predict_time_dt_y, buffer, bufferOffset);
    // Serialize message field [predict_time_dt_z]
    bufferOffset = _serializer.float64(obj.predict_time_dt_z, buffer, bufferOffset);
    // Serialize message field [predict_data_x_window]
    bufferOffset = _serializer.uint32(obj.predict_data_x_window, buffer, bufferOffset);
    // Serialize message field [predict_data_y_window]
    bufferOffset = _serializer.uint32(obj.predict_data_y_window, buffer, bufferOffset);
    // Serialize message field [predict_data_z_window]
    bufferOffset = _serializer.uint32(obj.predict_data_z_window, buffer, bufferOffset);
    // Serialize message field [x_event_id]
    bufferOffset = _serializer.uint32(obj.x_event_id, buffer, bufferOffset);
    // Serialize message field [y_event_id]
    bufferOffset = _serializer.uint32(obj.y_event_id, buffer, bufferOffset);
    // Serialize message field [z_event_id]
    bufferOffset = _serializer.uint32(obj.z_event_id, buffer, bufferOffset);
    // Serialize message field [queue_check_error]
    bufferOffset = _serializer.float32(obj.queue_check_error, buffer, bufferOffset);
    // Serialize message field [max_velocity_x]
    bufferOffset = _serializer.float32(obj.max_velocity_x, buffer, bufferOffset);
    // Serialize message field [max_velocity_y]
    bufferOffset = _serializer.float32(obj.max_velocity_y, buffer, bufferOffset);
    // Serialize message field [max_velocity_z]
    bufferOffset = _serializer.float32(obj.max_velocity_z, buffer, bufferOffset);
    // Serialize message field [running_data_x_t]
    bufferOffset = _arraySerializer.float32(obj.running_data_x_t, buffer, bufferOffset, null);
    // Serialize message field [running_data_y_t]
    bufferOffset = _arraySerializer.float32(obj.running_data_y_t, buffer, bufferOffset, null);
    // Serialize message field [running_data_z_t]
    bufferOffset = _arraySerializer.float32(obj.running_data_z_t, buffer, bufferOffset, null);
    // Serialize message field [running_data_x]
    bufferOffset = _arraySerializer.float32(obj.running_data_x, buffer, bufferOffset, null);
    // Serialize message field [running_data_y]
    bufferOffset = _arraySerializer.float32(obj.running_data_y, buffer, bufferOffset, null);
    // Serialize message field [running_data_z]
    bufferOffset = _arraySerializer.float32(obj.running_data_z, buffer, bufferOffset, null);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type state_predictor_info
    let len;
    let data = new state_predictor_info(null);
    // Deserialize message field [system_time]
    data.system_time = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [predict_window]
    data.predict_window = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [max_predict_data_window]
    data.max_predict_data_window = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [min_predict_data_window]
    data.min_predict_data_window = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [predict_time_dt_x]
    data.predict_time_dt_x = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [predict_time_dt_y]
    data.predict_time_dt_y = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [predict_time_dt_z]
    data.predict_time_dt_z = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [predict_data_x_window]
    data.predict_data_x_window = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [predict_data_y_window]
    data.predict_data_y_window = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [predict_data_z_window]
    data.predict_data_z_window = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [x_event_id]
    data.x_event_id = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [y_event_id]
    data.y_event_id = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [z_event_id]
    data.z_event_id = _deserializer.uint32(buffer, bufferOffset);
    // Deserialize message field [queue_check_error]
    data.queue_check_error = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [max_velocity_x]
    data.max_velocity_x = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [max_velocity_y]
    data.max_velocity_y = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [max_velocity_z]
    data.max_velocity_z = _deserializer.float32(buffer, bufferOffset);
    // Deserialize message field [running_data_x_t]
    data.running_data_x_t = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [running_data_y_t]
    data.running_data_y_t = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [running_data_z_t]
    data.running_data_z_t = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [running_data_x]
    data.running_data_x = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [running_data_y]
    data.running_data_y = _arrayDeserializer.float32(buffer, bufferOffset, null)
    // Deserialize message field [running_data_z]
    data.running_data_z = _arrayDeserializer.float32(buffer, bufferOffset, null)
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += 4 * object.running_data_x_t.length;
    length += 4 * object.running_data_y_t.length;
    length += 4 * object.running_data_z_t.length;
    length += 4 * object.running_data_x.length;
    length += 4 * object.running_data_y.length;
    length += 4 * object.running_data_z.length;
    return length + 108;
  }

  static datatype() {
    // Returns string type for a message object
    return 'dt_message_package/state_predictor_info';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '8d79ff34b6f1a16be7125f3b0c63da13';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    float64 system_time
    uint32 predict_window
    uint32 max_predict_data_window
    uint32 min_predict_data_window
    float64 predict_time_dt_x
    float64 predict_time_dt_y
    float64 predict_time_dt_z
    uint32 predict_data_x_window
    uint32 predict_data_y_window
    uint32 predict_data_z_window
    uint32 x_event_id
    uint32 y_event_id
    uint32 z_event_id
    float32 queue_check_error
    float32 max_velocity_x
    float32 max_velocity_y
    float32 max_velocity_z
    float32[] running_data_x_t
    float32[] running_data_y_t
    float32[] running_data_z_t
    float32[] running_data_x
    float32[] running_data_y
    float32[] running_data_z
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new state_predictor_info(null);
    if (msg.system_time !== undefined) {
      resolved.system_time = msg.system_time;
    }
    else {
      resolved.system_time = 0.0
    }

    if (msg.predict_window !== undefined) {
      resolved.predict_window = msg.predict_window;
    }
    else {
      resolved.predict_window = 0
    }

    if (msg.max_predict_data_window !== undefined) {
      resolved.max_predict_data_window = msg.max_predict_data_window;
    }
    else {
      resolved.max_predict_data_window = 0
    }

    if (msg.min_predict_data_window !== undefined) {
      resolved.min_predict_data_window = msg.min_predict_data_window;
    }
    else {
      resolved.min_predict_data_window = 0
    }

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

    if (msg.predict_data_x_window !== undefined) {
      resolved.predict_data_x_window = msg.predict_data_x_window;
    }
    else {
      resolved.predict_data_x_window = 0
    }

    if (msg.predict_data_y_window !== undefined) {
      resolved.predict_data_y_window = msg.predict_data_y_window;
    }
    else {
      resolved.predict_data_y_window = 0
    }

    if (msg.predict_data_z_window !== undefined) {
      resolved.predict_data_z_window = msg.predict_data_z_window;
    }
    else {
      resolved.predict_data_z_window = 0
    }

    if (msg.x_event_id !== undefined) {
      resolved.x_event_id = msg.x_event_id;
    }
    else {
      resolved.x_event_id = 0
    }

    if (msg.y_event_id !== undefined) {
      resolved.y_event_id = msg.y_event_id;
    }
    else {
      resolved.y_event_id = 0
    }

    if (msg.z_event_id !== undefined) {
      resolved.z_event_id = msg.z_event_id;
    }
    else {
      resolved.z_event_id = 0
    }

    if (msg.queue_check_error !== undefined) {
      resolved.queue_check_error = msg.queue_check_error;
    }
    else {
      resolved.queue_check_error = 0.0
    }

    if (msg.max_velocity_x !== undefined) {
      resolved.max_velocity_x = msg.max_velocity_x;
    }
    else {
      resolved.max_velocity_x = 0.0
    }

    if (msg.max_velocity_y !== undefined) {
      resolved.max_velocity_y = msg.max_velocity_y;
    }
    else {
      resolved.max_velocity_y = 0.0
    }

    if (msg.max_velocity_z !== undefined) {
      resolved.max_velocity_z = msg.max_velocity_z;
    }
    else {
      resolved.max_velocity_z = 0.0
    }

    if (msg.running_data_x_t !== undefined) {
      resolved.running_data_x_t = msg.running_data_x_t;
    }
    else {
      resolved.running_data_x_t = []
    }

    if (msg.running_data_y_t !== undefined) {
      resolved.running_data_y_t = msg.running_data_y_t;
    }
    else {
      resolved.running_data_y_t = []
    }

    if (msg.running_data_z_t !== undefined) {
      resolved.running_data_z_t = msg.running_data_z_t;
    }
    else {
      resolved.running_data_z_t = []
    }

    if (msg.running_data_x !== undefined) {
      resolved.running_data_x = msg.running_data_x;
    }
    else {
      resolved.running_data_x = []
    }

    if (msg.running_data_y !== undefined) {
      resolved.running_data_y = msg.running_data_y;
    }
    else {
      resolved.running_data_y = []
    }

    if (msg.running_data_z !== undefined) {
      resolved.running_data_z = msg.running_data_z;
    }
    else {
      resolved.running_data_z = []
    }

    return resolved;
    }
};

module.exports = state_predictor_info;
