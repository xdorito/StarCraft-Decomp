// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class steam.$Controller extends hl.Class {
  var MAX_SINGLE_PULSE_TIME: Int;
  var connectedControllers: other;

  dynamic function __constructor__(_: Function) {
    this.min_analog_value = $Math.NaN;
    this.max_analog_value = $Math.NaN;
    this.max_origins = -1;
    this.max_digital_actions = -1;
    this.max_analog_actions = -1;
    this.max_controllers = -1;
    this.active = false;
    this.customTrace = CustomTrace;
    // init@16237
    this.init();
  }
}

class steam.Controller {
  var MAX_CONTROLLERS: Int;
  var MAX_ANALOG_ACTIONS: Int;
  var MAX_DIGITAL_ACTIONS: Int;
  var MAX_ORIGINS: Int;
  var MAX_ANALOG_VALUE: Float;
  var MIN_ANALOG_VALUE: Float;
  var active: Bool;
  var customTrace: Function;
  var max_controllers: Int;
  var max_analog_actions: Int;
  var max_digital_actions: Int;
  var max_origins: Int;
  var max_analog_value: Float;
  var min_analog_value: Float;
  static var MAX_SINGLE_PULSE_TIME: Int;
  static var connectedControllers: other;

  static function __constructor__(CustomTrace: steam.Controller, _: Function) {
    this.min_analog_value = $Math.NaN;
    this.max_analog_value = $Math.NaN;
    this.max_origins = -1;
    this.max_digital_actions = -1;
    this.max_analog_actions = -1;
    this.max_controllers = -1;
    this.active = false;
    this.customTrace = CustomTrace;
    // init@16237
    this.init();
  }

  function activateActionSet(actionSet: Int, _: Int) {
    if (!this.active) {
      return;
    }
    // activate_action_set@42026
    activate_action_set(controller, actionSet);
  }

  function getCurrentActionSet(_: Int): Int {
    if (!this.active) {
      return -1;
    }
    // get_current_action_set@42027
    return get_current_action_set(controller);
  }

  function getActionSetHandle(_: <none>): Int {
    if (!this.active) {
      return -1;
    }
    // toUtf8@11
    // get_action_set_handle@42028
    return get_action_set_handle(name.toUtf8());
  }

  function getAnalogActionData(action: Int, data: Int, _: steam.ControllerAnalogActionData): steam.ControllerAnalogActionData {
    if (data == null) {
      data = new steam.ControllerAnalogActionData@10052();
    }
    if (!this.active) {
      return data;
    }
    // get_analog_action_data@42029
    get_analog_action_data(controller, action, data);
    return data;
  }

  function getAnalogActionHandle(_: <none>): Int {
    if (!this.active) {
      return -1;
    }
    // toUtf8@11
    // get_analog_action_handle@42031
    return get_analog_action_handle(name.toUtf8());
  }

  function getAnalogActionOrigins(actionSet: Int, action: Int, originsOut: Int, _: hl.types.ArrayBytes_Int): Int {
    if (!this.active) {
      return -1;
    }
    // get_analog_action_origins@42016
    var a = get_analog_action_origins(controller, actionSet, action);
    if (a == null) {
      return 0;
    }
    if (originsOut != null) {
      while (a.length > 0) {
        var i = 0;
        i++;
        if (originsOut.length <= i) {
          // __expand@332
          originsOut.__expand(i);
        }
        originsOut.bytes[i << 2] = a[i];
      }
    }
    return a.length;
  }

  function getConnectedControllers(): hl.types.ArrayBytes_Int {
    if (!this.active) {
      // alloc_bytes@14396
      // allocI32@53
      return allocI32(alloc_bytes(0), 0);
    }
    // get_connected_controllers@42013
    steam.$Controller.connectedControllers = get_connected_controllers(steam.$Controller.connectedControllers);
    // alloc_bytes@14396
    // allocI32@53
    while (steam.$Controller.connectedControllers.length > 0) {
      var idx = steam.$Controller.connectedControllers[0];
      0++;
      if (0 <= idx) {
        // push@302
      }
    }
    return allocI32(alloc_bytes(0), 0);
  }

  function getDigitalActionData(action: Int, _: Int): Int {
    if (!this.active) {
      // _hx_new@42045
      return _hx_new(0);
    }
    // get_digital_action_data@42032
    // _hx_new@42045
    return _hx_new(get_digital_action_data(controller, action));
  }

  function getDigitalActionHandle(_: <none>): Int {
    if (!this.active) {
      return -1;
    }
    // toUtf8@11
    // get_digital_action_handle@42033
    return get_digital_action_handle(name.toUtf8());
  }

  function getDigitalActionOrigins(actionSet: Int, action: Int, originsOut: Int, _: hl.types.ArrayBytes_Int): Int {
    if (!this.active) {
      return 0;
    }
    // get_digital_action_origins@42014
    var a = get_digital_action_origins(controller, actionSet, action);
    if (a == null) {
      return 0;
    }
    if (originsOut != null) {
      while (a.length > 0) {
        var i = 0;
        i++;
        if (originsOut.length <= i) {
          // __expand@332
          originsOut.__expand(i);
        }
        originsOut.bytes[i << 2] = a[i];
      }
    }
    return a.length;
  }

  function getGlyphForActionOrigin(_: Int): <none> {
    // get_glyph_for_action_origin@42019
    var g = get_glyph_for_action_origin(origin);
    if (g == null) {
      return null;
    }
    // fromUTF8@19
    return fromUTF8(g);
  }

  function getStringForActionOrigin(_: Int): <none> {
    // get_string_for_action_origin@42018
    var s = get_string_for_action_origin(origin);
    if (s == null) {
      return null;
    }
    // fromUTF8@19
    return fromUTF8(s);
  }

  function showBindingPanel(_: Int): Bool {
    // show_binding_panel@42017
    var result = show_binding_panel(controller);
    return result;
  }

  function showGamepadTextInput(lineMode: Int, description: Int, charMax: <none>, existingText: other, _: <none>): Bool {
    charMax = if (charMax == null) {
      16777215;
    } else {
      charMax;
    };
    if (existingText == null) {
    }
    // toUtf8@11
    // toUtf8@11
    // show_gamepad_text_input@42034
    return show_gamepad_text_input(inputMode, lineMode, description.toUtf8(), charMax, "".toUtf8());
  }

  function getEnteredGamepadTextInput(): <none> {
    // fromUTF8@19
    return fromUTF8(get_entered_gamepad_text_input());
  }

  function shutdown() {
    this.active = false;
  }

  function hapticPulseRumble(targetPad: Int, durationMilliSec: Int, strength: Int, _: Float) {
    strength = 1;
    var durationMicroSec = durationMilliSec * 1000;
    var repeat = 1;
    if (durationMicroSec > 65535) {
      // math_ceil@621
      repeat = math_ceil(durationMicroSec / 65535);
      durationMicroSec = 65535;
    }
    var onTime = durationMicroSec * strength;
    var offTime = durationMicroSec * 1 - strength;
    if (offTime <= 0) {
      offTime = 1;
    }
    if (repeat > 1) {
      // triggerRepeatedHapticPulse@16228
      triggerRepeatedHapticPulse(this, controller, targetPad, onTime, offTime, repeat, 0);
    } else {
      // triggerHapticPulse@16227
      this.triggerHapticPulse(controller, targetPad, onTime);
    }
  }

  function triggerHapticPulse(targetPad: Int, durationMicroSec: Int, _: Int) {
    if (0 > durationMicroSec) {
      durationMicroSec = 0;
    } else {
      if (durationMicroSec > 65535) {
        durationMicroSec = 65535;
      }
    }
    switch (targetPad) {
      case 0:
        // trigger_haptic_pulse@42035
        trigger_haptic_pulse(controller, targetPad, durationMicroSec);
      case 2:
        // triggerHapticPulse@16227
        this.triggerHapticPulse(controller, 0, durationMicroSec);
        // triggerHapticPulse@16227
        this.triggerHapticPulse(controller, 1, durationMicroSec);
    }
  }

  function triggerRepeatedHapticPulse(targetPad: Int, durationMicroSec: Int, offMicroSec: Int, repeat: Int, flags: Int, _: Int) {
    if (0 > durationMicroSec) {
      durationMicroSec = 0;
    } else {
      if (durationMicroSec > 65535) {
        durationMicroSec = 65535;
      }
    }
    switch (targetPad) {
      case 0:
        // trigger_repeated_haptic_pulse@42036
        trigger_repeated_haptic_pulse(controller, targetPad, durationMicroSec, offMicroSec, repeat, flags);
      case 2:
        // triggerRepeatedHapticPulse@16228
        triggerRepeatedHapticPulse(this, controller, 0, durationMicroSec, offMicroSec, repeat, flags);
        // triggerRepeatedHapticPulse@16228
        triggerRepeatedHapticPulse(this, controller, 1, durationMicroSec, offMicroSec, repeat, flags);
    }
  }

  function triggerVibration(leftSpeed: Int, rightSpeed: Int, _: Int) {
    if (0 > leftSpeed) {
      leftSpeed = 0;
    }
    if (leftSpeed > 65535) {
      leftSpeed = 65535;
    }
    if (0 > rightSpeed) {
      rightSpeed = 0;
    }
    if (rightSpeed > 65535) {
      rightSpeed = 65535;
    }
    // trigger_vibration@42037
    trigger_vibration(controller, leftSpeed, rightSpeed);
  }

  function setLEDColor(rgb: Int, flags: Int, _: other) {
    flags = if (flags == null) {
      1;
    } else {
      flags;
    };
    var r = rgb >> 16 && 255;
    var g = rgb >> 8 && 255;
    var b = rgb && 255;
    // set_led_color@42038
    set_led_color(controller, r, g, b, flags);
  }

  function resetLEDColor(_: Int) {
    // set_led_color@42038
    set_led_color(controller, 0, 0, 0, 16);
  }

  function getGamepadIndexForController(_: Int): Int {
    return -1;
  }

  function getControllerForGamepadIndex(_: Int): Int {
    return -1;
  }

  function getMotionData(data: Int, _: steam.ControllerMotionData): steam.ControllerMotionData {
    if (data == null) {
      data = new steam.ControllerMotionData@10038();
    }
    if (!this.active) {
      return data;
    }
    // get_motion_data@42039
    get_motion_data(controller, data);
    return data;
  }

  function showDigitalActionOrigins(digitalActionHandle: Int, scale: Int, xPosition: Float, yPosition: Float, _: Float) {
    // show_digital_action_origins@42043
  }

  function showAnalogActionOrigins(analogActionHandle: Int, scale: Int, xPosition: Float, yPosition: Float, _: Float) {
    // show_analog_action_origins@42044
  }

  function init() {
    if (this.active) {
      return;
    }
    this.active = init_controllers();
  }

  function get_MAX_CONTROLLERS(): Int {
    if (this.max_controllers == -1) {
      this.max_controllers = get_controller_max_count();
    }
    return this.max_controllers;
  }

  function get_MAX_ANALOG_ACTIONS(): Int {
    if (this.max_analog_actions == -1) {
      this.max_analog_actions = get_controller_max_analog_actions();
    }
    return this.max_analog_actions;
  }

  function get_MAX_DIGITAL_ACTIONS(): Int {
    if (this.max_digital_actions == -1) {
      this.max_digital_actions = get_controller_max_digital_actions();
    }
    return this.max_digital_actions;
  }

  function get_MAX_ORIGINS(): Int {
    if (this.max_origins == -1) {
      this.max_origins = get_controller_max_origins();
    }
    return this.max_origins;
  }

  function get_MAX_ANALOG_VALUE(): Float {
    // math_isnan@622
    if (math_isnan(this.max_analog_value)) {
      this.max_analog_value = get_controller_max_analog_action_data();
    }
    return this.max_analog_value;
  }

  function get_MIN_ANALOG_VALUE(): Float {
    // math_isnan@622
    if (math_isnan(this.min_analog_value)) {
      this.min_analog_value = get_controller_min_analog_action_data();
    }
    return this.min_analog_value;
  }
}

class steam.$ControllerAnalogActionData extends hl.Class {

  dynamic function __constructor__() {
    this.y = 0;
    this.x = 0;
    this.eMode = 0;
    this.bActive = false;
  }
}

class steam.$ControllerMotionData extends hl.Class {

  dynamic function __constructor__() {
    this.rotVelZ = 0;
    this.rotVelY = 0;
    this.rotVelX = 0;
    this.posAccelZ = 0;
    this.posAccelY = 0;
    this.posAccelX = 0;
    this.rotQuatW = 0;
    this.rotQuatZ = 0;
    this.rotQuatY = 0;
    this.rotQuatX = 0;
  }
}

class steam._Controller.$EControllerActionOrigin_Impl_ extends hl.Class {
  var fromStringMap: haxe.ds.StringMap;
  var toStringMap: haxe.ds.IntMap;
  var NONE: Int;
  var A: Int;
  var B: Int;
  var X: Int;
  var Y: Int;
  var LEFTBUMPER: Int;
  var RIGHTBUMPER: Int;
  var LEFTGRIP: Int;
  var RIGHTGRIP: Int;
  var START: Int;
  var BACK: Int;
  var LEFTPAD_TOUCH: Int;
  var LEFTPAD_SWIPE: Int;
  var LEFTPAD_CLICK: Int;
  var LEFTPAD_DPADNORTH: Int;
  var LEFTPAD_DPADSOUTH: Int;
  var LEFTPAD_DPADWEST: Int;
  var LEFTPAD_DPADEAST: Int;
  var RIGHTPAD_TOUCH: Int;
  var RIGHTPAD_SWIPE: Int;
  var RIGHTPAD_CLICK: Int;
  var RIGHTPAD_DPADNORTH: Int;
  var RIGHTPAD_DPADSOUTH: Int;
  var RIGHTPAD_DPADWEST: Int;
  var RIGHTPAD_DPADEAST: Int;
  var LEFTTRIGGER_PULL: Int;
  var LEFTTRIGGER_CLICK: Int;
  var RIGHTTRIGGER_PULL: Int;
  var RIGHTTRIGGER_CLICK: Int;
  var LEFTSTICK_MOVE: Int;
  var LEFTSTICK_CLICK: Int;
  var LEFTSTICK_DPADNORTH: Int;
  var LEFTSTICK_DPADSOUTH: Int;
  var LEFTSTICK_DPADWEST: Int;
  var LEFTSTICK_DPADEAST: Int;
  var GYRO_MOVE: Int;
  var GYRO_PITCH: Int;
  var GYRO_YAW: Int;
  var GYRO_ROLL: Int;
  var PS4_X: Int;
  var PS4_CIRCLE: Int;
  var PS4_TRIANGLE: Int;
  var PS4_SQUARE: Int;
  var PS4_LEFTBUMPER: Int;
  var PS4_RIGHTBUMPER: Int;
  var PS4_OPTIONS: Int;
  var PS4_SHARE: Int;
  var PS4_LEFTPAD_TOUCH: Int;
  var PS4_LEFTPAD_SWIPE: Int;
  var PS4_LEFTPAD_CLICK: Int;
  var PS4_LEFTPAD_DPADNORTH: Int;
  var PS4_LEFTPAD_DPADSOUTH: Int;
  var PS4_LEFTPAD_DPADWEST: Int;
  var PS4_LEFTPAD_DPADEAST: Int;
  var PS4_RIGHTPAD_TOUCH: Int;
  var PS4_RIGHTPAD_SWIPE: Int;
  var PS4_RIGHTPAD_CLICK: Int;
  var PS4_RIGHTPAD_DPADNORTH: Int;
  var PS4_RIGHTPAD_DPADSOUTH: Int;
  var PS4_RIGHTPAD_DPADWEST: Int;
  var PS4_RIGHTPAD_DPADEAST: Int;
  var PS4_CENTERPAD_TOUCH: Int;
  var PS4_CENTERPAD_SWIPE: Int;
  var PS4_CENTERPAD_CLICK: Int;
  var PS4_CENTERPAD_DPADNORTH: Int;
  var PS4_CENTERPAD_DPADSOUTH: Int;
  var PS4_CENTERPAD_DPADWEST: Int;
  var PS4_CENTERPAD_DPADEAST: Int;
  var PS4_LEFTTRIGGER_PULL: Int;
  var PS4_LEFTTRIGGER_CLICK: Int;
  var PS4_RIGHTTRIGGER_PULL: Int;
  var PS4_RIGHTTRIGGER_CLICK: Int;
  var PS4_LEFTSTICK_MOVE: Int;
  var PS4_LEFTSTICK_CLICK: Int;
  var PS4_LEFTSTICK_DPADNORTH: Int;
  var PS4_LEFTSTICK_DPADSOUTH: Int;
  var PS4_LEFTSTICK_DPADWEST: Int;
  var PS4_LEFTSTICK_DPADEAST: Int;
  var PS4_RIGHTSTICK_MOVE: Int;
  var PS4_RIGHTSTICK_CLICK: Int;
  var PS4_RIGHTSTICK_DPADNORTH: Int;
  var PS4_RIGHTSTICK_DPADSOUTH: Int;
  var PS4_RIGHTSTICK_DPADWEST: Int;
  var PS4_RIGHTSTICK_DPADEAST: Int;
  var PS4_DPAD_NORTH: Int;
  var PS4_DPAD_SOUTH: Int;
  var PS4_DPAD_WEST: Int;
  var PS4_DPAD_EAST: Int;
  var PS4_GYRO_MOVE: Int;
  var PS4_GYRO_PITCH: Int;
  var PS4_GYRO_YAW: Int;
  var PS4_GYRO_ROLL: Int;
  var XBOXONE_A: Int;
  var XBOXONE_B: Int;
  var XBOXONE_X: Int;
  var XBOXONE_Y: Int;
  var XBOXONE_LEFTBUMPER: Int;
  var XBOXONE_RIGHTBUMPER: Int;
  var XBOXONE_MENU: Int;
  var XBOXONE_VIEW: Int;
  var XBOXONE_LEFTTRIGGER_PULL: Int;
  var XBOXONE_LEFTTRIGGER_CLICK: Int;
  var XBOXONE_RIGHTTRIGGER_PULL: Int;
  var XBOXONE_RIGHTTRIGGER_CLICK: Int;
  var XBOXONE_LEFTSTICK_MOVE: Int;
  var XBOXONE_LEFTSTICK_CLICK: Int;
  var XBOXONE_LEFTSTICK_DPADNORTH: Int;
  var XBOXONE_LEFTSTICK_DPADSOUTH: Int;
  var XBOXONE_LEFTSTICK_DPADWEST: Int;
  var XBOXONE_LEFTSTICK_DPADEAST: Int;
  var XBOXONE_RIGHTSTICK_MOVE: Int;
  var XBOXONE_RIGHTSTICK_CLICK: Int;
  var XBOXONE_RIGHTSTICK_DPADNORTH: Int;
  var XBOXONE_RIGHTSTICK_DPADSOUTH: Int;
  var XBOXONE_RIGHTSTICK_DPADWEST: Int;
  var XBOXONE_RIGHTSTICK_DPADEAST: Int;
  var XBOXONE_DPAD_NORTH: Int;
  var XBOXONE_DPAD_SOUTH: Int;
  var XBOXONE_DPAD_WEST: Int;
  var XBOXONE_DPAD_EAST: Int;
  var XBOX360_A: Int;
  var XBOX360_B: Int;
  var XBOX360_X: Int;
  var XBOX360_Y: Int;
  var XBOX360_LEFTBUMPER: Int;
  var XBOX360_RIGHTBUMPER: Int;
  var XBOX360_START: Int;
  var XBOX360_BACK: Int;
  var XBOX360_LEFTTRIGGER_PULL: Int;
  var XBOX360_LEFTTRIGGER_CLICK: Int;
  var XBOX360_RIGHTTRIGGER_PULL: Int;
  var XBOX360_RIGHTTRIGGER_CLICK: Int;
  var XBOX360_LEFTSTICK_MOVE: Int;
  var XBOX360_LEFTSTICK_CLICK: Int;
  var XBOX360_LEFTSTICK_DPADNORTH: Int;
  var XBOX360_LEFTSTICK_DPADSOUTH: Int;
  var XBOX360_LEFTSTICK_DPADWEST: Int;
  var XBOX360_LEFTSTICK_DPADEAST: Int;
  var XBOX360_RIGHTSTICK_MOVE: Int;
  var XBOX360_RIGHTSTICK_CLICK: Int;
  var XBOX360_RIGHTSTICK_DPADNORTH: Int;
  var XBOX360_RIGHTSTICK_DPADSOUTH: Int;
  var XBOX360_RIGHTSTICK_DPADWEST: Int;
  var XBOX360_RIGHTSTICK_DPADEAST: Int;
  var XBOX360_DPAD_NORTH: Int;
  var XBOX360_DPAD_SOUTH: Int;
  var XBOX360_DPAD_WEST: Int;
  var XBOX360_DPAD_EAST: Int;
  var COUNT: Int;
  var UNKNOWN: Int;

  dynamic function fromString(): Int {
    // parseInt@389
    var i = parseInt(s);
    if (i == null) {
      // toUpperCase@0
      s = s.toUpperCase();
      // exists@534
      if (steam._Controller.$EControllerActionOrigin_Impl_.fromStringMap.exists(s)) {
        // get@532
        return steam._Controller.$EControllerActionOrigin_Impl_.fromStringMap.get(s);
      }
      return -1;
    }
    return i;
  }

  dynamic function toString(): <none> {
    // exists@2581
    if (steam._Controller.$EControllerActionOrigin_Impl_.toStringMap.exists(this)) {
      // get@2580
      return steam._Controller.$EControllerActionOrigin_Impl_.toStringMap.get(this);
    }
    return "unknown";
  }

  dynamic function getGlyph(): <none> {
    switch (value) {
      default:
        return "unknown";
        return "none";
        return "button_a";
        return "button_b";
        return "button_x";
        return "button_y";
        return "shoulder_l";
        return "shoulder_r";
        return "grip_l";
        return "grip_r";
        return "button_start";
        return "button_select";
        return "pad_l_touch";
        return "pad_l_swipe";
        return "pad_l_click";
        return "pad_l_dpad_n";
        return "pad_l_dpad_s";
        return "pad_l_dpad_w";
        return "pad_l_dpad_e";
        return "pad_r_touch";
        return "pad_r_swipe";
        return "pad_r_click";
        return "pad_r_dpad_n";
        return "pad_r_dpad_s";
        return "pad_r_dpad_w";
        return "pad_r_dpad_e";
        return "trigger_l_pull";
        return "trigger_l_click";
        return "trigger_r_pull";
        return "trigger_r_click";
        return "stick_move";
        return "stick_click";
        return "stick_dpad_n";
        return "stick_dpad_s";
        return "stick_dpad_w";
        return "stick_dpad_e";
        return "gyro";
        return "gyro_pitch";
        return "gyro_yaw";
        return "gyro_roll";
        return "ps4_button_x";
        return "ps4_button_circle";
        return "ps4_button_triangle";
        return "ps4_button_square";
        return "ps4_shoulder_l";
        return "ps4_shouldr_r";
        return "ps4_button_options";
        return "ps4_button_share";
        return "ps4_pad_l_touch";
        return "ps4_pad_l_swipe";
        return "ps4_pad_l_click";
        return "ps4_pad_l_dpad_n";
        return "ps4_pad_l_dpad_s";
        return "ps4_pad_l_dpad_w";
        return "ps4_pad_l_dpad_e";
        return "ps4_pard_r_touch";
        return "ps4_pad_r_swipe";
        return "ps4_pad_r_click";
        return "ps4_pad_r_dpad_n";
        return "ps4_pad_r_dpad_s";
        return "ps4_pad_r_dpad_w";
        return "ps4_pad_r_dpad_e";
        return "ps4_pad_center_touch";
        return "ps4_pad_center_swipe";
        return "ps4_pad_center_click";
        return "ps4_pad_center_dpad_n";
        return "ps4_pad_center_dpad_s";
        return "ps4_pad_center_dpad_w";
        return "ps4_pad_center_dpad_e";
        return "ps4_trigger_l_pull";
        return "ps4_trigger_l_click";
        return "ps4_trigger_r_pull";
        return "ps4_trigger_r_click";
        return "ps4_stick_l_move";
        return "ps4_stick_l_click";
        return "ps4_stick_l_dpad_n";
        return "ps4_stick_l_dpad_s";
        return "ps4_stick_l_dpad_w";
        return "ps4_stick_l_dpad_e";
        return "ps4_stick_r_move";
        return "ps4_stick_r_click";
        return "ps4_stick_r_dpad_n";
        return "ps4_stick_r_dpad_s";
        return "ps4_stick_r_dpad_w";
        return "ps4_stick_r_dpad_e";
        return "ps4_button_dpad_n";
        return "ps4_button_dpad_s";
        return "ps4_button_dpad_w";
        return "ps4_button_dpad_e";
        return "ps4_gyro";
        return "ps4_gyro_pitch";
        return "ps4_gyro_yaw";
        return "ps4_gyro_roll";
        return "xboxone_button_a";
        return "xboxone_button_b";
        return "xboxone_button_x";
        return "xboxone_button_y";
        return "xboxone_shoulder_l";
        return "xboxone_shouldr_r";
        return "xboxone_button_menu";
        return "xboxone_button_view";
        return "xboxone_trigger_l_pull";
        return "xboxone_trigger_l_click";
        return "xboxone_trigger_r_pull";
        return "xboxone_trigger_r_click";
        return "xboxone_stick_l_move";
        return "xboxone_stick_l_click";
        return "xboxone_stick_l_dpad_n";
        return "xboxone_stick_l_dpad_s";
        return "xboxone_stick_l_dpad_w";
        return "xboxone_stick_l_dpad_e";
        return "xboxone_stick_r_move";
        return "xboxone_stick_r_click";
        return "xboxone_stick_r_dpad_n";
        return "xboxone_stick_r_dpad_s";
        return "xboxone_stick_r_dpad_w";
        return "xboxone_stick_r_dpad_e";
        return "xboxone_button_dpad_n";
        return "xboxone_button_dpad_s";
        return "xboxone_button_dpad_w";
        return "xboxone_button_dpad_e";
        return "xbox360_button_a";
        return "xbox360_button_b";
        return "xbox360_button_x";
        return "xbox360_button_y";
        return "xbox360_shoulder_l";
        return "xbox360_shouldr_r";
        return "xbox360_button_start";
        return "xbox360_button_back";
        return "xbox360_trigger_l_pull";
        return "xbox360_trigger_l_click";
        return "xbox360_trigger_r_pull";
        return "xbox360_trigger_r_click";
        return "xbox360_stick_l_move";
        return "xbox360_stick_l_click";
        return "xbox360_stick_l_dpad_n";
        return "xbox360_stick_l_dpad_s";
        return "xbox360_stick_l_dpad_w";
        return "xbox360_stick_l_dpad_e";
        return "xbox360_stick_r_move";
        return "xbox360_stick_r_click";
        return "xbox360_stick_r_dpad_n";
        return "xbox360_stick_r_dpad_s";
        return "xbox360_stick_r_dpad_w";
        return "xbox360_stick_r_dpad_e";
        return "xbox360_button_dpad_n";
        return "xbox360_button_dpad_s";
        return "xbox360_button_dpad_w";
        return "xbox360_button_dpad_e";
    }
  }
}

class steam._Controller.$ControllerDigitalActionData_Impl_ extends hl.Class {

  dynamic function _hx_new(): Int {
    return i;
  }

  dynamic function get_bState(): Bool {
    if (this && 1 == 1) {
    }
    return false;
  }

  dynamic function get_bActive(): Bool {
    if (this && 16 == 16) {
    }
    return false;
  }
}

class steam.ControllerMotionData {
  var rotQuatX: Float;
  var rotQuatY: Float;
  var rotQuatZ: Float;
  var rotQuatW: Float;
  var posAccelX: Float;
  var posAccelY: Float;
  var posAccelZ: Float;
  var rotVelX: Float;
  var rotVelY: Float;
  var rotVelZ: Float;

  static function __constructor__(_: steam.ControllerMotionData) {
    this.rotVelZ = 0;
    this.rotVelY = 0;
    this.rotVelX = 0;
    this.posAccelZ = 0;
    this.posAccelY = 0;
    this.posAccelX = 0;
    this.rotQuatW = 0;
    this.rotQuatZ = 0;
    this.rotQuatY = 0;
    this.rotQuatX = 0;
  }

  function toString(): <none> {
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // __add__@21
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // __add__@21
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    return "ControllerMotionData{rotQuad:(" + __alloc__(ftos(this.rotQuatX, [missing expr]), [missing expr]) + "," + __alloc__(ftos(this.rotQuatY, [missing expr]), [missing expr]) + "," + __alloc__(ftos(this.rotQuatZ, [missing expr]), [missing expr]) + "," + __alloc__(ftos(this.rotQuatW, [missing expr]), [missing expr]) + "), " + "posAccel:(" + __alloc__(ftos(this.posAccelX, [missing expr]), [missing expr]) + "," + __alloc__(ftos(this.posAccelY, [missing expr]), [missing expr]) + "," + __alloc__(ftos(this.posAccelZ, [missing expr]), [missing expr]) + "), " + "rotVel:(" + __alloc__(ftos(this.rotVelX, [missing expr]), [missing expr]) + "," + __alloc__(ftos(this.rotVelY, [missing expr]), [missing expr]) + "," + __alloc__(ftos(this.rotVelZ, [missing expr]), [missing expr]) + ")}";
  }

  function __string(): hl.Bytes {
    // toString@42040
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

