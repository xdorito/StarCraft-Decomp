// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.Window {
  var resizeEvents: haxe.ds.List;
  var eventTargets: haxe.ds.List;
  var dropTargets: haxe.ds.List;
  var dropFiles: hl.types.ArrayObj;
  var id: Int;
  var mouseMode: other;
  var monitor: other;
  var framerate: other;
  var window: dx.Window;
  var _mouseClip: Bool;
  var windowWidth: Int;
  var windowHeight: Int;
  var curMouseX: Int;
  var curMouseY: Int;
  var startMouseX: Int;
  var startMouseY: Int;
  var savedSize: other;
  var flags: other;
  var wasBlurred: Bool;
  static var WINDOWS: hl.types.ArrayObj;
  static var CODEMAP: hl.types.ArrayBytes_Int;
  static var MIN_HEIGHT: Int;
  static var MIN_FRAMERATE: Int;
  static var inst: hxd.Window;

  dynamic function onClose(): Bool {
    return true;
  }

  dynamic function onMouseModeChange(to: other, _: other): other {
    return null;
  }

  dynamic function onMove() {}

  static function dispatchEvent(e: dx.Event): Bool {
    // onEvent@2983
    return hxd.$Window.inst.onEvent(e);
  }

  static function hasWindow(): Bool {
    if (hxd.$Window.WINDOWS.length > 0) {
    }
    return false;
  }

  static function getInstance(): hxd.Window {
    return hxd.$Window.inst;
  }

  static function getMonitors(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    while (getMonitors().length > 0) {
      if (getMonitors().length <= 0) {
        var m = null;
      }
      m = getMonitors().array[0];
      0++;
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  static function initChars() {
    while (26 > 0) {
      var i = 0;
      i++;
      if (hxd.$Window.CODEMAP.length <= 97 + i) {
        // __expand@332
        hxd.$Window.CODEMAP.__expand(97 + i);
      }
      hxd.$Window.CODEMAP.bytes[97 + i << 2] = 65 + i;
    }
    if (hxd.$Window.CODEMAP.length <= 1058) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1058);
    }
    hxd.$Window.CODEMAP.bytes[1058 << 2] = 112;
    if (hxd.$Window.CODEMAP.length <= 1059) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1059);
    }
    hxd.$Window.CODEMAP.bytes[1059 << 2] = 113;
    if (hxd.$Window.CODEMAP.length <= 1060) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1060);
    }
    hxd.$Window.CODEMAP.bytes[1060 << 2] = 114;
    if (hxd.$Window.CODEMAP.length <= 1061) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1061);
    }
    hxd.$Window.CODEMAP.bytes[1061 << 2] = 115;
    if (hxd.$Window.CODEMAP.length <= 1062) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1062);
    }
    hxd.$Window.CODEMAP.bytes[1062 << 2] = 116;
    if (hxd.$Window.CODEMAP.length <= 1063) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1063);
    }
    hxd.$Window.CODEMAP.bytes[1063 << 2] = 117;
    if (hxd.$Window.CODEMAP.length <= 1064) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1064);
    }
    hxd.$Window.CODEMAP.bytes[1064 << 2] = 118;
    if (hxd.$Window.CODEMAP.length <= 1065) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1065);
    }
    hxd.$Window.CODEMAP.bytes[1065 << 2] = 119;
    if (hxd.$Window.CODEMAP.length <= 1066) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1066);
    }
    hxd.$Window.CODEMAP.bytes[1066 << 2] = 120;
    if (hxd.$Window.CODEMAP.length <= 1067) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1067);
    }
    hxd.$Window.CODEMAP.bytes[1067 << 2] = 121;
    if (hxd.$Window.CODEMAP.length <= 1068) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1068);
    }
    hxd.$Window.CODEMAP.bytes[1068 << 2] = 122;
    if (hxd.$Window.CODEMAP.length <= 1069) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1069);
    }
    hxd.$Window.CODEMAP.bytes[1069 << 2] = 123;
    if (hxd.$Window.CODEMAP.length <= 1104) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1104);
    }
    hxd.$Window.CODEMAP.bytes[1104 << 2] = 124;
    if (hxd.$Window.CODEMAP.length <= 1105) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1105);
    }
    hxd.$Window.CODEMAP.bytes[1105 << 2] = 125;
    if (hxd.$Window.CODEMAP.length <= 1106) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1106);
    }
    hxd.$Window.CODEMAP.bytes[1106 << 2] = 126;
    if (hxd.$Window.CODEMAP.length <= 1107) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1107);
    }
    hxd.$Window.CODEMAP.bytes[1107 << 2] = 127;
    if (hxd.$Window.CODEMAP.length <= 1108) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1108);
    }
    hxd.$Window.CODEMAP.bytes[1108 << 2] = 128;
    if (hxd.$Window.CODEMAP.length <= 1109) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1109);
    }
    hxd.$Window.CODEMAP.bytes[1109 << 2] = 129;
    if (hxd.$Window.CODEMAP.length <= 1110) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1110);
    }
    hxd.$Window.CODEMAP.bytes[1110 << 2] = 130;
    if (hxd.$Window.CODEMAP.length <= 1111) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1111);
    }
    hxd.$Window.CODEMAP.bytes[1111 << 2] = 131;
    if (hxd.$Window.CODEMAP.length <= 1112) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1112);
    }
    hxd.$Window.CODEMAP.bytes[1112 << 2] = 132;
    if (hxd.$Window.CODEMAP.length <= 1113) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1113);
    }
    hxd.$Window.CODEMAP.bytes[1113 << 2] = 133;
    if (hxd.$Window.CODEMAP.length <= 1114) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1114);
    }
    hxd.$Window.CODEMAP.bytes[1114 << 2] = 134;
    if (hxd.$Window.CODEMAP.length <= 1115) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1115);
    }
    hxd.$Window.CODEMAP.bytes[1115 << 2] = 135;
    if (hxd.$Window.CODEMAP.length <= 1084) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1084);
    }
    hxd.$Window.CODEMAP.bytes[1084 << 2] = 111;
    if (hxd.$Window.CODEMAP.length <= 1085) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1085);
    }
    hxd.$Window.CODEMAP.bytes[1085 << 2] = 106;
    if (hxd.$Window.CODEMAP.length <= 1086) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1086);
    }
    hxd.$Window.CODEMAP.bytes[1086 << 2] = 109;
    if (hxd.$Window.CODEMAP.length <= 1087) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1087);
    }
    hxd.$Window.CODEMAP.bytes[1087 << 2] = 107;
    if (hxd.$Window.CODEMAP.length <= 1088) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1088);
    }
    hxd.$Window.CODEMAP.bytes[1088 << 2] = 108;
    if (hxd.$Window.CODEMAP.length <= 1089) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1089);
    }
    hxd.$Window.CODEMAP.bytes[1089 << 2] = 97;
    if (hxd.$Window.CODEMAP.length <= 1090) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1090);
    }
    hxd.$Window.CODEMAP.bytes[1090 << 2] = 98;
    if (hxd.$Window.CODEMAP.length <= 1091) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1091);
    }
    hxd.$Window.CODEMAP.bytes[1091 << 2] = 99;
    if (hxd.$Window.CODEMAP.length <= 1092) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1092);
    }
    hxd.$Window.CODEMAP.bytes[1092 << 2] = 100;
    if (hxd.$Window.CODEMAP.length <= 1093) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1093);
    }
    hxd.$Window.CODEMAP.bytes[1093 << 2] = 101;
    if (hxd.$Window.CODEMAP.length <= 1094) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1094);
    }
    hxd.$Window.CODEMAP.bytes[1094 << 2] = 102;
    if (hxd.$Window.CODEMAP.length <= 1095) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1095);
    }
    hxd.$Window.CODEMAP.bytes[1095 << 2] = 103;
    if (hxd.$Window.CODEMAP.length <= 1096) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1096);
    }
    hxd.$Window.CODEMAP.bytes[1096 << 2] = 104;
    if (hxd.$Window.CODEMAP.length <= 1097) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1097);
    }
    hxd.$Window.CODEMAP.bytes[1097 << 2] = 105;
    if (hxd.$Window.CODEMAP.length <= 1098) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1098);
    }
    hxd.$Window.CODEMAP.bytes[1098 << 2] = 96;
    if (hxd.$Window.CODEMAP.length <= 1099) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1099);
    }
    hxd.$Window.CODEMAP.bytes[1099 << 2] = 110;
    // set@2579
    new haxe.ds.IntMap@344().set(1225, 272);
    // set@2579
    new haxe.ds.IntMap@344().set(1229, 528);
    // set@2579
    new haxe.ds.IntMap@344().set(1224, 273);
    // set@2579
    new haxe.ds.IntMap@344().set(1228, 529);
    // set@2579
    new haxe.ds.IntMap@344().set(1226, 274);
    // set@2579
    new haxe.ds.IntMap@344().set(1230, 530);
    // set@2579
    new haxe.ds.IntMap@344().set(1227, 91);
    // set@2579
    new haxe.ds.IntMap@344().set(1231, 92);
    // set@2579
    new haxe.ds.IntMap@344().set(1075, 33);
    // set@2579
    new haxe.ds.IntMap@344().set(1078, 34);
    // set@2579
    new haxe.ds.IntMap@344().set(1077, 35);
    // set@2579
    new haxe.ds.IntMap@344().set(1074, 36);
    // set@2579
    new haxe.ds.IntMap@344().set(1080, 37);
    // set@2579
    new haxe.ds.IntMap@344().set(1082, 38);
    // set@2579
    new haxe.ds.IntMap@344().set(1079, 39);
    // set@2579
    new haxe.ds.IntMap@344().set(1081, 40);
    // set@2579
    new haxe.ds.IntMap@344().set(1073, 45);
    // set@2579
    new haxe.ds.IntMap@344().set(127, 46);
    // set@2579
    new haxe.ds.IntMap@344().set(1085, 106);
    // set@2579
    new haxe.ds.IntMap@344().set(1087, 107);
    // set@2579
    new haxe.ds.IntMap@344().set(1088, 108);
    // set@2579
    new haxe.ds.IntMap@344().set(1086, 109);
    // set@2579
    new haxe.ds.IntMap@344().set(1099, 110);
    // set@2579
    new haxe.ds.IntMap@344().set(1084, 111);
    // set@2579
    new haxe.ds.IntMap@344().set(39, 222);
    // set@2579
    new haxe.ds.IntMap@344().set(44, 188);
    // set@2579
    new haxe.ds.IntMap@344().set(45, 189);
    // set@2579
    new haxe.ds.IntMap@344().set(46, 190);
    // set@2579
    new haxe.ds.IntMap@344().set(47, 191);
    // set@2579
    new haxe.ds.IntMap@344().set(59, 186);
    // set@2579
    new haxe.ds.IntMap@344().set(61, 187);
    // set@2579
    new haxe.ds.IntMap@344().set(91, 219);
    // set@2579
    new haxe.ds.IntMap@344().set(92, 220);
    // set@2579
    new haxe.ds.IntMap@344().set(93, 221);
    // set@2579
    new haxe.ds.IntMap@344().set(96, 192);
    // set@2579
    new haxe.ds.IntMap@344().set(167, 220);
    // set@2579
    new haxe.ds.IntMap@344().set(41, 219);
    // set@2579
    new haxe.ds.IntMap@344().set(94, 221);
    // set@2579
    new haxe.ds.IntMap@344().set(249, 192);
    // set@2579
    new haxe.ds.IntMap@344().set(58, 191);
    // set@2579
    new haxe.ds.IntMap@344().set(33, 223);
    // set@2579
    new haxe.ds.IntMap@344().set(36, 186);
    // set@2579
    new haxe.ds.IntMap@344().set(1101, 93);
    // set@2579
    new haxe.ds.IntMap@344().set(1057, 20);
    // set@2579
    new haxe.ds.IntMap@344().set(1071, 145);
    // set@2579
    new haxe.ds.IntMap@344().set(1072, 19);
    // set@2579
    new haxe.ds.IntMap@344().set(1083, 144);
    // set@2579
    new haxe.ds.IntMap@344().set(60, 226);
    var keys = new haxe.ds.IntMap@344();
    // keys@2583
    var sdl = keys.keys();
    while (sdl.hasNext()) {
      sdl = sdl.next();
      // get@2580
      if (hxd.$Window.CODEMAP.length <= sdl) {
        // __expand@332
        hxd.$Window.CODEMAP.__expand(sdl);
      }
      hxd.$Window.CODEMAP.bytes[sdl << 2] = keys.get(sdl);
    }
  }

  static function __constructor__(title: hxd.Window, width: <none>, height: Int, flags: Int, _: other) {
    if (this.onClose == null) {
      // closure : onClose@2955
      this.onClose = this.onClose;
    }
    if (this.onMove == null) {
      // closure : onMove@2956
      this.onMove = this.onMove;
    }
    if (this.onMouseModeChange == null) {
      // closure : onMouseModeChange@2957
      this.onMouseModeChange = this.onMouseModeChange;
    }
    this.startMouseY = 0;
    this.startMouseX = 0;
    this.curMouseY = 0;
    this.curMouseX = 0;
    this.windowHeight = 600;
    this.windowWidth = 800;
    this.framerate = null;
    this.monitor = null;
    this.mouseMode = [unknown enum variant];
    this.windowWidth = width;
    this.windowHeight = height;
    this.eventTargets = new haxe.ds.List@325();
    this.resizeEvents = new haxe.ds.List@325();
    this.dropTargets = new haxe.ds.List@325();
    this.flags = flags;
    if (flags != null) {
      if (flags.fixed != null) {
      }
    }
    if (flags.fixed) {
    }
    var fixed = false;
    if (flags != null) {
      if (flags.hidden != null) {
      }
    }
    if (flags.hidden) {
    }
    var hidden = false;
    var dxFlags = 0;
    if (!fixed) {
      dxFlags = dxFlags || 2;
    }
    if (hidden) {
      dxFlags = dxFlags || 1;
    }
    this.window = new dx.Window@331(title, width, height, -2147483648, -2147483648, dxFlags);
  }

  function close() {
    // remove@74
    if (!hxd.$Window.WINDOWS.remove(this)) {
      return;
    }
  }

  function event(_: hxd.Event) {
    while (this.eventTargets.h != null) {
      var et = this.eventTargets.h.item;
      et(e);
    }
  }

  function addEventTarget(_: Function) {
    // add@3043
    this.eventTargets.add(et);
  }

  function removeEventTarget(_: Function) {
    while (this.eventTargets.h != null) {
      var e = this.eventTargets.h.item;
      // fun_compare@16407
      if (fun_compare(e, et)) {
        // remove@3046
        break;
      }
    }
  }

  function addResizeEvent(_: Function) {
    // push@3044
    this.resizeEvents.push(f);
  }

  function removeResizeEvent(_: Function) {
    while (this.resizeEvents.h != null) {
      var e = this.resizeEvents.h.item;
      // fun_compare@16407
      if (fun_compare(e, f)) {
        // remove@3046
        break;
      }
    }
  }

  function onResize(_: Dynamic) {
    while (this.resizeEvents.h != null) {
      var r = this.resizeEvents.h.item;
      r();
    }
  }

  function resize(height: Int, _: Int) {
    if (this.window.displayMode == 1) {
    }
    // resize@3005
    this.window.resize(width, height);
    this.windowWidth = width;
    this.windowHeight = height;
    while (this.resizeEvents.h != null) {
      var f = this.resizeEvents.h.item;
      f();
    }
  }

  function addDragAndDropTarget(_: Function) {
    if (this.dropTargets.length == 0) {
      // set_dragAndDropEnabled@3034
    }
    // push@3044
    this.dropTargets.push(f);
  }

  function removeDragAndDropTarget(_: Function) {
    while (this.dropTargets.h != null) {
      var e = this.dropTargets.h.item;
      // fun_compare@16407
      if (fun_compare(e, f)) {
        // remove@3046
        break;
      }
    }
    if (this.dropTargets.length == 0) {
      // set_dragAndDropEnabled@3034
    }
  }

  function setCursorPos(y: Int, emitEvent: Int, _: other) {
    emitEvent = if (emitEvent == null) {
      false;
    } else {
      emitEvent;
    };
    if (this.mouseMode == [unknown enum variant]) {
      // setCursorPosition@3009
    }
    this.curMouseX = x;
    this.curMouseY = y;
    if (emitEvent) {
      // event@2959
      this.event(new hxd.Event@329([unknown enum variant], x, y));
    }
  }

  function captureMouseEvents(_: Bool) {
    // captureMouseEvents@3012
    this.window.captureMouseEvents(enable);
  }

  function setFullScreen(_: Bool) {
    if (v) {
    }
    // set_displayMode@3003
  }

  function get_mouseX(): Int {
    return this.curMouseX;
  }

  function get_mouseY(): Int {
    return this.curMouseY;
  }

  function get_width(): Int {
    return this.windowWidth;
  }

  function get_height(): Int {
    return this.windowHeight;
  }

  function get_mouseLock(): Bool {
    if (this.mouseMode.constructorIndex == 2) {
    }
    return false;
  }

  function set_mouseLock(_: Bool): Bool {
    if (v) {
    }
    // set_mouseMode@2979
    // type_enum_eq@16377
    return type_enum_eq(this.set_mouseMode([unknown enum variant]), AbsoluteUnbound(true));
  }

  function get_mouseClip(): Bool {
    return this._mouseClip;
  }

  function set_mouseClip(_: Bool): Bool {
    // clipCursor@3021
    this.window.clipCursor(v);
    this._mouseClip = v;
    return v;
  }

  function set_mouseMode(_: other): other {
    // type_enum_eq@16377
    if (type_enum_eq(v, this.mouseMode)) {
      return v;
    }
    var forced = this.onMouseModeChange(this.mouseMode, v);
    if (forced != null) {
      v = forced;
    }
    if (v != [unknown enum variant]) {
    }
    // setRelativeMouseMode@3010
    this.mouseMode = v;
    return v;
  }

  function get_vsync(): Bool {
    return this.window.vsync;
  }

  function set_vsync(_: Bool): Bool {
    this.window.vsync = b;
    return b;
  }

  function get_isFocused(): Bool {
    return !this.wasBlurred;
  }

  function onEvent(_: dx.Event): Bool {
    var eh = null;
    switch (e.type) {
      case 0:
        // onCloseEvent@2984
        return this.onCloseEvent();
        // getValue@16502
        if (!getValue([unknown enum variant])) {
          switch (this.mouseMode.constructorIndex) {
            case 0:
              this.curMouseX = e.mouseX;
              this.curMouseY = e.mouseY;
              eh = new hxd.Event@329([unknown enum variant], e.mouseX, e.mouseY);
            case 1:
              var callback = this.mouseMode.0;
              var ev = new hxd.Event@329([unknown enum variant], e.mouseXRel, e.mouseYRel);
              callback(ev);
              if (!ev.cancel) {
                if (ev.propagate) {
                  ev.cancel = false;
                  ev.propagate = false;
                  ev.relX = this.curMouseX;
                  ev.relY = this.curMouseY;
                  eh = ev;
                }
              }
            case 2:
              this.curMouseX = this.curMouseX + e.mouseXRel;
              this.curMouseY = this.curMouseY + e.mouseYRel;
              eh = new hxd.Event@329([unknown enum variant], this.curMouseX, this.curMouseY);
          }
        }
      case 3:
        // getValue@16502
        if (!getValue([unknown enum variant])) {
          if (this.mouseMode == [unknown enum variant]) {
            this.curMouseX = e.mouseX;
            this.curMouseY = e.mouseY;
          }
          eh = new hxd.Event@329([unknown enum variant], this.curMouseX, this.curMouseY);
          var x = e.button - 1;
          switch (x) {
            case 0:
            case 1:
            case 2:
          }
          eh.button = 1;
        }
      case 4:
        // getValue@16502
        if (!getValue([unknown enum variant])) {
          if (this.mouseMode == [unknown enum variant]) {
            this.curMouseX = e.mouseX;
            this.curMouseY = e.mouseY;
          }
          eh = new hxd.Event@329([unknown enum variant], this.curMouseX, this.curMouseY);
          x = e.button - 1;
          switch (x) {
            case 0:
            case 1:
            case 2:
          }
          eh.button = 1;
        }
      case 5:
        eh = new hxd.Event@329([unknown enum variant], reg24, reg24);
        eh.wheelDelta = -e.wheelDelta;
      case 6:
        switch (e.state) {
          case 3:
            if (this.onMove != null) {
              this.onMove();
            }
          case 4:
            // get_width@3024
            this.windowWidth = this.window.get_width();
            // get_height@3025
            this.windowHeight = this.window.get_height();
            // onResize@2964
            this.onResize(null);
          case 8:
            var cur = hxd.$System.currentNativeCursor;
            hxd.$System.currentNativeCursor = null;
            // setNativeCursor@16496
            setNativeCursor(cur);
            // event@2959
            this.event(new hxd.Event@329([unknown enum variant], null, null));
          case 9:
            // event@2959
            this.event(new hxd.Event@329([unknown enum variant], null, null));
          case 10:
            if (this.window.displayMode == 1) {
              if (this.wasBlurred) {
                // set_displayMode@3003
                // set_displayMode@3003
              }
            }
            this.wasBlurred = false;
            // event@2959
            this.event(new hxd.Event@329([unknown enum variant], null, null));
          case 11:
            this.wasBlurred = true;
            // event@2959
            this.event(new hxd.Event@329([unknown enum variant], null, null));
            ev = new hxd.Event@329([unknown enum variant], null, null);
            while (hxd.$Key.keyPressed.length > 0) {
              var i = 0;
              i++;
              // isDown@15802
              if (isDown(i)) {
                ev.keyCode = i;
                // event@2959
                this.event(ev);
              }
            }
          case 12:
            // onCloseEvent@2984
            return this.onCloseEvent();
        }
      case 7:
        eh = new hxd.Event@329([unknown enum variant], this.curMouseX, this.curMouseY);
        eh.keyCode = e.keyCode;
        if (eh.keyCode && 768 != 0) {
          e.keyCode = eh.keyCode && 255;
          // onEvent@2983
        }
      case 8:
        eh = new hxd.Event@329([unknown enum variant], this.curMouseX, this.curMouseY);
        if (hxd.$Window.CODEMAP.length <= e.keyCode) {
        }
        eh.keyCode = hxd.$Window.CODEMAP.bytes[0 << 2];
        if (eh.keyCode && 768 != 0) {
          e.keyCode = eh.keyCode && 255;
          // onEvent@2983
        }
      case 9:
        eh = new hxd.Event@329([unknown enum variant], eh.keyCode && 255, eh.keyCode && 255);
        eh.charCode = e.keyCode;
      case 10:
        // alloc_array@333
        // <none>@334
        this.dropFiles = <none>(alloc_array([missing expr], 0));
      case 11:
      case 12:
        var event = new hxd.DropFileEvent@18360(this.dropFiles, e.mouseX, e.mouseY);
        while (this.dropTargets.h != null) {
          var dt = this.dropTargets.h.item;
          dt(event);
        }
        this.dropFiles = null;
      case 13:
        hxd.$System.onKeyboardLayoutChange();
    }
    if (eh != null) {
    }
    return true;
  }

  function onCloseEvent(): Bool {
    var ret = this.onClose();
    if (ret) {
      // close@2958
      this.close();
    }
    return ret;
  }

  function get_displayMode(): Int {
    return this.window.displayMode;
  }

  function set_displayMode(_: Int): Int {
    var oldMode = this.window.displayMode;
    if (this.window.displayMode != m) {
      if (this.window.displayMode == 0) {
        if (this.savedSize == null) {
          // get_x@3030
          // get_y@3031
          // get_width@3024
          // get_height@3025
          this.savedSize = {height: this.window.get_height(), width: this.window.get_width(), x: this.window.get_x(), y: this.window.get_y()};
        }
      }
    }
    if (this.flags != null) {
      if (this.flags.hidden) {
        // get_displayMode@2985
        return this.get_displayMode();
      }
    }
    if (m != 0) {
      if (this.monitor != null) {
        // set_displayMode@3003
        // selectedMonitor@2991
        var mon = this.selectedMonitor();
        if (mon != null) {
          // setPosition@3008
          this.window.setPosition(mon.left, mon.top);
          // resize@3005
          this.window.resize(mon.right - mon.left, mon.bottom - mon.top);
        }
      }
    }
    if (m == 1) {
      // getCurrentDisplaySetting@2989
      var cds = this.getCurrentDisplaySetting(null, null);
      if (this.framerate != null) {
      }
      // getBestDisplayMode@2992
      var dm = this.getBestDisplayMode(this.windowWidth, this.windowHeight, cds.framerate);
      if (dm == null) {
        return oldMode;
      }
      this.window.displaySetting = dm.mode;
      // selectedMonitor@2991
      mon = this.selectedMonitor();
      if (mon != null) {
      }
      this.window.selectedMonitor = null;
      // set_displayMode@3003
      // resize@3005
      this.window.resize(dm.mode.width, dm.mode.height);
    } else {
      // set_displayMode@3003
      if (oldMode != m) {
        if (m == 0) {
          if (this.savedSize != null) {
            // setPosition@3008
            this.window.setPosition(this.savedSize.x, this.savedSize.y);
            // resize@3005
            this.window.resize(this.savedSize.width, this.savedSize.height);
            this.savedSize = null;
          }
        }
      }
    }
    // get_displayMode@2985
    return this.get_displayMode();
  }

  function applyDisplay() {
    // get_displayMode@2985
    // set_displayMode@2986
  }

  function setIcon(_: hxd.BitmapData) {
    // getPixels@2946
    var pixels = icon.getPixels();
    // convert@2911
    pixels.convert([unknown enum variant]);
    // setIcon@3019
    this.window.setIcon(pixels.width, pixels.height, pixels.bytes.b);
    // dispose@2916
    pixels.dispose();
  }

  function getCurrentDisplaySetting(registry: other, _: other): other {
    registry = if (registry == null) {
      false;
    } else {
      registry;
    };
    var mon = if (monitorId != null) {
      if (getMonitors().length <= monitorId) {
        null;
      } else {
        getMonitors().array[monitorId];
      };
    } else {
      null;
    };
    if (mon == null) {
    }
    // getCurrentDisplaySetting@3037
    return getCurrentDisplaySetting(mon.name, registry);
  }

  function getDisplaySettings(_: other): hl.types.ArrayObj {
    var map = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    var f = <none>(alloc_array([missing expr], 0));
    if (monitorId == null) {
      monitorId = this.monitor;
    }
    var m = if (getMonitors().length <= monitorId) {
      null;
    } else {
      getMonitors().array[monitorId];
    };
    var l = if (m != null) {
      // getDisplaySettings@3036
      getDisplaySettings(m.name);
    } else {
      // alloc_array@333
      // <none>@334
      <none>(alloc_array([missing expr], 0));
    };
    while (l.length > 0) {
      if (l.length <= 0) {
        var d = null;
      }
      d = l.array[0];
      0++;
      if (hxd.$Window.MIN_HEIGHT <= d.height) {
        if (hxd.$Window.MIN_FRAMERATE > d.framerate) {
          if (d.framerate != 30) {
          }
        }
        if (d.framerate == 60) {
          // push@64
        }
      }
    }
    if (f.length > 0) {
      return f;
    }
    return l;
  }

  function selectedMonitor(): Dynamic {
    var m = if (this.monitor == null) {
      // get_currentMonitorIndex@2993
      this.get_currentMonitorIndex();
    } else {
      this.monitor;
    };
    if (getMonitors().length <= m) {
    }
    return getMonitors().array[m];
  }

  function getBestDisplayMode(height: Int, framerate: Int, _: Int): other {
    var m = {idx: -1, mode: null};
    var defaultId = -1;
    // get_currentMonitorIndex@2993
    // getCurrentDisplaySetting@2989
    var def = this.getCurrentDisplaySetting(this.get_currentMonitorIndex(), true);
    // get_currentMonitorIndex@2993
    // getDisplaySettings@2990
    while (this.getDisplaySettings(this.get_currentMonitorIndex()).length > 0) {
      if (this.getDisplaySettings(this.get_currentMonitorIndex()).length <= 0) {
        var s = null;
      }
      s = this.getDisplaySettings(this.get_currentMonitorIndex()).array[0];
      var i = 0;
      i++;
      if (s.width == def.width) {
        if (s.height == def.height) {
          if (s.framerate == def.framerate) {
            defaultId = i;
          }
        }
      }
      if (s.width == width) {
        if (s.height == height) {
          if (s.framerate == framerate) {
            return {idx: defaultId, mode: s};
          }
          if (s.framerate == def.framerate) {
            m = {idx: defaultId, mode: s};
          }
          if (m.idx == -1) {
            m = {idx: defaultId, mode: s};
          }
        }
      }
    }
    if (m.idx == -1) {
      return {idx: defaultId, mode: def};
    }
    return m;
  }

  function get_currentMonitorIndex(): Int {
    // getCurrentMonitor@3023
    var current = this.window.getCurrentMonitor();
    while (getMonitors().length > 0) {
      if (getMonitors().length <= 0) {
        var m = null;
      }
      m = getMonitors().array[0];
      var i = 0;
      i++;
      if (m.name == current) {
        return i;
      }
    }
    return 0;
  }

  function get_title(): <none> {
    return this.window.title;
  }

  function set_title(_: <none>): <none> {
    // set_title@3002
    return this.window.set_title(t);
  }

  function setCurrent() {
    hxd.$Window.inst = this;
  }
}

class hxd.$Window extends hl.Class {
  var WINDOWS: hl.types.ArrayObj;
  var CODEMAP: hl.types.ArrayBytes_Int;
  var MIN_HEIGHT: Int;
  var MIN_FRAMERATE: Int;
  var inst: hxd.Window;

  dynamic function dispatchEvent(): Bool {
    // onEvent@2983
    return hxd.$Window.inst.onEvent(e);
  }

  dynamic function hasWindow(): Bool {
    if (hxd.$Window.WINDOWS.length > 0) {
    }
    return false;
  }

  dynamic function getInstance(): hxd.Window {
    return hxd.$Window.inst;
  }

  dynamic function getMonitors(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    while (getMonitors().length > 0) {
      if (getMonitors().length <= 0) {
        var m = null;
      }
      m = getMonitors().array[0];
      0++;
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  dynamic function initChars() {
    while (26 > 0) {
      var i = 0;
      i++;
      if (hxd.$Window.CODEMAP.length <= 97 + i) {
        // __expand@332
        hxd.$Window.CODEMAP.__expand(97 + i);
      }
      hxd.$Window.CODEMAP.bytes[97 + i << 2] = 65 + i;
    }
    if (hxd.$Window.CODEMAP.length <= 1058) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1058);
    }
    hxd.$Window.CODEMAP.bytes[1058 << 2] = 112;
    if (hxd.$Window.CODEMAP.length <= 1059) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1059);
    }
    hxd.$Window.CODEMAP.bytes[1059 << 2] = 113;
    if (hxd.$Window.CODEMAP.length <= 1060) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1060);
    }
    hxd.$Window.CODEMAP.bytes[1060 << 2] = 114;
    if (hxd.$Window.CODEMAP.length <= 1061) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1061);
    }
    hxd.$Window.CODEMAP.bytes[1061 << 2] = 115;
    if (hxd.$Window.CODEMAP.length <= 1062) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1062);
    }
    hxd.$Window.CODEMAP.bytes[1062 << 2] = 116;
    if (hxd.$Window.CODEMAP.length <= 1063) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1063);
    }
    hxd.$Window.CODEMAP.bytes[1063 << 2] = 117;
    if (hxd.$Window.CODEMAP.length <= 1064) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1064);
    }
    hxd.$Window.CODEMAP.bytes[1064 << 2] = 118;
    if (hxd.$Window.CODEMAP.length <= 1065) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1065);
    }
    hxd.$Window.CODEMAP.bytes[1065 << 2] = 119;
    if (hxd.$Window.CODEMAP.length <= 1066) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1066);
    }
    hxd.$Window.CODEMAP.bytes[1066 << 2] = 120;
    if (hxd.$Window.CODEMAP.length <= 1067) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1067);
    }
    hxd.$Window.CODEMAP.bytes[1067 << 2] = 121;
    if (hxd.$Window.CODEMAP.length <= 1068) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1068);
    }
    hxd.$Window.CODEMAP.bytes[1068 << 2] = 122;
    if (hxd.$Window.CODEMAP.length <= 1069) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1069);
    }
    hxd.$Window.CODEMAP.bytes[1069 << 2] = 123;
    if (hxd.$Window.CODEMAP.length <= 1104) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1104);
    }
    hxd.$Window.CODEMAP.bytes[1104 << 2] = 124;
    if (hxd.$Window.CODEMAP.length <= 1105) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1105);
    }
    hxd.$Window.CODEMAP.bytes[1105 << 2] = 125;
    if (hxd.$Window.CODEMAP.length <= 1106) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1106);
    }
    hxd.$Window.CODEMAP.bytes[1106 << 2] = 126;
    if (hxd.$Window.CODEMAP.length <= 1107) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1107);
    }
    hxd.$Window.CODEMAP.bytes[1107 << 2] = 127;
    if (hxd.$Window.CODEMAP.length <= 1108) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1108);
    }
    hxd.$Window.CODEMAP.bytes[1108 << 2] = 128;
    if (hxd.$Window.CODEMAP.length <= 1109) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1109);
    }
    hxd.$Window.CODEMAP.bytes[1109 << 2] = 129;
    if (hxd.$Window.CODEMAP.length <= 1110) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1110);
    }
    hxd.$Window.CODEMAP.bytes[1110 << 2] = 130;
    if (hxd.$Window.CODEMAP.length <= 1111) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1111);
    }
    hxd.$Window.CODEMAP.bytes[1111 << 2] = 131;
    if (hxd.$Window.CODEMAP.length <= 1112) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1112);
    }
    hxd.$Window.CODEMAP.bytes[1112 << 2] = 132;
    if (hxd.$Window.CODEMAP.length <= 1113) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1113);
    }
    hxd.$Window.CODEMAP.bytes[1113 << 2] = 133;
    if (hxd.$Window.CODEMAP.length <= 1114) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1114);
    }
    hxd.$Window.CODEMAP.bytes[1114 << 2] = 134;
    if (hxd.$Window.CODEMAP.length <= 1115) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1115);
    }
    hxd.$Window.CODEMAP.bytes[1115 << 2] = 135;
    if (hxd.$Window.CODEMAP.length <= 1084) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1084);
    }
    hxd.$Window.CODEMAP.bytes[1084 << 2] = 111;
    if (hxd.$Window.CODEMAP.length <= 1085) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1085);
    }
    hxd.$Window.CODEMAP.bytes[1085 << 2] = 106;
    if (hxd.$Window.CODEMAP.length <= 1086) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1086);
    }
    hxd.$Window.CODEMAP.bytes[1086 << 2] = 109;
    if (hxd.$Window.CODEMAP.length <= 1087) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1087);
    }
    hxd.$Window.CODEMAP.bytes[1087 << 2] = 107;
    if (hxd.$Window.CODEMAP.length <= 1088) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1088);
    }
    hxd.$Window.CODEMAP.bytes[1088 << 2] = 108;
    if (hxd.$Window.CODEMAP.length <= 1089) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1089);
    }
    hxd.$Window.CODEMAP.bytes[1089 << 2] = 97;
    if (hxd.$Window.CODEMAP.length <= 1090) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1090);
    }
    hxd.$Window.CODEMAP.bytes[1090 << 2] = 98;
    if (hxd.$Window.CODEMAP.length <= 1091) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1091);
    }
    hxd.$Window.CODEMAP.bytes[1091 << 2] = 99;
    if (hxd.$Window.CODEMAP.length <= 1092) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1092);
    }
    hxd.$Window.CODEMAP.bytes[1092 << 2] = 100;
    if (hxd.$Window.CODEMAP.length <= 1093) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1093);
    }
    hxd.$Window.CODEMAP.bytes[1093 << 2] = 101;
    if (hxd.$Window.CODEMAP.length <= 1094) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1094);
    }
    hxd.$Window.CODEMAP.bytes[1094 << 2] = 102;
    if (hxd.$Window.CODEMAP.length <= 1095) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1095);
    }
    hxd.$Window.CODEMAP.bytes[1095 << 2] = 103;
    if (hxd.$Window.CODEMAP.length <= 1096) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1096);
    }
    hxd.$Window.CODEMAP.bytes[1096 << 2] = 104;
    if (hxd.$Window.CODEMAP.length <= 1097) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1097);
    }
    hxd.$Window.CODEMAP.bytes[1097 << 2] = 105;
    if (hxd.$Window.CODEMAP.length <= 1098) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1098);
    }
    hxd.$Window.CODEMAP.bytes[1098 << 2] = 96;
    if (hxd.$Window.CODEMAP.length <= 1099) {
      // __expand@332
      hxd.$Window.CODEMAP.__expand(1099);
    }
    hxd.$Window.CODEMAP.bytes[1099 << 2] = 110;
    // set@2579
    new haxe.ds.IntMap@344().set(1225, 272);
    // set@2579
    new haxe.ds.IntMap@344().set(1229, 528);
    // set@2579
    new haxe.ds.IntMap@344().set(1224, 273);
    // set@2579
    new haxe.ds.IntMap@344().set(1228, 529);
    // set@2579
    new haxe.ds.IntMap@344().set(1226, 274);
    // set@2579
    new haxe.ds.IntMap@344().set(1230, 530);
    // set@2579
    new haxe.ds.IntMap@344().set(1227, 91);
    // set@2579
    new haxe.ds.IntMap@344().set(1231, 92);
    // set@2579
    new haxe.ds.IntMap@344().set(1075, 33);
    // set@2579
    new haxe.ds.IntMap@344().set(1078, 34);
    // set@2579
    new haxe.ds.IntMap@344().set(1077, 35);
    // set@2579
    new haxe.ds.IntMap@344().set(1074, 36);
    // set@2579
    new haxe.ds.IntMap@344().set(1080, 37);
    // set@2579
    new haxe.ds.IntMap@344().set(1082, 38);
    // set@2579
    new haxe.ds.IntMap@344().set(1079, 39);
    // set@2579
    new haxe.ds.IntMap@344().set(1081, 40);
    // set@2579
    new haxe.ds.IntMap@344().set(1073, 45);
    // set@2579
    new haxe.ds.IntMap@344().set(127, 46);
    // set@2579
    new haxe.ds.IntMap@344().set(1085, 106);
    // set@2579
    new haxe.ds.IntMap@344().set(1087, 107);
    // set@2579
    new haxe.ds.IntMap@344().set(1088, 108);
    // set@2579
    new haxe.ds.IntMap@344().set(1086, 109);
    // set@2579
    new haxe.ds.IntMap@344().set(1099, 110);
    // set@2579
    new haxe.ds.IntMap@344().set(1084, 111);
    // set@2579
    new haxe.ds.IntMap@344().set(39, 222);
    // set@2579
    new haxe.ds.IntMap@344().set(44, 188);
    // set@2579
    new haxe.ds.IntMap@344().set(45, 189);
    // set@2579
    new haxe.ds.IntMap@344().set(46, 190);
    // set@2579
    new haxe.ds.IntMap@344().set(47, 191);
    // set@2579
    new haxe.ds.IntMap@344().set(59, 186);
    // set@2579
    new haxe.ds.IntMap@344().set(61, 187);
    // set@2579
    new haxe.ds.IntMap@344().set(91, 219);
    // set@2579
    new haxe.ds.IntMap@344().set(92, 220);
    // set@2579
    new haxe.ds.IntMap@344().set(93, 221);
    // set@2579
    new haxe.ds.IntMap@344().set(96, 192);
    // set@2579
    new haxe.ds.IntMap@344().set(167, 220);
    // set@2579
    new haxe.ds.IntMap@344().set(41, 219);
    // set@2579
    new haxe.ds.IntMap@344().set(94, 221);
    // set@2579
    new haxe.ds.IntMap@344().set(249, 192);
    // set@2579
    new haxe.ds.IntMap@344().set(58, 191);
    // set@2579
    new haxe.ds.IntMap@344().set(33, 223);
    // set@2579
    new haxe.ds.IntMap@344().set(36, 186);
    // set@2579
    new haxe.ds.IntMap@344().set(1101, 93);
    // set@2579
    new haxe.ds.IntMap@344().set(1057, 20);
    // set@2579
    new haxe.ds.IntMap@344().set(1071, 145);
    // set@2579
    new haxe.ds.IntMap@344().set(1072, 19);
    // set@2579
    new haxe.ds.IntMap@344().set(1083, 144);
    // set@2579
    new haxe.ds.IntMap@344().set(60, 226);
    var keys = new haxe.ds.IntMap@344();
    // keys@2583
    var sdl = keys.keys();
    while (sdl.hasNext()) {
      sdl = sdl.next();
      // get@2580
      if (hxd.$Window.CODEMAP.length <= sdl) {
        // __expand@332
        hxd.$Window.CODEMAP.__expand(sdl);
      }
      hxd.$Window.CODEMAP.bytes[sdl << 2] = keys.get(sdl);
    }
  }

  dynamic function __constructor__(width: <none>, height: Int, flags: Int, _: other) {
    if (this.onClose == null) {
      // closure : onClose@2955
      this.onClose = this.onClose;
    }
    if (this.onMove == null) {
      // closure : onMove@2956
      this.onMove = this.onMove;
    }
    if (this.onMouseModeChange == null) {
      // closure : onMouseModeChange@2957
      this.onMouseModeChange = this.onMouseModeChange;
    }
    this.startMouseY = 0;
    this.startMouseX = 0;
    this.curMouseY = 0;
    this.curMouseX = 0;
    this.windowHeight = 600;
    this.windowWidth = 800;
    this.framerate = null;
    this.monitor = null;
    this.mouseMode = [unknown enum variant];
    this.windowWidth = width;
    this.windowHeight = height;
    this.eventTargets = new haxe.ds.List@325();
    this.resizeEvents = new haxe.ds.List@325();
    this.dropTargets = new haxe.ds.List@325();
    this.flags = flags;
    if (flags != null) {
      if (flags.fixed != null) {
      }
    }
    if (flags.fixed) {
    }
    var fixed = false;
    if (flags != null) {
      if (flags.hidden != null) {
      }
    }
    if (flags.hidden) {
    }
    var hidden = false;
    var dxFlags = 0;
    if (!fixed) {
      dxFlags = dxFlags || 2;
    }
    if (hidden) {
      dxFlags = dxFlags || 1;
    }
    this.window = new dx.Window@331(title, width, height, -2147483648, -2147483648, dxFlags);
  }
}

class hxd._Window.$NativeDroppedFile extends hl.Class {

  dynamic function __constructor__(_: <none>) {
    // __constructor__@3042
    __constructor__(this, file);
  }
}

class hxd._Window.NativeDroppedFile extends hxd.DroppedFile {

  static function __constructor__(file: hxd._Window.NativeDroppedFile, _: <none>) {
    // __constructor__@3042
    __constructor__(this, file);
  }

  function getBytes(_: Function) {
    // closure capture
    <construct0>().0 = callback;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@36393
    // delay@2867
  }
}

static function <none>(_: other) {
  // getBytes@15993
  reg0.0(getBytes(reg0.1.file));
}

static function <none>(): hl.types.ArrayBytes_Int {
  // alloc_bytes@14396
  // allocI32@53
  while (2048 > 0) {
    var i = 0;
    i++;
    // push@302
  }
  return allocI32(alloc_bytes(0), 0);
}

