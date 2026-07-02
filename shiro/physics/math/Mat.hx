// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.math.$MatImpl extends hl.Class {

  dynamic function __constructor__() {}
}

class shiro.physics.math.MatImpl {
  var _11: Float;
  var _12: Float;
  var _13: Float;
  var _14: Float;
  var _21: Float;
  var _22: Float;
  var _23: Float;
  var _24: Float;
  var _31: Float;
  var _32: Float;
  var _33: Float;
  var _34: Float;
  var _41: Float;
  var _42: Float;
  var _43: Float;
  var _44: Float;

  static function __constructor__(_: other) {}

  function equals(_: other): Bool {
    if (this._11 == other._11) {
      if (this._12 == other._12) {
        if (this._13 == other._13) {
          if (this._14 == other._14) {
            if (this._21 == other._21) {
              if (this._22 == other._22) {
                if (this._23 == other._23) {
                  if (this._24 == other._24) {
                    if (this._31 == other._31) {
                      if (this._32 == other._32) {
                        if (this._33 == other._33) {
                          if (this._34 == other._34) {
                            if (this._41 == other._41) {
                              if (this._42 == other._42) {
                                if (this._43 == other._43) {
                                }
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
    if (this._44 == other._44) {
    }
    return false;
  }

  function initIdentity() {
    this._11 = 1;
    this._12 = 0;
    this._13 = 0;
    this._14 = 0;
    this._21 = 0;
    this._22 = 1;
    this._23 = 0;
    this._24 = 0;
    this._31 = 0;
    this._32 = 0;
    this._33 = 1;
    this._34 = 0;
    this._41 = 0;
    this._42 = 0;
    this._43 = 0;
    this._44 = 1;
  }

  function initTranslation(y: other, z: other, _: other) {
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
    this._11 = 1;
    this._12 = 0;
    this._13 = 0;
    this._14 = 0;
    this._21 = 0;
    this._22 = 1;
    this._23 = 0;
    this._24 = 0;
    this._31 = 0;
    this._32 = 0;
    this._33 = 1;
    this._34 = 0;
    this._41 = x;
    this._42 = y;
    this._43 = z;
    this._44 = 1;
  }

  function initScale(y: other, z: other, _: other) {
    x = if (x == null) {
      1;
    } else {
      x;
    };
    y = if (y == null) {
      1;
    } else {
      y;
    };
    z = if (z == null) {
      1;
    } else {
      z;
    };
    this._11 = x;
    this._12 = 0;
    this._13 = 0;
    this._14 = 0;
    this._21 = 0;
    this._22 = y;
    this._23 = 0;
    this._24 = 0;
    this._31 = 0;
    this._32 = 0;
    this._33 = z;
    this._34 = 0;
    this._41 = 0;
    this._42 = 0;
    this._43 = 0;
    this._44 = 1;
  }

  function initRotationQuat(_: other) {
    var x = q.value.x;
    var y = q.value.y;
    var z = q.value.z;
    var w = q.value.w;
    var tx = x + x;
    var ty = y + y;
    var tz = z + z;
    var xx = tx * x;
    var yy = ty * y;
    var zz = tz * z;
    var xy = tx * y;
    var xz = tx * z;
    var xw = tx * w;
    var yz = ty * z;
    var yw = ty * w;
    var zw = tz * w;
    this._11 = 1 - yy - zz;
    this._12 = xy + zw;
    this._13 = xz - yw;
    this._14 = 0;
    this._21 = xy - zw;
    this._22 = 1 - zz - xx;
    this._23 = yz + xw;
    this._24 = 0;
    this._31 = xz + yw;
    this._32 = yz - xw;
    this._33 = 1 - xx - yy;
    this._34 = 0;
    this._41 = 0;
    this._42 = 0;
    this._43 = 0;
    this._44 = 1;
  }

  function initRotationAxis(angle: other, _: Float) {
    // math_cos@16700
    var cos = math_cos(angle);
    // math_sin@16701
    var sin = math_sin(angle);
    var cos1 = 1 - cos;
    var x = -axis.x;
    var y = -axis.y;
    var z = -axis.z;
    var xx = x * x;
    var yy = y * y;
    var zz = z * z;
    // math_sqrt@15808
    var len = 1 / math_sqrt(xx + yy + zz);
    x = x * len;
    y = y * len;
    z = z * len;
    var xcos1 = x * cos1;
    var zcos1 = z * cos1;
    this._11 = cos + x * xcos1;
    this._12 = y * xcos1 - z * sin;
    this._13 = x * zcos1 + y * sin;
    this._14 = 0;
    this._21 = y * xcos1 + z * sin;
    this._22 = cos + y * y * cos1;
    this._23 = y * zcos1 - x * sin;
    this._24 = 0;
    this._31 = x * zcos1 - y * sin;
    this._32 = y * zcos1 + x * sin;
    this._33 = cos + z * zcos1;
    this._34 = 0;
    this._41 = 0;
    this._42 = 0;
    this._43 = 0;
    this._44 = 1;
  }

  function initRotation(y: Float, z: Float, _: Float) {
    // math_cos@16700
    var cx = math_cos(x);
    // math_sin@16701
    var sx = math_sin(x);
    // math_cos@16700
    var cy = math_cos(y);
    // math_sin@16701
    var sy = math_sin(y);
    // math_cos@16700
    var cz = math_cos(z);
    // math_sin@16701
    var sz = math_sin(z);
    var cxsy = cx * sy;
    var sxsy = sx * sy;
    this._11 = cy * cz;
    this._12 = cy * sz;
    this._13 = -sy;
    this._14 = 0;
    this._21 = sxsy * cz - cx * sz;
    this._22 = sxsy * sz + cx * cz;
    this._23 = sx * cy;
    this._24 = 0;
    this._31 = cxsy * cz + sx * sz;
    this._32 = cxsy * sz - sx * cz;
    this._33 = cx * cy;
    this._34 = 0;
    this._41 = 0;
    this._42 = 0;
    this._43 = 0;
    this._44 = 1;
  }

  function translate(y: other, z: other, _: other) {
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
    this._11 = this._11 + x * this._14;
    this._12 = this._12 + y * this._14;
    this._13 = this._13 + z * this._14;
    this._21 = this._21 + x * this._24;
    this._22 = this._22 + y * this._24;
    this._23 = this._23 + z * this._24;
    this._31 = this._31 + x * this._34;
    this._32 = this._32 + y * this._34;
    this._33 = this._33 + z * this._34;
    this._41 = this._41 + x * this._44;
    this._42 = this._42 + y * this._44;
    this._43 = this._43 + z * this._44;
  }

  function scale(y: other, z: other, _: other) {
    x = if (x == null) {
      1;
    } else {
      x;
    };
    y = if (y == null) {
      1;
    } else {
      y;
    };
    z = if (z == null) {
      1;
    } else {
      z;
    };
    this._11 = this._11 * x;
    this._21 = this._21 * x;
    this._31 = this._31 * x;
    this._41 = this._41 * x;
    this._12 = this._12 * y;
    this._22 = this._22 * y;
    this._32 = this._32 * y;
    this._42 = this._42 * y;
    this._13 = this._13 * z;
    this._23 = this._23 * z;
    this._33 = this._33 * z;
    this._43 = this._43 * z;
  }

  function scaled(y: Float, z: Float, _: Float): other {
    var tmp = new shiro.physics.math.MatImpl@1994();
    tmp._11 = this._11;
    tmp._12 = this._12;
    tmp._13 = this._13;
    tmp._14 = this._14;
    tmp._21 = this._21;
    tmp._22 = this._22;
    tmp._23 = this._23;
    tmp._24 = this._24;
    tmp._31 = this._31;
    tmp._32 = this._32;
    tmp._33 = this._33;
    tmp._34 = this._34;
    tmp._41 = this._41;
    tmp._42 = this._42;
    tmp._43 = this._43;
    tmp._44 = this._44;
    tmp._11 = tmp._11 * x;
    tmp._21 = tmp._21 * x;
    tmp._31 = tmp._31 * x;
    tmp._41 = tmp._41 * x;
    tmp._12 = tmp._12 * y;
    tmp._22 = tmp._22 * y;
    tmp._32 = tmp._32 * y;
    tmp._42 = tmp._42 * y;
    tmp._13 = tmp._13 * z;
    tmp._23 = tmp._23 * z;
    tmp._33 = tmp._33 * z;
    tmp._43 = tmp._43 * z;
    return tmp;
  }

  function rotate(y: Float, z: Float, _: Float) {
    // math_cos@16700
    // math_sin@16701
    // math_cos@16700
    // math_sin@16701
    // math_cos@16700
    // math_sin@16701
    var _this._11 = math_cos(y) * math_cos(z);
    var _this._12 = math_cos(y) * math_sin(z);
    var _this._13 = -math_sin(y);
    var _this._14 = 0;
    var _this._21 = math_sin(x) * math_sin(y) * math_cos(z) - math_cos(x) * math_sin(z);
    var _this._22 = math_sin(x) * math_sin(y) * math_sin(z) + math_cos(x) * math_cos(z);
    var _this._23 = math_sin(x) * math_cos(y);
    var _this._24 = 0;
    var _this._31 = math_cos(x) * math_sin(y) * math_cos(z) + math_sin(x) * math_sin(z);
    var _this._32 = math_cos(x) * math_sin(y) * math_sin(z) - math_sin(x) * math_cos(z);
    var _this._33 = math_cos(x) * math_cos(y);
    var _this._34 = 0;
    var _this._41 = 0;
    var _this._42 = 0;
    var _this._43 = 0;
    var _this._44 = 1;
    this._11 = this._11 * _this._11 + this._12 * _this._21 + this._13 * _this._31;
    this._12 = this._11 * _this._12 + this._12 * _this._22 + this._13 * _this._32;
    this._13 = this._11 * _this._13 + this._12 * _this._23 + this._13 * _this._33;
    this._14 = 0;
    this._21 = this._21 * _this._11 + this._22 * _this._21 + this._23 * _this._31;
    this._22 = this._21 * _this._12 + this._22 * _this._22 + this._23 * _this._32;
    this._23 = this._21 * _this._13 + this._22 * _this._23 + this._23 * _this._33;
    this._24 = 0;
    this._31 = this._31 * _this._11 + this._32 * _this._21 + this._33 * _this._31;
    this._32 = this._31 * _this._12 + this._32 * _this._22 + this._33 * _this._32;
    this._33 = this._31 * _this._13 + this._32 * _this._23 + this._33 * _this._33;
    this._34 = 0;
    this._41 = this._41 * _this._11 + this._42 * _this._21 + this._43 * _this._31 + _this._41;
    this._42 = this._41 * _this._12 + this._42 * _this._22 + this._43 * _this._32 + _this._42;
    this._43 = this._41 * _this._13 + this._42 * _this._23 + this._43 * _this._33 + _this._43;
    this._44 = 1;
  }

  function rotateAxis(angle: other, _: Float) {
    // math_cos@16700
    // math_sin@16701
    // math_sqrt@15808
    var _this._11 = math_cos(angle) + -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle);
    var _this._12 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) - -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    var _this._13 = -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) + -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    var _this._14 = 0;
    var _this._21 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) + -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    var _this._22 = math_cos(angle) + -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle);
    var _this._23 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) - -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    var _this._24 = 0;
    var _this._31 = -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) - -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    var _this._32 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) + -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    var _this._33 = math_cos(angle) + -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle);
    var _this._34 = 0;
    var _this._41 = 0;
    var _this._42 = 0;
    var _this._43 = 0;
    var _this._44 = 1;
    this._11 = this._11 * _this._11 + this._12 * _this._21 + this._13 * _this._31;
    this._12 = this._11 * _this._12 + this._12 * _this._22 + this._13 * _this._32;
    this._13 = this._11 * _this._13 + this._12 * _this._23 + this._13 * _this._33;
    this._14 = 0;
    this._21 = this._21 * _this._11 + this._22 * _this._21 + this._23 * _this._31;
    this._22 = this._21 * _this._12 + this._22 * _this._22 + this._23 * _this._32;
    this._23 = this._21 * _this._13 + this._22 * _this._23 + this._23 * _this._33;
    this._24 = 0;
    this._31 = this._31 * _this._11 + this._32 * _this._21 + this._33 * _this._31;
    this._32 = this._31 * _this._12 + this._32 * _this._22 + this._33 * _this._32;
    this._33 = this._31 * _this._13 + this._32 * _this._23 + this._33 * _this._33;
    this._34 = 0;
    this._41 = this._41 * _this._11 + this._42 * _this._21 + this._43 * _this._31 + _this._41;
    this._42 = this._41 * _this._12 + this._42 * _this._22 + this._43 * _this._32 + _this._42;
    this._43 = this._41 * _this._13 + this._42 * _this._23 + this._43 * _this._33 + _this._43;
    this._44 = 1;
  }

  function transpose() {
    var tmp = this._12;
    this._12 = this._21;
    this._21 = tmp;
    tmp = this._13;
    this._13 = this._31;
    this._31 = tmp;
    tmp = this._14;
    this._14 = this._41;
    this._41 = tmp;
    tmp = this._23;
    this._23 = this._32;
    this._32 = tmp;
    tmp = this._24;
    this._24 = this._42;
    this._42 = tmp;
    tmp = this._34;
    this._34 = this._43;
    this._43 = tmp;
  }

  function transposed(): other {
    var tmp = new shiro.physics.math.MatImpl@1994();
    tmp._11 = this._11;
    tmp._12 = this._12;
    tmp._13 = this._13;
    tmp._14 = this._14;
    tmp._21 = this._21;
    tmp._22 = this._22;
    tmp._23 = this._23;
    tmp._24 = this._24;
    tmp._31 = this._31;
    tmp._32 = this._32;
    tmp._33 = this._33;
    tmp._34 = this._34;
    tmp._41 = this._41;
    tmp._42 = this._42;
    tmp._43 = this._43;
    tmp._44 = this._44;
    tmp._12 = tmp._21;
    tmp._21 = tmp._12;
    tmp._13 = tmp._31;
    tmp._31 = tmp._13;
    tmp._14 = tmp._41;
    tmp._41 = tmp._14;
    tmp._23 = tmp._32;
    tmp._32 = tmp._23;
    tmp._24 = tmp._42;
    tmp._42 = tmp._24;
    tmp._34 = tmp._43;
    tmp._43 = tmp._34;
    return tmp;
  }

  function clone(): other {
    var m = new shiro.physics.math.MatImpl@1994();
    m._11 = this._11;
    m._12 = this._12;
    m._13 = this._13;
    m._14 = this._14;
    m._21 = this._21;
    m._22 = this._22;
    m._23 = this._23;
    m._24 = this._24;
    m._31 = this._31;
    m._32 = this._32;
    m._33 = this._33;
    m._34 = this._34;
    m._41 = this._41;
    m._42 = this._42;
    m._43 = this._43;
    m._44 = this._44;
    return m;
  }

  function load(_: other) {
    this._11 = m._11;
    this._12 = m._12;
    this._13 = m._13;
    this._14 = m._14;
    this._21 = m._21;
    this._22 = m._22;
    this._23 = m._23;
    this._24 = m._24;
    this._31 = m._31;
    this._32 = m._32;
    this._33 = m._33;
    this._34 = m._34;
    this._41 = m._41;
    this._42 = m._42;
    this._43 = m._43;
    this._44 = m._44;
  }

  function multiply3x4inline(b: other, _: other) {
    var m11 = a._11;
    var m12 = a._12;
    var m13 = a._13;
    var m21 = a._21;
    var m22 = a._22;
    var m23 = a._23;
    var a31 = a._31;
    var a32 = a._32;
    var a33 = a._33;
    var a41 = a._41;
    var a42 = a._42;
    var a43 = a._43;
    var b11 = b._11;
    var b12 = b._12;
    var b13 = b._13;
    var b21 = b._21;
    var b22 = b._22;
    var b23 = b._23;
    var b31 = b._31;
    var b32 = b._32;
    var b33 = b._33;
    var b41 = b._41;
    var b42 = b._42;
    var b43 = b._43;
    this._11 = m11 * b11 + m12 * b21 + m13 * b31;
    this._12 = m11 * b12 + m12 * b22 + m13 * b32;
    this._13 = m11 * b13 + m12 * b23 + m13 * b33;
    this._14 = 0;
    this._21 = m21 * b11 + m22 * b21 + m23 * b31;
    this._22 = m21 * b12 + m22 * b22 + m23 * b32;
    this._23 = m21 * b13 + m22 * b23 + m23 * b33;
    this._24 = 0;
    this._31 = a31 * b11 + a32 * b21 + a33 * b31;
    this._32 = a31 * b12 + a32 * b22 + a33 * b32;
    this._33 = a31 * b13 + a32 * b23 + a33 * b33;
    this._34 = 0;
    this._41 = a41 * b11 + a42 * b21 + a43 * b31 + b41;
    this._42 = a41 * b12 + a42 * b22 + a43 * b32 + b42;
    this._43 = a41 * b13 + a42 * b23 + a43 * b33 + b43;
    this._44 = 1;
  }

  function multiply(b: other, _: other) {
    var a11 = a._11;
    var a12 = a._12;
    var a13 = a._13;
    var a14 = a._14;
    var a21 = a._21;
    var a22 = a._22;
    var a23 = a._23;
    var a24 = a._24;
    var a31 = a._31;
    var a32 = a._32;
    var a33 = a._33;
    var a34 = a._34;
    var a41 = a._41;
    var a42 = a._42;
    var a43 = a._43;
    var a44 = a._44;
    var b11 = b._11;
    var b12 = b._12;
    var b13 = b._13;
    var b14 = b._14;
    var b21 = b._21;
    var b22 = b._22;
    var b23 = b._23;
    var b24 = b._24;
    var b31 = b._31;
    var b32 = b._32;
    var b33 = b._33;
    var b34 = b._34;
    var b41 = b._41;
    var b42 = b._42;
    var b43 = b._43;
    var b44 = b._44;
    this._11 = a11 * b11 + a12 * b21 + a13 * b31 + a14 * b41;
    this._12 = a11 * b12 + a12 * b22 + a13 * b32 + a14 * b42;
    this._13 = a11 * b13 + a12 * b23 + a13 * b33 + a14 * b43;
    this._14 = a11 * b14 + a12 * b24 + a13 * b34 + a14 * b44;
    this._21 = a21 * b11 + a22 * b21 + a23 * b31 + a24 * b41;
    this._22 = a21 * b12 + a22 * b22 + a23 * b32 + a24 * b42;
    this._23 = a21 * b13 + a22 * b23 + a23 * b33 + a24 * b43;
    this._24 = a21 * b14 + a22 * b24 + a23 * b34 + a24 * b44;
    this._31 = a31 * b11 + a32 * b21 + a33 * b31 + a34 * b41;
    this._32 = a31 * b12 + a32 * b22 + a33 * b32 + a34 * b42;
    this._33 = a31 * b13 + a32 * b23 + a33 * b33 + a34 * b43;
    this._34 = a31 * b14 + a32 * b24 + a33 * b34 + a34 * b44;
    this._41 = a41 * b11 + a42 * b21 + a43 * b31 + a44 * b41;
    this._42 = a41 * b12 + a42 * b22 + a43 * b32 + a44 * b42;
    this._43 = a41 * b13 + a42 * b23 + a43 * b33 + a44 * b43;
    this._44 = a41 * b14 + a42 * b24 + a43 * b34 + a44 * b44;
  }

  function getInverse(): other {
    var mout = new shiro.physics.math.MatImpl@1994();
    mout._11 = this._22 * this._33 * this._44 - this._22 * this._34 * this._43 - this._32 * this._23 * this._44 + this._32 * this._24 * this._43 + this._42 * this._23 * this._34 - this._42 * this._24 * this._33;
    mout._12 = -this._12 * this._33 * this._44 + this._12 * this._34 * this._43 + this._32 * this._13 * this._44 - this._32 * this._14 * this._43 - this._42 * this._13 * this._34 + this._42 * this._14 * this._33;
    mout._13 = this._12 * this._23 * this._44 - this._12 * this._24 * this._43 - this._22 * this._13 * this._44 + this._22 * this._14 * this._43 + this._42 * this._13 * this._24 - this._42 * this._14 * this._23;
    mout._14 = -this._12 * this._23 * this._34 + this._12 * this._24 * this._33 + this._22 * this._13 * this._34 - this._22 * this._14 * this._33 - this._32 * this._13 * this._24 + this._32 * this._14 * this._23;
    mout._21 = -this._21 * this._33 * this._44 + this._21 * this._34 * this._43 + this._31 * this._23 * this._44 - this._31 * this._24 * this._43 - this._41 * this._23 * this._34 + this._41 * this._24 * this._33;
    mout._22 = this._11 * this._33 * this._44 - this._11 * this._34 * this._43 - this._31 * this._13 * this._44 + this._31 * this._14 * this._43 + this._41 * this._13 * this._34 - this._41 * this._14 * this._33;
    mout._23 = -this._11 * this._23 * this._44 + this._11 * this._24 * this._43 + this._21 * this._13 * this._44 - this._21 * this._14 * this._43 - this._41 * this._13 * this._24 + this._41 * this._14 * this._23;
    mout._24 = this._11 * this._23 * this._34 - this._11 * this._24 * this._33 - this._21 * this._13 * this._34 + this._21 * this._14 * this._33 + this._31 * this._13 * this._24 - this._31 * this._14 * this._23;
    mout._31 = this._21 * this._32 * this._44 - this._21 * this._34 * this._42 - this._31 * this._22 * this._44 + this._31 * this._24 * this._42 + this._41 * this._22 * this._34 - this._41 * this._24 * this._32;
    mout._32 = -this._11 * this._32 * this._44 + this._11 * this._34 * this._42 + this._31 * this._12 * this._44 - this._31 * this._14 * this._42 - this._41 * this._12 * this._34 + this._41 * this._14 * this._32;
    mout._33 = this._11 * this._22 * this._44 - this._11 * this._24 * this._42 - this._21 * this._12 * this._44 + this._21 * this._14 * this._42 + this._41 * this._12 * this._24 - this._41 * this._14 * this._22;
    mout._34 = -this._11 * this._22 * this._34 + this._11 * this._24 * this._32 + this._21 * this._12 * this._34 - this._21 * this._14 * this._32 - this._31 * this._12 * this._24 + this._31 * this._14 * this._22;
    mout._41 = -this._21 * this._32 * this._43 + this._21 * this._33 * this._42 + this._31 * this._22 * this._43 - this._31 * this._23 * this._42 - this._41 * this._22 * this._33 + this._41 * this._23 * this._32;
    mout._42 = this._11 * this._32 * this._43 - this._11 * this._33 * this._42 - this._31 * this._12 * this._43 + this._31 * this._13 * this._42 + this._41 * this._12 * this._33 - this._41 * this._13 * this._32;
    mout._43 = -this._11 * this._22 * this._43 + this._11 * this._23 * this._42 + this._21 * this._12 * this._43 - this._21 * this._13 * this._42 - this._41 * this._12 * this._23 + this._41 * this._13 * this._22;
    mout._44 = this._11 * this._22 * this._33 - this._11 * this._23 * this._32 - this._21 * this._12 * this._33 + this._21 * this._13 * this._32 + this._31 * this._12 * this._23 - this._31 * this._13 * this._22;
    mout._11 = mout._11 * 1 / this._11 * mout._11 + this._12 * mout._21 + this._13 * mout._31 + this._14 * mout._41;
    mout._12 = mout._12 * 1 / this._11 * mout._11 + this._12 * mout._21 + this._13 * mout._31 + this._14 * mout._41;
    mout._13 = mout._13 * 1 / this._11 * mout._11 + this._12 * mout._21 + this._13 * mout._31 + this._14 * mout._41;
    mout._14 = mout._14 * 1 / this._11 * mout._11 + this._12 * mout._21 + this._13 * mout._31 + this._14 * mout._41;
    mout._21 = mout._21 * 1 / this._11 * mout._11 + this._12 * mout._21 + this._13 * mout._31 + this._14 * mout._41;
    mout._22 = mout._22 * 1 / this._11 * mout._11 + this._12 * mout._21 + this._13 * mout._31 + this._14 * mout._41;
    mout._23 = mout._23 * 1 / this._11 * mout._11 + this._12 * mout._21 + this._13 * mout._31 + this._14 * mout._41;
    mout._24 = mout._24 * 1 / this._11 * mout._11 + this._12 * mout._21 + this._13 * mout._31 + this._14 * mout._41;
    mout._31 = mout._31 * 1 / this._11 * mout._11 + this._12 * mout._21 + this._13 * mout._31 + this._14 * mout._41;
    mout._32 = mout._32 * 1 / this._11 * mout._11 + this._12 * mout._21 + this._13 * mout._31 + this._14 * mout._41;
    mout._33 = mout._33 * 1 / this._11 * mout._11 + this._12 * mout._21 + this._13 * mout._31 + this._14 * mout._41;
    mout._34 = mout._34 * 1 / this._11 * mout._11 + this._12 * mout._21 + this._13 * mout._31 + this._14 * mout._41;
    mout._41 = mout._41 * 1 / this._11 * mout._11 + this._12 * mout._21 + this._13 * mout._31 + this._14 * mout._41;
    mout._42 = mout._42 * 1 / this._11 * mout._11 + this._12 * mout._21 + this._13 * mout._31 + this._14 * mout._41;
    mout._43 = mout._43 * 1 / this._11 * mout._11 + this._12 * mout._21 + this._13 * mout._31 + this._14 * mout._41;
    mout._44 = mout._44 * 1 / this._11 * mout._11 + this._12 * mout._21 + this._13 * mout._31 + this._14 * mout._41;
    return mout;
  }

  function initInverse(_: other) {
    var m11 = m._11;
    var m12 = m._12;
    var m13 = m._13;
    var m14 = m._14;
    var m21 = m._21;
    var m22 = m._22;
    var m23 = m._23;
    var m24 = m._24;
    var m31 = m._31;
    var m32 = m._32;
    var m33 = m._33;
    var m34 = m._34;
    var m41 = m._41;
    var m42 = m._42;
    var m43 = m._43;
    var m44 = m._44;
    this._11 = m22 * m33 * m44 - m22 * m34 * m43 - m32 * m23 * m44 + m32 * m24 * m43 + m42 * m23 * m34 - m42 * m24 * m33;
    this._12 = -m12 * m33 * m44 + m12 * m34 * m43 + m32 * m13 * m44 - m32 * m14 * m43 - m42 * m13 * m34 + m42 * m14 * m33;
    this._13 = m12 * m23 * m44 - m12 * m24 * m43 - m22 * m13 * m44 + m22 * m14 * m43 + m42 * m13 * m24 - m42 * m14 * m23;
    this._14 = -m12 * m23 * m34 + m12 * m24 * m33 + m22 * m13 * m34 - m22 * m14 * m33 - m32 * m13 * m24 + m32 * m14 * m23;
    this._21 = -m21 * m33 * m44 + m21 * m34 * m43 + m31 * m23 * m44 - m31 * m24 * m43 - m41 * m23 * m34 + m41 * m24 * m33;
    this._22 = m11 * m33 * m44 - m11 * m34 * m43 - m31 * m13 * m44 + m31 * m14 * m43 + m41 * m13 * m34 - m41 * m14 * m33;
    this._23 = -m11 * m23 * m44 + m11 * m24 * m43 + m21 * m13 * m44 - m21 * m14 * m43 - m41 * m13 * m24 + m41 * m14 * m23;
    this._24 = m11 * m23 * m34 - m11 * m24 * m33 - m21 * m13 * m34 + m21 * m14 * m33 + m31 * m13 * m24 - m31 * m14 * m23;
    this._31 = m21 * m32 * m44 - m21 * m34 * m42 - m31 * m22 * m44 + m31 * m24 * m42 + m41 * m22 * m34 - m41 * m24 * m32;
    this._32 = -m11 * m32 * m44 + m11 * m34 * m42 + m31 * m12 * m44 - m31 * m14 * m42 - m41 * m12 * m34 + m41 * m14 * m32;
    this._33 = m11 * m22 * m44 - m11 * m24 * m42 - m21 * m12 * m44 + m21 * m14 * m42 + m41 * m12 * m24 - m41 * m14 * m22;
    this._34 = -m11 * m22 * m34 + m11 * m24 * m32 + m21 * m12 * m34 - m21 * m14 * m32 - m31 * m12 * m24 + m31 * m14 * m22;
    this._41 = -m21 * m32 * m43 + m21 * m33 * m42 + m31 * m22 * m43 - m31 * m23 * m42 - m41 * m22 * m33 + m41 * m23 * m32;
    this._42 = m11 * m32 * m43 - m11 * m33 * m42 - m31 * m12 * m43 + m31 * m13 * m42 + m41 * m12 * m33 - m41 * m13 * m32;
    this._43 = -m11 * m22 * m43 + m11 * m23 * m42 + m21 * m12 * m43 - m21 * m13 * m42 - m41 * m12 * m23 + m41 * m13 * m22;
    this._44 = m11 * m22 * m33 - m11 * m23 * m32 - m21 * m12 * m33 + m21 * m13 * m32 + m31 * m12 * m23 - m31 * m13 * m22;
    var det = m11 * this._11 + m12 * this._21 + m13 * this._31 + m14 * this._41;
    det = 1 / det;
    this._11 = this._11 * det;
    this._12 = this._12 * det;
    this._13 = this._13 * det;
    this._14 = this._14 * det;
    this._21 = this._21 * det;
    this._22 = this._22 * det;
    this._23 = this._23 * det;
    this._24 = this._24 * det;
    this._31 = this._31 * det;
    this._32 = this._32 * det;
    this._33 = this._33 * det;
    this._34 = this._34 * det;
    this._41 = this._41 * det;
    this._42 = this._42 * det;
    this._43 = this._43 * det;
    this._44 = this._44 * det;
  }

  function getOrientation(): other {
    var m = new shiro.physics.math.MatImpl@1994();
    m._11 = this._11;
    m._12 = this._12;
    m._13 = this._13;
    m._14 = this._14;
    m._21 = this._21;
    m._22 = this._22;
    m._23 = this._23;
    m._24 = this._24;
    m._31 = this._31;
    m._32 = this._32;
    m._33 = this._33;
    m._34 = this._34;
    m._41 = 0;
    m._42 = 0;
    m._43 = 0;
    m._44 = 1;
    return m;
  }

  function getPosition(): other {
    var v = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    v.x = this._41;
    v.y = this._42;
    v.z = this._43;
    return v;
  }

  function setPosition(y: Float, z: Float, _: Float) {
    this._41 = x;
    this._42 = y;
    this._43 = z;
  }
}

class shiro.physics.math._Mat.$Mat_Impl_ extends hl.Class {

  dynamic function toHeaps(): h3d.MatrixImpl {
    var m = new h3d.MatrixImpl@649();
    m._11 = this._11;
    m._12 = this._12;
    m._13 = this._13;
    m._14 = this._14;
    m._21 = this._21;
    m._22 = this._22;
    m._23 = this._23;
    m._24 = this._24;
    m._31 = this._31;
    m._32 = this._32;
    m._33 = this._33;
    m._34 = this._34;
    m._41 = this._41;
    m._42 = this._42;
    m._43 = this._43;
    m._44 = this._44;
    return m;
  }

  dynamic function identity(): other {
    var m = new shiro.physics.math.MatImpl@1994();
    m._11 = 1;
    m._12 = 0;
    m._13 = 0;
    m._14 = 0;
    m._21 = 0;
    m._22 = 1;
    m._23 = 0;
    m._24 = 0;
    m._31 = 0;
    m._32 = 0;
    m._33 = 1;
    m._34 = 0;
    m._41 = 0;
    m._42 = 0;
    m._43 = 0;
    m._44 = 1;
    return m;
  }

  dynamic function multiplied(m: other): other {
    var mout = new shiro.physics.math.MatImpl@1994();
    mout._11 = this._11 * m._11 + this._12 * m._21 + this._13 * m._31 + this._14 * m._41;
    mout._12 = this._11 * m._12 + this._12 * m._22 + this._13 * m._32 + this._14 * m._42;
    mout._13 = this._11 * m._13 + this._12 * m._23 + this._13 * m._33 + this._14 * m._43;
    mout._14 = this._11 * m._14 + this._12 * m._24 + this._13 * m._34 + this._14 * m._44;
    mout._21 = this._21 * m._11 + this._22 * m._21 + this._23 * m._31 + this._24 * m._41;
    mout._22 = this._21 * m._12 + this._22 * m._22 + this._23 * m._32 + this._24 * m._42;
    mout._23 = this._21 * m._13 + this._22 * m._23 + this._23 * m._33 + this._24 * m._43;
    mout._24 = this._21 * m._14 + this._22 * m._24 + this._23 * m._34 + this._24 * m._44;
    mout._31 = this._31 * m._11 + this._32 * m._21 + this._33 * m._31 + this._34 * m._41;
    mout._32 = this._31 * m._12 + this._32 * m._22 + this._33 * m._32 + this._34 * m._42;
    mout._33 = this._31 * m._13 + this._32 * m._23 + this._33 * m._33 + this._34 * m._43;
    mout._34 = this._31 * m._14 + this._32 * m._24 + this._33 * m._34 + this._34 * m._44;
    mout._41 = this._41 * m._11 + this._42 * m._21 + this._43 * m._31 + this._44 * m._41;
    mout._42 = this._41 * m._12 + this._42 * m._22 + this._43 * m._32 + this._44 * m._42;
    mout._43 = this._41 * m._13 + this._42 * m._23 + this._43 * m._33 + this._44 * m._43;
    mout._44 = this._41 * m._14 + this._42 * m._24 + this._43 * m._34 + this._44 * m._44;
    return mout;
  }

  dynamic function _hx_new(): other {
    return new shiro.physics.math.MatImpl@1994();
  }

  dynamic function fromHeaps(): other {
    var mat = new shiro.physics.math.MatImpl@1994();
    mat._11 = m._11;
    mat._12 = m._12;
    mat._13 = m._13;
    mat._14 = m._14;
    mat._21 = m._21;
    mat._22 = m._22;
    mat._23 = m._23;
    mat._24 = m._24;
    mat._31 = m._31;
    mat._32 = m._32;
    mat._33 = m._33;
    mat._34 = m._34;
    mat._41 = m._41;
    mat._42 = m._42;
    mat._43 = m._43;
    mat._44 = m._44;
    return mat;
  }
}

