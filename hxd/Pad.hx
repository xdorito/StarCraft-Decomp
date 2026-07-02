// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.$Pad extends hl.Class {
  var ANALOG_BUTTON_THRESHOLDS: other;
  var DEFAULT_CONFIG: other;
  var waitPad: Function;
  var initDone: Bool;
  var pads: haxe.ds.IntMap;

  dynamic function onDetect(active: Bool) {
    if (active) {
      var p = new hxd.Pad@3211();
      p.d = d;
      p.index = p.d.index;
      // set@2579
      hxd.$Pad.pads.set(p.index, p);
      hxd.$Pad.waitPad(p);
    } else {
      // iterator@2584
      p = hxd.$Pad.pads.iterator();
      while (p.hasNext()) {
        p = p.next();
        if (p.d == d) {
          // remove@2582
          p.connected = false;
          p.onDisconnect();
          break;
        }
      }
    }
  }

  dynamic function syncPads() {
    // closure : onDetect@16078
    // detect@16073
    detect((d: dx.GameController, active: Bool) -> {
      if (active) {
        var p = new hxd.Pad@3211();
        p.d = d;
        p.index = p.d.index;
        // set@2579
        hxd.$Pad.pads.set(p.index, p);
        hxd.$Pad.waitPad(p);
      } else {
        // iterator@2584
        p = hxd.$Pad.pads.iterator();
        while (p.hasNext()) {
          p = p.next();
          if (p.d == d) {
            // remove@2582
            p.connected = false;
            p.onDisconnect();
            break;
          }
        }
      }
    });
    // iterator@2584
    var p = hxd.$Pad.pads.iterator();
    while (p.hasNext()) {
      p = p.next();
      // gctrl_update@27877
      gctrl_update(p.d);
      if (p.d.rumbleEnd != null) {
        if (p.d.rumbleEnd != null) {
          // gctrl_set_vibration@27878
          gctrl_set_vibration(p.d.ptr, 0);
          p.d.rumbleEnd = null;
        }
      }
      var k = p.d.buttons;
      while (dx.$GameController.NUM_BUTTONS > 0) {
        var i = 0;
        i++;
        if (p.buttons.length <= i) {
        }
        if (p.prevButtons.length <= i) {
          // __expand@84
          p.prevButtons.__expand(i);
        }
        p.prevButtons.array[i] = p.buttons.array[i];
        if (p.values.length <= i) {
        }
        if (p.prevValues.length <= i) {
          // __expand@196
          p.prevValues.__expand(i);
        }
        p.prevValues.bytes[i << 3] = p.values.bytes[i << 3];
        if (k && 1 << i != 0) {
        }
        if (p.buttons.length <= i) {
          // __expand@84
          p.buttons.__expand(i);
        }
        p.buttons.array[i] = false;
        if (false) {
        }
        if (p.values.length <= i) {
          // __expand@196
          p.values.__expand(i);
        }
        p.values.bytes[i << 3] = 0;
      }
      while (dx.$GameController.NUM_AXES > 0) {
        i = 0;
        i++;
        var ii = dx.$GameController.NUM_BUTTONS + i;
        if (0 <= i) {
        }
        if (dx.$GameController.NUM_AXES <= i) {
          var v = 0;
        }
        v = p.d.axes[i * 8];
        if (p.buttons.length <= ii) {
        }
        if (p.prevButtons.length <= ii) {
          // __expand@84
          p.prevButtons.__expand(ii);
        }
        p.prevButtons.array[ii] = p.buttons.array[ii];
        // _detectAnalogButton@16067
        p._detectAnalogButton(ii, v);
        if (p.values.length <= ii) {
        }
        if (p.prevValues.length <= ii) {
          // __expand@196
          p.prevValues.__expand(ii);
        }
        p.prevValues.bytes[ii << 3] = p.values.bytes[ii << 3];
        if (p.values.length <= ii) {
          // __expand@196
          p.values.__expand(ii);
        }
        p.values.bytes[ii << 3] = v;
        if (ii == dx.$GameController.CONFIG.analogX) {
          p.rawXAxis = v;
        }
        if (ii == dx.$GameController.CONFIG.analogY) {
          p.rawYAxis = -v;
        }
        if (ii == dx.$GameController.CONFIG.ranalogX) {
          p.rawRXAxis = v;
        }
        if (ii == dx.$GameController.CONFIG.ranalogY) {
          p.rawRYAxis = -v;
        }
      }
    }
  }

  dynamic function wait() {
    hxd.$Pad.waitPad = onPad;
    if (!hxd.$Pad.initDone) {
      hxd.$Pad.initDone = true;
      init();
      // closure : syncPads@16077
      // add@16267
    }
  }

  dynamic function createDummy(): hxd.Pad {
    var p = new hxd.Pad@3211();
    p.connected = false;
    return p;
  }

  dynamic function __constructor__() {
    if (this.onDisconnect == null) {
      // closure : onDisconnect@16059
      this.onDisconnect = this.onDisconnect;
    }
    this.rawRYAxis = 0;
    this.rawRXAxis = 0;
    this.rawYAxis = 0;
    this.rawXAxis = 0;
    // alloc_array@333
    // <none>@334
    this.prevButtons = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocF64@57
    this.prevValues = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    this.values = allocF64(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.buttons = <none>(alloc_array([missing expr], 0));
    this.axisDeadZone = 0.1;
    this.config = hxd.$Pad.DEFAULT_CONFIG;
    this.index = -1;
    this.connected = true;
  }
}

class hxd.Pad {
  var connected: Bool;
  var index: Int;
  var config: other;
  var axisDeadZone: Float;
  var buttons: hl.types.ArrayObj;
  var values: hl.types.ArrayBytes_Float;
  var prevValues: hl.types.ArrayBytes_Float;
  var prevButtons: hl.types.ArrayObj;
  var rawXAxis: Float;
  var rawYAxis: Float;
  var rawRXAxis: Float;
  var rawRYAxis: Float;
  var d: dx.GameController;
  static var ANALOG_BUTTON_THRESHOLDS: other;
  static var DEFAULT_CONFIG: other;
  static var waitPad: Function;
  static var initDone: Bool;
  static var pads: haxe.ds.IntMap;

  dynamic function onDisconnect() {}

  static function onDetect(d: dx.GameController, active: Bool) {
    if (active) {
      var p = new hxd.Pad@3211();
      p.d = d;
      p.index = p.d.index;
      // set@2579
      hxd.$Pad.pads.set(p.index, p);
      hxd.$Pad.waitPad(p);
    } else {
      // iterator@2584
      p = hxd.$Pad.pads.iterator();
      while (p.hasNext()) {
        p = p.next();
        if (p.d == d) {
          // remove@2582
          p.connected = false;
          p.onDisconnect();
          break;
        }
      }
    }
  }

  static function syncPads() {
    // closure : onDetect@16078
    // detect@16073
    detect((d: dx.GameController, active: Bool) -> {
      if (active) {
        var p = new hxd.Pad@3211();
        p.d = d;
        p.index = p.d.index;
        // set@2579
        hxd.$Pad.pads.set(p.index, p);
        hxd.$Pad.waitPad(p);
      } else {
        // iterator@2584
        p = hxd.$Pad.pads.iterator();
        while (p.hasNext()) {
          p = p.next();
          if (p.d == d) {
            // remove@2582
            p.connected = false;
            p.onDisconnect();
            break;
          }
        }
      }
    });
    // iterator@2584
    var p = hxd.$Pad.pads.iterator();
    while (p.hasNext()) {
      p = p.next();
      // gctrl_update@27877
      gctrl_update(p.d);
      if (p.d.rumbleEnd != null) {
        if (p.d.rumbleEnd != null) {
          // gctrl_set_vibration@27878
          gctrl_set_vibration(p.d.ptr, 0);
          p.d.rumbleEnd = null;
        }
      }
      var k = p.d.buttons;
      while (dx.$GameController.NUM_BUTTONS > 0) {
        var i = 0;
        i++;
        if (p.buttons.length <= i) {
        }
        if (p.prevButtons.length <= i) {
          // __expand@84
          p.prevButtons.__expand(i);
        }
        p.prevButtons.array[i] = p.buttons.array[i];
        if (p.values.length <= i) {
        }
        if (p.prevValues.length <= i) {
          // __expand@196
          p.prevValues.__expand(i);
        }
        p.prevValues.bytes[i << 3] = p.values.bytes[i << 3];
        if (k && 1 << i != 0) {
        }
        if (p.buttons.length <= i) {
          // __expand@84
          p.buttons.__expand(i);
        }
        p.buttons.array[i] = false;
        if (false) {
        }
        if (p.values.length <= i) {
          // __expand@196
          p.values.__expand(i);
        }
        p.values.bytes[i << 3] = 0;
      }
      while (dx.$GameController.NUM_AXES > 0) {
        i = 0;
        i++;
        var ii = dx.$GameController.NUM_BUTTONS + i;
        if (0 <= i) {
        }
        if (dx.$GameController.NUM_AXES <= i) {
          var v = 0;
        }
        v = p.d.axes[i * 8];
        if (p.buttons.length <= ii) {
        }
        if (p.prevButtons.length <= ii) {
          // __expand@84
          p.prevButtons.__expand(ii);
        }
        p.prevButtons.array[ii] = p.buttons.array[ii];
        // _detectAnalogButton@16067
        p._detectAnalogButton(ii, v);
        if (p.values.length <= ii) {
        }
        if (p.prevValues.length <= ii) {
          // __expand@196
          p.prevValues.__expand(ii);
        }
        p.prevValues.bytes[ii << 3] = p.values.bytes[ii << 3];
        if (p.values.length <= ii) {
          // __expand@196
          p.values.__expand(ii);
        }
        p.values.bytes[ii << 3] = v;
        if (ii == dx.$GameController.CONFIG.analogX) {
          p.rawXAxis = v;
        }
        if (ii == dx.$GameController.CONFIG.analogY) {
          p.rawYAxis = -v;
        }
        if (ii == dx.$GameController.CONFIG.ranalogX) {
          p.rawRXAxis = v;
        }
        if (ii == dx.$GameController.CONFIG.ranalogY) {
          p.rawRYAxis = -v;
        }
      }
    }
  }

  static function wait(onPad: Function) {
    hxd.$Pad.waitPad = onPad;
    if (!hxd.$Pad.initDone) {
      hxd.$Pad.initDone = true;
      init();
      // closure : syncPads@16077
      // add@16267
    }
  }

  static function createDummy(): hxd.Pad {
    var p = new hxd.Pad@3211();
    p.connected = false;
    return p;
  }

  static function __constructor__(_: hxd.Pad) {
    if (this.onDisconnect == null) {
      // closure : onDisconnect@16059
      this.onDisconnect = this.onDisconnect;
    }
    this.rawRYAxis = 0;
    this.rawRXAxis = 0;
    this.rawYAxis = 0;
    this.rawXAxis = 0;
    // alloc_array@333
    // <none>@334
    this.prevButtons = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocF64@57
    this.prevValues = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    this.values = allocF64(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.buttons = <none>(alloc_array([missing expr], 0));
    this.axisDeadZone = 0.1;
    this.config = hxd.$Pad.DEFAULT_CONFIG;
    this.index = -1;
    this.connected = true;
  }

  function get_xAxis(): Float {
    return 0;
    return this.rawXAxis;
  }

  function get_yAxis(): Float {
    return 0;
    return this.rawYAxis;
  }

  function get_rxAxis(): Float {
    return 0;
    return this.rawRXAxis;
  }

  function get_ryAxis(): Float {
    return 0;
    return this.rawRYAxis;
  }

  function isDown(_: Int): Bool {
    if (this.buttons.length <= button) {
    }
    return this.buttons.array[button];
  }

  function isPressed(_: Int): Bool {
    if (this.buttons.length <= button) {
    }
    if (this.buttons.array[button]) {
      if (this.prevButtons.length <= button) {
      }
    }
    if (!this.prevButtons.array[button]) {
    }
    return false;
  }

  function isReleased(_: Int): Bool {
    if (this.buttons.length <= button) {
    }
    if (!this.buttons.array[button]) {
      if (this.prevButtons.length <= button) {
      }
    }
    if (this.prevButtons.array[button]) {
    }
    return false;
  }

  function reset() {
    this.rawYAxis = 0;
    this.rawXAxis = 0;
    this.rawRYAxis = 0;
    this.rawRXAxis = 0;
    while (this.buttons.length > 0) {
      var i = 0;
      i++;
      if (this.buttons.length <= i) {
        // __expand@84
        this.buttons.__expand(i);
      }
      this.buttons.array[i] = false;
    }
    while (this.buttons.length > 0) {
      i = 0;
      i++;
      if (this.prevButtons.length <= i) {
        // __expand@84
        this.prevButtons.__expand(i);
      }
      this.prevButtons.array[i] = false;
    }
    while (this.values.length > 0) {
      i = 0;
      i++;
      if (this.values.length <= i) {
        // __expand@196
        this.values.__expand(i);
      }
      this.values.bytes[i << 3] = 0;
    }
    while (this.values.length > 0) {
      i = 0;
      i++;
      if (this.prevValues.length <= i) {
        // __expand@196
        this.prevValues.__expand(i);
      }
      this.prevValues.bytes[i << 3] = 0;
    }
  }

  function rumble(time_s: Float, _: Float) {
    // gctrl_set_vibration@27878
    gctrl_set_vibration(this.d.ptr, strength);
    this.d.rumbleEnd = sys_time() + time_s;
  }

  function get_name(): <none> {
    if (0 > this.index) {
      return "Dummy GamePad";
    }
    return this.d.name;
  }

  function _setButton(down: Int, _: Bool) {
    if (this.buttons.length <= btnId) {
      // __expand@84
      this.buttons.__expand(btnId);
    }
    this.buttons.array[btnId] = down;
    if (down) {
    }
    if (this.values.length <= btnId) {
      // __expand@196
      this.values.__expand(btnId);
    }
    this.values.bytes[btnId << 3] = 0;
  }

  function _detectAnalogButton(v: Int, _: Float) {
    if (this.values.length <= index) {
    }
    if (this.buttons.length <= index) {
      // __expand@84
      this.buttons.__expand(index);
    }
    this.buttons.array[index] = true;
    if (this.values.length <= index) {
    }
    if (this.buttons.length <= index) {
      // __expand@84
      this.buttons.__expand(index);
    }
    this.buttons.array[index] = false;
  }
}

