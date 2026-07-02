// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.math.$Math extends hl.Class {
  var SCALAR_MAX: Float;
  var SCALAR_MIN: Float;
  var EPSILON: Float;
  var PI: Float;

  dynamic function clamp(min: Float, max: Float): Float {
    return min;
    return max;
  }

  dynamic function sign(): Float {
    return 1;
    return -1;
  }

  dynamic function tan(): Float {
    // math_tan@16703
    return math_tan(f);
  }

  dynamic function computeClosestPointBetweenTwoSegments(seg1PointB: other, seg2PointA: other, seg2PointB: other, closestPointSeg1: other, closestPointSeg2: other) {
    var _this.x = seg1PointB.x - seg1PointA.x;
    var _this.y = seg1PointB.y - seg1PointA.y;
    var _this.z = seg1PointB.z - seg1PointA.z;
    _this.x = seg2PointB.x - seg2PointA.x;
    _this.y = seg2PointB.y - seg2PointA.y;
    _this.z = seg2PointB.z - seg2PointA.z;
    var r.x = seg1PointA.x - seg2PointA.x;
    var r.y = seg1PointA.y - seg2PointA.y;
    var r.z = seg1PointA.z - seg2PointA.z;
    var a = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var e = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var f = _this.x * r.x + _this.y * r.y + _this.z * r.z;
    closestPointSeg1.x = seg1PointA.x;
    closestPointSeg1.y = seg1PointA.y;
    closestPointSeg1.z = seg1PointA.z;
    closestPointSeg2.x = seg2PointA.x;
    closestPointSeg2.y = seg2PointA.y;
    closestPointSeg2.z = seg2PointA.z;
    var s = 0;
    var t = 1;
    var c = _this.x * r.x + _this.y * r.y + _this.z * r.z;
    t = 0;
    s = 1;
    var b = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var denom = a * e - b * b;
    s = if (denom == 0) {
      0;
    } else {
      1;
    };
    t = b * s + f / e;
    t = 0;
    s = 1;
    t = 1;
    s = 1;
    closestPointSeg1.x = seg1PointA.x + _this.x * s;
    closestPointSeg1.y = seg1PointA.y + _this.y * s;
    closestPointSeg1.z = seg1PointA.z + _this.z * s;
    closestPointSeg2.x = seg2PointA.x + _this.x * t;
    closestPointSeg2.y = seg2PointA.y + _this.y * t;
    closestPointSeg2.z = seg2PointA.z + _this.z * t;
  }

  dynamic function localRayCapsule(rayDirection: other, halfHeight: Float, radius: Float): Float {
    var cylinder = 340282347000000000000000000000000000000;
    cylinder = 0;
    if (rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0 == 0) {
    }
    if (2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 != 0) {
      cylinder = -rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius / 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0;
    } else {
      // math_sqrt@15808
      cylinder = 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 + -1 * math_sqrt(2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 * 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 - 4 * rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0 * rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius) / -2 / rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0;
      if (2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 + -1 * math_sqrt(2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 * 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 - 4 * rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0 * rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius) / -2 != 0) {
        if (rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius / 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 + -1 * math_sqrt(2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 * 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 - 4 * rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0 * rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius) / -2 <= cylinder) {
          cylinder = rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius / 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 + -1 * math_sqrt(2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 * 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 - 4 * rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0 * rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius) / -2;
        }
      }
    }
    cylinder = 340282347000000000000000000000000000000;
    if (cylinder == 340282347000000000000000000000000000000) {
      return 340282347000000000000000000000000000000;
    }
    return cylinder;
    var sphereCenter.x = 0;
    var sphereCenter.y = 0;
    var upper = 340282347000000000000000000000000000000;
    upper = 340282347000000000000000000000000000000;
    if (0 <= rayOrigin.x - sphereCenter.x * rayDirection.x + rayOrigin.y - sphereCenter.y * rayDirection.y + rayOrigin.z - halfHeight * rayDirection.z * rayOrigin.x - sphereCenter.x * rayDirection.x + rayOrigin.y - sphereCenter.y * rayDirection.y + rayOrigin.z - halfHeight * rayDirection.z - rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + rayDirection.z * rayDirection.z * rayOrigin.x - sphereCenter.x * rayOrigin.x - sphereCenter.x + rayOrigin.y - sphereCenter.y * rayOrigin.y - sphereCenter.y + rayOrigin.z - halfHeight * rayOrigin.z - halfHeight - radius * radius) {
    }
    upper = 340282347000000000000000000000000000000;
    // math_sqrt@15808
    upper = -rayOrigin.x - sphereCenter.x * rayDirection.x + rayOrigin.y - sphereCenter.y * rayDirection.y + rayOrigin.z - halfHeight * rayDirection.z - math_sqrt(rayOrigin.x - sphereCenter.x * rayDirection.x + rayOrigin.y - sphereCenter.y * rayDirection.y + rayOrigin.z - halfHeight * rayDirection.z * rayOrigin.x - sphereCenter.x * rayDirection.x + rayOrigin.y - sphereCenter.y * rayDirection.y + rayOrigin.z - halfHeight * rayDirection.z - rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + rayDirection.z * rayDirection.z * rayOrigin.x - sphereCenter.x * rayOrigin.x - sphereCenter.x + rayOrigin.y - sphereCenter.y * rayOrigin.y - sphereCenter.y + rayOrigin.z - halfHeight * rayOrigin.z - halfHeight - radius * radius) / rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + rayDirection.z * rayDirection.z;
    var lower = 340282347000000000000000000000000000000;
    lower = 340282347000000000000000000000000000000;
    if (0 <= rayOrigin.x + sphereCenter.x * rayDirection.x + rayOrigin.y + sphereCenter.y * rayDirection.y + rayOrigin.z + halfHeight * rayDirection.z * rayOrigin.x + sphereCenter.x * rayDirection.x + rayOrigin.y + sphereCenter.y * rayDirection.y + rayOrigin.z + halfHeight * rayDirection.z - rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + rayDirection.z * rayDirection.z * rayOrigin.x + sphereCenter.x * rayOrigin.x + sphereCenter.x + rayOrigin.y + sphereCenter.y * rayOrigin.y + sphereCenter.y + rayOrigin.z + halfHeight * rayOrigin.z + halfHeight - radius * radius) {
    }
    lower = 340282347000000000000000000000000000000;
    // math_sqrt@15808
    lower = -rayOrigin.x + sphereCenter.x * rayDirection.x + rayOrigin.y + sphereCenter.y * rayDirection.y + rayOrigin.z + halfHeight * rayDirection.z - math_sqrt(rayOrigin.x + sphereCenter.x * rayDirection.x + rayOrigin.y + sphereCenter.y * rayDirection.y + rayOrigin.z + halfHeight * rayDirection.z * rayOrigin.x + sphereCenter.x * rayDirection.x + rayOrigin.y + sphereCenter.y * rayDirection.y + rayOrigin.z + halfHeight * rayDirection.z - rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + rayDirection.z * rayDirection.z * rayOrigin.x + sphereCenter.x * rayOrigin.x + sphereCenter.x + rayOrigin.y + sphereCenter.y * rayOrigin.y + sphereCenter.y + rayOrigin.z + halfHeight * rayOrigin.z + halfHeight - radius * radius) / rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + rayDirection.z * rayDirection.z;
    return upper;
    return lower;
  }

  dynamic function getBaryCentricCoordinates3D(b: other, c: other, out: other): Bool {
    var _this.x = b.x - a.x;
    var _this.y = b.y - a.y;
    var _this.z = b.z - a.z;
    _this.x = c.x - a.x;
    _this.y = c.y - a.y;
    _this.z = c.z - a.z;
    _this.x = c.x - b.x;
    _this.y = c.y - b.y;
    _this.z = c.z - b.z;
    var d00 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var d11 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var d22 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var onLine = true;
    var d01 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var denom = d00 * d11 - d01 * d01;
    out.x = 1;
    out.y = 0;
    out.z = 0;
    out.x = 0;
    out.y = 1;
    out.z = 0;
    out.x = 1 - -a.x * b.x - a.x + a.y * b.y - a.y + a.z * b.z - a.z / b.x - a.x * b.x - a.x + b.y - a.y * b.y - a.y + b.z - a.z * b.z - a.z;
    out.y = -a.x * b.x - a.x + a.y * b.y - a.y + a.z * b.z - a.z / b.x - a.x * b.x - a.x + b.y - a.y * b.y - a.y + b.z - a.z * b.z - a.z;
    out.z = 0;
    out.z = 0;
    out.x = 1;
    out.y = 0;
    out.z = 0;
    out.x = 0;
    out.y = 1;
    out.z = 0;
    out.x = 1 - -a.x * c.x - a.x + a.y * c.y - a.y + a.z * c.z - a.z / c.x - a.x * c.x - a.x + c.y - a.y * c.y - a.y + c.z - a.z * c.z - a.z;
    out.y = -a.x * c.x - a.x + a.y * c.y - a.y + a.z * c.z - a.z / c.x - a.x * c.x - a.x + c.y - a.y * c.y - a.y + c.z - a.z * c.z - a.z;
    out.z = 0;
    out.z = out.y;
    out.y = 0;
    onLine = false;
    var a0 = a.x * _this.x + a.y * _this.y + a.z * _this.z;
    var a1 = a.x * _this.x + a.y * _this.y + a.z * _this.z;
    out.y = d01 * a1 - d11 * a0 / denom;
    out.z = d01 * a0 - d00 * a1 / denom;
    out.x = 1 - out.y - out.z;
    var d12 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    denom = d11 * d22 - d12 * d12;
    out.x = 1;
    out.y = 0;
    out.z = 0;
    out.x = 0;
    out.y = 1;
    out.z = 0;
    out.x = 1 - -a.x * c.x - a.x + a.y * c.y - a.y + a.z * c.z - a.z / c.x - a.x * c.x - a.x + c.y - a.y * c.y - a.y + c.z - a.z * c.z - a.z;
    out.y = -a.x * c.x - a.x + a.y * c.y - a.y + a.z * c.z - a.z / c.x - a.x * c.x - a.x + c.y - a.y * c.y - a.y + c.z - a.z * c.z - a.z;
    out.z = 0;
    out.z = out.y;
    out.y = 0;
    out.x = 1;
    out.y = 0;
    out.z = 0;
    out.x = 0;
    out.y = 1;
    out.z = 0;
    out.x = 1 - -b.x * c.x - b.x + b.y * c.y - b.y + b.z * c.z - b.z / c.x - b.x * c.x - b.x + c.y - b.y * c.y - b.y + c.z - b.z * c.z - b.z;
    out.y = -b.x * c.x - b.x + b.y * c.y - b.y + b.z * c.z - b.z / c.x - b.x * c.x - b.x + c.y - b.y * c.y - b.y + c.z - b.z * c.z - b.z;
    out.z = 0;
    out.z = out.y;
    out.y = out.x;
    out.x = 0;
    onLine = false;
    var c1 = c.x * _this.x + c.y * _this.y + c.z * _this.z;
    var c2 = c.x * _this.x + c.y * _this.y + c.z * _this.z;
    out.x = d22 * c1 - d12 * c2 / denom;
    out.y = d11 * c2 - d12 * c1 / denom;
    out.z = 1 - out.x - out.y;
    return onLine;
  }

  dynamic function sin(): Float {
    // math_sin@16701
    return math_sin(a);
  }

  dynamic function computeClosestPointOnSegment(segPointB: other, pointC: other): other {
    var result = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    var _this.x = segPointB.x - segPointA.x;
    var _this.y = segPointB.y - segPointA.y;
    var _this.z = segPointB.z - segPointA.z;
    var abLengthSq = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    result.x = segPointA.x;
    result.y = segPointA.y;
    result.z = segPointA.z;
    var t = pointC.x - segPointA.x * _this.x + pointC.y - segPointA.y * _this.y + pointC.z - segPointA.z * _this.z / abLengthSq;
    t = 0;
    t = 1;
    result.x = segPointA.x + _this.x * t;
    result.y = segPointA.y + _this.y * t;
    result.z = segPointA.z + _this.z * t;
    return result;
  }

  dynamic function asin(): Float {
    // math_asin@16706
    return math_asin(f);
  }

  dynamic function computePlaneSegmentIntersection(segB: other, planeD: Float, planeNormal: other): Float {
    var parallelEpsilon = 0.0001;
    var t = -1;
    var nDotAB = planeNormal.x * segB.x - segA.x + planeNormal.y * segB.y - segA.y + planeNormal.z * segB.z - segA.z;
    t = planeD - planeNormal.x * segA.x + planeNormal.y * segA.y + planeNormal.z * segA.z / reg10;
    return t;
  }

  dynamic function invSqrt(): Float {
    // math_sqrt@15808
    return 1 / math_sqrt(f);
  }

  dynamic function cos(): Float {
    // math_cos@16700
    return math_cos(a);
  }

  dynamic function localRayCylinder(rayDirection: other, halfHeight: Float, radius: Float): Float {
    var fraction = 340282347000000000000000000000000000000;
    fraction = 0;
    if (rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0 == 0) {
    }
    if (2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 != 0) {
      fraction = -rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius / 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0;
    } else {
      // math_sqrt@15808
      fraction = 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 + -1 * math_sqrt(2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 * 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 - 4 * rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0 * rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius) / -2 / rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0;
      if (2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 + -1 * math_sqrt(2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 * 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 - 4 * rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0 * rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius) / -2 != 0) {
        if (rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius / 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 + -1 * math_sqrt(2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 * 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 - 4 * rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0 * rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius) / -2 <= fraction) {
          fraction = rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius / 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 + -1 * math_sqrt(2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 * 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 - 4 * rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0 * rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius) / -2;
        }
      }
    }
    fraction = 340282347000000000000000000000000000000;
    if (fraction == 340282347000000000000000000000000000000) {
      return 340282347000000000000000000000000000000;
    }
    return fraction;
    fraction = 340282347000000000000000000000000000000;
    var dirZ = rayDirection.z;
    planeFraction = if (dirZ != 0) {
      var originZ = rayOrigin.z;
      var planeFraction = 0;
      halfHeight - originZ / dirZ;
    } else {
      -halfHeight + originZ / dirZ;
    };
    var point.x = rayOrigin.x + rayDirection.x * planeFraction;
    var point.y = rayOrigin.y + rayDirection.y * planeFraction;
    var point.z = rayOrigin.z + rayDirection.z * planeFraction;
    var distSq = point.x * point.x + point.y * point.y;
    fraction = planeFraction;
    return fraction;
  }

  dynamic function floor(): Int {
    // math_floor@619
    return math_floor(f);
  }

  dynamic function getBaryCentricCoordinates2D(b: other, out: other): Bool {
    var _this.x = b.x - a.x;
    var _this.y = b.y - a.y;
    var _this.z = b.z - a.z;
    var denom = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var onLine = true;
    out.x = 1;
    out.y = 0;
    out.z = 0;
    out.x = 0;
    out.y = 1;
    out.z = 0;
    onLine = false;
    var v = -a.x * _this.x + a.y * _this.y + a.z * _this.z / denom;
    out.x = 1 - v;
    out.y = v;
    out.z = 0;
    return onLine;
  }

  dynamic function atan2(dy: Float): Float {
    // math_atan2@16707
    return math_atan2(dx, dy);
  }

  dynamic function isNaN(): Bool {
    // math_isnan@622
    return math_isnan(v);
  }

  dynamic function computePointToLineDistance(linePointB: other, point: other): Float {
    // math_sqrt@15808
    var distAB = math_sqrt(linePointB.x - linePointA.x * linePointB.x - linePointA.x + linePointB.y - linePointA.y * linePointB.y - linePointA.y + linePointB.z - linePointA.z * linePointB.z - linePointA.z);
    // math_sqrt@15808
    return math_sqrt(point.x - linePointA.x * point.x - linePointA.x + point.y - linePointA.y * point.y - linePointA.y + point.z - linePointA.z * point.z - linePointA.z);
    // math_sqrt@15808
    return math_sqrt(point.y - linePointA.y * point.z - linePointB.z - point.z - linePointA.z * point.y - linePointB.y * point.y - linePointA.y * point.z - linePointB.z - point.z - linePointA.z * point.y - linePointB.y + point.z - linePointA.z * point.x - linePointB.x - point.x - linePointA.x * point.z - linePointB.z * point.z - linePointA.z * point.x - linePointB.x - point.x - linePointA.x * point.z - linePointB.z + point.x - linePointA.x * point.y - linePointB.y - point.y - linePointA.y * point.x - linePointB.x * point.x - linePointA.x * point.y - linePointB.y - point.y - linePointA.y * point.x - linePointB.x) / distAB;
  }

  dynamic function radToDeg(): Float {
    return rad * 180 / 3.141592653589793;
  }

  dynamic function localRayBox(rayDirection: other, halfExtent: other): Float {
    if (halfExtent.z - rayOrigin.z / rayDirection.z <= reg21) {
    }
    return 340282347000000000000000000000000000000;
    return halfExtent.z - rayOrigin.z / rayDirection.z;
  }

  dynamic function imax(b: Int): Int {
    if (a > b) {
      return a;
    }
    return b;
  }

  dynamic function square(): Float {
    return v * v;
  }

  dynamic function acos(): Float {
    // math_acos@16705
    return math_acos(f);
  }

  dynamic function max(b: Float): Float {
    return a;
    return b;
  }

  dynamic function abs(): Float {
    return -f;
    return f;
  }

  dynamic function imin(b: Int): Int {
    if (b > a) {
      return a;
    }
    return b;
  }

  dynamic function atan(): Float {
    // math_atan@16704
    return math_atan(f);
  }

  dynamic function sqrt(): Float {
    // math_sqrt@15808
    return math_sqrt(f);
  }

  dynamic function rayTriangle(rayDirection: other, v0: other, v1: other, v2: other): Float {
    var _this.x = v1.x - v0.x;
    var _this.y = v1.y - v0.y;
    var _this.z = v1.z - v0.z;
    _this.x = v2.x - v0.x;
    _this.y = v2.y - v0.y;
    _this.z = v2.z - v0.z;
    var rayCrossE2.x = rayDirection.y * _this.z - rayDirection.z * _this.y;
    var rayCrossE2.y = rayDirection.z * _this.x - rayDirection.x * _this.z;
    var rayCrossE2.z = rayDirection.x * _this.y - rayDirection.y * _this.x;
    var det = _this.x * rayCrossE2.x + _this.y * rayCrossE2.y + _this.z * rayCrossE2.z;
    return 340282347000000000000000000000000000000;
    var invDet = 1 / det;
    _this.x = rayOrigin.x - v0.x;
    _this.y = rayOrigin.y - v0.y;
    _this.z = rayOrigin.z - v0.z;
    var u = _this.x * rayCrossE2.x + _this.y * rayCrossE2.y + _this.z * rayCrossE2.z * invDet;
    var sCrossE1.x = _this.y * _this.z - _this.z * _this.y;
    var sCrossE1.y = _this.z * _this.x - _this.x * _this.z;
    var sCrossE1.z = _this.x * _this.y - _this.y * _this.x;
    var v = rayDirection.x * sCrossE1.x + rayDirection.y * sCrossE1.y + rayDirection.z * sCrossE1.z * invDet;
    var t = _this.x * sCrossE1.x + _this.y * sCrossE1.y + _this.z * sCrossE1.z * invDet;
    if (0 <= u) {
      if (0 <= v) {
        if (u + v <= 1) {
        }
      }
    }
    return 340282347000000000000000000000000000000;
    return t;
  }

  dynamic function localRayAABB(rayDirection: other, min: other, max: other): Float {
    var minT.x = min.x - rayOrigin.x / rayDirection.x;
    var minT.y = min.y - rayOrigin.y / rayDirection.y;
    var minT.z = min.z - rayOrigin.z / rayDirection.z;
    var maxT.x = max.x - rayOrigin.x / rayDirection.x;
    var maxT.y = max.y - rayOrigin.y / rayDirection.y;
    var maxT.z = max.z - rayOrigin.z / rayDirection.z;
    var realMin.x = minT.x;
    realMin.x = maxT.x;
    var realMin.y = minT.y;
    realMin.y = maxT.y;
    var realMin.z = minT.z;
    realMin.z = maxT.z;
    var realMax.x = realMin.x;
    realMax.x = realMin.x;
    var realMax.y = realMin.y;
    realMax.y = realMin.y;
    var realMax.z = realMin.z;
    realMax.z = realMin.z;
    var minMax = realMax.y;
    minMax = realMax.z;
    var maxMin = realMin.y;
    maxMin = realMin.z;
    if (maxMin <= minMax) {
    }
    return 340282347000000000000000000000000000000;
    return maxMin;
  }

  dynamic function localRayInfiniteCylinder(rayDirection: other, radius: Float): Float {
    var fraction = 340282347000000000000000000000000000000;
    var _this.x = rayOrigin.x;
    var _this.y = rayOrigin.y;
    var _this.z = 0;
    var originXYLenSq = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var radius2 = radius * radius;
    fraction = 0;
    _this.x = rayDirection.x;
    _this.y = rayDirection.y;
    _this.z = 0;
    var a = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var b = 2 * _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var c = originXYLenSq - radius2;
    if (a == 0) {
    }
    if (b != 0) {
      fraction = -c / b;
    } else {
      var det = b * b - 4 * a * c;
      // math_sqrt@15808
      var q = b + -1 * math_sqrt(det) / -2;
      fraction = q / a;
      if (q != 0) {
        if (c / q <= fraction) {
          fraction = c / q;
        }
      }
    }
    fraction = 340282347000000000000000000000000000000;
    return fraction;
  }

  dynamic function degToRad(): Float {
    return deg * 3.141592653589793 / 180;
  }

  dynamic function min(b: Float): Float {
    return a;
    return b;
  }

  dynamic function localRaySphere(rayDirection: other, radius: Float): Float {
    var c = rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + rayOrigin.z * rayOrigin.z - radius * radius;
    return 340282347000000000000000000000000000000;
    var b = rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + rayOrigin.z * rayDirection.z;
    return 340282347000000000000000000000000000000;
    var rayLenSq = rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + rayDirection.z * rayDirection.z;
    var d = b * b - rayLenSq * c;
    if (0 <= d) {
    }
    return 340282347000000000000000000000000000000;
    // math_sqrt@15808
    var t = -b - math_sqrt(d);
    t = t / rayLenSq;
    return t;
  }
}

class shiro.physics.math.Math {
  static var SCALAR_MAX: Float;
  static var SCALAR_MIN: Float;
  static var EPSILON: Float;
  static var PI: Float;

  static function clamp(v: Float, min: Float, max: Float): Float {
    return min;
    return max;
  }

  static function sign(v: Float): Float {
    return 1;
    return -1;
  }

  static function tan(f: Float): Float {
    // math_tan@16703
    return math_tan(f);
  }

  static function computeClosestPointBetweenTwoSegments(seg1PointA: other, seg1PointB: other, seg2PointA: other, seg2PointB: other, closestPointSeg1: other, closestPointSeg2: other) {
    var _this.x = seg1PointB.x - seg1PointA.x;
    var _this.y = seg1PointB.y - seg1PointA.y;
    var _this.z = seg1PointB.z - seg1PointA.z;
    _this.x = seg2PointB.x - seg2PointA.x;
    _this.y = seg2PointB.y - seg2PointA.y;
    _this.z = seg2PointB.z - seg2PointA.z;
    var r.x = seg1PointA.x - seg2PointA.x;
    var r.y = seg1PointA.y - seg2PointA.y;
    var r.z = seg1PointA.z - seg2PointA.z;
    var a = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var e = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var f = _this.x * r.x + _this.y * r.y + _this.z * r.z;
    closestPointSeg1.x = seg1PointA.x;
    closestPointSeg1.y = seg1PointA.y;
    closestPointSeg1.z = seg1PointA.z;
    closestPointSeg2.x = seg2PointA.x;
    closestPointSeg2.y = seg2PointA.y;
    closestPointSeg2.z = seg2PointA.z;
    var s = 0;
    var t = 1;
    var c = _this.x * r.x + _this.y * r.y + _this.z * r.z;
    t = 0;
    s = 1;
    var b = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var denom = a * e - b * b;
    s = if (denom == 0) {
      0;
    } else {
      1;
    };
    t = b * s + f / e;
    t = 0;
    s = 1;
    t = 1;
    s = 1;
    closestPointSeg1.x = seg1PointA.x + _this.x * s;
    closestPointSeg1.y = seg1PointA.y + _this.y * s;
    closestPointSeg1.z = seg1PointA.z + _this.z * s;
    closestPointSeg2.x = seg2PointA.x + _this.x * t;
    closestPointSeg2.y = seg2PointA.y + _this.y * t;
    closestPointSeg2.z = seg2PointA.z + _this.z * t;
  }

  static function localRayCapsule(rayOrigin: other, rayDirection: other, halfHeight: Float, radius: Float): Float {
    var cylinder = 340282347000000000000000000000000000000;
    cylinder = 0;
    if (rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0 == 0) {
    }
    if (2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 != 0) {
      cylinder = -rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius / 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0;
    } else {
      // math_sqrt@15808
      cylinder = 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 + -1 * math_sqrt(2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 * 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 - 4 * rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0 * rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius) / -2 / rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0;
      if (2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 + -1 * math_sqrt(2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 * 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 - 4 * rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0 * rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius) / -2 != 0) {
        if (rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius / 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 + -1 * math_sqrt(2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 * 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 - 4 * rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0 * rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius) / -2 <= cylinder) {
          cylinder = rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius / 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 + -1 * math_sqrt(2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 * 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 - 4 * rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0 * rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius) / -2;
        }
      }
    }
    cylinder = 340282347000000000000000000000000000000;
    if (cylinder == 340282347000000000000000000000000000000) {
      return 340282347000000000000000000000000000000;
    }
    return cylinder;
    var sphereCenter.x = 0;
    var sphereCenter.y = 0;
    var upper = 340282347000000000000000000000000000000;
    upper = 340282347000000000000000000000000000000;
    if (0 <= rayOrigin.x - sphereCenter.x * rayDirection.x + rayOrigin.y - sphereCenter.y * rayDirection.y + rayOrigin.z - halfHeight * rayDirection.z * rayOrigin.x - sphereCenter.x * rayDirection.x + rayOrigin.y - sphereCenter.y * rayDirection.y + rayOrigin.z - halfHeight * rayDirection.z - rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + rayDirection.z * rayDirection.z * rayOrigin.x - sphereCenter.x * rayOrigin.x - sphereCenter.x + rayOrigin.y - sphereCenter.y * rayOrigin.y - sphereCenter.y + rayOrigin.z - halfHeight * rayOrigin.z - halfHeight - radius * radius) {
    }
    upper = 340282347000000000000000000000000000000;
    // math_sqrt@15808
    upper = -rayOrigin.x - sphereCenter.x * rayDirection.x + rayOrigin.y - sphereCenter.y * rayDirection.y + rayOrigin.z - halfHeight * rayDirection.z - math_sqrt(rayOrigin.x - sphereCenter.x * rayDirection.x + rayOrigin.y - sphereCenter.y * rayDirection.y + rayOrigin.z - halfHeight * rayDirection.z * rayOrigin.x - sphereCenter.x * rayDirection.x + rayOrigin.y - sphereCenter.y * rayDirection.y + rayOrigin.z - halfHeight * rayDirection.z - rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + rayDirection.z * rayDirection.z * rayOrigin.x - sphereCenter.x * rayOrigin.x - sphereCenter.x + rayOrigin.y - sphereCenter.y * rayOrigin.y - sphereCenter.y + rayOrigin.z - halfHeight * rayOrigin.z - halfHeight - radius * radius) / rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + rayDirection.z * rayDirection.z;
    var lower = 340282347000000000000000000000000000000;
    lower = 340282347000000000000000000000000000000;
    if (0 <= rayOrigin.x + sphereCenter.x * rayDirection.x + rayOrigin.y + sphereCenter.y * rayDirection.y + rayOrigin.z + halfHeight * rayDirection.z * rayOrigin.x + sphereCenter.x * rayDirection.x + rayOrigin.y + sphereCenter.y * rayDirection.y + rayOrigin.z + halfHeight * rayDirection.z - rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + rayDirection.z * rayDirection.z * rayOrigin.x + sphereCenter.x * rayOrigin.x + sphereCenter.x + rayOrigin.y + sphereCenter.y * rayOrigin.y + sphereCenter.y + rayOrigin.z + halfHeight * rayOrigin.z + halfHeight - radius * radius) {
    }
    lower = 340282347000000000000000000000000000000;
    // math_sqrt@15808
    lower = -rayOrigin.x + sphereCenter.x * rayDirection.x + rayOrigin.y + sphereCenter.y * rayDirection.y + rayOrigin.z + halfHeight * rayDirection.z - math_sqrt(rayOrigin.x + sphereCenter.x * rayDirection.x + rayOrigin.y + sphereCenter.y * rayDirection.y + rayOrigin.z + halfHeight * rayDirection.z * rayOrigin.x + sphereCenter.x * rayDirection.x + rayOrigin.y + sphereCenter.y * rayDirection.y + rayOrigin.z + halfHeight * rayDirection.z - rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + rayDirection.z * rayDirection.z * rayOrigin.x + sphereCenter.x * rayOrigin.x + sphereCenter.x + rayOrigin.y + sphereCenter.y * rayOrigin.y + sphereCenter.y + rayOrigin.z + halfHeight * rayOrigin.z + halfHeight - radius * radius) / rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + rayDirection.z * rayDirection.z;
    return upper;
    return lower;
  }

  static function getBaryCentricCoordinates3D(a: other, b: other, c: other, out: other): Bool {
    var _this.x = b.x - a.x;
    var _this.y = b.y - a.y;
    var _this.z = b.z - a.z;
    _this.x = c.x - a.x;
    _this.y = c.y - a.y;
    _this.z = c.z - a.z;
    _this.x = c.x - b.x;
    _this.y = c.y - b.y;
    _this.z = c.z - b.z;
    var d00 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var d11 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var d22 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var onLine = true;
    var d01 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var denom = d00 * d11 - d01 * d01;
    out.x = 1;
    out.y = 0;
    out.z = 0;
    out.x = 0;
    out.y = 1;
    out.z = 0;
    out.x = 1 - -a.x * b.x - a.x + a.y * b.y - a.y + a.z * b.z - a.z / b.x - a.x * b.x - a.x + b.y - a.y * b.y - a.y + b.z - a.z * b.z - a.z;
    out.y = -a.x * b.x - a.x + a.y * b.y - a.y + a.z * b.z - a.z / b.x - a.x * b.x - a.x + b.y - a.y * b.y - a.y + b.z - a.z * b.z - a.z;
    out.z = 0;
    out.z = 0;
    out.x = 1;
    out.y = 0;
    out.z = 0;
    out.x = 0;
    out.y = 1;
    out.z = 0;
    out.x = 1 - -a.x * c.x - a.x + a.y * c.y - a.y + a.z * c.z - a.z / c.x - a.x * c.x - a.x + c.y - a.y * c.y - a.y + c.z - a.z * c.z - a.z;
    out.y = -a.x * c.x - a.x + a.y * c.y - a.y + a.z * c.z - a.z / c.x - a.x * c.x - a.x + c.y - a.y * c.y - a.y + c.z - a.z * c.z - a.z;
    out.z = 0;
    out.z = out.y;
    out.y = 0;
    onLine = false;
    var a0 = a.x * _this.x + a.y * _this.y + a.z * _this.z;
    var a1 = a.x * _this.x + a.y * _this.y + a.z * _this.z;
    out.y = d01 * a1 - d11 * a0 / denom;
    out.z = d01 * a0 - d00 * a1 / denom;
    out.x = 1 - out.y - out.z;
    var d12 = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    denom = d11 * d22 - d12 * d12;
    out.x = 1;
    out.y = 0;
    out.z = 0;
    out.x = 0;
    out.y = 1;
    out.z = 0;
    out.x = 1 - -a.x * c.x - a.x + a.y * c.y - a.y + a.z * c.z - a.z / c.x - a.x * c.x - a.x + c.y - a.y * c.y - a.y + c.z - a.z * c.z - a.z;
    out.y = -a.x * c.x - a.x + a.y * c.y - a.y + a.z * c.z - a.z / c.x - a.x * c.x - a.x + c.y - a.y * c.y - a.y + c.z - a.z * c.z - a.z;
    out.z = 0;
    out.z = out.y;
    out.y = 0;
    out.x = 1;
    out.y = 0;
    out.z = 0;
    out.x = 0;
    out.y = 1;
    out.z = 0;
    out.x = 1 - -b.x * c.x - b.x + b.y * c.y - b.y + b.z * c.z - b.z / c.x - b.x * c.x - b.x + c.y - b.y * c.y - b.y + c.z - b.z * c.z - b.z;
    out.y = -b.x * c.x - b.x + b.y * c.y - b.y + b.z * c.z - b.z / c.x - b.x * c.x - b.x + c.y - b.y * c.y - b.y + c.z - b.z * c.z - b.z;
    out.z = 0;
    out.z = out.y;
    out.y = out.x;
    out.x = 0;
    onLine = false;
    var c1 = c.x * _this.x + c.y * _this.y + c.z * _this.z;
    var c2 = c.x * _this.x + c.y * _this.y + c.z * _this.z;
    out.x = d22 * c1 - d12 * c2 / denom;
    out.y = d11 * c2 - d12 * c1 / denom;
    out.z = 1 - out.x - out.y;
    return onLine;
  }

  static function sin(a: Float): Float {
    // math_sin@16701
    return math_sin(a);
  }

  static function computeClosestPointOnSegment(segPointA: other, segPointB: other, pointC: other): other {
    var result = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    var _this.x = segPointB.x - segPointA.x;
    var _this.y = segPointB.y - segPointA.y;
    var _this.z = segPointB.z - segPointA.z;
    var abLengthSq = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    result.x = segPointA.x;
    result.y = segPointA.y;
    result.z = segPointA.z;
    var t = pointC.x - segPointA.x * _this.x + pointC.y - segPointA.y * _this.y + pointC.z - segPointA.z * _this.z / abLengthSq;
    t = 0;
    t = 1;
    result.x = segPointA.x + _this.x * t;
    result.y = segPointA.y + _this.y * t;
    result.z = segPointA.z + _this.z * t;
    return result;
  }

  static function asin(f: Float): Float {
    // math_asin@16706
    return math_asin(f);
  }

  static function computePlaneSegmentIntersection(segA: other, segB: other, planeD: Float, planeNormal: other): Float {
    var parallelEpsilon = 0.0001;
    var t = -1;
    var nDotAB = planeNormal.x * segB.x - segA.x + planeNormal.y * segB.y - segA.y + planeNormal.z * segB.z - segA.z;
    t = planeD - planeNormal.x * segA.x + planeNormal.y * segA.y + planeNormal.z * segA.z / reg10;
    return t;
  }

  static function invSqrt(f: Float): Float {
    // math_sqrt@15808
    return 1 / math_sqrt(f);
  }

  static function cos(a: Float): Float {
    // math_cos@16700
    return math_cos(a);
  }

  static function localRayCylinder(rayOrigin: other, rayDirection: other, halfHeight: Float, radius: Float): Float {
    var fraction = 340282347000000000000000000000000000000;
    fraction = 0;
    if (rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0 == 0) {
    }
    if (2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 != 0) {
      fraction = -rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius / 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0;
    } else {
      // math_sqrt@15808
      fraction = 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 + -1 * math_sqrt(2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 * 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 - 4 * rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0 * rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius) / -2 / rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0;
      if (2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 + -1 * math_sqrt(2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 * 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 - 4 * rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0 * rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius) / -2 != 0) {
        if (rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius / 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 + -1 * math_sqrt(2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 * 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 - 4 * rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0 * rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius) / -2 <= fraction) {
          fraction = rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius / 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 + -1 * math_sqrt(2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 * 2 * rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + 0 * 0 - 4 * rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + 0 * 0 * rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + 0 * 0 - radius * radius) / -2;
        }
      }
    }
    fraction = 340282347000000000000000000000000000000;
    if (fraction == 340282347000000000000000000000000000000) {
      return 340282347000000000000000000000000000000;
    }
    return fraction;
    fraction = 340282347000000000000000000000000000000;
    var dirZ = rayDirection.z;
    planeFraction = if (dirZ != 0) {
      var originZ = rayOrigin.z;
      var planeFraction = 0;
      halfHeight - originZ / dirZ;
    } else {
      -halfHeight + originZ / dirZ;
    };
    var point.x = rayOrigin.x + rayDirection.x * planeFraction;
    var point.y = rayOrigin.y + rayDirection.y * planeFraction;
    var point.z = rayOrigin.z + rayDirection.z * planeFraction;
    var distSq = point.x * point.x + point.y * point.y;
    fraction = planeFraction;
    return fraction;
  }

  static function floor(f: Float): Int {
    // math_floor@619
    return math_floor(f);
  }

  static function getBaryCentricCoordinates2D(a: other, b: other, out: other): Bool {
    var _this.x = b.x - a.x;
    var _this.y = b.y - a.y;
    var _this.z = b.z - a.z;
    var denom = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var onLine = true;
    out.x = 1;
    out.y = 0;
    out.z = 0;
    out.x = 0;
    out.y = 1;
    out.z = 0;
    onLine = false;
    var v = -a.x * _this.x + a.y * _this.y + a.z * _this.z / denom;
    out.x = 1 - v;
    out.y = v;
    out.z = 0;
    return onLine;
  }

  static function atan2(dx: Float, dy: Float): Float {
    // math_atan2@16707
    return math_atan2(dx, dy);
  }

  static function isNaN(v: Float): Bool {
    // math_isnan@622
    return math_isnan(v);
  }

  static function computePointToLineDistance(linePointA: other, linePointB: other, point: other): Float {
    // math_sqrt@15808
    var distAB = math_sqrt(linePointB.x - linePointA.x * linePointB.x - linePointA.x + linePointB.y - linePointA.y * linePointB.y - linePointA.y + linePointB.z - linePointA.z * linePointB.z - linePointA.z);
    // math_sqrt@15808
    return math_sqrt(point.x - linePointA.x * point.x - linePointA.x + point.y - linePointA.y * point.y - linePointA.y + point.z - linePointA.z * point.z - linePointA.z);
    // math_sqrt@15808
    return math_sqrt(point.y - linePointA.y * point.z - linePointB.z - point.z - linePointA.z * point.y - linePointB.y * point.y - linePointA.y * point.z - linePointB.z - point.z - linePointA.z * point.y - linePointB.y + point.z - linePointA.z * point.x - linePointB.x - point.x - linePointA.x * point.z - linePointB.z * point.z - linePointA.z * point.x - linePointB.x - point.x - linePointA.x * point.z - linePointB.z + point.x - linePointA.x * point.y - linePointB.y - point.y - linePointA.y * point.x - linePointB.x * point.x - linePointA.x * point.y - linePointB.y - point.y - linePointA.y * point.x - linePointB.x) / distAB;
  }

  static function radToDeg(rad: Float): Float {
    return rad * 180 / 3.141592653589793;
  }

  static function localRayBox(rayOrigin: other, rayDirection: other, halfExtent: other): Float {
    if (halfExtent.z - rayOrigin.z / rayDirection.z <= reg21) {
    }
    return 340282347000000000000000000000000000000;
    return halfExtent.z - rayOrigin.z / rayDirection.z;
  }

  static function imax(a: Int, b: Int): Int {
    if (a > b) {
      return a;
    }
    return b;
  }

  static function square(v: Float): Float {
    return v * v;
  }

  static function acos(f: Float): Float {
    // math_acos@16705
    return math_acos(f);
  }

  static function max(a: Float, b: Float): Float {
    return a;
    return b;
  }

  static function abs(f: Float): Float {
    return -f;
    return f;
  }

  static function imin(a: Int, b: Int): Int {
    if (b > a) {
      return a;
    }
    return b;
  }

  static function atan(f: Float): Float {
    // math_atan@16704
    return math_atan(f);
  }

  static function sqrt(f: Float): Float {
    // math_sqrt@15808
    return math_sqrt(f);
  }

  static function rayTriangle(rayOrigin: other, rayDirection: other, v0: other, v1: other, v2: other): Float {
    var _this.x = v1.x - v0.x;
    var _this.y = v1.y - v0.y;
    var _this.z = v1.z - v0.z;
    _this.x = v2.x - v0.x;
    _this.y = v2.y - v0.y;
    _this.z = v2.z - v0.z;
    var rayCrossE2.x = rayDirection.y * _this.z - rayDirection.z * _this.y;
    var rayCrossE2.y = rayDirection.z * _this.x - rayDirection.x * _this.z;
    var rayCrossE2.z = rayDirection.x * _this.y - rayDirection.y * _this.x;
    var det = _this.x * rayCrossE2.x + _this.y * rayCrossE2.y + _this.z * rayCrossE2.z;
    return 340282347000000000000000000000000000000;
    var invDet = 1 / det;
    _this.x = rayOrigin.x - v0.x;
    _this.y = rayOrigin.y - v0.y;
    _this.z = rayOrigin.z - v0.z;
    var u = _this.x * rayCrossE2.x + _this.y * rayCrossE2.y + _this.z * rayCrossE2.z * invDet;
    var sCrossE1.x = _this.y * _this.z - _this.z * _this.y;
    var sCrossE1.y = _this.z * _this.x - _this.x * _this.z;
    var sCrossE1.z = _this.x * _this.y - _this.y * _this.x;
    var v = rayDirection.x * sCrossE1.x + rayDirection.y * sCrossE1.y + rayDirection.z * sCrossE1.z * invDet;
    var t = _this.x * sCrossE1.x + _this.y * sCrossE1.y + _this.z * sCrossE1.z * invDet;
    if (0 <= u) {
      if (0 <= v) {
        if (u + v <= 1) {
        }
      }
    }
    return 340282347000000000000000000000000000000;
    return t;
  }

  static function localRayAABB(rayOrigin: other, rayDirection: other, min: other, max: other): Float {
    var minT.x = min.x - rayOrigin.x / rayDirection.x;
    var minT.y = min.y - rayOrigin.y / rayDirection.y;
    var minT.z = min.z - rayOrigin.z / rayDirection.z;
    var maxT.x = max.x - rayOrigin.x / rayDirection.x;
    var maxT.y = max.y - rayOrigin.y / rayDirection.y;
    var maxT.z = max.z - rayOrigin.z / rayDirection.z;
    var realMin.x = minT.x;
    realMin.x = maxT.x;
    var realMin.y = minT.y;
    realMin.y = maxT.y;
    var realMin.z = minT.z;
    realMin.z = maxT.z;
    var realMax.x = realMin.x;
    realMax.x = realMin.x;
    var realMax.y = realMin.y;
    realMax.y = realMin.y;
    var realMax.z = realMin.z;
    realMax.z = realMin.z;
    var minMax = realMax.y;
    minMax = realMax.z;
    var maxMin = realMin.y;
    maxMin = realMin.z;
    if (maxMin <= minMax) {
    }
    return 340282347000000000000000000000000000000;
    return maxMin;
  }

  static function localRayInfiniteCylinder(rayOrigin: other, rayDirection: other, radius: Float): Float {
    var fraction = 340282347000000000000000000000000000000;
    var _this.x = rayOrigin.x;
    var _this.y = rayOrigin.y;
    var _this.z = 0;
    var originXYLenSq = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var radius2 = radius * radius;
    fraction = 0;
    _this.x = rayDirection.x;
    _this.y = rayDirection.y;
    _this.z = 0;
    var a = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var b = 2 * _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var c = originXYLenSq - radius2;
    if (a == 0) {
    }
    if (b != 0) {
      fraction = -c / b;
    } else {
      var det = b * b - 4 * a * c;
      // math_sqrt@15808
      var q = b + -1 * math_sqrt(det) / -2;
      fraction = q / a;
      if (q != 0) {
        if (c / q <= fraction) {
          fraction = c / q;
        }
      }
    }
    fraction = 340282347000000000000000000000000000000;
    return fraction;
  }

  static function degToRad(deg: Float): Float {
    return deg * 3.141592653589793 / 180;
  }

  static function min(a: Float, b: Float): Float {
    return a;
    return b;
  }

  static function localRaySphere(rayOrigin: other, rayDirection: other, radius: Float): Float {
    var c = rayOrigin.x * rayOrigin.x + rayOrigin.y * rayOrigin.y + rayOrigin.z * rayOrigin.z - radius * radius;
    return 340282347000000000000000000000000000000;
    var b = rayOrigin.x * rayDirection.x + rayOrigin.y * rayDirection.y + rayOrigin.z * rayDirection.z;
    return 340282347000000000000000000000000000000;
    var rayLenSq = rayDirection.x * rayDirection.x + rayDirection.y * rayDirection.y + rayDirection.z * rayDirection.z;
    var d = b * b - rayLenSq * c;
    if (0 <= d) {
    }
    return 340282347000000000000000000000000000000;
    // math_sqrt@15808
    var t = -b - math_sqrt(d);
    t = t / rayLenSq;
    return t;
  }
}

