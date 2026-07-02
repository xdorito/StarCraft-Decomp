// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class prefab.planet.PlanetHeightManager>

class prefab.planet.$PlanetStampData extends hl.Class {

  dynamic function __constructor__(radius: other, _: Float) {
    var phi = s.longitude * 3.141592653589793 * 2;
    var theta = s.latitude * 3.141592653589793;
    var dir = new h3d.VectorImpl@664(3.141592653589793 * [missing expr], [missing expr] * [missing expr], [missing expr]);
    // lookAtX@28084
    // getInverse@4173
    this.invMat = lookAtX(dir, null, null).getInverse(null);
    this.col = new h3d.col.Sphere@953(null, null, null, null);
  }
}

class prefab.planet.$PlanetHeightManager extends hl.Class {

  dynamic function getPixelBilinear(uvY: Float, pixels: hxd.Pixels, tmpVec: h3d.Vector4Impl, mode: other): h3d.Vector4Impl {
    var xp = uvX * pixels.width - 0.5;
    var yp = uvY * pixels.height - 0.5;
    // math_floor@619
    var xi = math_floor(xp);
    // math_floor@619
    var yi = math_floor(yp);
    var xf = xp - xi;
    var yf = yp - yi;
    switch (mode.constructorIndex) {
      case 0:
        if (0 > xi) {
        } else {
          if (xi > pixels.width - 1) {
          }
        }
        var xi0 = xi;
        if (0 > yi) {
        } else {
          if (yi > pixels.height - 1) {
          }
        }
        var yi0 = yi;
        if (xi0 + 1 > pixels.width - 1) {
        }
        var xi1 = xi0 + 1;
        if (yi0 + 1 > pixels.height - 1) {
        }
        var yi1 = yi0 + 1;
      case 1:
        if (0 <= reg14 % pixels.width) {
        }
        xi0 = reg16 + pixels.width;
        if (0 <= reg16 % pixels.height) {
        }
        yi0 = reg19 + pixels.height;
        xi1 = xi0 + 1 % pixels.width;
        yi1 = yi0 + 1 % pixels.height;
    }
    // getPixelF@2914
    var c00.x = pixels.getPixelF(xi0, yi0, tmpVec).x;
    var c00.y = pixels.getPixelF(xi0, yi0, tmpVec).y;
    var c00.z = pixels.getPixelF(xi0, yi0, tmpVec).z;
    var c00.w = pixels.getPixelF(xi0, yi0, tmpVec).w;
    // getPixelF@2914
    var c10.x = pixels.getPixelF(xi1, yi0, tmpVec).x;
    var c10.y = pixels.getPixelF(xi1, yi0, tmpVec).y;
    var c10.z = pixels.getPixelF(xi1, yi0, tmpVec).z;
    var c10.w = pixels.getPixelF(xi1, yi0, tmpVec).w;
    // getPixelF@2914
    var c01.x = pixels.getPixelF(xi0, yi1, tmpVec).x;
    var c01.y = pixels.getPixelF(xi0, yi1, tmpVec).y;
    var c01.z = pixels.getPixelF(xi0, yi1, tmpVec).z;
    var c01.w = pixels.getPixelF(xi0, yi1, tmpVec).w;
    // getPixelF@2914
    var c11.x = pixels.getPixelF(xi1, yi1, tmpVec).x;
    var c11.y = pixels.getPixelF(xi1, yi1, tmpVec).y;
    var c11.z = pixels.getPixelF(xi1, yi1, tmpVec).z;
    var c11.w = pixels.getPixelF(xi1, yi1, tmpVec).w;
    var w00 = 1 - xf * 1 - yf;
    var w10 = xf * 1 - yf;
    var w01 = 1 - xf * yf;
    var w11 = xf * yf;
    var r = c00.x * w00 + c10.x * w10 + c01.x * w01 + c11.x * w11;
    var g = c00.y * w00 + c10.y * w10 + c01.y * w01 + c11.y * w11;
    var b = c00.z * w00 + c10.z * w10 + c01.z * w01 + c11.z * w11;
    var a = c00.w * w00 + c10.w * w10 + c01.w * w01 + c11.w * w11;
    tmpVec.x = r;
    tmpVec.y = g;
    tmpVec.z = b;
    tmpVec.w = a;
    return tmpVec;
  }

  dynamic function _getTriplanar(theta: Float, tiling: Float, p: hxd.Pixels, sharpness: Float, tmpVec: h3d.Vector4Impl): h3d.Vector4Impl {
    // math_cos@16700
    // math_sin@16701
    var normal.x = math_cos(phi) * math_sin(theta);
    // math_sin@16701
    // math_sin@16701
    var normal.y = math_sin(phi) * math_sin(theta);
    // math_cos@16700
    var normal.z = math_cos(theta);
    var tmpRes = new h3d.Vector4Impl@323(0, 0, 0, 0);
    var _this.x = 0;
    var _this.y = 0;
    var _this.z = 0;
    _this.x = 0;
    _this.y = 0;
    _this.z = 0;
    var _this.w = 0;
    _this.x = normal.x;
    _this.y = normal.y;
    _this.z = -normal.z;
    _this.z = normal.z;
    _this.x = [missing expr];
    _this.y = _this.x;
    _this.z = _this.y;
    _this.x = _this.x * 1 / _this.x + _this.y + _this.z;
    _this.y = _this.y * 1 / _this.x + _this.y + _this.z;
    _this.z = _this.z * 1 / _this.x + _this.y + _this.z;
    _this.x = reg29 * -1;
    _this.z = 0;
    _this.w = 1;
    switch ([unknown enum variant].constructorIndex) {
      case 0:
        if (0 > p.height) {
        } else {
          if (p.height > p.width - 1) {
          }
        }
        if (0 > [missing expr]) {
        } else {
          if ([missing expr] > p.height - 1) {
          }
        }
        if (p.height + 1 > p.width - 1) {
        }
        if ([missing expr] + 1 > p.height - 1) {
        }
      case 1:
        if (0 <= reg40 % p.width) {
        }
        if (0 <= reg42 % p.height) {
        }
    }
    _this.x = reg29 * 1;
    _this.z = 0;
    _this.w = 1;
    switch ([unknown enum variant].constructorIndex) {
      case 0:
        if (0 > p.height) {
        } else {
          if (p.height > p.width - 1) {
          }
        }
        if (0 > reg42) {
        } else {
          if (reg42 > p.height - 1) {
          }
        }
        if (p.height + 1 > p.width - 1) {
        }
        if (reg42 + 1 > p.height - 1) {
        }
      case 1:
        if (0 <= reg40 % p.width) {
        }
        if (0 <= reg42 % p.height) {
        }
    }
    _this.x = reg29 * -1;
    _this.z = 0;
    _this.w = 1;
    switch ([unknown enum variant].constructorIndex) {
      case 0:
        if (0 > p.height) {
        } else {
          if (p.height > p.width - 1) {
          }
        }
        if (0 > reg42) {
        } else {
          if (reg42 > p.height - 1) {
          }
        }
        if (p.height + 1 > p.width - 1) {
        }
        if (reg42 + 1 > p.height - 1) {
        }
      case 1:
        if (0 <= reg40 % p.width) {
        }
        if (0 <= reg42 % p.height) {
        }
    }
    return tmpRes;
  }

  dynamic function __constructor__(_: prefab.planet.Planet) {
    this.tmpVec = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.waterCoverageFactor = null;
    this.stampData = [missing expr];
    this.planet = p;
    if (null == null) {
    } else {
      // closure : <none>@39436
    }
    var water = [missing expr];
    if (water != null) {
    }
    this.waterErosion = null;
    if (water != null) {
    }
    this.waterPreprocessSettings = null;
    if (water != null) {
    }
    this.waterHeightMap = null;
    if (water != null) {
    }
    this.waterHeightMapMaskTex = null;
    this.heightCloseTiling = p.heightMapTiling;
    this.heightScale = p.heightMapTiling;
    this.sharpness = p.triplanarSharpness;
    if (water != null) {
      if (this.waterErosion == null) {
        if (this.waterPreprocessSettings == null) {
          this.waterErosion = {colorAdd: water.colorAdd, flattenIntensity: water.flattenIntensity, materialBlendDist: water.materialBlendDist, shoreOffset: water.shoreOffset, trenchIntensity: water.trenchIntensity, waterLevel: water.waterLevel};
          this.waterPreprocessSettings = {blur1Intensity: water.blur1Intensity, blur1Radius: water.blur1Radius, blur2Intensity: water.blur2Intensity, blur2Radius: water.blur2Radius, histogramSelectRange: water.histogramSelectRange};
        }
      }
    }
  }
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

static function <none>(x: Float, y: Float, v: Float): Float {
  return 0;
  return 1;
  return v - x / y - x;
}

static function <none>(threshold: other, _: Float): Float {
  var s = threshold.0.y;
  s = if (threshold.4.planet.VERTICAL_SLOPE) {
    s - threshold.3(reg1, 1, threshold.2);
  } else {
    // math_pow@620
    s * math_pow(threshold.1, 4);
  };
  return 0;
  return 1;
  return s;
}

static function <none>(localMask: other, _: Float): Float {
  var fromSlope = localMask.0.y - localMask.7;
  var fromSlopeFlatRecover = localMask.0.y - localMask.2(localMask.4 + localMask.5);
  var e = localMask.0.x + fromSlope - fromSlopeFlatRecover * localMask.6 * 1 - localMask.0.x;
  e = localMask.0.w + localMask.1 * e - localMask.0.w;
  e = e - reg1 - localMask.0.y * localMask.3.planet.erosionLocalIntensity;
  return 0;
  return 1;
  return e;
}

static function <none>(unitHeight: other, _: Float): Float {
  var grassAttenuation = 1;
  grassAttenuation = grassAttenuation - unitHeight.1 * unitHeight.5(0);
  grassAttenuation = grassAttenuation - unitHeight.6;
  grassAttenuation = grassAttenuation * unitHeight.3(0.8, 1, unitHeight.2);
  grassAttenuation = grassAttenuation * 1 - unitHeight.7;
  grassAttenuation = grassAttenuation * 1 + reg1 * -0.4;
  var g = 0;
  g = 1;
  g = grassAttenuation * unitHeight.0.w;
  g = unitHeight.3(unitHeight.4.planet.grassStart, unitHeight.4.planet.grassEnd, g);
  return g;
}

