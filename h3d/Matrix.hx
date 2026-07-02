// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.MatrixImpl {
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
  static var tmp: h3d.MatrixImpl;
  static var lumR: Float;
  static var lumG: Float;
  static var lumB: Float;
  static var SQ13: Float;

  static function __constructor__(_: h3d.MatrixImpl) {}

  function get_tx(): Float {
    return this._41;
  }

  function get_ty(): Float {
    return this._42;
  }

  function get_tz(): Float {
    return this._43;
  }

  function set_tx(_: Float): Float {
    this._41 = v;
    return v;
  }

  function set_ty(_: Float): Float {
    this._42 = v;
    return v;
  }

  function set_tz(_: Float): Float {
    this._43 = v;
    return v;
  }

  function equal(_: h3d.MatrixImpl): Bool {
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

  function zero() {
    this._11 = 0;
    this._12 = 0;
    this._13 = 0;
    this._14 = 0;
    this._21 = 0;
    this._22 = 0;
    this._23 = 0;
    this._24 = 0;
    this._31 = 0;
    this._32 = 0;
    this._33 = 0;
    this._34 = 0;
    this._41 = 0;
    this._42 = 0;
    this._43 = 0;
    this._44 = 0;
  }

  function identity() {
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

  function isIdentity(): Bool {
    if (this._41 == 0) {
      if (this._42 == 0) {
      }
    }
    if (this._43 != 0) {
      return false;
    }
    if (this._11 == 1) {
      if (this._22 == 1) {
      }
    }
    if (this._33 != 1) {
      return false;
    }
    if (this._12 == 0) {
      if (this._13 == 0) {
      }
    }
    if (this._14 != 0) {
      return false;
    }
    if (this._21 == 0) {
      if (this._23 == 0) {
      }
    }
    if (this._24 != 0) {
      return false;
    }
    if (this._31 == 0) {
      if (this._32 == 0) {
      }
    }
    if (this._34 != 0) {
      return false;
    }
    if (this._44 == 1) {
    }
    return false;
  }

  function isIdentityEpsilon(_: Float): Bool {
    if (this._41 <= e) {
    }
    if (!true) {
    }
    if (true) {
      return false;
    }
    if (this._11 - 1 <= e) {
    }
    if (!true) {
    }
    if (true) {
      return false;
    }
    if (this._12 <= e) {
    }
    if (!true) {
    }
    if (true) {
      return false;
    }
    if (this._21 <= e) {
    }
    if (!true) {
    }
    if (true) {
      return false;
    }
    if (this._31 <= e) {
    }
    if (!true) {
    }
    if (true) {
      return false;
    }
    return false;
  }

  function initRotationX(_: Float) {
    // math_cos@16700
    var cos = math_cos(a);
    // math_sin@16701
    var sin = math_sin(a);
    this._11 = 1;
    this._12 = 0;
    this._13 = 0;
    this._14 = 0;
    this._21 = 0;
    this._22 = cos;
    this._23 = sin;
    this._24 = 0;
    this._31 = 0;
    this._32 = -sin;
    this._33 = cos;
    this._34 = 0;
    this._41 = 0;
    this._42 = 0;
    this._43 = 0;
    this._44 = 1;
  }

  function initRotationY(_: Float) {
    // math_cos@16700
    var cos = math_cos(a);
    // math_sin@16701
    var sin = math_sin(a);
    this._11 = cos;
    this._12 = 0;
    this._13 = -sin;
    this._14 = 0;
    this._21 = 0;
    this._22 = 1;
    this._23 = 0;
    this._24 = 0;
    this._31 = sin;
    this._32 = 0;
    this._33 = cos;
    this._34 = 0;
    this._41 = 0;
    this._42 = 0;
    this._43 = 0;
    this._44 = 1;
  }

  function initRotationZ(_: Float) {
    // math_cos@16700
    var cos = math_cos(a);
    // math_sin@16701
    var sin = math_sin(a);
    this._11 = cos;
    this._12 = sin;
    this._13 = 0;
    this._14 = 0;
    this._21 = -sin;
    this._22 = cos;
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

  function initRotationAxis(angle: h3d.VectorImpl, _: Float) {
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

  function rotate(y: Float, z: Float, _: Float) {
    var tmp = h3d.$MatrixImpl.tmp;
    // initRotation@4156
    tmp.initRotation(x, y, z);
    // multiply@4170
    this.multiply(this, tmp);
  }

  function rotateAxis(angle: h3d.VectorImpl, _: Float) {
    var tmp = h3d.$MatrixImpl.tmp;
    // math_cos@16700
    // math_sin@16701
    // math_sqrt@15808
    tmp._11 = math_cos(angle) + -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle);
    tmp._12 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) - -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    tmp._13 = -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) + -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    tmp._14 = 0;
    tmp._21 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) + -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    tmp._22 = math_cos(angle) + -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle);
    tmp._23 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) - -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    tmp._24 = 0;
    tmp._31 = -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) - -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    tmp._32 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) + -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    tmp._33 = math_cos(angle) + -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle);
    tmp._34 = 0;
    tmp._41 = 0;
    tmp._42 = 0;
    tmp._43 = 0;
    tmp._44 = 1;
    // multiply@4170
    this.multiply(this, tmp);
  }

  function getPosition(): h3d.VectorImpl {
    var v = new h3d.VectorImpl@664(0, 0, 0);
    v.x = this._41;
    v.y = this._42;
    v.z = this._43;
    return v;
  }

  function setPosition(_: h3d.VectorImpl) {
    this._41 = v.x;
    this._42 = v.y;
    this._43 = v.z;
  }

  function prependTranslation(y: other, z: other, _: other) {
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
    var vx = this._11 * x + this._21 * y + this._31 * z + this._41;
    var vy = this._12 * x + this._22 * y + this._32 * z + this._42;
    var vz = this._13 * x + this._23 * y + this._33 * z + this._43;
    var vw = this._14 * x + this._24 * y + this._34 * z + this._44;
    this._41 = vx;
    this._42 = vy;
    this._43 = vz;
    this._44 = vw;
  }

  function getScale(): h3d.VectorImpl {
    var v = new h3d.VectorImpl@664(0, 0, 0);
    // math_sqrt@15808
    v.x = math_sqrt(this._11 * this._11 + this._12 * this._12 + this._13 * this._13);
    // math_sqrt@15808
    v.y = math_sqrt(this._21 * this._21 + this._22 * this._22 + this._23 * this._23);
    // math_sqrt@15808
    v.z = math_sqrt(this._31 * this._31 + this._32 * this._32 + this._33 * this._33);
    v.x = v.x * -1;
    v.y = v.y * -1;
    v.z = v.z * -1;
    return v;
  }

  function prependRotation(y: Float, z: Float, _: Float) {
    var tmp = h3d.$MatrixImpl.tmp;
    // initRotation@4156
    tmp.initRotation(x, y, z);
    // multiply@4170
    this.multiply(tmp, this);
  }

  function prependRotationAxis(angle: h3d.VectorImpl, _: Float) {
    var tmp = h3d.$MatrixImpl.tmp;
    // math_cos@16700
    // math_sin@16701
    // math_sqrt@15808
    tmp._11 = math_cos(angle) + -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle);
    tmp._12 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) - -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    tmp._13 = -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) + -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    tmp._14 = 0;
    tmp._21 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) + -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    tmp._22 = math_cos(angle) + -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle);
    tmp._23 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) - -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    tmp._24 = 0;
    tmp._31 = -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) - -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    tmp._32 = -axis.y * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle) + -axis.x * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * math_sin(angle);
    tmp._33 = math_cos(angle) + -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * -axis.z * 1 / math_sqrt(-axis.x * -axis.x + -axis.y * -axis.y + -axis.z * -axis.z) * 1 - math_cos(angle);
    tmp._34 = 0;
    tmp._41 = 0;
    tmp._42 = 0;
    tmp._43 = 0;
    tmp._44 = 1;
    // multiply@4170
    this.multiply(tmp, this);
  }

  function prependScale(sy: other, sz: other, _: other) {
    sx = if (sx == null) {
      1;
    } else {
      sx;
    };
    sy = if (sy == null) {
      1;
    } else {
      sy;
    };
    sz = if (sz == null) {
      1;
    } else {
      sz;
    };
    var tmp = h3d.$MatrixImpl.tmp;
    // initScale@4154
    tmp.initScale(sx, sy, sz);
    // multiply@4170
    this.multiply(tmp, this);
  }

  function multiply3x4(b: h3d.MatrixImpl, _: h3d.MatrixImpl) {
    this._11 = a._11 * b._11 + a._12 * b._21 + a._13 * b._31;
    this._12 = a._11 * b._12 + a._12 * b._22 + a._13 * b._32;
    this._13 = a._11 * b._13 + a._12 * b._23 + a._13 * b._33;
    this._14 = 0;
    this._21 = a._21 * b._11 + a._22 * b._21 + a._23 * b._31;
    this._22 = a._21 * b._12 + a._22 * b._22 + a._23 * b._32;
    this._23 = a._21 * b._13 + a._22 * b._23 + a._23 * b._33;
    this._24 = 0;
    this._31 = a._31 * b._11 + a._32 * b._21 + a._33 * b._31;
    this._32 = a._31 * b._12 + a._32 * b._22 + a._33 * b._32;
    this._33 = a._31 * b._13 + a._32 * b._23 + a._33 * b._33;
    this._34 = 0;
    this._41 = a._41 * b._11 + a._42 * b._21 + a._43 * b._31 + b._41;
    this._42 = a._41 * b._12 + a._42 * b._22 + a._43 * b._32 + b._42;
    this._43 = a._41 * b._13 + a._42 * b._23 + a._43 * b._33 + b._43;
    this._44 = 1;
  }

  function multiply3x4inline(b: h3d.MatrixImpl, _: h3d.MatrixImpl) {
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

  function multiply(b: h3d.MatrixImpl, _: h3d.MatrixImpl) {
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

  function multiplyValue(_: Float) {
    this._11 = this._11 * v;
    this._12 = this._12 * v;
    this._13 = this._13 * v;
    this._14 = this._14 * v;
    this._21 = this._21 * v;
    this._22 = this._22 * v;
    this._23 = this._23 * v;
    this._24 = this._24 * v;
    this._31 = this._31 * v;
    this._32 = this._32 * v;
    this._33 = this._33 * v;
    this._34 = this._34 * v;
    this._41 = this._41 * v;
    this._42 = this._42 * v;
    this._43 = this._43 * v;
    this._44 = this._44 * v;
  }

  function invert() {
    // initInverse@4176
    this.initInverse(this);
  }

  function getInverse(_: h3d.MatrixImpl): h3d.MatrixImpl {
    if (m == null) {
      m = new h3d.MatrixImpl@649();
    }
    // initInverse@4176
    m.initInverse(this);
    return m;
  }

  function getDeterminant(): Float {
    return this._11 * this._22 * this._33 - this._23 * this._32 + this._12 * this._23 * this._31 - this._21 * this._33 + this._13 * this._21 * this._32 - this._22 * this._31;
  }

  function inverse3x4(_: h3d.MatrixImpl) {
    var m11 = m._11;
    var m12 = m._12;
    var m13 = m._13;
    var m21 = m._21;
    var m22 = m._22;
    var m23 = m._23;
    var m31 = m._31;
    var m32 = m._32;
    var m33 = m._33;
    var m41 = m._41;
    var m42 = m._42;
    var m43 = m._43;
    this._11 = m22 * m33 - m23 * m32;
    this._12 = m13 * m32 - m12 * m33;
    this._13 = m12 * m23 - m13 * m22;
    this._14 = 0;
    this._21 = m23 * m31 - m21 * m33;
    this._22 = m11 * m33 - m13 * m31;
    this._23 = m13 * m21 - m11 * m23;
    this._24 = 0;
    this._31 = m21 * m32 - m22 * m31;
    this._32 = m12 * m31 - m11 * m32;
    this._33 = m11 * m22 - m12 * m21;
    this._34 = 0;
    this._41 = -m21 * m32 * m43 + m21 * m33 * m42 + m31 * m22 * m43 - m31 * m23 * m42 - m41 * m22 * m33 + m41 * m23 * m32;
    this._42 = m11 * m32 * m43 - m11 * m33 * m42 - m31 * m12 * m43 + m31 * m13 * m42 + m41 * m12 * m33 - m41 * m13 * m32;
    this._43 = -m11 * m22 * m43 + m11 * m23 * m42 + m21 * m12 * m43 - m21 * m13 * m42 - m41 * m12 * m23 + m41 * m13 * m22;
    this._44 = m11 * m22 * m33 - m11 * m23 * m32 - m21 * m12 * m33 + m21 * m13 * m32 + m31 * m12 * m23 - m31 * m13 * m22;
    this._44 = 1;
    var det = m11 * this._11 + m12 * this._21 + m13 * this._31;
    // zero@4146
    this.zero();
    var invDet = 1 / reg16;
    this._11 = this._11 * invDet;
    this._12 = this._12 * invDet;
    this._13 = this._13 * invDet;
    this._21 = this._21 * invDet;
    this._22 = this._22 * invDet;
    this._23 = this._23 * invDet;
    this._31 = this._31 * invDet;
    this._32 = this._32 * invDet;
    this._33 = this._33 * invDet;
    this._41 = this._41 * invDet;
    this._42 = this._42 * invDet;
    this._43 = this._43 * invDet;
  }

  function initInverse(_: h3d.MatrixImpl) {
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
    // zero@4146
    this.zero();
    det = 1 / reg20;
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

  function initInverse3x3(_: h3d.MatrixImpl) {
    var m11 = m._11;
    var m12 = m._12;
    var m13 = m._13;
    var m21 = m._21;
    var m22 = m._22;
    var m23 = m._23;
    var m31 = m._31;
    var m32 = m._32;
    var m33 = m._33;
    this._11 = m22 * m33 - m32 * m23;
    this._12 = -m12 * m33 + m32 * m13;
    this._13 = m12 * m23 - m22 * m13;
    this._21 = -m21 * m33 + m31 * m23;
    this._22 = m11 * m33 - m31 * m13;
    this._23 = -m11 * m23 + m21 * m13;
    this._31 = m21 * m32 - m31 * m22;
    this._32 = -m11 * m32 + m31 * m12;
    this._33 = m11 * m22 - m21 * m12;
    var det = m11 * this._11 + m12 * this._21 + m13 * this._31;
    // zero@4146
    this.zero();
    det = 1 / reg13;
    this._11 = this._11 * det;
    this._12 = this._12 * det;
    this._13 = this._13 * det;
    this._14 = 0;
    this._21 = this._21 * det;
    this._22 = this._22 * det;
    this._23 = this._23 * det;
    this._24 = 0;
    this._31 = this._31 * det;
    this._32 = this._32 * det;
    this._33 = this._33 * det;
    this._34 = 0;
    this._41 = 0;
    this._42 = 0;
    this._43 = 0;
    this._44 = 1;
  }

  function front(): h3d.VectorImpl {
    var v = new h3d.VectorImpl@664(this._11, this._12, this._13);
    // math_sqrt@15808
    v.x = v.x * 1 / math_sqrt(0);
    v.y = v.y * 1 / math_sqrt(0);
    v.z = v.z * 1 / math_sqrt(0);
    return v;
  }

  function right(): h3d.VectorImpl {
    var v = new h3d.VectorImpl@664(this._21, this._22, this._23);
    // math_sqrt@15808
    v.x = v.x * 1 / math_sqrt(0);
    v.y = v.y * 1 / math_sqrt(0);
    v.z = v.z * 1 / math_sqrt(0);
    return v;
  }

  function up(): h3d.VectorImpl {
    var v = new h3d.VectorImpl@664(this._31, this._32, this._33);
    // math_sqrt@15808
    v.x = v.x * 1 / math_sqrt(0);
    v.y = v.y * 1 / math_sqrt(0);
    v.z = v.z * 1 / math_sqrt(0);
    return v;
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

  function clone(): h3d.MatrixImpl {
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

  function load(_: h3d.MatrixImpl) {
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

  function loadValues(_: hl.types.ArrayBytes_Float) {
    if (a.length <= 0) {
    }
    this._11 = a.bytes[0 << 3];
    if (a.length <= 1) {
    }
    this._12 = a.bytes[1 << 3];
    if (a.length <= 2) {
    }
    this._13 = a.bytes[2 << 3];
    if (a.length <= 3) {
    }
    this._14 = a.bytes[3 << 3];
    if (a.length <= 4) {
    }
    this._21 = a.bytes[4 << 3];
    if (a.length <= 5) {
    }
    this._22 = a.bytes[5 << 3];
    if (a.length <= 6) {
    }
    this._23 = a.bytes[6 << 3];
    if (a.length <= 7) {
    }
    this._24 = a.bytes[7 << 3];
    if (a.length <= 8) {
    }
    this._31 = a.bytes[8 << 3];
    if (a.length <= 9) {
    }
    this._32 = a.bytes[9 << 3];
    if (a.length <= 10) {
    }
    this._33 = a.bytes[10 << 3];
    if (a.length <= 11) {
    }
    this._34 = a.bytes[11 << 3];
    if (a.length <= 12) {
    }
    this._41 = a.bytes[12 << 3];
    if (a.length <= 13) {
    }
    this._42 = a.bytes[13 << 3];
    if (a.length <= 14) {
    }
    this._43 = a.bytes[14 << 3];
    if (a.length <= 15) {
    }
    this._44 = a.bytes[15 << 3];
  }

  function getFloats(): hl.types.ArrayBytes_Float {
    // alloc_bytes@14396
    alloc_bytes(128)[0 << 3] = this._11;
    0++;
    alloc_bytes(128)[0 << 3] = this._12;
    0++;
    alloc_bytes(128)[0 << 3] = this._13;
    0++;
    alloc_bytes(128)[0 << 3] = this._14;
    0++;
    alloc_bytes(128)[0 << 3] = this._21;
    0++;
    alloc_bytes(128)[0 << 3] = this._22;
    0++;
    alloc_bytes(128)[0 << 3] = this._23;
    0++;
    alloc_bytes(128)[0 << 3] = this._24;
    0++;
    alloc_bytes(128)[0 << 3] = this._31;
    0++;
    alloc_bytes(128)[0 << 3] = this._32;
    0++;
    alloc_bytes(128)[0 << 3] = this._33;
    0++;
    alloc_bytes(128)[0 << 3] = this._34;
    0++;
    alloc_bytes(128)[0 << 3] = this._41;
    0++;
    alloc_bytes(128)[0 << 3] = this._42;
    0++;
    alloc_bytes(128)[0 << 3] = this._43;
    0++;
    alloc_bytes(128)[0 << 3] = this._44;
    0++;
    // allocF64@57
    return allocF64(alloc_bytes(128), 16);
  }

  function getDirection(): h3d.VectorImpl {
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(this);
    // normalize@4350
    q.normalize();
    return new h3d.VectorImpl@664(1 - 2 * q.y * q.y + q.z * q.z, 2 * q.x * q.y + q.z * q.w, 2 * q.x * q.z - q.y * q.w);
  }

  function getEulerAngles(): h3d.VectorImpl {
    // clone@4182
    var m = this.clone();
    var s.x = 0;
    var s.y = 0;
    var s.z = 0;
    // math_sqrt@15808
    s.x = math_sqrt(this._11 * this._11 + this._12 * this._12 + this._13 * this._13);
    // math_sqrt@15808
    s.y = math_sqrt(this._21 * this._21 + this._22 * this._22 + this._23 * this._23);
    // math_sqrt@15808
    s.z = math_sqrt(this._31 * this._31 + this._32 * this._32 + this._33 * this._33);
    s.x = s.x * -1;
    s.y = s.y * -1;
    s.z = s.z * -1;
    // prependScale@4167
    m.prependScale(1 / s.x, 1 / s.y, 1 / s.z);
    // math_sqrt@15808
    var cy = math_sqrt(m._11 * m._11 + m._12 * m._12);
    var v1 = new h3d.VectorImpl@664(m._23, -m._13, m._12);
    var v2 = new h3d.VectorImpl@664(-m._23, -m._13, -m._12);
    return v1;
    return v2;
    return new h3d.VectorImpl@664(-m._32, -m._13, 0);
  }

  function toString(): <none> {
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
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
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
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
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
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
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
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // __add__@21
    return "MAT=[
" + "  [ " + __alloc__(ftos(fmt(this._11), [missing expr]), [missing expr]) + ", " + __alloc__(ftos(fmt(this._12), [missing expr]), [missing expr]) + ", " + __alloc__(ftos(fmt(this._13), [missing expr]), [missing expr]) + ", " + __alloc__(ftos(fmt(this._14), [missing expr]), [missing expr]) + " ]
" + "  [ " + __alloc__(ftos(fmt(this._21), [missing expr]), [missing expr]) + ", " + __alloc__(ftos(fmt(this._22), [missing expr]), [missing expr]) + ", " + __alloc__(ftos(fmt(this._23), [missing expr]), [missing expr]) + ", " + __alloc__(ftos(fmt(this._24), [missing expr]), [missing expr]) + " ]
" + "  [ " + __alloc__(ftos(fmt(this._31), [missing expr]), [missing expr]) + ", " + __alloc__(ftos(fmt(this._32), [missing expr]), [missing expr]) + ", " + __alloc__(ftos(fmt(this._33), [missing expr]), [missing expr]) + ", " + __alloc__(ftos(fmt(this._34), [missing expr]), [missing expr]) + " ]
" + "  [ " + __alloc__(ftos(fmt(this._41), [missing expr]), [missing expr]) + ", " + __alloc__(ftos(fmt(this._42), [missing expr]), [missing expr]) + ", " + __alloc__(ftos(fmt(this._43), [missing expr]), [missing expr]) + ", " + __alloc__(ftos(fmt(this._44), [missing expr]), [missing expr]) + " ]
" + "]";
  }

  function colorHue(_: Float) {
    if (hue == 0) {
      return;
    }
    // math_cos@16700
    var cosA = math_cos(-hue);
    // math_sin@16701
    var sinA = math_sin(-hue);
    var ch = 1 - cosA / 3;
    var tmp = h3d.$MatrixImpl.tmp;
    tmp._11 = cosA + ch;
    tmp._12 = ch - 0.5773502691896257 * sinA;
    tmp._13 = ch + 0.5773502691896257 * sinA;
    tmp._21 = ch + 0.5773502691896257 * sinA;
    tmp._22 = cosA + ch;
    tmp._23 = ch - 0.5773502691896257 * sinA;
    tmp._31 = ch - 0.5773502691896257 * sinA;
    tmp._32 = ch + 0.5773502691896257 * sinA;
    tmp._33 = cosA + ch;
    tmp._34 = 0;
    tmp._41 = 0;
    tmp._42 = 0;
    tmp._43 = 0;
    // multiply3x4@4168
    this.multiply3x4(this, tmp);
  }

  function colorSaturate(_: Float) {
    var ins = 1 - sat + 1;
    var r = ins * 0.212671;
    var g = ins * 0.71516;
    var b = ins * 0.072169;
    var tmp = h3d.$MatrixImpl.tmp;
    tmp._11 = r + sat + 1;
    tmp._12 = r;
    tmp._13 = r;
    tmp._21 = g;
    tmp._22 = g + sat + 1;
    tmp._23 = g;
    tmp._31 = b;
    tmp._32 = b;
    tmp._33 = b + sat + 1;
    tmp._41 = 0;
    tmp._42 = 0;
    tmp._43 = 0;
    // multiply3x4@4168
    this.multiply3x4(this, tmp);
  }

  function colorContrast(_: Float) {
    var tmp = h3d.$MatrixImpl.tmp;
    var v = contrast + 1;
    tmp._11 = v;
    tmp._12 = 0;
    tmp._13 = 0;
    tmp._21 = 0;
    tmp._22 = v;
    tmp._23 = 0;
    tmp._31 = 0;
    tmp._32 = 0;
    tmp._33 = v;
    tmp._41 = -contrast * 0.5;
    tmp._42 = -contrast * 0.5;
    tmp._43 = -contrast * 0.5;
    // multiply3x4@4168
    this.multiply3x4(this, tmp);
  }

  function colorLightness(_: Float) {
    this._41 = this._41 + lightness;
    this._42 = this._42 + lightness;
    this._43 = this._43 + lightness;
  }

  function colorGain(alpha: Int, _: Float) {
    var tmp = h3d.$MatrixImpl.tmp;
    tmp._11 = 1 - alpha;
    tmp._12 = 0;
    tmp._13 = 0;
    tmp._21 = 0;
    tmp._22 = 1 - alpha;
    tmp._23 = 0;
    tmp._31 = 0;
    tmp._32 = 0;
    tmp._33 = 1 - alpha;
    tmp._41 = color >> 16 && 255 / 255 * alpha;
    tmp._42 = color >> 8 && 255 / 255 * alpha;
    tmp._43 = color && 255 / 255 * alpha;
    // multiply3x4@4168
    this.multiply3x4(this, tmp);
  }

  function colorBits(blend: Int, _: Float) {
    var t11 = 0;
    var t12 = 0;
    var t13 = 0;
    var t21 = 0;
    var t22 = 0;
    var t23 = 0;
    var t31 = 0;
    var t32 = 0;
    var t33 = 0;
    if (bits && 1 == 1) {
      t11 = 1;
    }
    var c = bits >> 1;
    if (c && 1 == 1) {
      t12 = 1;
    }
    c = c >> 1;
    if (c && 1 == 1) {
      t13 = 1;
    }
    c = c >> 1;
    if (c && 1 == 1) {
      t21 = 1;
    }
    c = c >> 1;
    if (c && 1 == 1) {
      t22 = 1;
    }
    c = c >> 1;
    if (c && 1 == 1) {
      t23 = 1;
    }
    c = c >> 1;
    if (c && 1 == 1) {
      t31 = 1;
    }
    c = c >> 1;
    if (c && 1 == 1) {
      t32 = 1;
    }
    c = c >> 1;
    if (c && 1 == 1) {
      t33 = 1;
    }
    c = c >> 1;
    var r = t11 + t21 + t31;
    var g = t12 + t22 + t32;
    var b = t13 + t23 + t33;
    t11 = t11 / r;
    t21 = t21 / r;
    t31 = t31 / r;
    t12 = t12 / g;
    t22 = t22 / g;
    t32 = t32 / g;
    t13 = t13 / b;
    t23 = t23 / b;
    t33 = t33 / b;
    var b11 = this._11 * t11 + this._12 * t21 + this._13 * t31;
    var b12 = this._11 * t12 + this._12 * t22 + this._13 * t32;
    var b13 = this._11 * t13 + this._12 * t23 + this._13 * t33;
    var b21 = this._21 * t11 + this._22 * t21 + this._23 * t31;
    var b22 = this._21 * t12 + this._22 * t22 + this._23 * t32;
    var b23 = this._21 * t13 + this._22 * t23 + this._23 * t33;
    var b31 = this._31 * t11 + this._32 * t21 + this._33 * t31;
    var b32 = this._31 * t12 + this._32 * t22 + this._33 * t32;
    var b33 = this._31 * t13 + this._32 * t23 + this._33 * t33;
    var k = 1 - blend;
    this._11 = this._11 * k + b11 * blend;
    this._12 = this._12 * k + b12 * blend;
    this._13 = this._13 * k + b13 * blend;
    this._21 = this._21 * k + b21 * blend;
    this._22 = this._22 * k + b22 * blend;
    this._23 = this._23 * k + b23 * blend;
    this._31 = this._31 * k + b31 * blend;
    this._32 = this._32 * k + b32 * blend;
    this._33 = this._33 * k + b33 * blend;
  }

  function colorAdd(_: Int) {
    this._41 = this._41 + c >> 16 && 255 / 255;
    this._42 = this._42 + c >> 8 && 255 / 255;
    this._43 = this._43 + c && 255 / 255;
  }

  function colorSet(alpha: Int, _: other) {
    alpha = if (alpha == null) {
      1;
    } else {
      alpha;
    };
    // zero@4146
    this.zero();
    this._44 = alpha;
    this._41 = this._41 + c >> 16 && 255 / 255;
    this._42 = this._42 + c >> 8 && 255 / 255;
    this._43 = this._43 + c && 255 / 255;
  }

  function adjustColor(_: other) {
    if (col.hue != null) {
      // colorHue@4189
      this.colorHue(col.hue);
    }
    if (col.saturation != null) {
      // colorSaturate@4190
      this.colorSaturate(col.saturation);
    }
    if (col.contrast != null) {
      // colorContrast@4191
      this.colorContrast(col.contrast);
    }
    if (col.lightness != null) {
      // colorLightness@4192
      this.colorLightness(col.lightness);
    }
    if (col.gain != null) {
      // colorGain@4193
      this.colorGain(col.gain.color, col.gain.alpha);
    }
  }

  function toMatrix2D(_: h2d.col.Matrix): h2d.col.Matrix {
    if (m == null) {
      m = new h2d.col.Matrix@1353();
    }
    m.a = this._11;
    m.b = this._12;
    m.c = this._21;
    m.d = this._22;
    m.x = this._41;
    m.y = this._42;
    return m;
  }

  function decomposeMatrix(_: h3d.MatrixImpl) {
    // load@4183
    this.load(inMatrix);
    var scale.x = 0;
    var scale.y = 0;
    var scale.z = 0;
    // math_sqrt@15808
    scale.x = math_sqrt(this._11 * this._11 + this._12 * this._12 + this._13 * this._13);
    // math_sqrt@15808
    scale.y = math_sqrt(this._21 * this._21 + this._22 * this._22 + this._23 * this._23);
    // math_sqrt@15808
    scale.z = math_sqrt(this._31 * this._31 + this._32 * this._32 + this._33 * this._33);
    scale.x = scale.x * -1;
    scale.y = scale.y * -1;
    scale.z = scale.z * -1;
    // prependScale@4167
    this.prependScale(1 / scale.x, 1 / scale.y, 1 / scale.z);
    var quat.x = 0;
    var quat.y = 0;
    var quat.z = 0;
    var quat.w = 1;
    // math_sqrt@15808
    quat.x = this._23 - this._32 * 1 / math_sqrt(this._11 + this._22 + this._33 + 1) * 2;
    quat.y = this._31 - this._13 * 1 / math_sqrt(this._11 + this._22 + this._33 + 1) * 2;
    quat.z = this._12 - this._21 * 1 / math_sqrt(this._11 + this._22 + this._33 + 1) * 2;
    quat.w = 0.25 * math_sqrt(this._11 + this._22 + this._33 + 1) * 2;
    // math_sqrt@15808
    quat.x = 0.25 * math_sqrt(1 + this._11 - this._22 - this._33) * 2;
    quat.y = this._21 + this._12 * 1 / math_sqrt(1 + this._11 - this._22 - this._33) * 2;
    quat.z = this._31 + this._13 * 1 / math_sqrt(1 + this._11 - this._22 - this._33) * 2;
    quat.w = this._23 - this._32 * 1 / math_sqrt(1 + this._11 - this._22 - this._33) * 2;
    // math_sqrt@15808
    quat.x = this._21 + this._12 * 1 / math_sqrt(1 + this._22 - this._11 - this._33) * 2;
    quat.y = 0.25 * math_sqrt(1 + this._22 - this._11 - this._33) * 2;
    quat.z = this._32 + this._23 * 1 / math_sqrt(1 + this._22 - this._11 - this._33) * 2;
    quat.w = this._31 - this._13 * 1 / math_sqrt(1 + this._22 - this._11 - this._33) * 2;
    // math_sqrt@15808
    quat.x = this._31 + this._13 * 1 / math_sqrt(1 + this._33 - this._11 - this._22) * 2;
    quat.y = this._32 + this._23 * 1 / math_sqrt(1 + this._33 - this._11 - this._22) * 2;
    quat.z = 0.25 * math_sqrt(1 + this._33 - this._11 - this._22) * 2;
    quat.w = this._12 - this._21 * 1 / math_sqrt(1 + this._33 - this._11 - this._22) * 2;
    this._11 = scale.x;
    this._12 = quat.x;
    this._13 = quat.y;
    this._14 = 0;
    this._21 = quat.z;
    this._22 = scale.y;
    this._23 = quat.w;
    this._24 = 0;
    this._31 = 0;
    this._32 = 0;
    this._33 = scale.z;
    this._34 = 0;
    this._41 = inMatrix._41;
    this._42 = inMatrix._42;
    this._43 = inMatrix._43;
    this._44 = 1;
  }

  function recomposeMatrix(_: h3d.MatrixImpl) {
    var _this._11 = inMatrix._11;
    var _this._12 = inMatrix._12;
    var _this._13 = inMatrix._13;
    var _this._14 = inMatrix._14;
    var _this._21 = inMatrix._21;
    var _this._22 = inMatrix._22;
    var _this._23 = inMatrix._23;
    var _this._24 = inMatrix._24;
    var _this._31 = inMatrix._31;
    var _this._32 = inMatrix._32;
    var _this._33 = inMatrix._33;
    var _this._34 = inMatrix._34;
    var _this._41 = inMatrix._41;
    var _this._42 = inMatrix._42;
    var _this._43 = inMatrix._43;
    var _this._44 = inMatrix._44;
    var quat.x = inMatrix._12;
    var quat.y = inMatrix._13;
    var quat.z = inMatrix._21;
    var quat.w = inMatrix._23;
    if (reg5 == null) {
    }
    new h3d.MatrixImpl@649()._11 = 1 - 2 * quat.y * quat.y + quat.z * quat.z;
    new h3d.MatrixImpl@649()._12 = 2 * quat.x * quat.y + quat.z * quat.w;
    new h3d.MatrixImpl@649()._13 = 2 * quat.x * quat.z - quat.y * quat.w;
    new h3d.MatrixImpl@649()._14 = 0;
    new h3d.MatrixImpl@649()._21 = 2 * quat.x * quat.y - quat.z * quat.w;
    new h3d.MatrixImpl@649()._22 = 1 - 2 * quat.x * quat.x + quat.z * quat.z;
    new h3d.MatrixImpl@649()._23 = 2 * quat.y * quat.z + quat.x * quat.w;
    new h3d.MatrixImpl@649()._24 = 0;
    new h3d.MatrixImpl@649()._31 = 2 * quat.x * quat.z + quat.y * quat.w;
    new h3d.MatrixImpl@649()._32 = 2 * quat.y * quat.z - quat.x * quat.w;
    new h3d.MatrixImpl@649()._33 = 1 - 2 * quat.x * quat.x + quat.y * quat.y;
    new h3d.MatrixImpl@649()._34 = 0;
    new h3d.MatrixImpl@649()._41 = 0;
    new h3d.MatrixImpl@649()._42 = 0;
    new h3d.MatrixImpl@649()._43 = 0;
    new h3d.MatrixImpl@649()._44 = 1;
    reg5._11 = reg5._11 * _this._11;
    reg5._12 = reg5._12 * _this._11;
    reg5._13 = reg5._13 * _this._11;
    reg5._21 = reg5._21 * _this._22;
    reg5._22 = reg5._22 * _this._22;
    reg5._23 = reg5._23 * _this._22;
    reg5._31 = reg5._31 * _this._33;
    reg5._32 = reg5._32 * _this._33;
    reg5._33 = reg5._33 * _this._33;
    this._41 = _this._41;
    this._42 = _this._42;
    this._43 = _this._43;
    this._14 = _this._14;
    this._24 = _this._24;
    this._34 = _this._34;
  }

  function __string(): hl.Bytes {
    // toString@4188
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class h3d.$MatrixImpl extends hl.Class {
  var tmp: h3d.MatrixImpl;
  var lumR: Float;
  var lumG: Float;
  var lumB: Float;
  var SQ13: Float;

  dynamic function __constructor__() {}
}

class h3d._Matrix.$Matrix_Impl_ extends hl.Class {
  var IDENTITY_DECOMPOSED: h3d.MatrixImpl;

  dynamic function L(): h3d.MatrixImpl {
    var m = new h3d.MatrixImpl@649();
    // loadValues@4184
    m.loadValues(a);
    return m;
  }

  dynamic function _hx_new(): h3d.MatrixImpl {
    return new h3d.MatrixImpl@649();
  }

  dynamic function S(y: other, z: other): h3d.MatrixImpl {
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
    var m = new h3d.MatrixImpl@649();
    // initScale@4154
    m.initScale(x, y, z);
    return m;
  }

  dynamic function lookAtX(up: h3d.VectorImpl, m: h3d.MatrixImpl): h3d.MatrixImpl {
    if (up == null) {
      up = new h3d.VectorImpl@664(0, 0, 1);
    }
    if (m == null) {
      m = new h3d.MatrixImpl@649();
    }
    // math_sqrt@15808
    // math_sqrt@15808
    m._11 = reg23;
    m._12 = reg21;
    m._13 = reg22;
    m._14 = 0;
    m._21 = dir.y * 1 / math_sqrt(0);
    m._22 = dir.z * 1 / math_sqrt(0);
    m._23 = dir.x * 1 / math_sqrt(0);
    m._24 = 0;
    m._31 = reg21 * dir.x * 1 / math_sqrt(0) - reg22 * dir.z * 1 / math_sqrt(0);
    m._32 = reg22 * dir.y * 1 / math_sqrt(0) - reg23 * dir.x * 1 / math_sqrt(0);
    m._33 = reg23 * dir.z * 1 / math_sqrt(0) - reg21 * dir.y * 1 / math_sqrt(0);
    m._34 = 0;
    m._41 = 0;
    m._42 = 0;
    m._43 = 0;
    m._44 = 1;
    return m;
  }

  dynamic function multiplied(m: h3d.MatrixImpl): h3d.MatrixImpl {
    var mout = new h3d.MatrixImpl@649();
    // multiply@4170
    mout.multiply(this, m);
    return mout;
  }

  dynamic function T(y: other, z: other): h3d.MatrixImpl {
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
    var m = new h3d.MatrixImpl@649();
    // initTranslation@4153
    m.initTranslation(x, y, z);
    return m;
  }

  dynamic function R(y: Float, z: Float): h3d.MatrixImpl {
    var m = new h3d.MatrixImpl@649();
    // initRotation@4156
    m.initRotation(x, y, z);
    return m;
  }

  dynamic function lookAtXInline(up: h3d.VectorImpl, m: h3d.MatrixImpl): h3d.MatrixImpl {
    // math_sqrt@15808
    var _this.x = dir.x * 1 / math_sqrt(0);
    var _this.y = dir.y * 1 / math_sqrt(0);
    var _this.z = dir.z * 1 / math_sqrt(0);
    // math_sqrt@15808
    _this.x = up.y * _this.z - up.z * _this.y * 1 / math_sqrt(0);
    _this.y = up.z * _this.x - up.x * _this.z * 1 / math_sqrt(0);
    _this.z = up.x * _this.y - up.y * _this.x * 1 / math_sqrt(0);
    _this.x = _this.y;
    _this.y = _this.z;
    _this.z = _this.x;
    var az.x = _this.x * _this.z - _this.y * _this.y;
    var az.y = _this.y * _this.x - _this.z * _this.z;
    var az.z = _this.z * _this.y - _this.x * _this.x;
    m._11 = _this.z;
    m._12 = _this.x;
    m._13 = _this.y;
    m._14 = 0;
    m._21 = _this.x;
    m._22 = _this.y;
    m._23 = _this.z;
    m._24 = 0;
    m._31 = az.x;
    m._32 = az.y;
    m._33 = az.z;
    m._34 = 0;
    m._41 = 0;
    m._42 = 0;
    m._43 = 0;
    m._44 = 1;
    return m;
  }

  dynamic function I(): h3d.MatrixImpl {
    var m = new h3d.MatrixImpl@649();
    // identity@4147
    m.identity();
    return m;
  }
}

