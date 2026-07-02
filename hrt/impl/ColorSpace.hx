// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.impl.$Color extends hl.Class {

  dynamic function intFromString(withAlpha: Bool): other {
    // charAt@2
    if (str.charAt(0) == "#") {
      // substr@8
      str = str.substr(1, null);
    }
    // __add__@21
    // parseInt@389
    var color = parseInt("0x" + str);
    if (color == null) {
      return null;
    }
    color = color && -1;
    var containsAlpha = false;
    switch (str.length) {
      default:
        return null;
        color = null << 16 + null << 8 + null;
      case 3:
        var r = color >> 8 && 15;
        var g = color >> 4 && 15;
        var b = color && 15;
        color = r << 20 + r << 16 + g << 12 + g << 8 + b << 4 + b;
      case 6:
      case 8:
        containsAlpha = true;
    }
    if (!containsAlpha) {
    }
    if (withAlpha) {
      color = color + -16777216;
    } else {
      if (containsAlpha) {
        if (!withAlpha) {
          color = color && 16777215;
        }
      }
    }
    return color;
  }

  dynamic function __constructor__(g: other, b: other, a: other, _: other) {
    r = if (r == null) {
      0;
    } else {
      r;
    };
    g = if (g == null) {
      0;
    } else {
      g;
    };
    b = if (b == null) {
      0;
    } else {
      b;
    };
    a = if (a == null) {
      0;
    } else {
      a;
    };
    this.a = 0;
    this.b = 0;
    this.g = 0;
    this.r = 0;
    this.r = r;
    this.g = g;
    this.b = b;
    this.a = a;
  }

  dynamic function fromInt(withAlpha: other): hrt.impl.Color {
    withAlpha = if (withAlpha == null) {
      true;
    } else {
      withAlpha;
    };
    var c = new hrt.impl.Color@5256(null, null, null, null);
    c = new hrt.impl.Color@5256(rgb, withAlpha);
    return c;
  }
}

class hrt.impl.Color {
  var r: Int;
  var g: Int;
  var b: Int;
  var a: Int;

  static function intFromString(str: <none>, withAlpha: Bool): other {
    // charAt@2
    if (str.charAt(0) == "#") {
      // substr@8
      str = str.substr(1, null);
    }
    // __add__@21
    // parseInt@389
    var color = parseInt("0x" + str);
    if (color == null) {
      return null;
    }
    color = color && -1;
    var containsAlpha = false;
    switch (str.length) {
      default:
        return null;
        color = null << 16 + null << 8 + null;
      case 3:
        var r = color >> 8 && 15;
        var g = color >> 4 && 15;
        var b = color && 15;
        color = r << 20 + r << 16 + g << 12 + g << 8 + b << 4 + b;
      case 6:
      case 8:
        containsAlpha = true;
    }
    if (!containsAlpha) {
    }
    if (withAlpha) {
      color = color + -16777216;
    } else {
      if (containsAlpha) {
        if (!withAlpha) {
          color = color && 16777215;
        }
      }
    }
    return color;
  }

  static function __constructor__(r: hrt.impl.Color, g: other, b: other, a: other, _: other) {
    r = if (r == null) {
      0;
    } else {
      r;
    };
    g = if (g == null) {
      0;
    } else {
      g;
    };
    b = if (b == null) {
      0;
    } else {
      b;
    };
    a = if (a == null) {
      0;
    } else {
      a;
    };
    this.a = 0;
    this.b = 0;
    this.g = 0;
    this.r = 0;
    this.r = r;
    this.g = g;
    this.b = b;
    this.a = a;
  }

  static function fromInt(rgb: Int, withAlpha: other): hrt.impl.Color {
    withAlpha = if (withAlpha == null) {
      true;
    } else {
      withAlpha;
    };
    var c = new hrt.impl.Color@5256(null, null, null, null);
    c = new hrt.impl.Color@5256(rgb, withAlpha);
    return c;
  }

  function load(withAlpha: Int, _: other) {
    withAlpha = if (withAlpha == null) {
      true;
    } else {
      withAlpha;
    };
    this.r = rgb >> 16 && 255;
    this.g = rgb >> 8 && 255;
    this.b = rgb && 255;
    if (withAlpha) {
      this.a = rgb >> 24 && 255;
    } else {
      this.a = 255;
    }
  }

  function toInt(_: Bool): Int {
    if (!includeAlpha) {
      return this.r << 16 + this.g << 8 + this.b;
    }
    return this.r << 16 + this.g << 8 + this.b + this.a << 24;
  }

  function toString(): <none> {
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    return "[" + this.r + ", " + this.g + ", " + this.b + ", " + this.a + "]";
  }

  function __string(): hl.Bytes {
    // toString@25696
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class hrt.impl.$ColorSpace extends hl.Class {
  var tmpVector: h3d.Vector4Impl;
  var Xn: Float;
  var Yn: Int;
  var Zn: Float;
  var colorModes: hl.types.ArrayObj;

  dynamic function HCLtoiRGB(outColor: hrt.impl.Color): hrt.impl.Color {
    hrt.impl.$ColorSpace.tmpVector.x = value.z;
    var a = value.x * 3.141592653589793 * 2;
    // math_cos@16700
    hrt.impl.$ColorSpace.tmpVector.y = math_cos(a) * value.y * 100;
    // math_sin@16701
    hrt.impl.$ColorSpace.tmpVector.z = math_sin(a) * value.y * 100;
    hrt.impl.$ColorSpace.tmpVector.y = hrt.impl.$ColorSpace.tmpVector.y + 128 / 255;
    hrt.impl.$ColorSpace.tmpVector.z = hrt.impl.$ColorSpace.tmpVector.z + 128 / 255;
    hrt.impl.$ColorSpace.tmpVector.w = value.w;
    // LABtoiRGB@25709
    return LABtoiRGB(hrt.impl.$ColorSpace.tmpVector, outColor);
  }

  dynamic function LABtoiRGB(outColor: hrt.impl.Color): hrt.impl.Color {
    var l = value.x * 100;
    var a = value.y * 255 - 128;
    var b = value.z * 255 - 128;
    hrt.impl.$ColorSpace.tmpVector.x = hrt.impl.$ColorSpace.Xn * 3 * 0.20689655172413793 * 0.20689655172413793 * l + 16 / 116 + a / 500 - 0.13793103448275862;
    hrt.impl.$ColorSpace.tmpVector.y = hrt.impl.$ColorSpace.Yn * 3 * 0.20689655172413793 * 0.20689655172413793 * l + 16 / 116 - 0.13793103448275862;
    hrt.impl.$ColorSpace.tmpVector.z = hrt.impl.$ColorSpace.Zn * 3 * 0.20689655172413793 * 0.20689655172413793 * l + 16 / 116 - b / 200 - 0.13793103448275862;
    hrt.impl.$ColorSpace.tmpVector.x = hrt.impl.$ColorSpace.tmpVector.x / 100;
    hrt.impl.$ColorSpace.tmpVector.y = hrt.impl.$ColorSpace.tmpVector.y / 100;
    hrt.impl.$ColorSpace.tmpVector.z = hrt.impl.$ColorSpace.tmpVector.z / 100;
    // XYZtoiRGB@25708
    return XYZtoiRGB(hrt.impl.$ColorSpace.tmpVector, outColor);
  }

  dynamic function HSVtoiRGB(outColor: hrt.impl.Color): hrt.impl.Color {
    if (outColor == null) {
      outColor = new hrt.impl.Color@5256(null, null, null, null);
    }
    var h = hsv.x * 360;
    var s = hsv.y;
    var v = hsv.z;
    var C = v * s;
    var X = C * 1 - reg15 + 2 - 1;
    var m = v - C;
    var r = 0;
    var g = 0;
    var b = 0;
    r = C;
    g = X;
    r = g;
    g = r;
    g = g;
    b = r;
    g = b;
    b = g;
    r = g;
    b = b;
    r = b;
    b = r;
    return outColor;
  }

  dynamic function iRGBtoHSV(outVector: h3d.Vector4Impl): h3d.Vector4Impl {
    var r = color.r / 255;
    var g = color.g / 255;
    var b = color.b / 255;
    var a = color.a / 255;
    // max@394
    // max@394
    var Cmax = max(r, max(g, b));
    // min@393
    // min@393
    var Cmin = min(r, min(g, b));
    var D = Cmax - Cmin;
    var H = if (D == 0) {
      0;
    } else {
      if (Cmax == r) {
      }
      H = reg13 + 6 * 60;
      if (Cmax == g) {
      }
      r - g / D + 4 * 60;
    };
    H = H / 360;
    // max@394
    // min@393
    H = min(max(H, 0), 1);
    var S = if (Cmax == 0) {
      0;
    } else {
      D / Cmax;
    };
    if (outVector == null) {
      outVector = new h3d.Vector4Impl@323(0, 0, 0, 1);
    }
    return outVector;
  }

  dynamic function iRGBtoHCL(outVector: h3d.Vector4Impl): h3d.Vector4Impl {
    // iRGBtoLAB@25710
    outVector = iRGBtoLAB(color, outVector);
    var a = outVector.y * 255 - 128;
    var b = outVector.z * 255 - 128;
    // math_sqrt@15808
    var chroma = math_sqrt(a * a + b * b) / 100;
    // math_atan2@16707
    var hue = math_atan2(b, a) + 6.283185307179586 % 6.283185307179586 / 6.283185307179586;
    var luminance = outVector.x;
    outVector.x = hue;
    outVector.y = chroma;
    outVector.z = luminance;
    return outVector;
  }

  dynamic function HSLtoiRGB(outColor: hrt.impl.Color): hrt.impl.Color {
    if (outColor == null) {
      outColor = new hrt.impl.Color@5256(null, null, null, null);
    }
    var h = hsl.x * 360;
    var s = hsl.y;
    var l = hsl.z;
    var C = 1 - 2 * l - 1 * s;
    var X = C * 1 - reg15 + 2 - 1;
    var m = l - C / 2;
    var r = 0;
    var g = 0;
    var b = 0;
    r = C;
    g = X;
    r = g;
    g = r;
    g = g;
    b = r;
    g = b;
    b = g;
    r = g;
    b = b;
    r = b;
    b = r;
    return outColor;
  }

  dynamic function XYZtoiRGB(outColor: hrt.impl.Color): hrt.impl.Color {
    if (outColor == null) {
      outColor = new hrt.impl.Color@5256(null, null, null, null);
    }
    var x = value.x * 0.9505;
    var y = value.y;
    var z = value.z * 1.089;
    var r = value.x * 3.2406 + value.y * -1.5372 + value.z * -0.4986;
    var g = value.x * -0.9689 + value.y * 1.8758 + value.z * 0.0415;
    var b = value.x * 0.0557 + value.y * -0.204 + value.z * 1.057;
    return outColor;
  }

  dynamic function fRGBtoiRGB(outColor: hrt.impl.Color): hrt.impl.Color {
    if (outColor == null) {
      outColor = new hrt.impl.Color@5256(null, null, null, null);
    }
    return outColor;
  }

  dynamic function iRGBtoHSL(outVector: h3d.Vector4Impl): h3d.Vector4Impl {
    var r = color.r / 255;
    var g = color.g / 255;
    var b = color.b / 255;
    var a = color.a / 255;
    // max@394
    // max@394
    var Cmax = max(r, max(g, b));
    // min@393
    // min@393
    var Cmin = min(r, min(g, b));
    var D = Cmax - Cmin;
    var H = if (D == 0) {
      0;
    } else {
      if (Cmax == r) {
      }
      H = reg13 + 6 * 60;
      if (Cmax == g) {
      }
      r - g / D + 4 * 60;
    };
    H = H / 360;
    // max@394
    // min@393
    H = min(max(H, 0), 1);
    var L = Cmax + Cmin / 2;
    var S = if (D == 0) {
      0;
    } else {
      // math_abs@16696
      D / 1 - math_abs(2 * L - 1);
    };
    if (outVector == null) {
      outVector = new h3d.Vector4Impl@323(0, 0, 0, 1);
    }
    return outVector;
  }

  dynamic function iRGBtofRGB(outVector: h3d.Vector4Impl): h3d.Vector4Impl {
    if (outVector == null) {
      outVector = new h3d.Vector4Impl@323(0, 0, 0, 1);
    }
    return outVector;
  }

  dynamic function iRGBtoLAB(outVector: h3d.Vector4Impl): h3d.Vector4Impl {
    // iRGBtoXYZ@25707
    hrt.impl.$ColorSpace.tmpVector = iRGBtoXYZ(color, hrt.impl.$ColorSpace.tmpVector);
    // math_pow@620
    var L = 116 * hrt.impl.$ColorSpace.tmpVector.y * 100 / hrt.impl.$ColorSpace.Yn / 3 * 0.20689655172413793 * 0.20689655172413793 + 0.13793103448275862 - 16;
    // math_pow@620
    // math_pow@620
    var a = 500 * hrt.impl.$ColorSpace.tmpVector.x * 100 / hrt.impl.$ColorSpace.Xn / 3 * 0.20689655172413793 * 0.20689655172413793 + 0.13793103448275862 - hrt.impl.$ColorSpace.tmpVector.y * 100 / hrt.impl.$ColorSpace.Yn / 3 * 0.20689655172413793 * 0.20689655172413793 + 0.13793103448275862;
    // math_pow@620
    // math_pow@620
    var b = 200 * hrt.impl.$ColorSpace.tmpVector.y * 100 / hrt.impl.$ColorSpace.Yn / 3 * 0.20689655172413793 * 0.20689655172413793 + 0.13793103448275862 - hrt.impl.$ColorSpace.tmpVector.z * 100 / hrt.impl.$ColorSpace.Zn / 3 * 0.20689655172413793 * 0.20689655172413793 + 0.13793103448275862;
    if (outVector == null) {
      outVector = new h3d.Vector4Impl@323(0, 0, 0, 1);
    }
    return outVector;
  }

  dynamic function iRGBtoXYZ(outVector: h3d.Vector4Impl): h3d.Vector4Impl {
    // iRGBtofRGB@25701
    outVector = iRGBtofRGB(color, outVector);
    // math_pow@620
    outVector.x = math_pow(outVector.x + 0.055 / 1.055, 2.4);
    // math_pow@620
    outVector.y = math_pow(outVector.y + 0.055 / 1.055, 2.4);
    // math_pow@620
    outVector.z = math_pow(outVector.z + 0.055 / 1.055, 2.4);
    var x = outVector.x * 0.4124 + outVector.y * 0.3576 + outVector.z * 0.1805;
    var y = outVector.x * 0.2126 + outVector.y * 0.7152 + outVector.z * 0.0722;
    var z = outVector.x * 0.0193 + outVector.y * 0.1192 + outVector.z * 0.9505;
    outVector.x = x;
    outVector.y = y;
    outVector.z = z;
    outVector.w = outVector.w;
    return outVector;
  }
}

class hrt.impl.ColorSpace {
  static var tmpVector: h3d.Vector4Impl;
  static var Xn: Float;
  static var Yn: Int;
  static var Zn: Float;
  static var colorModes: hl.types.ArrayObj;

  static function HCLtoiRGB(value: h3d.Vector4Impl, outColor: hrt.impl.Color): hrt.impl.Color {
    hrt.impl.$ColorSpace.tmpVector.x = value.z;
    var a = value.x * 3.141592653589793 * 2;
    // math_cos@16700
    hrt.impl.$ColorSpace.tmpVector.y = math_cos(a) * value.y * 100;
    // math_sin@16701
    hrt.impl.$ColorSpace.tmpVector.z = math_sin(a) * value.y * 100;
    hrt.impl.$ColorSpace.tmpVector.y = hrt.impl.$ColorSpace.tmpVector.y + 128 / 255;
    hrt.impl.$ColorSpace.tmpVector.z = hrt.impl.$ColorSpace.tmpVector.z + 128 / 255;
    hrt.impl.$ColorSpace.tmpVector.w = value.w;
    // LABtoiRGB@25709
    return LABtoiRGB(hrt.impl.$ColorSpace.tmpVector, outColor);
  }

  static function LABtoiRGB(value: h3d.Vector4Impl, outColor: hrt.impl.Color): hrt.impl.Color {
    var l = value.x * 100;
    var a = value.y * 255 - 128;
    var b = value.z * 255 - 128;
    hrt.impl.$ColorSpace.tmpVector.x = hrt.impl.$ColorSpace.Xn * 3 * 0.20689655172413793 * 0.20689655172413793 * l + 16 / 116 + a / 500 - 0.13793103448275862;
    hrt.impl.$ColorSpace.tmpVector.y = hrt.impl.$ColorSpace.Yn * 3 * 0.20689655172413793 * 0.20689655172413793 * l + 16 / 116 - 0.13793103448275862;
    hrt.impl.$ColorSpace.tmpVector.z = hrt.impl.$ColorSpace.Zn * 3 * 0.20689655172413793 * 0.20689655172413793 * l + 16 / 116 - b / 200 - 0.13793103448275862;
    hrt.impl.$ColorSpace.tmpVector.x = hrt.impl.$ColorSpace.tmpVector.x / 100;
    hrt.impl.$ColorSpace.tmpVector.y = hrt.impl.$ColorSpace.tmpVector.y / 100;
    hrt.impl.$ColorSpace.tmpVector.z = hrt.impl.$ColorSpace.tmpVector.z / 100;
    // XYZtoiRGB@25708
    return XYZtoiRGB(hrt.impl.$ColorSpace.tmpVector, outColor);
  }

  static function HSVtoiRGB(hsv: h3d.Vector4Impl, outColor: hrt.impl.Color): hrt.impl.Color {
    if (outColor == null) {
      outColor = new hrt.impl.Color@5256(null, null, null, null);
    }
    var h = hsv.x * 360;
    var s = hsv.y;
    var v = hsv.z;
    var C = v * s;
    var X = C * 1 - reg15 + 2 - 1;
    var m = v - C;
    var r = 0;
    var g = 0;
    var b = 0;
    r = C;
    g = X;
    r = g;
    g = r;
    g = g;
    b = r;
    g = b;
    b = g;
    r = g;
    b = b;
    r = b;
    b = r;
    return outColor;
  }

  static function iRGBtoHSV(color: hrt.impl.Color, outVector: h3d.Vector4Impl): h3d.Vector4Impl {
    var r = color.r / 255;
    var g = color.g / 255;
    var b = color.b / 255;
    var a = color.a / 255;
    // max@394
    // max@394
    var Cmax = max(r, max(g, b));
    // min@393
    // min@393
    var Cmin = min(r, min(g, b));
    var D = Cmax - Cmin;
    var H = if (D == 0) {
      0;
    } else {
      if (Cmax == r) {
      }
      H = reg13 + 6 * 60;
      if (Cmax == g) {
      }
      r - g / D + 4 * 60;
    };
    H = H / 360;
    // max@394
    // min@393
    H = min(max(H, 0), 1);
    var S = if (Cmax == 0) {
      0;
    } else {
      D / Cmax;
    };
    if (outVector == null) {
      outVector = new h3d.Vector4Impl@323(0, 0, 0, 1);
    }
    return outVector;
  }

  static function iRGBtoHCL(color: hrt.impl.Color, outVector: h3d.Vector4Impl): h3d.Vector4Impl {
    // iRGBtoLAB@25710
    outVector = iRGBtoLAB(color, outVector);
    var a = outVector.y * 255 - 128;
    var b = outVector.z * 255 - 128;
    // math_sqrt@15808
    var chroma = math_sqrt(a * a + b * b) / 100;
    // math_atan2@16707
    var hue = math_atan2(b, a) + 6.283185307179586 % 6.283185307179586 / 6.283185307179586;
    var luminance = outVector.x;
    outVector.x = hue;
    outVector.y = chroma;
    outVector.z = luminance;
    return outVector;
  }

  static function HSLtoiRGB(hsl: h3d.Vector4Impl, outColor: hrt.impl.Color): hrt.impl.Color {
    if (outColor == null) {
      outColor = new hrt.impl.Color@5256(null, null, null, null);
    }
    var h = hsl.x * 360;
    var s = hsl.y;
    var l = hsl.z;
    var C = 1 - 2 * l - 1 * s;
    var X = C * 1 - reg15 + 2 - 1;
    var m = l - C / 2;
    var r = 0;
    var g = 0;
    var b = 0;
    r = C;
    g = X;
    r = g;
    g = r;
    g = g;
    b = r;
    g = b;
    b = g;
    r = g;
    b = b;
    r = b;
    b = r;
    return outColor;
  }

  static function XYZtoiRGB(value: h3d.Vector4Impl, outColor: hrt.impl.Color): hrt.impl.Color {
    if (outColor == null) {
      outColor = new hrt.impl.Color@5256(null, null, null, null);
    }
    var x = value.x * 0.9505;
    var y = value.y;
    var z = value.z * 1.089;
    var r = value.x * 3.2406 + value.y * -1.5372 + value.z * -0.4986;
    var g = value.x * -0.9689 + value.y * 1.8758 + value.z * 0.0415;
    var b = value.x * 0.0557 + value.y * -0.204 + value.z * 1.057;
    return outColor;
  }

  static function fRGBtoiRGB(color: h3d.Vector4Impl, outColor: hrt.impl.Color): hrt.impl.Color {
    if (outColor == null) {
      outColor = new hrt.impl.Color@5256(null, null, null, null);
    }
    return outColor;
  }

  static function iRGBtoHSL(color: hrt.impl.Color, outVector: h3d.Vector4Impl): h3d.Vector4Impl {
    var r = color.r / 255;
    var g = color.g / 255;
    var b = color.b / 255;
    var a = color.a / 255;
    // max@394
    // max@394
    var Cmax = max(r, max(g, b));
    // min@393
    // min@393
    var Cmin = min(r, min(g, b));
    var D = Cmax - Cmin;
    var H = if (D == 0) {
      0;
    } else {
      if (Cmax == r) {
      }
      H = reg13 + 6 * 60;
      if (Cmax == g) {
      }
      r - g / D + 4 * 60;
    };
    H = H / 360;
    // max@394
    // min@393
    H = min(max(H, 0), 1);
    var L = Cmax + Cmin / 2;
    var S = if (D == 0) {
      0;
    } else {
      // math_abs@16696
      D / 1 - math_abs(2 * L - 1);
    };
    if (outVector == null) {
      outVector = new h3d.Vector4Impl@323(0, 0, 0, 1);
    }
    return outVector;
  }

  static function iRGBtofRGB(color: hrt.impl.Color, outVector: h3d.Vector4Impl): h3d.Vector4Impl {
    if (outVector == null) {
      outVector = new h3d.Vector4Impl@323(0, 0, 0, 1);
    }
    return outVector;
  }

  static function iRGBtoLAB(color: hrt.impl.Color, outVector: h3d.Vector4Impl): h3d.Vector4Impl {
    // iRGBtoXYZ@25707
    hrt.impl.$ColorSpace.tmpVector = iRGBtoXYZ(color, hrt.impl.$ColorSpace.tmpVector);
    // math_pow@620
    var L = 116 * hrt.impl.$ColorSpace.tmpVector.y * 100 / hrt.impl.$ColorSpace.Yn / 3 * 0.20689655172413793 * 0.20689655172413793 + 0.13793103448275862 - 16;
    // math_pow@620
    // math_pow@620
    var a = 500 * hrt.impl.$ColorSpace.tmpVector.x * 100 / hrt.impl.$ColorSpace.Xn / 3 * 0.20689655172413793 * 0.20689655172413793 + 0.13793103448275862 - hrt.impl.$ColorSpace.tmpVector.y * 100 / hrt.impl.$ColorSpace.Yn / 3 * 0.20689655172413793 * 0.20689655172413793 + 0.13793103448275862;
    // math_pow@620
    // math_pow@620
    var b = 200 * hrt.impl.$ColorSpace.tmpVector.y * 100 / hrt.impl.$ColorSpace.Yn / 3 * 0.20689655172413793 * 0.20689655172413793 + 0.13793103448275862 - hrt.impl.$ColorSpace.tmpVector.z * 100 / hrt.impl.$ColorSpace.Zn / 3 * 0.20689655172413793 * 0.20689655172413793 + 0.13793103448275862;
    if (outVector == null) {
      outVector = new h3d.Vector4Impl@323(0, 0, 0, 1);
    }
    return outVector;
  }

  static function iRGBtoXYZ(color: hrt.impl.Color, outVector: h3d.Vector4Impl): h3d.Vector4Impl {
    // iRGBtofRGB@25701
    outVector = iRGBtofRGB(color, outVector);
    // math_pow@620
    outVector.x = math_pow(outVector.x + 0.055 / 1.055, 2.4);
    // math_pow@620
    outVector.y = math_pow(outVector.y + 0.055 / 1.055, 2.4);
    // math_pow@620
    outVector.z = math_pow(outVector.z + 0.055 / 1.055, 2.4);
    var x = outVector.x * 0.4124 + outVector.y * 0.3576 + outVector.z * 0.1805;
    var y = outVector.x * 0.2126 + outVector.y * 0.7152 + outVector.z * 0.0722;
    var z = outVector.x * 0.0193 + outVector.y * 0.1192 + outVector.z * 0.9505;
    outVector.x = x;
    outVector.y = y;
    outVector.z = z;
    outVector.w = outVector.w;
    return outVector;
  }
}

