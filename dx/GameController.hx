// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class dx.$GameController extends hl.Class {
  var CONFIG: other;
  var NUM_BUTTONS: Int;
  var NUM_AXES: Int;
  var UID: Int;
  var ALL: hl.types.ArrayObj;

  dynamic function __constructor__() {}

  dynamic function detect() {
    // closure : <none>@27876
    // gctrl_detect@27875
    gctrl_detect(onDetect.<none>);
  }

  dynamic function init() {
    var mappings = parseDefaults();
    // gctrl_init@27874
    gctrl_init(mappings);
  }
}

class dx.GameController {
  var ptr: other;
  var index: Int;
  var name: <none>;
  var buttons: Int;
  var axes: hl.Bytes;
  var rumbleEnd: other;
  static var CONFIG: other;
  static var NUM_BUTTONS: Int;
  static var NUM_AXES: Int;
  static var UID: Int;
  static var ALL: hl.types.ArrayObj;

  static function __constructor__(_: dx.GameController) {}

  static function detect(onDetect: Function) {
    // closure : <none>@27876
    // gctrl_detect@27875
    gctrl_detect(onDetect.<none>);
  }

  static function init() {
    var mappings = parseDefaults();
    // gctrl_init@27874
    gctrl_init(mappings);
  }

  function update() {
    // gctrl_update@27877
    gctrl_update(this);
    if (this.rumbleEnd != null) {
      if (this.rumbleEnd != null) {
        // gctrl_set_vibration@27878
        gctrl_set_vibration(this.ptr, 0);
        this.rumbleEnd = null;
      }
    }
  }

  function rumble(time_s: Float, _: Float) {
    // gctrl_set_vibration@27878
    gctrl_set_vibration(this.ptr, strength);
    this.rumbleEnd = sys_time() + time_s;
  }

  function getAxis(_: Int): Float {
    if (0 <= i) {
    }
    if (dx.$GameController.NUM_AXES <= i) {
      return 0;
    }
    return this.axes[i * 8];
  }

  function getButtons(): Int {
    return this.buttons;
  }
}

class dx._GameController.$DInputButton extends hl.Class {

  dynamic function __constructor__(mask: Int, axis: Int, _: Int) {
    this.num = num;
    this.mask = mask;
    this.axis = axis;
  }
}

class dx._GameController.$DInputMapping extends hl.Class {
  var DEFAULTS: hl.types.ArrayObj;

  dynamic function parseDefaults(): other {
    // alloc_array@333
    // <none>@334
    while (dx._GameController.$DInputMapping.DEFAULTS.length > 0) {
      if (dx._GameController.$DInputMapping.DEFAULTS.length <= 0) {
        var s = null;
      }
      s = dx._GameController.$DInputMapping.DEFAULTS.array[0];
      0++;
      // push@64
    }
    var a = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    var n = alloc_array([missing expr], a.length);
    while (a.length > 0) {
      var i = 0;
      i++;
      if (a.length <= i) {
      }
      n[i] = a.array[i];
    }
    return n;
  }

  dynamic function __constructor__(_: <none>) {
    // split@7
    var a = s.split(",");
    // shift@66
    var suid = a.shift();
    // substr@8
    // __add__@21
    // parseInt@389
    var vendor = parseInt("0x" + suid.substr(8, 4));
    // substr@8
    // __add__@21
    // parseInt@389
    var product = parseInt("0x" + suid.substr(16, 4));
    this.guid = product && 255 << 24 || product && 65280 << 8 || vendor && 255 << 8 || vendor && 65280 >> 8;
    // shift@66
    // toUtf8@11
    this.name = a.shift().toUtf8();
    // alloc_array@333
    this.button = alloc_array([missing expr], 20);
    while (a.length > 0) {
      if (a.length <= 0) {
        var e = null;
      }
      e = a.array[0];
      0++;
      // split@7
      var p = e.split(":");
      if (p.length != 2) {
        continue;
      }
      if (p.length <= 1) {
      }
      // charCodeAt@3
      if (p.array[1].charCodeAt(0) == null) {
        var btn = null;
      }
      switch (p.array[1].charCodeAt(0)) {
        default:
          btn = null;
        case 97:
          if (p.length <= 1) {
          }
          btn = new dx._GameController.DInputButton@20064(-1, -1, null);
        case 98:
          if (p.length <= 1) {
          }
          btn = new dx._GameController.DInputButton@20064(null, 0, -1);
        case 104:
          if (p.length <= 1) {
          }
          // substr@8
          // split@7
          var ba = p.array[1].substr(1, null).split(".");
          if (ba == null) {
            btn = null;
          }
          if (ba.length <= 0) {
          }
          if (ba.length <= 1) {
          }
          btn = new dx._GameController.DInputButton@20064(null, null, -1);
      }
      if (btn == null) {
        continue;
      }
      if (p.length <= 0) {
      }
      if (p.array[0] != null) {
        if (p.array[0].length == 11) {
          // string_compare@2484
        }
      }
      if (string_compare(p.array[0].bytes, "lefttrigger", p.array[0].length) != 0) {
        if (p.array[0] != null) {
          if (p.array[0].length == 5) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(p.array[0].bytes, "leftx", p.array[0].length) != 0) {
        if (p.array[0] != null) {
          if (p.array[0].length == 5) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(p.array[0].bytes, "lefty", p.array[0].length) != 0) {
        if (p.array[0] != null) {
          if (p.array[0].length == 12) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(p.array[0].bytes, "righttrigger", p.array[0].length) != 0) {
        if (p.array[0] != null) {
          if (p.array[0].length == 6) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(p.array[0].bytes, "rightx", p.array[0].length) != 0) {
        if (p.array[0] != null) {
          if (p.array[0].length == 6) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(p.array[0].bytes, "righty", p.array[0].length) != 0) {
        if (p.length <= 0) {
        }
        if (p.array[0] != null) {
          if (p.array[0].length == 1) {
            // string_compare@2484
          }
        }
        if (string_compare(p.array[0].bytes, "a", p.array[0].length) != 0) {
          if (p.array[0] != null) {
            if (p.array[0].length == 1) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(p.array[0].bytes, "b", p.array[0].length) != 0) {
          if (p.array[0] != null) {
            if (p.array[0].length == 4) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(p.array[0].bytes, "back", p.array[0].length) != 0) {
          if (p.array[0] != null) {
            if (p.array[0].length == 6) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(p.array[0].bytes, "dpdown", p.array[0].length) != 0) {
          if (p.array[0] != null) {
            if (p.array[0].length == 6) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(p.array[0].bytes, "dpleft", p.array[0].length) != 0) {
          if (p.array[0] != null) {
            if (p.array[0].length == 7) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(p.array[0].bytes, "dpright", p.array[0].length) != 0) {
          if (p.array[0] != null) {
            if (p.array[0].length == 4) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(p.array[0].bytes, "dpup", p.array[0].length) != 0) {
          if (p.array[0] != null) {
            if (p.array[0].length == 12) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(p.array[0].bytes, "leftshoulder", p.array[0].length) != 0) {
          if (p.array[0] != null) {
            if (p.array[0].length == 9) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(p.array[0].bytes, "leftstick", p.array[0].length) != 0) {
          if (p.array[0] != null) {
            if (p.array[0].length == 13) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(p.array[0].bytes, "rightshoulder", p.array[0].length) != 0) {
          if (p.array[0] != null) {
            if (p.array[0].length == 10) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(p.array[0].bytes, "rightstick", p.array[0].length) != 0) {
          if (p.array[0] != null) {
            if (p.array[0].length == 5) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(p.array[0].bytes, "start", p.array[0].length) != 0) {
          if (p.array[0] != null) {
            if (p.array[0].length == 1) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(p.array[0].bytes, "x", p.array[0].length) != 0) {
          if (p.array[0] != null) {
            if (p.array[0].length == 1) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(p.array[0].bytes, "y", p.array[0].length) != 0) {
          var idx = null;
          idx = [unknown enum variant];
          idx = [unknown enum variant];
          idx = [unknown enum variant];
          idx = [unknown enum variant];
          idx = [unknown enum variant];
          idx = [unknown enum variant];
          idx = [unknown enum variant];
          idx = [unknown enum variant];
          idx = [unknown enum variant];
          idx = [unknown enum variant];
          idx = [unknown enum variant];
          idx = [unknown enum variant];
          idx = [unknown enum variant];
        }
        idx = [unknown enum variant];
        if (idx != null) {
          this.button[6 + idx.constructorIndex] = btn;
        }
        this.button[4] = btn;
        this.button[0] = btn;
        this.button[1] = btn;
        this.button[5] = btn;
        this.button[2] = btn;
      }
      this.button[3] = btn;
    }
  }
}

static function <none>(ptr: Function, name: other, _: hl.Bytes) {
  if (reg2 != null) {
    var d = new dx.GameController@3206();
    d.ptr = name;
    // fromUTF8@19
    d.name = fromUTF8(reg2);
    reg10++;
    dx.$GameController.UID = reg10;
    d.index = dx.$GameController.UID;
    // alloc_bytes@25
    d.axes = alloc_bytes(dx.$GameController.NUM_AXES * 8);
    // gctrl_update@27877
    gctrl_update(d);
    if (d.rumbleEnd != null) {
      if (d.rumbleEnd != null) {
        // gctrl_set_vibration@27878
        gctrl_set_vibration(d.ptr, 0);
        d.rumbleEnd = null;
      }
    }
    // push@64
    ptr(d, true);
  } else {
    while (dx.$GameController.ALL.length > 0) {
      if (dx.$GameController.ALL.length <= 0) {
        d = null;
      }
      d = dx.$GameController.ALL.array[0];
      0++;
      if (d.ptr == name) {
        // remove@74
        ptr(d, false);
        break;
      }
    }
  }
}

