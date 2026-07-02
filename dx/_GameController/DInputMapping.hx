// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class dx._GameController.DInputMapping {
  var guid: Int;
  var name: hl.Bytes;
  var button: other;
  static var DEFAULTS: hl.types.ArrayObj;

  static function parseDefaults(): other {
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

  static function __constructor__(s: dx._GameController.DInputMapping, _: <none>) {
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

