// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CssClass {
  var parent: domkit.CssClass;
  var component: domkit.Component;
  var id: Int;
  var className: other;
  var extraClasses: hl.types.ArrayBytes_Int;
  var pseudoClasses: Int;
  var relation: Int;

  static function __constructor__(_: domkit.CssClass) {
    this.relation = 0;
    this.pseudoClasses = 0;
  }

  function withParent(_: domkit.CssClass): domkit.CssClass {
    var c = new domkit.CssClass@2071();
    if (this.relation == 2) {
      if (this.parent != null) {
        // thrown@23
        throw thrown("assert")
      }
      c.parent = cl.parent;
      if (this.component != null) {
      }
      c.component = cl.component;
      if (this.id != 0) {
      }
      c.id = cl.id;
      if (this.className != null) {
      }
      c.className = cl.className;
      if (this.className != null) {
      }
      if (cl.className != null) {
        // alloc_bytes@14396
        alloc_bytes(4)[0 << 2] = cl.className;
        0++;
        // allocI32@53
        c.extraClasses = allocI32(alloc_bytes(4), 1);
        if (this.extraClasses != null) {
          while (this.extraClasses.length > 0) {
            if (this.extraClasses.length <= 0) {
              cl = 0;
            }
            cl = this.extraClasses.bytes[0 << 2];
            0++;
            // push@302
          }
        }
        if (cl.extraClasses != null) {
          while (cl.extraClasses.length > 0) {
            if (cl.extraClasses.length <= 0) {
              cl = 0;
            }
            cl = cl.extraClasses.bytes[0 << 2];
            0++;
            // push@302
          }
        }
      } else {
        if (this.extraClasses != null) {
        }
        c.extraClasses = cl.extraClasses;
      }
      c.pseudoClasses = this.pseudoClasses || cl.pseudoClasses;
      c.relation = cl.relation;
    } else {
      if (this.parent == null) {
      } else {
        // withParent@12470
      }
      c.parent = this.parent.withParent(reg9);
      c.component = this.component;
      c.id = this.id;
      c.className = this.className;
      c.extraClasses = this.extraClasses;
      c.pseudoClasses = this.pseudoClasses;
      c.relation = this.relation;
    }
    return c;
  }

  function toString(): <none> {
    // alloc_array@333
    // <none>@334
    var str = <none>(alloc_array([missing expr], 0));
    if (this.parent != null) {
      // toString@12471
      // push@64
    }
    switch (this.relation) {
      case 0:
        if (str.length > 0) {
          // push@64
        }
      case 1:
        // push@64
      case 2:
        // push@64
    }
    if (this.component != null) {
      // push@64
    }
    if (this.className != null) {
      // toString@18093
      // __add__@21
      // push@64
    }
    if (this.extraClasses != null) {
      while (this.extraClasses.length > 0) {
        if (this.extraClasses.length <= 0) {
          var e = 0;
        }
        e = this.extraClasses.bytes[0 << 2];
        0++;
        // toString@18093
        // __add__@21
        // push@64
      }
    }
    if (this.id != 0) {
      // toString@18093
      // __add__@21
      // push@64
    }
    if (this.pseudoClasses != 0) {
      var ps = this.pseudoClasses;
      if (ps && 1 != 0) {
        // push@64
      }
      if (ps && 2 != 0) {
        // push@64
      }
      if (ps && 4 != 0) {
        // push@64
      }
      if (ps && 8 != 0) {
        // push@64
      }
      if (ps && 16 != 0) {
        // push@64
      }
      if (ps && 32 != 0) {
        // push@64
      }
      if (ps && 64 != 0) {
        // push@64
      }
      if (ps && 128 != 0) {
        // push@64
      }
      if (ps && 256 != 0) {
        // push@64
      }
    }
    // join@61
    return str.join("");
  }

  function __string(): hl.Bytes {
    // toString@12471
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class domkit.$Token extends hl.Enum {
  var TAnd: other;
  var TAt: other;
  var TBkClose: other;
  var TBkOpen: other;
  var TBrClose: other;
  var TBrOpen: other;
  var TComma: other;
  var TDblDot: other;
  var TDot: other;
  var TEof: other;
  var TExclam: other;
  var TMinus: other;
  var TPClose: other;
  var TPOpen: other;
  var TPercent: other;
  var TPlus: other;
  var TSemicolon: other;
  var TSharp: other;
  var TSlash: other;
  var TSpaces: other;
  var TStar: other;
  var TSuperior: other;

  dynamic function TString(): other {
    return TString(reg0);
  }

  dynamic function TIdent(): other {
    return TIdent(reg0);
  }

  dynamic function TInt(): other {
    return TInt(reg0);
  }

  dynamic function TFloat(): other {
    return TFloat(reg0);
  }
}

class domkit.$Curve extends hl.Class {

  dynamic function __constructor__() {}
}

class domkit.$CssParser extends hl.Class {
  var ERASED: Int;
  var DEFAULT_CURVE: domkit.Curve;
  var CURVES: haxe.ds.StringMap;

  dynamic function opStr(): <none> {
    switch (op.constructorIndex) {
      case 0:
        return "+";
        return "-";
        return "*";
        return "/";
    }
    return null;
  }

  dynamic function valueMap(f: Function): other {
    switch (v.constructorIndex) {
      case 0:
        return v;
        return v;
        return v;
        return v;
        return v;
        return v;
        var vl = v.0;
        // alloc_array@333
        // <none>@334
        while (vl.length > 0) {
          if (vl.length <= 0) {
            v = null;
          }
          v = vl.array[0];
          0++;
          // push@64
        }
        return VList(<none>(alloc_array([missing expr], 0)));
        vl = v.0;
        // alloc_array@333
        // <none>@334
        while (vl.length > 0) {
          if (vl.length <= 0) {
            v = null;
          }
          v = vl.array[0];
          0++;
          // push@64
        }
        return VGroup(<none>(alloc_array([missing expr], 0)));
        var a = v.0;
        vl = v.1;
        // alloc_array@333
        // <none>@334
        while (vl.length > 0) {
          if (vl.length <= 0) {
            v = null;
          }
          v = vl.array[0];
          0++;
          // push@64
        }
        return VCall(a, <none>(alloc_array([missing expr], 0)));
        var l = v.0;
        v = v.1;
        return VLabel(l, f(v));
        return v;
        v = v.0;
        var content = v.1;
        if (content == null) {
        }
        return VArray(f(v), f(content));
        var op = v.0;
        var v1 = v.1;
        var v2 = v.2;
        return VOp(op, f(v1), f(v2));
        v = v.0;
        return VParent(f(v));
        v = v.0;
        return VVar(v);
    }
    return null;
  }

  dynamic function haxeToCss(): <none> {
    // toUpperCase@0
    if (name.toUpperCase() == name) {
      // toLowerCase@1
      // split@7
      // join@61
      return name.toLowerCase().split("_").join("-");
    }
    var out = new StringBuf@3665();
    while (name.length > 0) {
      var i = 0;
      i++;
      // charCodeAt@3
      var c = name.charCodeAt(i);
      if (c != null) {
        if (65 <= c) {
          if (c != null) {
            if (c <= 90) {
              if (i > 0) {
                // addChar@379
                out.addChar(45);
              }
              // addChar@379
              out.addChar(c - 65 + 97);
            }
          }
        }
      }
      if (c != null) {
        if (c == 95) {
          // addChar@379
          out.addChar(45);
        }
      }
      // addChar@379
      out.addChar(c);
    }
    // toString@380
    return out.toString();
  }

  dynamic function __constructor__() {
    this.macros = new haxe.ds.StringMap@137();
    this.mixins = new haxe.ds.StringMap@137();
    this.variables = new haxe.ds.StringMap@137();
    this.allowSingleLineComment = true;
    this.expandSubRules = true;
    this.allowMixins = true;
    this.allowVariablesDecl = true;
    this.allowSubRules = true;
  }

  dynamic function valueStr(): <none> {
    switch (v.constructorIndex) {
      case 0:
        var i = v.0;
        return i;
        var s = v.0;
        // __add__@21
        // __add__@21
        return """ + s + """;
        var f = v.0;
        var unit = v.1;
        // ftos@618
        // __alloc__@16
        // __add__@21
        return __alloc__(ftos(f, v.constructorIndex), v.constructorIndex) + unit;
        f = v.0;
        // string@388
        return string(f);
        v = v.0;
        // string@388
        return string(v);
        v = v.0;
        // __add__@21
        return "#" + v;
        var l = v.0;
        // alloc_array@333
        // <none>@334
        while (l.length > 0) {
          if (l.length <= 0) {
            v = null;
          }
          v = l.array[0];
          0++;
          // valueStr@12464
          // push@64
        }
        // join@61
        return <none>(alloc_array([missing expr], 0)).join(", ");
        l = v.0;
        // alloc_array@333
        // <none>@334
        while (l.length > 0) {
          if (l.length <= 0) {
            v = null;
          }
          v = l.array[0];
          0++;
          // valueStr@12464
          // push@64
        }
        // join@61
        return <none>(alloc_array([missing expr], 0)).join(" ");
        f = v.0;
        var args = v.1;
        // __add__@21
        // alloc_array@333
        // <none>@334
        while (args.length > 0) {
          if (args.length <= 0) {
            v = null;
          }
          v = args.array[0];
          0++;
          // valueStr@12464
          // push@64
        }
        // join@61
        // __add__@21
        // __add__@21
        return f + "(" + <none>(alloc_array([missing expr], 0)).join(", ") + ")";
        var label = v.0;
        v = v.1;
        // valueStr@12464
        // string@388
        // __add__@21
        // __add__@21
        return string(valueStr(v)) + " !" + label;
        return "/";
        v = v.0;
        var content = v.1;
        // valueStr@12464
        // string@388
        // __add__@21
        if (content == null) {
        } else {
          // valueStr@12464
        }
        // __add__@21
        // __add__@21
        return string(valueStr(v)) + "[" + valueStr(content) + "]";
        var op = v.0;
        var v1 = v.1;
        var v2 = v.2;
        // valueStr@12464
        // opStr@12462
        // __add__@21
        // valueStr@12464
        // __add__@21
        return valueStr(v1) + opStr(op) + valueStr(v2);
        v = v.0;
        // valueStr@12464
        // __add__@21
        // __add__@21
        return "(" + valueStr(v) + ")";
        v = v.0;
        // __add__@21
        return "@" + v;
    }
    return null;
  }

  dynamic function cssToHaxe(isField: other): <none> {
    isField = if (isField == null) {
      false;
    } else {
      isField;
    };
    var uname = name;
    if (!isField) {
      // charAt@2
      // toUpperCase@0
      // substr@8
      // __add__@21
      uname = uname.charAt(0).toUpperCase() + uname.substr(1, null);
    }
    // split@7
    var parts = uname.split("-");
    if (parts.length > 1) {
      while (parts.length > 1) {
        var i = 1;
        i++;
        if (parts.length <= i) {
        }
        // charAt@2
        // toUpperCase@0
        if (parts.length <= i) {
        }
        // substr@8
        // __add__@21
        if (parts.length <= i) {
          // __expand@84
          parts.__expand(i);
        }
        parts.array[i] = parts.array[i].charAt(0).toUpperCase() + parts.array[i].substr(1, null);
      }
      // join@61
      uname = parts.join("");
    }
    return uname;
  }
}

class domkit.Curve {

  static function __constructor__(_: domkit.Curve) {}

  function interpolate(_: Float): Float {
    return v;
  }
}

class domkit.$CssClass extends hl.Class {

  dynamic function __constructor__() {
    this.relation = 0;
    this.pseudoClasses = 0;
  }
}

// <failed to decompile class domkit.CssParser>

class domkit.$BezierCurve extends hl.Class {

  dynamic function __constructor__(b: Float, c: Float, d: Float, _: Float) {
    // __constructor__@12469
    __constructor__(this);
    this.c1x = a;
    this.c1y = b;
    this.c2x = c;
    this.c2y = d;
  }
}

class domkit._CssParser.$PseudoClass_Impl_ extends hl.Class {
  var None: Int;
  var Hover: Int;
  var FirstChild: Int;
  var LastChild: Int;
  var Odd: Int;
  var Even: Int;
  var Active: Int;
  var Disabled: Int;
  var Focus: Int;
  var NotImportant: Int;
  var NeedChildren: Int;

  dynamic function _hx_new(): Int {
    return v;
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function has(c: Int): Bool {
    if (this && c != 0) {
    }
    return false;
  }

  dynamic function or(v: Int): Int {
    return this || v;
  }
}

class domkit.BezierCurve extends domkit.Curve {
  var c1x: Float;
  var c1y: Float;
  var c2x: Float;
  var c2y: Float;

  static function __constructor__(a: domkit.BezierCurve, b: Float, c: Float, d: Float, _: Float) {
    // __constructor__@12469
    __constructor__(this);
    this.c1x = a;
    this.c1y = b;
    this.c2x = c;
    this.c2y = d;
  }

  function bezier(c2: Float, t: Float, _: Float): Float {
    var u = 1 - t;
    return c1 * 3 * t * u * u + c2 * 3 * t * t * u + t * t * t;
  }

  function interpolate(_: Float): Float {
    var minT = 0;
    var maxT = 1;
    var maxDelta = 0.001;
    while ([no condition]) {
      var t = maxT + minT * 0.5;
      var x = this.c1x * 3 * t * 1 - t * 1 - t + this.c2x * 3 * t * t * 1 - t + t * t * t;
      maxT = t;
      minT = maxT;
    }
    var x0 = this.c1x * 3 * minT * 1 - minT * 1 - minT + this.c2x * 3 * minT * minT * 1 - minT + minT * minT * minT;
    var x1 = this.c1x * 3 * maxT * 1 - maxT * 1 - maxT + this.c2x * 3 * maxT * maxT * 1 - maxT + maxT * maxT * maxT;
    var dx = x1 - x0;
    var xfactor = if (dx == 0) {
      0.5;
    } else {
      p - x0 / dx;
    };
    var y0 = this.c1y * 3 * minT * 1 - minT * 1 - minT + this.c2y * 3 * minT * minT * 1 - minT + minT * minT * minT;
    var y1 = this.c1y * 3 * maxT * 1 - maxT * 1 - maxT + this.c2y * 3 * maxT * maxT * 1 - maxT + maxT * maxT * maxT;
    return y0 + y1 - y0 * xfactor;
  }
}

static function <none>(a: other, b: Float, _: Float): Float {
  switch (a.constructorIndex) {
    case 0:
      return b + reg2;
      return b - reg2;
      return b * reg2;
      return b / reg2;
  }
  return 0;
}

static function <none>(v: other): Float {
  switch (v.constructorIndex) {
    default:
      return $Math.NaN;
      var f = v.0;
      return f;
      f = v.0;
      return f;
      var i = v.0;
      return i;
  }
}

static function <none>(v: other): Float {
  switch (v.constructorIndex) {
    default:
      return $Math.NaN;
      var f = v.0;
      return f;
      f = v.0;
      return f;
      var i = v.0;
      return i;
  }
}

static function <none>(v: other): Float {
  switch (v.constructorIndex) {
    default:
      return $Math.NaN;
      var f = v.0;
      return f;
      f = v.0;
      return f;
      var i = v.0;
      return i;
  }
}

static function <none>(v: other): Float {
  switch (v.constructorIndex) {
    default:
      return $Math.NaN;
      var f = v.0;
      return f;
      f = v.0;
      return f;
      var i = v.0;
      return i;
  }
}

static function <none>(v: other): Float {
  switch (v.constructorIndex) {
    default:
      return $Math.NaN;
      var f = v.0;
      return f;
      f = v.0;
      return f;
      var i = v.0;
      return i;
  }
}

static function <none>(): haxe.ds.StringMap {
  // set@533
  new haxe.ds.StringMap@137().set("ease", domkit.$CssParser.DEFAULT_CURVE);
  // set@533
  new haxe.ds.StringMap@137().set("linear", new domkit.Curve@2080());
  return new haxe.ds.StringMap@137();
}

