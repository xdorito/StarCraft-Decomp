// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d._Matrix.Matrix_Impl_ {
  static var IDENTITY_DECOMPOSED: h3d.MatrixImpl;

  static function L(a: hl.types.ArrayBytes_Float): h3d.MatrixImpl {
    var m = new h3d.MatrixImpl@649();
    // loadValues@4184
    m.loadValues(a);
    return m;
  }

  static function _hx_new(): h3d.MatrixImpl {
    return new h3d.MatrixImpl@649();
  }

  static function S(x: other, y: other, z: other): h3d.MatrixImpl {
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

  static function lookAtX(dir: h3d.VectorImpl, up: h3d.VectorImpl, m: h3d.MatrixImpl): h3d.MatrixImpl {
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

  static function multiplied(this: h3d.MatrixImpl, m: h3d.MatrixImpl): h3d.MatrixImpl {
    var mout = new h3d.MatrixImpl@649();
    // multiply@4170
    mout.multiply(this, m);
    return mout;
  }

  static function T(x: other, y: other, z: other): h3d.MatrixImpl {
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

  static function R(x: Float, y: Float, z: Float): h3d.MatrixImpl {
    var m = new h3d.MatrixImpl@649();
    // initRotation@4156
    m.initRotation(x, y, z);
    return m;
  }

  static function lookAtXInline(dir: h3d.VectorImpl, up: h3d.VectorImpl, m: h3d.MatrixImpl): h3d.MatrixImpl {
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

  static function I(): h3d.MatrixImpl {
    var m = new h3d.MatrixImpl@649();
    // identity@4147
    m.identity();
    return m;
  }
}

