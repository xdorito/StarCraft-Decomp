// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.col.$Plane extends hl.Class {

  dynamic function fromNormalPoint(p: h3d.VectorImpl): h3d.col.Plane {
    return new h3d.col.Plane@665(n.x, n.y, n.z, n.x * p.x + n.y * p.y + n.z * p.z);
  }

  dynamic function frustumBottom(): h3d.col.Plane {
    return new h3d.col.Plane@665(mvp._14 + mvp._12, mvp._24 + mvp._22, mvp._34 + mvp._32, -mvp._44 + mvp._42);
  }

  dynamic function fromPoints(p1: h3d.VectorImpl, p2: h3d.VectorImpl): h3d.col.Plane {
    var _this.x = p1.x - p0.x;
    var _this.y = p1.y - p0.y;
    var _this.z = p1.z - p0.z;
    var d2.x = p2.x - p0.x;
    var d2.y = p2.y - p0.y;
    var d2.z = p2.z - p0.z;
    // math_sqrt@15808
    _this.x = _this.y * d2.z - _this.z * d2.y * 1 / math_sqrt(0);
    _this.y = _this.z * d2.x - _this.x * d2.z * 1 / math_sqrt(0);
    _this.z = _this.x * d2.y - _this.y * d2.x * 1 / math_sqrt(0);
    return new h3d.col.Plane@665(_this.x, _this.y, _this.z, _this.x * p0.x + _this.y * p0.y + _this.z * p0.z);
  }

  dynamic function Y(): h3d.col.Plane {
    v = if (v == null) {
      0;
    } else {
      v;
    };
    return new h3d.col.Plane@665(0, 1, 0, v);
  }

  dynamic function Z(): h3d.col.Plane {
    v = if (v == null) {
      0;
    } else {
      v;
    };
    return new h3d.col.Plane@665(0, 0, 1, v);
  }

  dynamic function __constructor__(ny: Float, nz: Float, d: Float, _: Float) {
    this.nx = nx;
    this.ny = ny;
    this.nz = nz;
    this.d = d;
  }

  dynamic function frustumLeft(): h3d.col.Plane {
    return new h3d.col.Plane@665(mvp._14 + mvp._11, mvp._24 + mvp._21, mvp._34 + mvp._31, -mvp._44 + mvp._41);
  }

  dynamic function frustumTop(): h3d.col.Plane {
    return new h3d.col.Plane@665(mvp._14 - mvp._12, mvp._24 - mvp._22, mvp._34 - mvp._32, mvp._42 - mvp._44);
  }

  dynamic function X(): h3d.col.Plane {
    v = if (v == null) {
      0;
    } else {
      v;
    };
    return new h3d.col.Plane@665(1, 0, 0, v);
  }

  dynamic function frustumNear(): h3d.col.Plane {
    return new h3d.col.Plane@665(mvp._13, mvp._23, mvp._33, -mvp._43);
  }

  dynamic function frustumFar(): h3d.col.Plane {
    return new h3d.col.Plane@665(mvp._14 - mvp._13, mvp._24 - mvp._23, mvp._34 - mvp._33, mvp._43 - mvp._44);
  }

  dynamic function frustumRight(): h3d.col.Plane {
    return new h3d.col.Plane@665(mvp._14 - mvp._11, mvp._24 - mvp._21, mvp._34 - mvp._31, mvp._41 - mvp._44);
  }
}

class h3d.col.Plane {
  var nx: Float;
  var ny: Float;
  var nz: Float;
  var d: Float;

  static function fromNormalPoint(n: h3d.VectorImpl, p: h3d.VectorImpl): h3d.col.Plane {
    return new h3d.col.Plane@665(n.x, n.y, n.z, n.x * p.x + n.y * p.y + n.z * p.z);
  }

  static function frustumBottom(mvp: h3d.MatrixImpl): h3d.col.Plane {
    return new h3d.col.Plane@665(mvp._14 + mvp._12, mvp._24 + mvp._22, mvp._34 + mvp._32, -mvp._44 + mvp._42);
  }

  static function fromPoints(p0: h3d.VectorImpl, p1: h3d.VectorImpl, p2: h3d.VectorImpl): h3d.col.Plane {
    var _this.x = p1.x - p0.x;
    var _this.y = p1.y - p0.y;
    var _this.z = p1.z - p0.z;
    var d2.x = p2.x - p0.x;
    var d2.y = p2.y - p0.y;
    var d2.z = p2.z - p0.z;
    // math_sqrt@15808
    _this.x = _this.y * d2.z - _this.z * d2.y * 1 / math_sqrt(0);
    _this.y = _this.z * d2.x - _this.x * d2.z * 1 / math_sqrt(0);
    _this.z = _this.x * d2.y - _this.y * d2.x * 1 / math_sqrt(0);
    return new h3d.col.Plane@665(_this.x, _this.y, _this.z, _this.x * p0.x + _this.y * p0.y + _this.z * p0.z);
  }

  static function Y(v: other): h3d.col.Plane {
    v = if (v == null) {
      0;
    } else {
      v;
    };
    return new h3d.col.Plane@665(0, 1, 0, v);
  }

  static function Z(v: other): h3d.col.Plane {
    v = if (v == null) {
      0;
    } else {
      v;
    };
    return new h3d.col.Plane@665(0, 0, 1, v);
  }

  static function __constructor__(nx: h3d.col.Plane, ny: Float, nz: Float, d: Float, _: Float) {
    this.nx = nx;
    this.ny = ny;
    this.nz = nz;
    this.d = d;
  }

  static function frustumLeft(mvp: h3d.MatrixImpl): h3d.col.Plane {
    return new h3d.col.Plane@665(mvp._14 + mvp._11, mvp._24 + mvp._21, mvp._34 + mvp._31, -mvp._44 + mvp._41);
  }

  static function frustumTop(mvp: h3d.MatrixImpl): h3d.col.Plane {
    return new h3d.col.Plane@665(mvp._14 - mvp._12, mvp._24 - mvp._22, mvp._34 - mvp._32, mvp._42 - mvp._44);
  }

  static function X(v: other): h3d.col.Plane {
    v = if (v == null) {
      0;
    } else {
      v;
    };
    return new h3d.col.Plane@665(1, 0, 0, v);
  }

  static function frustumNear(mvp: h3d.MatrixImpl): h3d.col.Plane {
    return new h3d.col.Plane@665(mvp._13, mvp._23, mvp._33, -mvp._43);
  }

  static function frustumFar(mvp: h3d.MatrixImpl): h3d.col.Plane {
    return new h3d.col.Plane@665(mvp._14 - mvp._13, mvp._24 - mvp._23, mvp._34 - mvp._33, mvp._43 - mvp._44);
  }

  static function frustumRight(mvp: h3d.MatrixImpl): h3d.col.Plane {
    return new h3d.col.Plane@665(mvp._14 - mvp._11, mvp._24 - mvp._21, mvp._34 - mvp._31, mvp._41 - mvp._44);
  }

  function getNormal(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.nx, this.ny, this.nz);
  }

  function getNormalDistance(): Float {
    return this.d;
  }

  function load(_: h3d.col.Plane) {
    this.nx = p.nx;
    this.ny = p.ny;
    this.nz = p.nz;
    this.d = p.d;
  }

  function transform(_: h3d.MatrixImpl) {
    var m2 = new h3d.MatrixImpl@649();
    // initInverse@4176
    m2.initInverse(m);
    // transpose@4181
    m2.transpose();
    this.nx = this.nx * m2._11 + this.ny * m2._21 + this.nz * m2._31 + -this.d * m2._41;
    this.ny = this.nx * m2._12 + this.ny * m2._22 + this.nz * m2._32 + -this.d * m2._42;
    this.nz = this.nx * m2._13 + this.ny * m2._23 + this.nz * m2._33 + -this.d * m2._43;
    this.d = -this.nx * m2._14 + this.ny * m2._24 + this.nz * m2._34 + -this.d * m2._44;
  }

  function transform3x3(_: h3d.MatrixImpl) {
    var m2 = new h3d.MatrixImpl@649();
    // initInverse3x3@4177
    m2.initInverse3x3(m);
    // transpose@4181
    m2.transpose();
    this.nx = this.nx * m2._11 + this.ny * m2._21 + this.nz * m2._31 + -this.d * m2._41;
    this.ny = this.nx * m2._12 + this.ny * m2._22 + this.nz * m2._32 + -this.d * m2._42;
    this.nz = this.nx * m2._13 + this.ny * m2._23 + this.nz * m2._33 + -this.d * m2._43;
    this.d = -this.nx * m2._14 + this.ny * m2._24 + this.nz * m2._34 + -this.d * m2._44;
  }

  function transformInverseTranspose(_: h3d.MatrixImpl) {
    var v.x = this.nx;
    var v.y = this.ny;
    var v.z = this.nz;
    var v.w = -this.d;
    v.x = v.x * m._11 + v.y * m._21 + v.z * m._31 + v.w * m._41;
    v.y = v.x * m._12 + v.y * m._22 + v.z * m._32 + v.w * m._42;
    v.z = v.x * m._13 + v.y * m._23 + v.z * m._33 + v.w * m._43;
    v.w = v.x * m._14 + v.y * m._24 + v.z * m._34 + v.w * m._44;
    this.nx = v.x;
    this.ny = v.y;
    this.nz = v.z;
    this.d = -v.w;
  }

  function normalize() {
    // math_sqrt@15808
    var len = 1 / math_sqrt(this.nx * this.nx + this.ny * this.ny + this.nz * this.nz);
    this.nx = this.nx * len;
    this.ny = this.ny * len;
    this.nz = this.nz * len;
    this.d = this.d * len;
  }

  function toString(): <none> {
    // string@388
    // __add__@21
    // __add__@21
    // fmt@18094
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    return "Plane{" + string(new h3d.VectorImpl@664(this.nx, this.ny, this.nz)) + "," + __alloc__(ftos(fmt(this.d), [missing expr]), [missing expr]) + "}";
  }

  function distance(_: h3d.VectorImpl): Float {
    return this.nx * p.x + this.ny * p.y + this.nz * p.z - this.d;
  }

  function side(_: h3d.VectorImpl): Bool {
    return false;
  }

  function project(_: h3d.VectorImpl): h3d.VectorImpl {
    var d = this.nx * p.x + this.ny * p.y + this.nz * p.z - this.d;
    return new h3d.VectorImpl@664(p.x - d * this.nx, p.y - d * this.ny, p.z - d * this.nz);
  }

  function projectTo(out: h3d.VectorImpl, _: h3d.VectorImpl) {
    var d = this.nx * p.x + this.ny * p.y + this.nz * p.z - this.d;
    out.x = p.x - d * this.nx;
    out.y = p.y - d * this.ny;
    out.z = p.z - d * this.nz;
  }

  function __string(): hl.Bytes {
    // toString@4220
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

