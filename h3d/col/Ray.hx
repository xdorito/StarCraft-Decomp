// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.col.$Ray extends hl.Class {

  dynamic function fromPoints(p2: h3d.VectorImpl): h3d.col.Ray {
    var r = new h3d.col.Ray@1406();
    r.px = p1.x;
    r.py = p1.y;
    r.pz = p1.z;
    r.lx = p2.x - p1.x;
    r.ly = p2.y - p1.y;
    r.lz = p2.z - p1.z;
    // normalize@7425
    r.normalize();
    return r;
  }

  dynamic function __constructor__() {}

  dynamic function fromValues(y: Float, z: Float, dx: Float, dy: Float, dz: Float): h3d.col.Ray {
    var r = new h3d.col.Ray@1406();
    r.px = x;
    r.py = y;
    r.pz = z;
    r.lx = dx;
    r.ly = dy;
    r.lz = dz;
    // normalize@7425
    r.normalize();
    return r;
  }
}

class h3d.col.Ray {
  var px: Float;
  var py: Float;
  var pz: Float;
  var lx: Float;
  var ly: Float;
  var lz: Float;

  static function fromPoints(p1: h3d.VectorImpl, p2: h3d.VectorImpl): h3d.col.Ray {
    var r = new h3d.col.Ray@1406();
    r.px = p1.x;
    r.py = p1.y;
    r.pz = p1.z;
    r.lx = p2.x - p1.x;
    r.ly = p2.y - p1.y;
    r.lz = p2.z - p1.z;
    // normalize@7425
    r.normalize();
    return r;
  }

  static function __constructor__(_: h3d.col.Ray) {}

  static function fromValues(x: Float, y: Float, z: Float, dx: Float, dy: Float, dz: Float): h3d.col.Ray {
    var r = new h3d.col.Ray@1406();
    r.px = x;
    r.py = y;
    r.pz = z;
    r.lx = dx;
    r.ly = dy;
    r.lz = dz;
    // normalize@7425
    r.normalize();
    return r;
  }

  function clone(): h3d.col.Ray {
    var r = new h3d.col.Ray@1406();
    r.px = this.px;
    r.py = this.py;
    r.pz = this.pz;
    r.lx = this.lx;
    r.ly = this.ly;
    r.lz = this.lz;
    return r;
  }

  function load(_: h3d.col.Ray) {
    this.px = r.px;
    this.py = r.py;
    this.pz = r.pz;
    this.lx = r.lx;
    this.ly = r.ly;
    this.lz = r.lz;
  }

  function normalize() {
    var l = this.lx * this.lx + this.ly * this.ly + this.lz * this.lz;
    if (l == 1) {
      return;
    }
    l = 0;
    // math_sqrt@15808
    l = 1 / math_sqrt(l);
    this.lx = this.lx * l;
    this.ly = this.ly * l;
    this.lz = this.lz * l;
  }

  function transform(_: h3d.MatrixImpl) {
    var p.x = this.px;
    var p.y = this.py;
    var p.z = this.pz;
    p.x = p.x * m._11 + p.y * m._21 + p.z * m._31 + m._41;
    p.y = p.x * m._12 + p.y * m._22 + p.z * m._32 + m._42;
    p.z = p.x * m._13 + p.y * m._23 + p.z * m._33 + m._43;
    this.px = p.x;
    this.py = p.y;
    this.pz = p.z;
    var _this.x = this.lx;
    var _this.y = this.ly;
    var _this.z = this.lz;
    _this.x = _this.x * m._11 + _this.y * m._21 + _this.z * m._31;
    _this.y = _this.x * m._12 + _this.y * m._22 + _this.z * m._32;
    _this.z = _this.x * m._13 + _this.y * m._23 + _this.z * m._33;
    this.lx = _this.x;
    this.ly = _this.y;
    this.lz = _this.z;
    // normalize@7425
    this.normalize();
  }

  function getPos(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.px, this.py, this.pz);
  }

  function getDir(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.lx, this.ly, this.lz);
  }

  function getPoint(_: Float): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.px + distance * this.lx, this.py + distance * this.ly, this.pz + distance * this.lz);
  }

  function toString(): <none> {
    // string@388
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    return "Ray{" + string(new h3d.VectorImpl@664(this.px, this.py, this.pz)) + "," + string(new h3d.VectorImpl@664(this.lx, this.ly, this.lz)) + "}";
  }

  function distance(_: h3d.col.Plane): Float {
    var d = this.lx * p.nx + this.ly * p.ny + this.lz * p.nz;
    var nd = p.d - this.px * p.nx + this.py * p.ny + this.pz * p.nz;
    return 0;
    return -1;
    return reg4 / reg4;
  }

  function intersect(_: h3d.col.Plane): h3d.VectorImpl {
    var d = this.lx * p.nx + this.ly * p.ny + this.lz * p.nz;
    var nd = p.d - this.px * p.nx + this.py * p.ny + this.pz * p.nz;
    return new h3d.VectorImpl@664(this.px, this.py, this.pz);
    return null;
    var k = reg4 / reg4;
    return new h3d.VectorImpl@664(this.px + this.lx * k, this.py + this.ly * k, this.pz + this.lz * k);
  }

  function collideFrustum(_: h3d.MatrixImpl): Bool {
    var _this.x = this.px;
    var _this.y = this.py;
    var _this.z = this.pz;
    _this.x = _this.x * mvp._11 + _this.y * mvp._21 + _this.z * mvp._31 + mvp._41 * 1 / _this.x * mvp._14 + _this.y * mvp._24 + _this.z * mvp._34 + mvp._44;
    _this.y = _this.x * mvp._12 + _this.y * mvp._22 + _this.z * mvp._32 + mvp._42 * 1 / _this.x * mvp._14 + _this.y * mvp._24 + _this.z * mvp._34 + mvp._44;
    _this.z = _this.x * mvp._13 + _this.y * mvp._23 + _this.z * mvp._33 + mvp._43 * 1 / _this.x * mvp._14 + _this.y * mvp._24 + _this.z * mvp._34 + mvp._44;
    _this.x = this.px + this.lx;
    _this.y = this.py + this.ly;
    _this.z = this.pz + this.lz;
    _this.x = _this.x * mvp._11 + _this.y * mvp._21 + _this.z * mvp._31 + mvp._41 * 1 / _this.x * mvp._14 + _this.y * mvp._24 + _this.z * mvp._34 + mvp._44;
    _this.y = _this.x * mvp._12 + _this.y * mvp._22 + _this.z * mvp._32 + mvp._42 * 1 / _this.x * mvp._14 + _this.y * mvp._24 + _this.z * mvp._34 + mvp._44;
    _this.z = _this.x * mvp._13 + _this.y * mvp._23 + _this.z * mvp._33 + mvp._43 * 1 / _this.x * mvp._14 + _this.y * mvp._24 + _this.z * mvp._34 + mvp._44;
    var lx = _this.x - _this.x;
    var ly = _this.y - _this.y;
    var lz = _this.z - _this.z;
    var dx = 1 / lx;
    var dy = 1 / ly;
    var dz = 1 / lz;
    var t1 = -1 - _this.x * dx;
    var t2 = 1 - _this.x * dx;
    var t3 = -1 - _this.y * dy;
    var t4 = 1 - _this.y * dy;
    var t5 = 0 - _this.z * dz;
    var t6 = 1 - _this.z * dz;
    var tmin = t5;
    tmin = t1;
    var tmax = reg23;
    tmax = reg20;
    if (0 <= tmax) {
    }
    if (tmin <= tmax) {
    }
    return !true;
  }

  function collide(_: h3d.col.Bounds): Bool {
    var dx = 1 / this.lx;
    var dy = 1 / this.ly;
    var dz = 1 / this.lz;
    var t1 = b.xMin - this.px * dx;
    var t2 = b.xMax - this.px * dx;
    var t3 = b.yMin - this.py * dy;
    var t4 = b.yMax - this.py * dy;
    var t5 = b.zMin - this.pz * dz;
    var t6 = b.zMax - this.pz * dz;
    var tmin = t5;
    tmin = t1;
    var tmax = reg14;
    tmax = reg11;
    return false;
    return false;
    return true;
  }

  function __string(): hl.Bytes {
    // toString@7430
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

