// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.MathExts {

  static function angle(q1: h3d.Quat, q2: h3d.Quat): Float {
    var dot = 1;
    dot = q1.x * q2.x + q1.y * q2.y + q1.z * q2.z + q1.w * q2.w;
    return 0;
    // math_acos@16705
    return math_acos(dot) * 2;
  }

  static function signedAngleBetween(a: h3d.VectorImpl, b: h3d.VectorImpl, n: h3d.VectorImpl): Float {
    // math_atan2@16707
    return math_atan2(b.y * a.z - b.z * a.y * n.x + b.z * a.x - b.x * a.z * n.y + b.x * a.y - b.y * a.x * n.z, a.x * b.x + a.y * b.y + a.z * b.z);
  }

  static function limit(v: h3d.VectorImpl, max: Float): h3d.VectorImpl {
    var magSq = v.x * v.x + v.y * v.y + v.z * v.z;
    // math_sqrt@15808
    v.x = v.x * 1 / math_sqrt(0);
    v.y = v.y * 1 / math_sqrt(0);
    v.z = v.z * 1 / math_sqrt(0);
    v.x = v.x * max;
    v.y = v.y * max;
    v.z = v.z * max;
    return v;
  }

  static function rotateTowards(q1: h3d.Quat, q2: h3d.Quat, delta: Float): h3d.Quat {
    var angle = 0;
    // math_acos@16705
    angle = math_acos(q1.x * q2.x + q1.y * q2.y + q1.z * q2.z + q1.w * q2.w) * 2;
    if (angle == 0) {
      return q2;
    }
    // slerp@4355
    q1.slerp(q1, q2, 1);
    return q1;
  }

  static function slerpTime(q1: h3d.Quat, q2: h3d.Quat, k: Float, dt: Float) {
    // math_pow@620
    // slerp@4355
    q1.slerp(q1, q2, 1 - math_pow(1 - k, dt * hxd.$Timer.wantedFPS));
  }

  static function angleBetween(a: h3d.VectorImpl, b: h3d.VectorImpl): Float {
    // math_sqrt@15808
    // math_sqrt@15808
    // math_acos@16705
    return math_acos(a.x * b.x + a.y * b.y + a.z * b.z / math_sqrt(a.x * a.x + a.y * a.y + a.z * a.z) * math_sqrt(b.x * b.x + b.y * b.y + b.z * b.z));
  }

  static function to3D(pt: h2d.col.PointImpl, z: other): h3d.VectorImpl {
    z = if (z == null) {
      0;
    } else {
      z;
    };
    return new h3d.VectorImpl@664(pt.x, pt.y, z);
  }

  static function moveToTarget(v: Float, target: Float, dt: Float): Float {
    var way = if (v != target) {
      -1;
    } else {
      1;
    };
    if (way > 0) {
    }
    v = v + dt;
    v = v - dt;
    return v;
  }
}

