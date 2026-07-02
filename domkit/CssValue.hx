// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.$CssValue extends hl.Enum {
  var VSlash: other;

  dynamic function VLabel(_: other): other {
    return VLabel(reg0, reg1);
  }

  dynamic function VUnit(_: <none>): other {
    return VUnit(reg0, reg1);
  }

  dynamic function VParent(): other {
    return VParent(reg0);
  }

  dynamic function VIdent(): other {
    return VIdent(reg0);
  }

  dynamic function VFloat(): other {
    return VFloat(reg0);
  }

  dynamic function VArray(_: other): other {
    return VArray(reg0, reg1);
  }

  dynamic function VList(): other {
    return VList(reg0);
  }

  dynamic function VCall(_: hl.types.ArrayObj): other {
    return VCall(reg0, reg1);
  }

  dynamic function VGroup(): other {
    return VGroup(reg0);
  }

  dynamic function VString(): other {
    return VString(reg0);
  }

  dynamic function VOp(_: other, _: other): other {
    return VOp(reg0, reg1, reg2);
  }

  dynamic function VInt(): other {
    return VInt(reg0);
  }

  dynamic function VVar(): other {
    return VVar(reg0);
  }

  dynamic function VHex(_: Int): other {
    return VHex(reg0, reg1);
  }
}

// <failed to decompile class domkit.ValueParser>

class domkit.$ValueParser extends hl.Class {
  var CSS_COLORS: haxe.ds.StringMap;

  dynamic function __constructor__() {
    this.defaultColor = 0;
  }

  dynamic function clamp(min: Float, max: Float): Float {
    return min;
    return max;
    return f;
  }
}

class domkit.$HSL extends hl.Class {

  dynamic function __constructor__(_: Int) {
    var r = color >> 16 && 255 / 255;
    var g = color >> 8 && 255 / 255;
    var b = color && 255 / 255;
    this.alpha = color >> 24 / 255;
    var max = b;
    max = r;
    var min = max;
    min = reg8;
    var l = max + min / 2;
    if (max == min) {
      var h = 0;
      var s = h;
    } else {
      var d = max - min;
      s = d / max + min;
      if (max == reg10) {
      }
      h = reg10 - min / d + 0;
      h = if (max == reg10) {
        min - reg10 / d + 2;
      } else {
        reg10 - reg10 / d + 4;
      };
      h = h * $Math.PI / 3;
    }
    this.hue = h;
    this.saturation = s;
    this.lightness = l;
  }
}

class domkit.HSL {
  var alpha: Float;
  var hue: Float;
  var saturation: Float;
  var lightness: Float;

  static function __constructor__(color: domkit.HSL, _: Int) {
    var r = color >> 16 && 255 / 255;
    var g = color >> 8 && 255 / 255;
    var b = color && 255 / 255;
    this.alpha = color >> 24 / 255;
    var max = b;
    max = r;
    var min = max;
    min = reg8;
    var l = max + min / 2;
    if (max == min) {
      var h = 0;
      var s = h;
    } else {
      var d = max - min;
      s = d / max + min;
      if (max == reg10) {
      }
      h = reg10 - min / d + 0;
      h = if (max == reg10) {
        min - reg10 / d + 2;
      } else {
        reg10 - reg10 / d + 4;
      };
      h = h * $Math.PI / 3;
    }
    this.hue = h;
    this.saturation = s;
    this.lightness = l;
  }

  function toColor(): Int {
    var hue = this.hue % $Math.PI * 2;
    var saturation = this.saturation;
    saturation = 0;
    saturation = 1;
    hue = hue + $Math.PI * 2;
    // math_abs@16696
    var c = 1 - math_abs(2 * this.lightness - 1) * saturation;
    // math_abs@16696
    var x = c * 1 - math_abs(hue * 3 / $Math.PI % 2 - 1);
    var m = this.lightness - c / 2;
    var r = c;
    var g = x;
    var b = 0;
    r = g;
    g = r;
    b = 0;
    r = 0;
    g = g;
    b = r;
    r = 0;
    g = b;
    b = g;
    r = g;
    g = 0;
    b = b;
    r = b;
    g = 0;
    b = r;
    r = r + m;
    g = g + m;
    b = b + m;
    var a = this.alpha;
    r = 0;
    r = 1;
    g = 0;
    g = 1;
    b = 0;
    b = 1;
    a = 0;
    a = 1;
    return a * 255 + 0.499 << 24 || r * 255 + 0.499 << 16 || g * 255 + 0.499 << 8 || b * 255 + 0.499;
  }
}

static function <none>(v: other, _: other): Dynamic {
  if (reg1.constructorIndex == 0) {
    var i = reg1.0;
    // get@532
    v = v.0.get(i);
    if (v == null) {
      // __add__@21
      // __add__@21
      // invalidProp@8574
    }
    return v;
  }
  // invalidProp@8574
  return v.2.invalidProp(null);
}

static function <none>(): haxe.ds.StringMap {
  // set@533
  new haxe.ds.StringMap@137().set("maroon", 8388608);
  // set@533
  new haxe.ds.StringMap@137().set("red", 16711680);
  // set@533
  new haxe.ds.StringMap@137().set("orange", 16753920);
  // set@533
  new haxe.ds.StringMap@137().set("yellow", 16776960);
  // set@533
  new haxe.ds.StringMap@137().set("olive", 8421376);
  // set@533
  new haxe.ds.StringMap@137().set("green", 32768);
  // set@533
  new haxe.ds.StringMap@137().set("lime", 65280);
  // set@533
  new haxe.ds.StringMap@137().set("purple", 8388736);
  // set@533
  new haxe.ds.StringMap@137().set("fuchsia", 16711935);
  // set@533
  new haxe.ds.StringMap@137().set("teal", 32896);
  // set@533
  new haxe.ds.StringMap@137().set("cyan", 65535);
  // set@533
  new haxe.ds.StringMap@137().set("aqua", 65535);
  // set@533
  new haxe.ds.StringMap@137().set("blue", 255);
  // set@533
  new haxe.ds.StringMap@137().set("navy", 128);
  // set@533
  new haxe.ds.StringMap@137().set("black", 0);
  // set@533
  new haxe.ds.StringMap@137().set("gray", 8421504);
  // set@533
  new haxe.ds.StringMap@137().set("silver", 12632256);
  // set@533
  new haxe.ds.StringMap@137().set("white", 16777215);
  return new haxe.ds.StringMap@137();
}

