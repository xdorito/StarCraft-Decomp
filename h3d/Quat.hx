// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.Quat {
  var x: Float;
  var y: Float;
  var z: Float;
  var w: Float;

  static function __constructor__(x: h3d.Quat, y: other, z: other, w: other, _: other) {
    x = if (x == null) {
      0;
    } else {
      x;
    };
    y = if (y == null) {
      0;
    } else {
      y;
    };
    z = if (z == null) {
      0;
    } else {
      z;
    };
    w = if (w == null) {
      1;
    } else {
      w;
    };
    this.x = x;
    this.y = y;
    this.z = z;
    this.w = w;
  }

  function set(y: Float, z: Float, w: Float, _: Float) {
    this.x = x;
    this.y = y;
    this.z = z;
    this.w = w;
  }

  function identity() {
    this.z = 0;
    this.y = 0;
    this.x = 0;
    this.w = 1;
  }

  function lengthSq(): Float {
    return this.x * this.x + this.y * this.y + this.z * this.z + this.w * this.w;
  }

  function length(): Float {
    // math_sqrt@15808
    return math_sqrt(this.x * this.x + this.y * this.y + this.z * this.z + this.w * this.w);
  }

  function load(_: h3d.Quat) {
    this.x = q.x;
    this.y = q.y;
    this.z = q.z;
    this.w = q.w;
  }

  function clone(): h3d.Quat {
    return new h3d.Quat@656(this.x, this.y, this.z, this.w);
  }

  function initMoveTo(to: h3d.VectorImpl, _: h3d.VectorImpl) {
    var hx = from.x + to.x;
    var hy = from.y + to.y;
    var hz = from.z + to.z;
    this.x = from.y * hz - from.z * hy;
    this.y = from.z * hx - from.x * hz;
    this.z = from.x * hy - from.y * hx;
    this.w = from.x * hx + from.y * hy + from.z * hz;
    // normalize@4350
    this.normalize();
  }

  function initNormal(rotate: h3d.VectorImpl, _: other) {
    rotate = if (rotate == null) {
      0;
    } else {
      rotate;
    };
    // math_sqrt@15808
    var _this.x = dir.x * 1 / math_sqrt(0);
    var _this.y = dir.y * 1 / math_sqrt(0);
    var _this.z = dir.z * 1 / math_sqrt(0);
    // initDirection@4347
    this.initDirection(new h3d.VectorImpl@664(1, 0, 0), null);
    // math_sqrt@15808
    var ay.x = _this.x * 1 / math_sqrt(0);
    var ay.y = _this.y * 1 / math_sqrt(0);
    var ay.z = 0 * 1 / math_sqrt(0);
    var az.x = _this.y * ay.z - _this.z * ay.y;
    var az.y = _this.z * ay.x - _this.x * ay.z;
    var az.z = _this.x * ay.y - _this.y * ay.x;
    var ax = new h3d.VectorImpl@664(_this.y * az.z - _this.z * az.y, _this.z * az.x - _this.x * az.z, _this.x * az.y - _this.y * az.x);
    // initDirection@4347
    this.initDirection(ax, new h3d.VectorImpl@664(0, 0, -1));
    // initDirection@4347
    this.initDirection(ax, null);
    if (rotate != 0) {
      var quat = new h3d.Quat@656(null, null, null, null);
      quat = new h3d.Quat@656(_this.x, _this.y, _this.z, rotate);
    }
  }

  function initDirection(up: h3d.VectorImpl, _: h3d.VectorImpl) {
    // math_sqrt@15808
    var _this.x = dir.x * 1 / math_sqrt(0);
    var _this.y = dir.y * 1 / math_sqrt(0);
    var _this.z = dir.z * 1 / math_sqrt(0);
    _this.x = -_this.y;
    _this.y = _this.x;
    _this.z = 0;
    if (up != null) {
      _this.x = up.y * _this.z - up.z * _this.y;
      _this.y = up.z * _this.y - up.x * _this.z;
      _this.z = up.x * _this.y - up.y * _this.y;
    }
    // math_sqrt@15808
    _this.x = _this.x * 1 / math_sqrt(0);
    _this.y = _this.y * 1 / math_sqrt(0);
    _this.z = _this.z * 1 / math_sqrt(0);
    _this.x = _this.y;
    _this.y = _this.z;
    _this.z = _this.y;
    var az.x = _this.x * _this.z - _this.y * _this.y;
    var az.y = _this.y * _this.x - _this.z * _this.z;
    var az.z = _this.z * _this.y - _this.x * _this.x;
    var tr = _this.z + _this.y + az.z;
    // math_sqrt@15808
    var s = math_sqrt(tr + 1) * 2;
    var ins = 1 / s;
    this.x = _this.z - az.y * ins;
    this.y = az.x - _this.y * ins;
    this.z = _this.x - _this.x * ins;
    this.w = 0.25 * s;
    // math_sqrt@15808
    s = math_sqrt(1 + _this.z - _this.y - az.z) * 2;
    ins = 1 / s;
    this.x = 0.25 * s;
    this.y = _this.x + _this.x * ins;
    this.z = az.x + _this.y * ins;
    this.w = _this.z - az.y * ins;
    // math_sqrt@15808
    s = math_sqrt(1 + _this.y - _this.z - az.z) * 2;
    ins = 1 / s;
    this.x = _this.x + _this.x * ins;
    this.y = 0.25 * s;
    this.z = az.y + _this.z * ins;
    this.w = az.x - _this.y * ins;
    // math_sqrt@15808
    s = math_sqrt(1 + az.z - _this.z - _this.y) * 2;
    ins = 1 / s;
    this.x = az.x + _this.y * ins;
    this.y = az.y + _this.z * ins;
    this.z = 0.25 * s;
    this.w = _this.x - _this.x * ins;
  }

  function initRotateAxis(y: Float, z: Float, a: Float, _: Float) {
    // math_sin@16701
    var sin = math_sin(a / 2);
    // math_cos@16700
    var cos = math_cos(a / 2);
    this.x = x * sin;
    this.y = y * sin;
    this.z = z * sin;
    // math_sqrt@15808
    this.w = cos * math_sqrt(x * x + y * y + z * z);
    // normalize@4350
    this.normalize();
  }

  function initRotateMatrix(_: h3d.MatrixImpl) {
    var tr = m._11 + m._22 + m._33;
    // math_sqrt@15808
    var s = math_sqrt(tr + 1) * 2;
    var ins = 1 / s;
    this.x = m._23 - m._32 * ins;
    this.y = m._31 - m._13 * ins;
    this.z = m._12 - m._21 * ins;
    this.w = 0.25 * s;
    // math_sqrt@15808
    s = math_sqrt(1 + m._11 - m._22 - m._33) * 2;
    ins = 1 / s;
    this.x = 0.25 * s;
    this.y = m._21 + m._12 * ins;
    this.z = m._31 + m._13 * ins;
    this.w = m._23 - m._32 * ins;
    // math_sqrt@15808
    s = math_sqrt(1 + m._22 - m._11 - m._33) * 2;
    ins = 1 / s;
    this.x = m._21 + m._12 * ins;
    this.y = 0.25 * s;
    this.z = m._32 + m._23 * ins;
    this.w = m._31 - m._13 * ins;
    // math_sqrt@15808
    s = math_sqrt(1 + m._33 - m._11 - m._22) * 2;
    ins = 1 / s;
    this.x = m._31 + m._13 * ins;
    this.y = m._32 + m._23 * ins;
    this.z = 0.25 * s;
    this.w = m._12 - m._21 * ins;
  }

  function normalize() {
    var len = this.x * this.x + this.y * this.y + this.z * this.z + this.w * this.w;
    this.z = 0;
    this.y = 0;
    this.x = 0;
    this.w = 1;
    // math_sqrt@15808
    var m = 1 / math_sqrt(len);
    this.x = this.x * m;
    this.y = this.y * m;
    this.z = this.z * m;
    this.w = this.w * m;
  }

  function initRotation(ay: Float, az: Float, _: Float) {
    // math_sin@16701
    var sinX = math_sin(ax * 0.5);
    // math_cos@16700
    var cosX = math_cos(ax * 0.5);
    // math_sin@16701
    var sinY = math_sin(ay * 0.5);
    // math_cos@16700
    var cosY = math_cos(ay * 0.5);
    // math_sin@16701
    var sinZ = math_sin(az * 0.5);
    // math_cos@16700
    var cosZ = math_cos(az * 0.5);
    var cosYZ = cosY * cosZ;
    var sinYZ = sinY * sinZ;
    this.x = sinX * cosYZ - cosX * sinYZ;
    this.y = cosX * sinY * cosZ + sinX * cosY * sinZ;
    this.z = cosX * cosY * sinZ - sinX * sinY * cosZ;
    this.w = cosX * cosYZ + sinX * sinYZ;
  }

  function multiply(q2: h3d.Quat, _: h3d.Quat) {
    var x2 = q1.x * q2.w + q1.w * q2.x + q1.y * q2.z - q1.z * q2.y;
    var y2 = q1.w * q2.y - q1.x * q2.z + q1.y * q2.w + q1.z * q2.x;
    var z2 = q1.w * q2.z + q1.x * q2.y - q1.y * q2.x + q1.z * q2.w;
    var w2 = q1.w * q2.w - q1.x * q2.x - q1.y * q2.y - q1.z * q2.z;
    this.x = x2;
    this.y = y2;
    this.z = z2;
    this.w = w2;
  }

  function toEuler(): h3d.VectorImpl {
    // toMatrix@4363
    // getEulerAngles@4187
    return this.toMatrix(null).getEulerAngles();
  }

  function lerp(q2: h3d.Quat, v: h3d.Quat, nearest: Float, _: other) {
    nearest = if (nearest == null) {
      false;
    } else {
      nearest;
    };
    var v2 = 1 - v;
    if (nearest) {
      v = -v;
    }
    var x = q1.x * v2 + q2.x * v;
    var y = q1.y * v2 + q2.y * v;
    var z = q1.z * v2 + q2.z * v;
    var w = q1.w * v2 + q2.w * v;
    this.x = x;
    this.y = y;
    this.z = z;
    this.w = w;
  }

  function slerp(q2: h3d.Quat, v: h3d.Quat, _: Float) {
    var cosom = q1.x * q2.x + q1.y * q2.y + q1.z * q2.z + q1.w * q2.w;
    var to1.x = q2.x;
    var to1.y = q2.y;
    var to1.z = q2.z;
    var to1.w = q2.w;
    cosom = -cosom;
    to1.x = -to1.x;
    to1.y = -to1.y;
    to1.z = -to1.z;
    to1.w = -to1.w;
    // math_acos@16705
    var omega = math_acos(cosom);
    // math_sin@16701
    var sinom = math_sin(omega);
    // math_sin@16701
    var scale0 = math_sin(1 - v * omega) / sinom;
    // math_sin@16701
    var scale1 = math_sin(v * omega) / sinom;
    scale0 = 1 - v;
    scale1 = v;
    this.x = scale0 * q1.x + scale1 * to1.x;
    this.y = scale0 * q1.y + scale1 * to1.y;
    this.z = scale0 * q1.z + scale1 * to1.z;
    this.w = scale0 * q1.w + scale1 * to1.w;
  }

  function conjugate() {
    this.x = -this.x;
    this.y = -this.y;
    this.z = -this.z;
  }

  function pow(_: Float) {
    // math_sqrt@15808
    var r = math_sqrt(this.x * this.x + this.y * this.y + this.z * this.z);
    // math_atan2@16707
    var t = math_atan2(r, this.w) / r;
    t = 0;
    // math_log@624
    this.w = 0.5 * math_log(this.w * this.w + this.x * this.x + this.y * this.y + this.z * this.z);
    this.x = this.x * t;
    this.y = this.y * t;
    this.z = this.z * t;
    this.x = this.x * v;
    this.y = this.y * v;
    this.z = this.z * v;
    this.w = this.w * v;
    // math_sqrt@15808
    r = math_sqrt(this.x * this.x + this.y * this.y + this.z * this.z);
    // math_exp@16702
    var et = math_exp(this.w);
    // math_sin@16701
    var s = et * math_sin(r) / r;
    s = 0;
    // math_cos@16700
    this.w = et * math_cos(r);
    this.x = this.x * s;
    this.y = this.y * s;
    this.z = this.z * s;
  }

  function negate() {
    this.x = -this.x;
    this.y = -this.y;
    this.z = -this.z;
    this.w = -this.w;
  }

  function dot(_: h3d.Quat): Float {
    return this.x * q.x + this.y * q.y + this.z * q.z + this.w * q.w;
  }

  function getDirection(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(1 - 2 * this.y * this.y + this.z * this.z, 2 * this.x * this.y + this.z * this.w, 2 * this.x * this.z - this.y * this.w);
  }

  function getUpAxis(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(2 * this.x * this.z + this.y * this.w, 2 * this.y * this.z - this.x * this.w, 1 - 2 * this.x * this.x + this.y * this.y);
  }

  function getRightAxis(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(2 * this.x * this.y - this.z * this.w, 1 - 2 * this.x * this.x + this.z * this.z, 2 * this.y * this.z + this.x * this.w);
  }

  function toMatrix(_: h3d.MatrixImpl): h3d.MatrixImpl {
    if (m == null) {
      m = new h3d.MatrixImpl@649();
    }
    var xx = this.x * this.x;
    var xy = this.x * this.y;
    var xz = this.x * this.z;
    var xw = this.x * this.w;
    var yy = this.y * this.y;
    var yz = this.y * this.z;
    var yw = this.y * this.w;
    var zz = this.z * this.z;
    var zw = this.z * this.w;
    m._11 = 1 - 2 * yy + zz;
    m._12 = 2 * xy + zw;
    m._13 = 2 * xz - yw;
    m._14 = 0;
    m._21 = 2 * xy - zw;
    m._22 = 1 - 2 * xx + zz;
    m._23 = 2 * yz + xw;
    m._24 = 0;
    m._31 = 2 * xz + yw;
    m._32 = 2 * yz - xw;
    m._33 = 1 - 2 * xx + yy;
    m._34 = 0;
    m._41 = 0;
    m._42 = 0;
    m._43 = 0;
    m._44 = 1;
    return m;
  }

  function toString(): <none> {
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    return "{" + __alloc__(ftos(fmt(this.x), [missing expr]), [missing expr]) + "," + __alloc__(ftos(fmt(this.y), [missing expr]), [missing expr]) + "," + __alloc__(ftos(fmt(this.z), [missing expr]), [missing expr]) + "," + __alloc__(ftos(fmt(this.w), [missing expr]), [missing expr]) + "}";
  }

  function weightedBlend(weights: hl.types.ArrayObj, referenceQuat: hl.types.ArrayBytes_Float, _: h3d.Quat) {
    this.x = 0;
    this.y = 0;
    this.z = 0;
    this.w = 0;
    var mulRes.x = 0;
    var mulRes.y = 0;
    var mulRes.z = 0;
    var mulRes.w = 1;
    var invRef.x = referenceQuat.x;
    var invRef.y = referenceQuat.y;
    var invRef.z = referenceQuat.z;
    var invRef.w = referenceQuat.w;
    invRef.x = -invRef.x;
    invRef.y = -invRef.y;
    invRef.z = -invRef.z;
    while (sourceQuats.length > 0) {
      if (sourceQuats.length <= 0) {
        var rotation = null;
      }
      rotation = sourceQuats.array[0];
      var index = 0;
      index++;
      if (weights.length <= index) {
        var weight = 0;
      }
      weight = weights.bytes[index << 3];
      mulRes.x = invRef.x * rotation.w + invRef.w * rotation.x + invRef.y * rotation.z - invRef.z * rotation.y;
      mulRes.y = invRef.w * rotation.y - invRef.x * rotation.z + invRef.y * rotation.w + invRef.z * rotation.x;
      mulRes.z = invRef.w * rotation.z + invRef.x * rotation.y - invRef.y * rotation.x + invRef.z * rotation.w;
      mulRes.w = invRef.w * rotation.w - invRef.x * rotation.x - invRef.y * rotation.y - invRef.z * rotation.z;
      mulRes.x = -mulRes.x;
      mulRes.y = -mulRes.y;
      mulRes.z = -mulRes.z;
      mulRes.w = -mulRes.w;
      mulRes.w = mulRes.w * weight;
      mulRes.x = mulRes.x * weight;
      mulRes.y = mulRes.y * weight;
      mulRes.z = mulRes.z * weight;
      this.w = this.w + mulRes.w;
      this.x = this.x + mulRes.x;
      this.y = this.y + mulRes.y;
      this.z = this.z + mulRes.z;
    }
    this.z = 0;
    this.y = 0;
    this.x = 0;
    this.w = 1;
    // math_sqrt@15808
    this.x = this.x * 1 / math_sqrt(this.x * this.x + this.y * this.y + this.z * this.z + this.w * this.w);
    this.y = this.y * 1 / math_sqrt(this.x * this.x + this.y * this.y + this.z * this.z + this.w * this.w);
    this.z = this.z * 1 / math_sqrt(this.x * this.x + this.y * this.y + this.z * this.z + this.w * this.w);
    this.w = this.w * 1 / math_sqrt(this.x * this.x + this.y * this.y + this.z * this.z + this.w * this.w);
    this.x = referenceQuat.x * this.w + referenceQuat.w * this.x + referenceQuat.y * this.z - referenceQuat.z * this.y;
    this.y = referenceQuat.w * this.y - referenceQuat.x * this.z + referenceQuat.y * this.w + referenceQuat.z * this.x;
    this.z = referenceQuat.w * this.z + referenceQuat.x * this.y - referenceQuat.y * this.x + referenceQuat.z * this.w;
    this.w = referenceQuat.w * this.w - referenceQuat.x * this.x - referenceQuat.y * this.y - referenceQuat.z * this.z;
    this.x = -this.x;
    this.y = -this.y;
    this.z = -this.z;
    this.w = -this.w;
  }

  function __string(): hl.Bytes {
    // toString@4364
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class h3d.$Quat extends hl.Class {

  dynamic function __constructor__(y: other, z: other, w: other, _: other) {
    x = if (x == null) {
      0;
    } else {
      x;
    };
    y = if (y == null) {
      0;
    } else {
      y;
    };
    z = if (z == null) {
      0;
    } else {
      z;
    };
    w = if (w == null) {
      1;
    } else {
      w;
    };
    this.x = x;
    this.y = y;
    this.z = z;
    this.w = w;
  }
}

