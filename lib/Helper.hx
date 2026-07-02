// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.Helper {
  static var tmpVec1: h3d.Vector4Impl;

  static function distanceSphereCart(start: h3d.VectorImpl, end: h3d.VectorImpl, radius: Float): Float {
    var latStart = 1.5707963267948966 - start.y;
    var latEnd = 1.5707963267948966 - end.y;
    // math_sin@16701
    // math_pow@620
    // math_cos@16700
    // math_cos@16700
    // math_sin@16701
    // math_pow@620
    // math_sqrt@15808
    // math_sqrt@15808
    // math_atan2@16707
    return radius * 2 * math_atan2(math_sqrt(math_pow(math_sin(latEnd - latStart / 2), 2) + math_cos(latStart) * math_cos(latEnd) * math_pow(math_sin(end.z - start.z / 2), 2)), math_sqrt(1 - math_pow(math_sin(latEnd - latStart / 2), 2) + math_cos(latStart) * math_cos(latEnd) * math_pow(math_sin(end.z - start.z / 2), 2)));
  }

  static function sphericalToCartesian(r: Float, t: Float, p: Float): h3d.VectorImpl {
    return new h3d.VectorImpl@664(r * [missing expr] * [missing expr], r * [missing expr] * [missing expr], r * [missing expr]);
  }

  static function randomSphericalPos(rnd: hxd.Rand): other {
    if (rnd != null) {
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
    } else {
      // srand@20919
    }
    // math_acos@16705
    var lat = math_acos(srand(null));
    var lon = if (rnd != null) {
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
      rnd.seed << 16 + rnd.seed2 && 1073741823 % 10007 / 10007 * 2 - 1 * 3.141592653589793;
    } else {
      // srand@20919
      srand(3.141592653589793);
    };
    return {lat: lat, lon: lon};
  }

  static function cartesianToSpherical(x: Float, y: Float, z: Float): h3d.VectorImpl {
    // math_sqrt@15808
    var r = math_sqrt(x * x + y * y + z * z);
    // math_acos@16705
    var t = math_acos(z / r);
    // math_atan2@16707
    var p = math_atan2(y, x);
    return new h3d.VectorImpl@664(r, t, p);
  }

  static function samplePixel(u: Float, v: Float, pixels: hxd.Pixels): Float {
    if (pixels == null) {
      return 0;
    }
    var x = u * pixels.width;
    var y = v * pixels.height;
    // math_floor@619
    var ix = math_floor(x);
    // math_floor@619
    var iy = math_floor(y);
    if (0 <= ix) {
      if (0 <= iy) {
        if (pixels.width > ix) {
        }
      }
    }
    if (pixels.height <= iy) {
      return -1;
    }
    v = lib.$Helper.tmpVec1;
    // getPixelF@2914
    var h0 = pixels.getPixelF(ix, iy, v).x;
    // getPixelF@2914
    var h1 = pixels.getPixelF(ix + 1, iy, v).x;
    // getPixelF@2914
    var h2 = pixels.getPixelF(ix, iy + 1, v).x;
    // getPixelF@2914
    var h3 = pixels.getPixelF(ix + 1, iy + 1, v).x;
    var dx = x - ix;
    var dy = y - iy;
    return h0 + dx * h1 - h0 + dy * h2 + dx * h3 - h2 - h0 + dx * h1 - h0;
  }

  static function directionSphere(start: h3d.VectorImpl, end: h3d.VectorImpl): h3d.VectorImpl {
    // math_sqrt@15808
    // math_sqrt@15808
    // math_sqrt@15808
    var _this.x = start.y * 1 / math_sqrt(0) * end.z * 1 / math_sqrt(0) - start.z * 1 / math_sqrt(0) * end.y * 1 / math_sqrt(0) * 1 / math_sqrt(0);
    var _this.y = start.z * 1 / math_sqrt(0) * end.x * 1 / math_sqrt(0) - start.x * 1 / math_sqrt(0) * end.z * 1 / math_sqrt(0) * 1 / math_sqrt(0);
    var _this.z = start.x * 1 / math_sqrt(0) * end.y * 1 / math_sqrt(0) - start.y * 1 / math_sqrt(0) * end.x * 1 / math_sqrt(0) * 1 / math_sqrt(0);
    // math_sqrt@15808
    // math_sqrt@15808
    return new h3d.VectorImpl@664(_this.y * start.z * 1 / math_sqrt(0) - _this.z * start.y * 1 / math_sqrt(0) * 1 / math_sqrt(0), _this.z * start.x * 1 / math_sqrt(0) - _this.x * start.z * 1 / math_sqrt(0) * 1 / math_sqrt(0), _this.x * start.y * 1 / math_sqrt(0) - _this.y * start.x * 1 / math_sqrt(0) * 1 / math_sqrt(0));
  }

  static function latLonPos(lat: Float, lon: Float, radius: other): h3d.VectorImpl {
    radius = if (radius == null) {
      1;
    } else {
      radius;
    };
    return new h3d.VectorImpl@664(radius * [missing expr] * [missing expr], radius * [missing expr] * [missing expr], radius * [missing expr]);
  }

  static function sphericalToUV(p: Float, t: Float): h3d.VectorImpl {
    return new h3d.VectorImpl@664(p / 3.141592653589793 * 0.5, t / 3.141592653589793, 0);
  }

  static function arcDistance(a: h3d.VectorImpl, b: h3d.VectorImpl, radius: other): Float {
    radius = if (radius == null) {
      1;
    } else {
      radius;
    };
    // math_acos@16705
    return math_acos(a.x * b.x + a.y * b.y + a.z * b.z) * radius;
  }

  static function distanceSphere(latStart: Float, lonStart: Float, latEnd: Float, lonEnd: Float, radius: other): Float {
    radius = if (radius == null) {
      1;
    } else {
      radius;
    };
    var dLat = latEnd - latStart;
    var dLong = lonEnd - lonStart;
    // math_sin@16701
    // math_pow@620
    // math_cos@16700
    // math_cos@16700
    // math_sin@16701
    // math_pow@620
    var a = math_pow(math_sin(dLat / 2), 2) + math_cos(latStart) * math_cos(latEnd) * math_pow(math_sin(dLong / 2), 2);
    // math_sqrt@15808
    // math_sqrt@15808
    // math_atan2@16707
    var c = 2 * math_atan2(math_sqrt(a), math_sqrt(1 - a));
    return radius * c;
  }

  static function angleFromDistance(size: Float, radius: other): Float {
    radius = if (radius == null) {
      1;
    } else {
      radius;
    };
    // math_floor@619
    var k = math_floor(size / radius);
    if (0 > k) {
      return 0;
    }
    // math_asin@16706
    return math_asin(size / radius - k) + 1.5707963267948966 * k;
  }
}

