// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.utils.MathUtils {
  static var rnd: hxd.Rand;

  static function distanceToPlane(testPoint: h3d.VectorImpl, pPoint: h3d.VectorImpl, pNorm: h3d.VectorImpl): Float {
    // math_sqrt@15808
    return testPoint.x - pPoint.x * pNorm.x + testPoint.y - pPoint.y * pNorm.y + testPoint.z - pPoint.z * pNorm.z / math_sqrt(pNorm.x * pNorm.x + pNorm.y * pNorm.y + pNorm.z * pNorm.z);
  }

  static function solveCenter(p1: h3d.VectorImpl, p2: h3d.VectorImpl, c: h3d.VectorImpl): h3d.VectorImpl {
    var a.x = p1.x - c.x;
    var a.y = p1.y - c.y;
    var a.z = p1.z - c.z;
    var b.x = p2.x - c.x;
    var b.y = p2.y - c.y;
    var b.z = p2.z - c.z;
    // math_pow@620
    // math_pow@620
    // math_pow@620
    // math_pow@620
    var A = math_pow(a.x - b.x, 2) + math_pow(a.y - b.y, 2) - math_pow(a.x, 2) - math_pow(a.y, 2);
    // math_pow@620
    // math_pow@620
    var B = -2 * math_pow(a.x, 2) + math_pow(a.y, 2) - a.x * b.x - a.y * b.y;
    // math_pow@620
    // math_pow@620
    // math_pow@620
    // math_pow@620
    var C = math_pow(a.x, 2) + math_pow(a.y, 2) - math_pow(b.x, 2) - math_pow(b.y, 2);
    // math_pow@620
    var delta = math_pow(B, 2) - 4 * A * C;
    return null;
    // math_sqrt@15808
    var t1 = -B + math_sqrt(delta) / 2 * A;
    // math_sqrt@15808
    var t2 = -B - math_sqrt(delta) / 2 * A;
    var t = t1;
    t = t2;
    return null;
    var v.x = p1.x - c.x;
    var v.y = p1.y - c.y;
    var v.z = p1.z - c.z;
    return new h3d.VectorImpl@664(c.x + v.x * t, c.y + v.y * t, c.z + v.z * t);
  }

  static function factorial(n: Int): Int {
    var result = 1;
    while (n + 1 > 1) {
      var i = 1;
      i++;
      result = result * i;
    }
    return result;
  }

  static function isNearlyEqual(v1: h3d.VectorImpl, v2: h3d.VectorImpl, epsilon: other): Bool {
    if (epsilon == null) {
      epsilon = 0.0000000001;
    }
    if (epsilon != null) {
    }
    if (epsilon != null) {
    }
    if (false) {
    }
    if (epsilon != null) {
    }
    return false;
    return false;
  }

  static function bezierVelocity(c0: Float, c1: Float, c2: Float, c3: Float, t: Float): Float {
    var l1 = 3 * t * t * -c0 + 3 * c1 - 3 * c2 + c3;
    var l2 = 2 * t * 3 * c0 - 6 * c1 + 3 * c2;
    var l3 = -3 * c0 + 3 * c1;
    return l1 + l2 + l3;
  }

  static function sanitizeNaN(x: Float, fallback: other): Float {
    fallback = if (fallback == null) {
      0;
    } else {
      fallback;
    };
    // math_isnan@622
    if (!math_isnan(x)) {
      // math_isfinite@623
    }
    if (!math_isfinite(x)) {
      // ftos@618
      // __alloc__@16
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Invalid float " + __alloc__(ftos(x, [missing expr]), [missing expr]));
      if (null != null) {
      }
      if (null != null) {
      }
      // toString@14286
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 102;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace(toString(callStack()));
      shiro.online.$Log.maxErrorCount = 10;
      if (null == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), "Invalid float " + __alloc__(ftos(x, [missing expr]), [missing expr]), false, new dynobj@10325(), null, null);
      x = fallback;
    }
    return x;
  }

  static function sign(v: Float): Int {
    return -1;
    return 1;
  }

  static function easingInOutQuad(currentX: Float, startY: other, endY: other, totalX: other): Float {
    startY = if (startY == null) {
      0;
    } else {
      startY;
    };
    endY = if (endY == null) {
      1;
    } else {
      endY;
    };
    totalX = if (totalX == null) {
      1;
    } else {
      totalX;
    };
    if (totalX == 0) {
      return endY;
    }
    var change = endY - startY;
    currentX = currentX / totalX / 2;
    return change / 2 * currentX * currentX + startY;
    return -change / 2 * currentX - 1 * currentX - 1 - 2 - 1 + startY;
  }

  static function wrap(v: Float, max: Float, min: other): Float {
    min = if (min == null) {
      0;
    } else {
      min;
    };
    var dif = max - min;
    return min + v - min % dif + max;
    return min + v - min % dif;
  }

  static function bezierCubic(c0: Float, c1: Float, c2: Float, c3: Float, t: Float): Float {
    var l1 = t * t * t * -c0 + 3 * c1 - 3 * c2 + c3;
    var l2 = t * t * 3 * c0 - 6 * c1 + 3 * c2;
    var l3 = t * -3 * c0 + 3 * c1;
    return l1 + l2 + l3 + c0;
  }

  static function hermiteCubic3D(p0: h3d.VectorImpl, v0: h3d.VectorImpl, p1: h3d.VectorImpl, v1: h3d.VectorImpl, t: Float): h3d.VectorImpl {
    return new h3d.VectorImpl@664(t * t * t * 2 * p0.x + v0.x - 2 * p1.x + v1.x + t * t * -3 * p0.x - 2 * v0.x + 3 * p1.x - v1.x + t * v0.x + p0.x, t * t * t * 2 * p0.y + v0.y - 2 * p1.y + v1.y + t * t * -3 * p0.y - 2 * v0.y + 3 * p1.y - v1.y + t * v0.y + p0.y, t * t * t * 2 * p0.z + v0.z - 2 * p1.z + v1.z + t * t * -3 * p0.z - 2 * v0.z + 3 * p1.z - v1.z + t * v0.z + p0.z);
  }

  static function wiggle(t: Float, frequency: Float, amplitude: Float, seed: Int): Float {
    if (frequency != 0) {
    }
    if (amplitude == 0) {
      return 0;
    }
    t = t * frequency;
    // math_floor@619
    // init@6200
    lib.utils.$MathUtils.rnd.init(math_floor(t) + seed);
    lib.utils.$MathUtils.rnd.seed = 36969 * lib.utils.$MathUtils.rnd.seed && 65535 + lib.utils.$MathUtils.rnd.seed >> 16;
    lib.utils.$MathUtils.rnd.seed2 = 18000 * lib.utils.$MathUtils.rnd.seed2 && 65535 + lib.utils.$MathUtils.rnd.seed2 >> 16;
    var a = lib.utils.$MathUtils.rnd.seed << 16 + lib.utils.$MathUtils.rnd.seed2 % 10007 / 10007;
    // math_ceil@621
    // init@6200
    lib.utils.$MathUtils.rnd.init(math_ceil(t) + seed);
    lib.utils.$MathUtils.rnd.seed = 36969 * lib.utils.$MathUtils.rnd.seed && 65535 + lib.utils.$MathUtils.rnd.seed >> 16;
    lib.utils.$MathUtils.rnd.seed2 = 18000 * lib.utils.$MathUtils.rnd.seed2 && 65535 + lib.utils.$MathUtils.rnd.seed2 >> 16;
    var b = lib.utils.$MathUtils.rnd.seed << 16 + lib.utils.$MathUtils.rnd.seed2 % 10007 / 10007;
    // math_floor@619
    t = t - math_floor(t);
    // math_sin@16701
    return a + math_sin(t * t * 3.141592653589793 / 2) * b - a * amplitude;
  }

  static function obbFromBoundsMatrix(bb: h3d.col.Bounds, mat: h3d.MatrixImpl, obb: h3d.col.OrientedBounds): h3d.col.OrientedBounds {
    if (obb == null) {
      obb = new h3d.col.OrientedBounds@3464();
    }
    // setMatrix@16951
    obb.setMatrix(mat);
    obb.hx = bb.xMax - bb.xMin * 0.5;
    obb.hy = bb.yMax - bb.yMin * 0.5;
    obb.hz = bb.zMax - bb.zMin * 0.5;
    var c.x = bb.xMin + bb.xMax * 0.5;
    var c.y = bb.yMin + bb.yMax * 0.5;
    var c.z = bb.zMin + bb.zMax * 0.5;
    c.x = c.x * mat._11 + c.y * mat._21 + c.z * mat._31 + mat._41;
    c.y = c.x * mat._12 + c.y * mat._22 + c.z * mat._32 + mat._42;
    c.z = c.x * mat._13 + c.y * mat._23 + c.z * mat._33 + mat._43;
    var offset.x = c.x - mat._41;
    var offset.y = c.y - mat._42;
    var offset.z = c.z - mat._43;
    obb.centerX = obb.centerX + offset.x;
    obb.centerY = obb.centerY + offset.y;
    obb.centerZ = obb.centerZ + offset.z;
    return obb;
  }

  static function bezierCubic3D(c0: h3d.VectorImpl, c1: h3d.VectorImpl, c2: h3d.VectorImpl, c3: h3d.VectorImpl, t: Float): h3d.VectorImpl {
    return new h3d.VectorImpl@664(t * t * t * -c0.x + 3 * c1.x - 3 * c2.x + c3.x + t * t * 3 * c0.x - 6 * c1.x + 3 * c2.x + t * -3 * c0.x + 3 * c1.x + c0.x, t * t * t * -c0.y + 3 * c1.y - 3 * c2.y + c3.y + t * t * 3 * c0.y - 6 * c1.y + 3 * c2.y + t * -3 * c0.y + 3 * c1.y + c0.y, t * t * t * -c0.z + 3 * c1.z - 3 * c2.z + c3.z + t * t * 3 * c0.z - 6 * c1.z + 3 * c2.z + t * -3 * c0.z + 3 * c1.z + c0.z);
  }

  static function easingOutSine(currentX: Float, startY: other, endY: other, totalX: other): Float {
    startY = if (startY == null) {
      0;
    } else {
      startY;
    };
    endY = if (endY == null) {
      1;
    } else {
      endY;
    };
    totalX = if (totalX == null) {
      1;
    } else {
      totalX;
    };
    // thrown@23
    throw thrown("easingOutSine : endY must be greater than startY")
    if (totalX == 0) {
      return endY;
    }
    var change = endY - startY;
    // math_sin@16701
    return change * math_sin(currentX / totalX * 1.5707963267948966) + startY;
  }

  static function binomCoeff(n: Int, k: Int): Float {
    // factorial@22928
    // factorial@22928
    // factorial@22928
    return factorial(n) / factorial(k) * factorial(n - k);
  }

  static function bezierVelocity3D(c0: h3d.VectorImpl, c1: h3d.VectorImpl, c2: h3d.VectorImpl, c3: h3d.VectorImpl, t: Float): h3d.VectorImpl {
    return new h3d.VectorImpl@664(3 * t * t * -c0.x + 3 * c1.x - 3 * c2.x + c3.x + 2 * t * 3 * c0.x - 6 * c1.x + 3 * c2.x + -3 * c0.x + 3 * c1.x, 3 * t * t * -c0.y + 3 * c1.y - 3 * c2.y + c3.y + 2 * t * 3 * c0.y - 6 * c1.y + 3 * c2.y + -3 * c0.y + 3 * c1.y, 3 * t * t * -c0.z + 3 * c1.z - 3 * c2.z + c3.z + 2 * t * 3 * c0.z - 6 * c1.z + 3 * c2.z + -3 * c0.z + 3 * c1.z);
  }

  static function projectOnPlane(testPoint: h3d.VectorImpl, pPoint: h3d.VectorImpl, pNorm: h3d.VectorImpl): h3d.VectorImpl {
    var dist = testPoint.x - pPoint.x * pNorm.x + testPoint.y - pPoint.y * pNorm.y + testPoint.z - pPoint.z * pNorm.z;
    return new h3d.VectorImpl@664(testPoint.x - pNorm.x * dist, testPoint.y - pNorm.y * dist, testPoint.z - pNorm.z * dist);
  }

  static function get_UP(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(0, 0, 1);
  }

  static function side(p1: h2d.col.PointImpl, p2: h2d.col.PointImpl, pt: h2d.col.PointImpl): Float {
    // math_sqrt@15808
    var v.x = p2.x - p1.x * 1 / math_sqrt(0);
    var v.y = p2.y - p1.y * 1 / math_sqrt(0);
    return v.x * pt.y - p1.y - v.y * pt.x - p1.x;
  }

  static function hermiteCubic(p0: Float, v0: Float, p1: Float, v1: Float, t: Float): Float {
    var l1 = t * t * t * 2 * p0 + v0 - 2 * p1 + v1;
    var l2 = t * t * -3 * p0 - 2 * v0 + 3 * p1 - v1;
    var l3 = t * v0;
    return l1 + l2 + l3 + p0;
  }

  static function pingHoldPong(currentX: Float, fadeIn: Float, hold: Float, fadeOut: Float): Float {
    return 0;
    return 1;
    return currentX / fadeIn;
    currentX = currentX - fadeIn + hold;
    return 0;
    return 1;
    return 1 - currentX / fadeOut;
  }

  static function easingOutCircular(currentX: Float, startY: other, endY: other, totalX: other): Float {
    startY = if (startY == null) {
      0;
    } else {
      startY;
    };
    endY = if (endY == null) {
      1;
    } else {
      endY;
    };
    totalX = if (totalX == null) {
      1;
    } else {
      totalX;
    };
    // thrown@23
    throw thrown("easingOutCircular : endY must be greater than startY")
    if (totalX == 0) {
      return endY;
    }
    var change = endY - startY;
    currentX = currentX / totalX;
    // math_sqrt@15808
    return change * math_sqrt(1 - currentX - 1 * currentX - 1) + startY;
  }

  static function remap(v: Float, va: Float, vb: Float, ta: Float, tb: Float): Float {
    return ta + tb - ta * v - va / vb - va;
  }

  static function computeIntegral(curve: hl.types.ArrayBytes_Float, steps: other, min: other, max: other): Float {
    if (steps == null) {
    }
    if (min == null) {
    }
    if (max == null) {
    }
    var sum = 0;
    var len = 1 - 0 / 10;
    // eval@17872
    var prevY = eval(curve, 0);
    while (10 + 1 > 1) {
      var i = 1;
      i++;
      var x = 0 + i * len;
      // eval@17872
      var y = eval(curve, x);
      sum = sum + prevY + y * 0.5 * len;
      prevY = y;
    }
    return sum;
  }

  static function easingOutQuintic(currentX: Float, startY: other, endY: other, totalX: other): Float {
    startY = if (startY == null) {
      0;
    } else {
      startY;
    };
    endY = if (endY == null) {
      1;
    } else {
      endY;
    };
    totalX = if (totalX == null) {
      1;
    } else {
      totalX;
    };
    // thrown@23
    throw thrown("easingOutCircular : endY must be greater than startY")
    if (totalX == 0) {
      return endY;
    }
    var change = endY - startY;
    currentX = currentX / totalX;
    return change * currentX - 1 * currentX - 1 * currentX - 1 * currentX - 1 * currentX - 1 + 1 + startY;
  }

  static function easingOutQuart(currentX: Float, startY: other, endY: other, totalX: other): Float {
    startY = if (startY == null) {
      0;
    } else {
      startY;
    };
    endY = if (endY == null) {
      1;
    } else {
      endY;
    };
    totalX = if (totalX == null) {
      1;
    } else {
      totalX;
    };
    // thrown@23
    throw thrown("easingOutQuart : endY must be greater than startY")
    if (totalX == 0) {
      return endY;
    }
    currentX = currentX / totalX;
    var change = endY - startY;
    return -change * currentX - 1 * currentX - 1 * currentX - 1 * currentX - 1 - 1 + startY;
  }

  static function randomVector(scale: other, rnd: hxd.Rand): h3d.VectorImpl {
    scale = if (scale == null) {
      1;
    } else {
      scale;
    };
    var v = new h3d.VectorImpl@664(0, 0, 0);
    if (rnd != null) {
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
    } else {
      // srand@20919
    }
    v.x = srand(scale);
    if (rnd != null) {
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
    } else {
      // srand@20919
    }
    v.y = srand(reg13);
    if (rnd != null) {
      rnd.seed = 36969 * rnd.seed && 65535 + rnd.seed >> 16;
      rnd.seed2 = 18000 * rnd.seed2 && 65535 + rnd.seed2 >> 16;
    } else {
      // srand@20919
    }
    v.z = srand(reg15);
    return v;
  }

  static function inverseBinomial(n: Int, p: Float, alpha: Float): Int {
    if (100 <= n) {
    }
    var sum = 0;
    var bin = 1;
    while (n > 0) {
      var k = 0;
      k++;
      // math_pow@620
      // math_pow@620
      sum = sum + bin * math_pow(p, k) * math_pow(1 - p, reg4 - k);
      bin = bin * reg4 - k / k + 1;
      return k;
    }
    return reg4;
    // inverseNormal@22931
    var z = inverseNormal(alpha);
    var mu = reg4 * p;
    // math_sqrt@15808
    var sigma = math_sqrt(reg4 * p * 1 - p);
    // math_floor@619
    return 0;
  }

  static function easingLinear(currentX: Float, startY: other, endY: other, totalX: other): Float {
    startY = if (startY == null) {
      0;
    } else {
      startY;
    };
    endY = if (endY == null) {
      1;
    } else {
      endY;
    };
    totalX = if (totalX == null) {
      1;
    } else {
      totalX;
    };
    if (totalX == 0) {
      return endY;
    }
    var change = endY - startY;
    return change * currentX / totalX + startY;
  }

  static function isNearlyZero(value: Float, tolerance: other): Bool {
    tolerance = if (tolerance == null) {
      0.0000000001;
    } else {
      tolerance;
    };
    return false;
  }

  static function easingInCircular(currentX: Float, startY: other, endY: other, totalX: other): Float {
    startY = if (startY == null) {
      0;
    } else {
      startY;
    };
    endY = if (endY == null) {
      1;
    } else {
      endY;
    };
    totalX = if (totalX == null) {
      1;
    } else {
      totalX;
    };
    // thrown@23
    throw thrown("easingInCircular : endY must be greater than startY")
    if (totalX == 0) {
      return endY;
    }
    var change = endY - startY;
    currentX = currentX / totalX;
    // math_sqrt@15808
    return -change * math_sqrt(1 - currentX * currentX) - 1 + startY;
  }

  static function interpolate(startVal: Float, destVal: Float, cursor: Float): Float {
    if (cursor == 0) {
      return startVal;
    }
    if (cursor == 1) {
      return destVal;
    }
    return startVal + destVal - startVal * cursor;
  }

  static function inverseNormal(p: Float): Float {
    var a.0 = -3.969683028665376;
    var a.1 = 2.209460984245205;
    var a.2 = -2.759285104469687;
    var a.3 = 1.38357751867269;
    var a.4 = -3.066479806614716;
    var a.5 = 2.506628277459239;
    var b.0 = -5.447609879822406;
    var b.1 = 1.615858368580409;
    var b.2 = -1.556989798598866;
    var b.3 = 6.680131188771972;
    var b.4 = -1.328068155288572;
    var c.0 = -0.007784894002430293;
    var c.1 = -0.3223964580411365;
    var c.2 = -2.400758277161838;
    var c.3 = -2.549732539343734;
    var c.4 = 4.374664141464968;
    var c.5 = 2.938163982698783;
    var d.0 = 0.007784695709041462;
    var d.1 = 0.3224671290700398;
    var d.2 = 2.445134137142996;
    var d.3 = 3.754408661907416;
    var q = 0;
    var r = 0;
    // math_log@624
    // math_sqrt@15808
    q = math_sqrt(-2 * math_log(p));
    return c.0 * q + c.1 * q + c.2 * q + c.3 * q + c.4 * q + c.5 / d.0 * q + d.1 * q + d.2 * q + d.3 * q + 1;
    // math_log@624
    // math_sqrt@15808
    q = math_sqrt(-2 * math_log(1 - p));
    return -c.0 * q + c.1 * q + c.2 * q + c.3 * q + c.4 * q + c.5 / d.0 * q + d.1 * q + d.2 * q + d.3 * q + 1;
    q = p - 0.5;
    r = q * q;
    return a.0 * r + a.1 * r + a.2 * r + a.3 * r + a.4 * r + a.5 * q / b.0 * r + b.1 * r + b.2 * r + b.3 * r + b.4 * r + 1;
  }

  static function lerpMatrix(m1: h3d.MatrixImpl, m2: h3d.MatrixImpl, k: Float): h3d.MatrixImpl {
    var qStart = new h3d.Quat@656(null, null, null, null);
    qStart = new h3d.Quat@656(m1);
    var qEnd = new h3d.Quat@656(null, null, null, null);
    qEnd = new h3d.Quat@656(m2);
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(qStart, qEnd, k);
    // toMatrix@4363
    var m = q.toMatrix(null);
    m._41 = m1._41 + k * m2._41 - m1._41;
    m._42 = m1._42 + k * m2._42 - m1._42;
    m._43 = m1._43 + k * m2._43 - m1._43;
    return m;
  }

  static function binomProba(n: Int, k: Int, p: Float): Float {
    // binomCoeff@22929
    var coeff = binomCoeff(n, k);
    // math_pow@620
    // math_pow@620
    return coeff * math_pow(p, k) * math_pow(1 - p, n - k);
  }

  static function easingInOutSine(currentX: Float, startY: other, endY: other, totalX: other): Float {
    startY = if (startY == null) {
      0;
    } else {
      startY;
    };
    endY = if (endY == null) {
      1;
    } else {
      endY;
    };
    totalX = if (totalX == null) {
      1;
    } else {
      totalX;
    };
    // thrown@23
    throw thrown("easingOutSine : endY must be greater than startY")
    var change = endY - startY;
    currentX = currentX / totalX / 2;
    // math_pow@620
    return change / 2 * math_pow(2, 10 * currentX - 1) + startY;
    // math_pow@620
    return change / 2 * -math_pow(2, -10 * currentX - 1) + 2 + startY;
  }

  static function absMaxVec(v1: h3d.VectorImpl, v2: h3d.VectorImpl): h3d.VectorImpl {
    var v = new h3d.VectorImpl@664(0, 0, 0);
    v.x = v2.x;
    v.y = v2.y;
    v.z = v2.z;
    return v;
  }

  static function easingOutCubic(currentX: Float, startY: other, endY: other, totalX: other): Float {
    startY = if (startY == null) {
      0;
    } else {
      startY;
    };
    endY = if (endY == null) {
      1;
    } else {
      endY;
    };
    totalX = if (totalX == null) {
      1;
    } else {
      totalX;
    };
    // thrown@23
    throw thrown("easingOutCubic : endY must be greater than startY")
    if (totalX == 0) {
      return endY;
    }
    currentX = currentX / totalX;
    var change = endY - startY;
    return change * currentX - 1 * currentX - 1 * currentX - 1 + 1 + startY;
  }

  static function interpolate3D(startVal: h3d.VectorImpl, destVal: h3d.VectorImpl, cursor: Float): h3d.VectorImpl {
    if (cursor == 0) {
      return startVal;
    }
    if (cursor == 1) {
      return destVal;
    }
    return new h3d.VectorImpl@664(startVal.x + destVal.x - startVal.x * cursor, startVal.y + destVal.y - startVal.y * cursor, startVal.z + destVal.z - startVal.z * cursor);
  }

  static function easingInSine(currentX: Float, startY: other, endY: other, totalX: other): Float {
    startY = if (startY == null) {
      0;
    } else {
      startY;
    };
    endY = if (endY == null) {
      1;
    } else {
      endY;
    };
    totalX = if (totalX == null) {
      1;
    } else {
      totalX;
    };
    // thrown@23
    throw thrown("easingOutSine : endY must be greater than startY")
    if (totalX == 0) {
      return endY;
    }
    var change = endY - startY;
    // math_cos@16700
    return -change * math_cos(currentX / totalX * 1.5707963267948966) + change + startY;
  }
}

