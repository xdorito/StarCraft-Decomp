// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.ui.CssParser extends h2d.domkit.CustomParser {

  static function __constructor__(_: shiro.ui.CssParser) {
    // __constructor__@8622
    __constructor__(this);
  }

  function parseTextTransform(_: other): other {
    if (v.constructorIndex == 0) {
      if (v.0 != null) {
        if (v.0.length == 10) {
          // string_compare@2484
        }
      }
      if (string_compare(v.0.bytes, "capitalize", v.0.length) != 0) {
        if (v.0 != null) {
          if (v.0.length == 9) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(v.0.bytes, "lowercase", v.0.length) != 0) {
        if (v.0 != null) {
          if (v.0.length == 4) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(v.0.bytes, "none", v.0.length) != 0) {
        if (v.0 != null) {
          if (v.0.length == 9) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(v.0.bytes, "uppercase", v.0.length) != 0) {
        // invalidProp@8574
        return this.invalidProp(null);
        return [unknown enum variant];
        return [unknown enum variant];
        return null;
      }
      return [unknown enum variant];
    }
    // invalidProp@8574
    return this.invalidProp(null);
  }

  function parseBgType(_: other): <none> {
    if (value.constructorIndex == 0) {
      if (value.0 != null) {
        if (value.0.length == 7) {
          // string_compare@2484
        }
      }
      if (string_compare(value.0.bytes, "default", value.0.length) != 0) {
        if (value.0 != null) {
          if (value.0.length == 4) {
            // string_compare@2484
          }
        }
        if (string_compare(value.0.bytes, "none", value.0.length) != 0) {
          if (value.0 != null) {
            if (value.0.length == 7) {
              // string_compare@2484
            }
          }
        }
      }
      if (string_compare(value.0.bytes, "dynamic", value.0.length) != 0) {
        // invalidProp@8574
        return this.invalidProp(null);
        return null;
      }
      return "dynamic";
    }
    // invalidProp@8574
    return this.invalidProp(null);
  }

  function parseBgShadow(_: other): other {
    var inset = false;
    var values = null;
    switch (value.constructorIndex) {
      default:
        // invalidProp@8574
      case 0:
        if (value.0 == "none") {
          return null;
        }
        // invalidProp@8574
      case 7:
        var v = value.0;
        values = v;
    }
    if (values.length <= 0) {
    }
    if (values.array[0].constructorIndex == 0) {
      if (values.array[0].0 == "inset") {
        inset = true;
        // shift@66
      }
    }
    if (3 > values.length) {
      // invalidProp@8574
    }
    var spreadRadiusX = if (values.length > 4) {
      if (values.length <= 3) {
      }
      // parseFloat@8586
      this.parseFloat(values.array[3]);
    } else {
      0;
    };
    var spreadRadiusY = if (values.length > 5) {
      if (values.length <= 4) {
      }
      // parseFloat@8586
      this.parseFloat(values.array[4]);
    } else {
      spreadRadiusX;
    };
    if (values.length <= 0) {
    }
    // parseFloat@8586
    if (values.length <= 1) {
    }
    // parseFloat@8586
    if (values.length > 3) {
      if (values.length <= 2) {
      }
      // parseFloat@8586
    }
    if (values.length <= values.length - 1) {
    }
    // parseColor@8578
    return {blurRadius: 0.5, color: this.parseColor(values.array[values.length - 1]), inset: inset, offsetX: this.parseFloat(values.array[0]), offsetY: this.parseFloat(values.array[1]), spreadRadiusX: spreadRadiusY, spreadRadiusY: spreadRadiusY};
  }

  function parseBgImage(_: other): other {
    switch (value.constructorIndex) {
      default:
        // invalidProp@8574
        return this.invalidProp(null);
        if (value.0 == "none") {
          return null;
        }
        // invalidProp@8574
        return this.invalidProp(null);
        var path = value.0;
        return {mode: 0, path: path};
        if (value.0.length == 2) {
          if (value.0.length <= 0) {
          }
          if (value.0.array[0].constructorIndex == 1) {
            path = value.0.array[0].0;
            var mode = if (value.0.length <= 1) {
              null;
            } else {
              value.0.array[1];
            };
            // parseBgImageMode@8627
            return {mode: this.parseBgImageMode(mode), path: path};
          }
          // invalidProp@8574
          return this.invalidProp(null);
        }
        // invalidProp@8574
        return this.invalidProp(null);
    }
  }

  function parseBgImageMode(_: other): Int {
    // parseIdent@8575
    var x = this.parseIdent(value);
    if (x != null) {
      if (x.length == 6) {
        // string_compare@2484
      }
    }
    if (string_compare(x.bytes, "center", x.length) != 0) {
      if (x != null) {
        if (x.length == 3) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(x.bytes, "fit", x.length) != 0) {
      if (x != null) {
        if (x.length == 6) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(x.bytes, "repeat", x.length) != 0) {
      if (x != null) {
        if (x.length == 7) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(x.bytes, "stretch", x.length) != 0) {
      // invalidProp@8574
      return this.invalidProp("should be fit|center|repeat|stretch");
      return 0;
      return 1;
      return 2;
    }
    return 3;
  }

  function parseBgGradient(_: other): other {
    switch (value.constructorIndex) {
      default:
        // invalidProp@8574
        return this.invalidProp(null);
        if (value.0 == "none") {
          return null;
        }
        // invalidProp@8574
        return this.invalidProp(null);
        if (value.0 == "linear") {
          if (value.1.length == 3) {
            var a = if (value.1.length <= 0) {
              null;
            } else {
              value.1.array[0];
            };
            var c1 = if (value.1.length <= 1) {
              null;
            } else {
              value.1.array[1];
            };
            var c2 = if (value.1.length <= 2) {
              null;
            } else {
              value.1.array[2];
            };
            // parseAngleDeg@8616
            // parseColor@8578
            // parseColor@8578
            return {angle: this.parseAngleDeg(a), color1: this.parseColor(c1), color2: this.parseColor(c2)};
          }
          // invalidProp@8574
          return this.invalidProp(null);
        }
        // invalidProp@8574
        return this.invalidProp(null);
    }
  }

  function parseBgOutline(_: other): other {
    switch (value.constructorIndex) {
      default:
        // invalidProp@8574
        return this.invalidProp(null);
        if (value.0 == "none") {
          return null;
        }
        // invalidProp@8574
        return this.invalidProp(null);
        if (value.0.length == 2) {
          if (value.0.length <= 0) {
          }
          var color = if (value.0.length <= 1) {
            null;
          } else {
            value.0.array[1];
          };
          switch (value.0.array[0].constructorIndex) {
            default:
              // invalidProp@8574
              return this.invalidProp(null);
              var thick = value.0.array[0].0;
              // parseColor@8578
              return {color: this.parseColor(color), thick: thick};
              thick = value.0.array[0].0;
              // parseColor@8578
              return {color: this.parseColor(color), thick: 0 + thick};
          }
        }
        // invalidProp@8574
        return this.invalidProp(null);
    }
  }

  function parseBgBlend(_: other): other {
    if (value.constructorIndex == 0) {
      if (value.0 != null) {
        if (value.0.length == 3) {
          // string_compare@2484
        }
      }
      if (string_compare(value.0.bytes, "add", value.0.length) != 0) {
        if (value.0 != null) {
          if (value.0.length == 5) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(value.0.bytes, "alpha", value.0.length) != 0) {
        if (value.0 != null) {
          if (value.0.length == 4) {
            // string_compare@2484
          }
        }
        if (string_compare(value.0.bytes, "none", value.0.length) != 0) {
          if (value.0 != null) {
            if (value.0.length == 8) {
              // string_compare@2484
            }
          }
        }
      }
      if (string_compare(value.0.bytes, "multiply", value.0.length) != 0) {
        // invalidProp@8574
        return this.invalidProp(null);
        return 1;
        return 0;
      }
      return 2;
    }
    // invalidProp@8574
    return this.invalidProp(null);
  }

  function parseBgBorderStyle(_: other): hl.types.ArrayObj {
    // closure : <none>@18408
    var parse = this.<none>;
    if (value.constructorIndex == 7) {
      var arr = value.0;
      // alloc_array@333
      // <none>@334
      while (arr.length > 0) {
        if (arr.length <= 0) {
          var a = null;
        }
        a = arr.array[0];
        0++;
        // push@64
      }
      return <none>(alloc_array([missing expr], 0));
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = parse(value);
    // <none>@334
    return <none>(alloc_array([missing expr], 1));
  }

  function parseBoxF(_: other): other {
    switch (value.constructorIndex) {
      default:
        // invalidProp@8574
        return this.invalidProp(null);
        // parseFloat@8586
        var v = this.parseFloat(value);
        return {bottom: v, left: v, right: v, top: v};
        // parseFloat@8586
        v = this.parseFloat(value);
        return {bottom: v, left: v, right: v, top: v};
        switch (value.0.length) {
          default:
            // invalidProp@8574
            return this.invalidProp(null);
            v = if (value.0.length <= 0) {
              null;
            } else {
              value.0.array[0];
            };
            // parseFloat@8586
            // parseFloat@8586
            // parseFloat@8586
            // parseFloat@8586
            return {bottom: this.parseFloat(v), left: this.parseFloat(v), right: this.parseFloat(v), top: this.parseFloat(v)};
            v = if (value.0.length <= 0) {
              null;
            } else {
              value.0.array[0];
            };
            var h = if (value.0.length <= 1) {
              null;
            } else {
              value.0.array[1];
            };
            // parseFloat@8586
            // parseFloat@8586
            // parseFloat@8586
            // parseFloat@8586
            return {bottom: this.parseFloat(v), left: this.parseFloat(h), right: this.parseFloat(h), top: this.parseFloat(v)};
            v = if (value.0.length <= 0) {
              null;
            } else {
              value.0.array[0];
            };
            h = if (value.0.length <= 1) {
              null;
            } else {
              value.0.array[1];
            };
            var k = if (value.0.length <= 2) {
              null;
            } else {
              value.0.array[2];
            };
            // parseFloat@8586
            // parseFloat@8586
            // parseFloat@8586
            // parseFloat@8586
            return {bottom: this.parseFloat(k), left: this.parseFloat(h), right: this.parseFloat(h), top: this.parseFloat(v)};
            v = if (value.0.length <= 0) {
              null;
            } else {
              value.0.array[0];
            };
            h = if (value.0.length <= 1) {
              null;
            } else {
              value.0.array[1];
            };
            k = if (value.0.length <= 2) {
              null;
            } else {
              value.0.array[2];
            };
            var l = if (value.0.length <= 3) {
              null;
            } else {
              value.0.array[3];
            };
            // parseFloat@8586
            // parseFloat@8586
            // parseFloat@8586
            // parseFloat@8586
            return {bottom: this.parseFloat(k), left: this.parseFloat(l), right: this.parseFloat(h), top: this.parseFloat(v)};
        }
    }
  }

  function transitionBoxF(b: other, p: other, _: Float): other {
    if (a != null) {
    }
    if (b == null) {
      return b;
    }
    return {bottom: b.bottom - a.bottom * p + a.bottom, left: b.left - a.left * p + a.left, right: b.right - a.right * p + a.right, top: b.top - a.top * p + a.top};
  }
}

class shiro.ui.$CssParser extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@8622
    __constructor__(this);
  }
}

class shiro.ui.$BorderStyle extends hl.Enum {

  dynamic function Bevel(_: other, _: other, _: other): other {
    return Bevel(reg0, reg1, reg2, reg3);
  }

  dynamic function Radius(_: other, _: other, _: other): other {
    return Radius(reg0, reg1, reg2, reg3);
  }

  dynamic function Skew(_: other): other {
    return Skew(reg0, reg1);
  }
}

static function <none>(value: shiro.ui.CssParser, _: other): other {
  if (reg1.constructorIndex == 8) {
    var v = reg1.1;
    if (reg1.0 != null) {
      if (reg1.0.length == 5) {
        // string_compare@2484
      }
    }
    if (string_compare(reg1.0.bytes, "bevel", reg1.0.length) != 0) {
      if (reg1.0 != null) {
        if (reg1.0.length == 6) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(reg1.0.bytes, "radius", reg1.0.length) != 0) {
      if (reg1.0 != null) {
        if (reg1.0.length == 4) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(reg1.0.bytes, "skew", reg1.0.length) != 0) {
      // invalidProp@8574
      return value.invalidProp(null);
      // parseBoxF@8632
      var box = value.parseBoxF(VGroup(v));
      return Bevel(box.top, box.right, box.bottom, box.left);
      // parseBoxF@8632
      box = value.parseBoxF(VGroup(v));
      return Radius(box.top, box.right, box.bottom, box.left);
    }
    switch (v.length) {
      default:
        // invalidProp@8574
        return value.invalidProp(null);
        v = if (v.length <= 0) {
          null;
        } else {
          v.array[0];
        };
        // parseFloat@8586
        // parseFloat@8586
        return Skew(value.parseFloat(v), value.parseFloat(v));
        var l = if (v.length <= 0) {
          null;
        } else {
          v.array[0];
        };
        var r = if (v.length <= 1) {
          null;
        } else {
          v.array[1];
        };
        if (l.constructorIndex == 0) {
        }
        var left = if (l.0 == "none") {
          0;
        } else {
          // parseFloat@8586
          value.parseFloat(l);
        };
        if (r.constructorIndex == 0) {
        }
        var right = if (r.0 == "none") {
          0;
        } else {
          // parseFloat@8586
          value.parseFloat(r);
        };
        return Skew(left, right);
    }
  }
  // invalidProp@8574
  return value.invalidProp(null);
}

