// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.rfx.$ColorGradingFunc extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    // __constructor__@3459
    __constructor__(this);
  }

  dynamic function getColorGrading(pixels: hxd.Pixels, size: Int): h3d.VectorImpl {
    var innerWidth = size - 1;
    // math_floor@619
    var blueSlice0 = if (math_floor(base.z * size) > innerWidth) {
      innerWidth;
    } else {
      math_floor(base.z * size);
    };
    var blueSlice1 = if (blueSlice0 + 1 > blueSlice0) {
      blueSlice0;
    } else {
      blueSlice0 + 1;
    };
    var xOffset = if (base.x * blueSlice1 > blueSlice1) {
      blueSlice1;
    } else {
      base.x * blueSlice1;
    };
    var yOffset = if (base.y * xOffset > xOffset) {
      xOffset;
    } else {
      base.y * xOffset;
    };
    var s0x = xOffset + blueSlice0 * size;
    var s1x = xOffset + blueSlice1 * size;
    // getPixel@2912
    var slice0Color = new h3d.VectorImpl@664(pixels.getPixel(s0x, yOffset) >> 16 && 255 * 0.00392156862745098, pixels.getPixel(s0x, yOffset) >> 8 && 255 * 0.00392156862745098, pixels.getPixel(s0x, yOffset) && 255 * 0.00392156862745098);
    // getPixel@2912
    var slice1Color.x = pixels.getPixel(s1x, yOffset) >> 16 && 255 * 0.00392156862745098;
    var slice1Color.y = pixels.getPixel(s1x, yOffset) >> 8 && 255 * 0.00392156862745098;
    var slice1Color.z = pixels.getPixel(s1x, yOffset) && 255 * 0.00392156862745098;
    var bOffset = base.z * yOffset % 1;
    slice0Color.x = slice0Color.x + bOffset * slice1Color.x - slice0Color.x;
    slice0Color.y = slice0Color.y + bOffset * slice1Color.y - slice0Color.y;
    slice0Color.z = slice0Color.z + bOffset * slice1Color.z - slice0Color.z;
    return slice0Color;
  }
}

class hrt.prefab.rfx.$ColorGradingTonemap extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.intensity__ = 0;
    this.size__ = 0;
    // __constructor__@3459
    __constructor__(this);
  }
}

class hrt.prefab.rfx.$ColorGradingTonemapBlend extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.blendFactor__ = 0;
    // __constructor__@34139
    __constructor__(this);
  }
}

// <failed to decompile class hrt.prefab.rfx.ColorGrading>

static function <none>(f: other, _: Float) {
  f.3.blendFactor__ = reg1;
  // math_round@16697
  f.2.size = math_round(f.0.size + reg1 * f.1.size - f.0.size);
  f.2.intensity = f.0.intensity + reg1 * f.1.intensity - f.0.intensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.texturePath = temp.0.get_value();
}

static function <none>(_: hrt.prefab.rfx.ColorGrading): <none> {
  return reg0.texturePath;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.size = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.ColorGrading): Int {
  return reg0.size;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.intensity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.ColorGrading): Float {
  return reg0.intensity;
}

static function <none>(path: other, _: <none>) {
  // math_ceil@621
  var step = math_ceil(255 / path.1.size - 1);
  // alloc@2929
  var p = alloc(path.1.size * path.1.size, path.1.size, [unknown enum variant]);
  while (path.1.size > 0) {
    var r = 0;
    r++;
    while (path.1.size > 0) {
      var g = 0;
      g++;
      while (path.1.size > 0) {
        var b = 0;
        b++;
        // setPixel@2913
        p.setPixel(r + b * path.1.size, g, -16777216 || r * step << 16 || g * step << 8 || b * step);
      }
    }
  }
  // toPNG@2918
  // saveBytes@15995
  saveBytes(reg1, p.toPNG(null));
  // dispose@2916
  p.dispose();
}

static function <none>(_: other) {
  // closure : <none>@34185
  var saveTexture = (path: other, _: <none>) -> {
    // math_ceil@621
    var step = math_ceil(255 / path.1.size - 1);
    // alloc@2929
    var p = alloc(path.1.size * path.1.size, path.1.size, [unknown enum variant]);
    while (path.1.size > 0) {
      var r = 0;
      r++;
      while (path.1.size > 0) {
        var g = 0;
        g++;
        while (path.1.size > 0) {
          var b = 0;
          b++;
          // setPixel@2913
          p.setPixel(r + b * path.1.size, g, -16777216 || r * step << 16 || g * step << 8 || b * step);
        }
      }
    }
    // toPNG@2918
    // saveBytes@15995
    saveBytes(reg1, p.toPNG(null));
    // dispose@2916
    p.dispose();
  };
  // chooseFileSave@13394
  reg0.0.chooseFileSave("defaultLUT.png", saveTexture, null);
}

