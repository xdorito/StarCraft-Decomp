// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.col.$Bounds extends hl.Class {

  dynamic function fromPoints(max: h3d.VectorImpl): h3d.col.Bounds {
    var b = new h3d.col.Bounds@672();
    b.xMin = min.x;
    b.yMin = min.y;
    b.zMin = min.z;
    b.xMax = max.x;
    b.yMax = max.y;
    b.zMax = max.z;
    return b;
  }

  dynamic function fromValues(y: Float, z: Float, dx: Float, dy: Float, dz: Float): h3d.col.Bounds {
    var b = new h3d.col.Bounds@672();
    b.xMin = x;
    b.yMin = y;
    b.zMin = z;
    b.xMax = x + dx;
    b.yMax = y + dy;
    b.zMax = z + dz;
    return b;
  }

  dynamic function __constructor__() {
    this.xMin = 100000000000000000000;
    this.xMax = -100000000000000000000;
    this.yMin = 100000000000000000000;
    this.yMax = -100000000000000000000;
    this.zMin = 100000000000000000000;
    this.zMax = -100000000000000000000;
  }
}

class h3d.col.Bounds extends h3d.col.Collider {
  var xMin: Float;
  var xMax: Float;
  var yMin: Float;
  var yMax: Float;
  var zMin: Float;
  var zMax: Float;

  static function fromPoints(min: h3d.VectorImpl, max: h3d.VectorImpl): h3d.col.Bounds {
    var b = new h3d.col.Bounds@672();
    b.xMin = min.x;
    b.yMin = min.y;
    b.zMin = min.z;
    b.xMax = max.x;
    b.yMax = max.y;
    b.zMax = max.z;
    return b;
  }

  static function fromValues(x: Float, y: Float, z: Float, dx: Float, dy: Float, dz: Float): h3d.col.Bounds {
    var b = new h3d.col.Bounds@672();
    b.xMin = x;
    b.yMin = y;
    b.zMin = z;
    b.xMax = x + dx;
    b.yMax = y + dy;
    b.zMax = z + dz;
    return b;
  }

  static function __constructor__(_: h3d.col.Bounds) {
    this.xMin = 100000000000000000000;
    this.xMax = -100000000000000000000;
    this.yMin = 100000000000000000000;
    this.yMax = -100000000000000000000;
    this.zMin = 100000000000000000000;
    this.zMax = -100000000000000000000;
  }

  function inFrustum(m: h3d.col.Frustum, _: h3d.MatrixImpl): Bool {
    if (m != null) {
      // thrown@23
      throw thrown("Not implemented")
    }
    // hasBounds@4209
    return f.hasBounds(this);
  }

  function inSphere(_: h3d.col.Sphere): Bool {
    var _this.x = s.x;
    var _this.y = s.y;
    var _this.z = s.z;
    var p.x = s.x;
    p.x = this.xMin;
    var p.y = s.y;
    p.y = this.yMin;
    var p.z = s.z;
    p.z = this.zMin;
    return false;
  }

  function testPlane(_: h3d.col.Plane): Float {
    var a = p.nx;
    var b = p.ny;
    var c = p.nz;
    var dd = a * this.xMax + this.xMin + b * this.yMax + this.yMin + c * this.zMax + this.zMin;
    a = -a;
    b = -b;
    c = -c;
    var rr = a * this.xMax - this.xMin + b * this.yMax - this.yMin + c * this.zMax - this.zMin;
    return dd + rr - p.d * 2;
  }

  function rayIntersection(bestMatch: h3d.col.Ray, _: Bool): Float {
    var minTx = this.xMin - r.px / r.lx;
    var minTy = this.yMin - r.py / r.ly;
    var minTz = this.zMin - r.pz / r.lz;
    var maxTx = this.xMax - r.px / r.lx;
    var maxTy = this.yMax - r.py / r.ly;
    var maxTz = this.zMax - r.pz / r.lz;
    var realMinTx = maxTx;
    realMinTx = minTx;
    var realMinTy = maxTy;
    realMinTy = minTy;
    var realMinTz = maxTz;
    realMinTz = minTz;
    var realMaxTx = realMinTx;
    realMaxTx = realMinTx;
    var realMaxTy = realMinTy;
    realMaxTy = realMinTy;
    var realMaxTz = realMinTz;
    realMaxTz = realMinTz;
    var minmax = realMaxTz;
    minmax = realMaxTx;
    var maxmin = realMinTz;
    maxmin = realMinTx;
    return -1;
    return maxmin;
  }

  function inFrustumDetails(checkZ: h3d.MatrixImpl, _: other): Int {
    checkZ = if (checkZ == null) {
      true;
    } else {
      checkZ;
    };
    var ret = 1;
    var p.nx = mvp._14 + mvp._11;
    var p.ny = mvp._24 + mvp._21;
    var p.nz = mvp._34 + mvp._31;
    var p.d = mvp._44 + mvp._41;
    var m = p.nx * this.xMin + p.ny * this.yMin + p.nz * this.zMin;
    return -1;
    var n = p.nx * this.xMax + p.ny * this.yMax + p.nz * this.zMax;
    ret = 0;
    p.nx = mvp._14 - mvp._11;
    p.ny = mvp._24 - mvp._21;
    p.nz = mvp._34 - mvp._31;
    p.d = mvp._44 - mvp._41;
    m = p.nx * this.xMin + p.ny * this.yMin + p.nz * this.zMin;
    return -1;
    n = p.nx * this.xMax + p.ny * this.yMax + p.nz * this.zMax;
    ret = 0;
    p.nx = mvp._14 + mvp._12;
    p.ny = mvp._24 + mvp._22;
    p.nz = mvp._34 + mvp._32;
    p.d = mvp._44 + mvp._42;
    m = p.nx * this.xMin + p.ny * this.yMin + p.nz * this.zMin;
    return -1;
    n = p.nx * this.xMax + p.ny * this.yMax + p.nz * this.zMax;
    ret = 0;
    p.nx = mvp._14 - mvp._12;
    p.ny = mvp._24 - mvp._22;
    p.nz = mvp._34 - mvp._32;
    p.d = mvp._44 - mvp._42;
    m = p.nx * this.xMin + p.ny * this.yMin + p.nz * this.zMin;
    return -1;
    n = p.nx * this.xMax + p.ny * this.yMax + p.nz * this.zMax;
    ret = 0;
    if (checkZ) {
      p.nx = mvp._13;
      p.ny = mvp._23;
      p.nz = mvp._33;
      p.d = mvp._43;
    }
    m = p.nx * this.xMin + p.ny * this.yMin + p.nz * this.zMin;
    return -1;
    n = p.nx * this.xMax + p.ny * this.yMax + p.nz * this.zMax;
    ret = 0;
    p.nx = mvp._14 - mvp._13;
    p.ny = mvp._24 - mvp._23;
    p.nz = mvp._34 - mvp._33;
    p.d = mvp._44 - mvp._43;
    m = p.nx * this.xMin + p.ny * this.yMin + p.nz * this.zMin;
    return -1;
    n = p.nx * this.xMax + p.ny * this.yMax + p.nz * this.zMax;
    ret = 0;
    return ret;
  }

  function transform3x3(_: h3d.MatrixImpl) {
    var xMin = this.xMin;
    var yMin = this.yMin;
    var zMin = this.zMin;
    var xMax = this.xMax;
    var yMax = this.yMax;
    var zMax = this.zMax;
    this.xMin = 100000000000000000000;
    this.xMax = -100000000000000000000;
    this.yMin = 100000000000000000000;
    this.yMax = -100000000000000000000;
    this.zMin = 100000000000000000000;
    this.zMax = -100000000000000000000;
    var _this.x = 0;
    var _this.y = 0;
    var _this.z = 0;
    _this.x = xMin * m._11 + yMin * m._21 + zMin * m._31;
    _this.z = xMin * m._13 + yMin * m._23 + zMin * m._33;
    _this.y = xMin * m._12 + yMin * m._22 + zMin * m._32;
    this.xMin = _this.x;
    this.xMax = _this.x;
    this.yMin = _this.y;
    this.yMax = _this.y;
    this.zMin = _this.z;
    this.zMax = _this.z;
    _this.x = xMin * m._11 + yMin * m._21 + zMax * m._31;
    _this.z = xMin * m._13 + yMin * m._23 + zMax * m._33;
    _this.y = xMin * m._12 + yMin * m._22 + zMax * m._32;
    this.xMin = _this.x;
    this.xMax = _this.x;
    this.yMin = _this.y;
    this.yMax = _this.y;
    this.zMin = _this.z;
    this.zMax = _this.z;
    _this.x = xMin * m._11 + yMax * m._21 + zMin * m._31;
    _this.z = xMin * m._13 + yMax * m._23 + zMin * m._33;
    _this.y = xMin * m._12 + yMax * m._22 + zMin * m._32;
    this.xMin = _this.x;
    this.xMax = _this.x;
    this.yMin = _this.y;
    this.yMax = _this.y;
    this.zMin = _this.z;
    this.zMax = _this.z;
    _this.x = xMin * m._11 + yMax * m._21 + zMax * m._31;
    _this.z = xMin * m._13 + yMax * m._23 + zMax * m._33;
    _this.y = xMin * m._12 + yMax * m._22 + zMax * m._32;
    this.xMin = _this.x;
    this.xMax = _this.x;
    this.yMin = _this.y;
    this.yMax = _this.y;
    this.zMin = _this.z;
    this.zMax = _this.z;
    _this.x = xMax * m._11 + yMin * m._21 + zMin * m._31;
    _this.z = xMax * m._13 + yMin * m._23 + zMin * m._33;
    _this.y = xMax * m._12 + yMin * m._22 + zMin * m._32;
    this.xMin = _this.x;
    this.xMax = _this.x;
    this.yMin = _this.y;
    this.yMax = _this.y;
    this.zMin = _this.z;
    this.zMax = _this.z;
    _this.x = xMax * m._11 + yMin * m._21 + zMax * m._31;
    _this.z = xMax * m._13 + yMin * m._23 + zMax * m._33;
    _this.y = xMax * m._12 + yMin * m._22 + zMax * m._32;
    this.xMin = _this.x;
    this.xMax = _this.x;
    this.yMin = _this.y;
    this.yMax = _this.y;
    this.zMin = _this.z;
    this.zMax = _this.z;
    _this.x = xMax * m._11 + yMax * m._21 + zMin * m._31;
    _this.z = xMax * m._13 + yMax * m._23 + zMin * m._33;
    _this.y = xMax * m._12 + yMax * m._22 + zMin * m._32;
    this.xMin = _this.x;
    this.xMax = _this.x;
    this.yMin = _this.y;
    this.yMax = _this.y;
    this.zMin = _this.z;
    this.zMax = _this.z;
    _this.x = xMax * m._11 + yMax * m._21 + zMax * m._31;
    _this.z = xMax * m._13 + yMax * m._23 + zMax * m._33;
    _this.y = xMax * m._12 + yMax * m._22 + zMax * m._32;
    this.xMin = _this.x;
    this.xMax = _this.x;
    this.yMin = _this.y;
    this.yMax = _this.y;
    this.zMin = _this.z;
    this.zMax = _this.z;
  }

  function transform(_: h3d.MatrixImpl) {
    var xMin = this.xMin;
    var yMin = this.yMin;
    var zMin = this.zMin;
    var xMax = this.xMax;
    var yMax = this.yMax;
    var zMax = this.zMax;
    this.xMin = 100000000000000000000;
    this.xMax = -100000000000000000000;
    this.yMin = 100000000000000000000;
    this.yMax = -100000000000000000000;
    this.zMin = 100000000000000000000;
    this.zMax = -100000000000000000000;
    var _this.x = 0;
    var _this.y = 0;
    var _this.z = 0;
    _this.x = xMin * m._11 + yMin * m._21 + zMin * m._31 + m._41;
    _this.z = xMin * m._13 + yMin * m._23 + zMin * m._33 + m._43;
    _this.y = xMin * m._12 + yMin * m._22 + zMin * m._32 + m._42;
    this.xMin = _this.x;
    this.xMax = _this.x;
    this.yMin = _this.y;
    this.yMax = _this.y;
    this.zMin = _this.z;
    this.zMax = _this.z;
    _this.x = xMin * m._11 + yMin * m._21 + zMax * m._31 + m._41;
    _this.z = xMin * m._13 + yMin * m._23 + zMax * m._33 + m._43;
    _this.y = xMin * m._12 + yMin * m._22 + zMax * m._32 + m._42;
    this.xMin = _this.x;
    this.xMax = _this.x;
    this.yMin = _this.y;
    this.yMax = _this.y;
    this.zMin = _this.z;
    this.zMax = _this.z;
    _this.x = xMin * m._11 + yMax * m._21 + zMin * m._31 + m._41;
    _this.z = xMin * m._13 + yMax * m._23 + zMin * m._33 + m._43;
    _this.y = xMin * m._12 + yMax * m._22 + zMin * m._32 + m._42;
    this.xMin = _this.x;
    this.xMax = _this.x;
    this.yMin = _this.y;
    this.yMax = _this.y;
    this.zMin = _this.z;
    this.zMax = _this.z;
    _this.x = xMin * m._11 + yMax * m._21 + zMax * m._31 + m._41;
    _this.z = xMin * m._13 + yMax * m._23 + zMax * m._33 + m._43;
    _this.y = xMin * m._12 + yMax * m._22 + zMax * m._32 + m._42;
    this.xMin = _this.x;
    this.xMax = _this.x;
    this.yMin = _this.y;
    this.yMax = _this.y;
    this.zMin = _this.z;
    this.zMax = _this.z;
    _this.x = xMax * m._11 + yMin * m._21 + zMin * m._31 + m._41;
    _this.z = xMax * m._13 + yMin * m._23 + zMin * m._33 + m._43;
    _this.y = xMax * m._12 + yMin * m._22 + zMin * m._32 + m._42;
    this.xMin = _this.x;
    this.xMax = _this.x;
    this.yMin = _this.y;
    this.yMax = _this.y;
    this.zMin = _this.z;
    this.zMax = _this.z;
    _this.x = xMax * m._11 + yMin * m._21 + zMax * m._31 + m._41;
    _this.z = xMax * m._13 + yMin * m._23 + zMax * m._33 + m._43;
    _this.y = xMax * m._12 + yMin * m._22 + zMax * m._32 + m._42;
    this.xMin = _this.x;
    this.xMax = _this.x;
    this.yMin = _this.y;
    this.yMax = _this.y;
    this.zMin = _this.z;
    this.zMax = _this.z;
    _this.x = xMax * m._11 + yMax * m._21 + zMin * m._31 + m._41;
    _this.z = xMax * m._13 + yMax * m._23 + zMin * m._33 + m._43;
    _this.y = xMax * m._12 + yMax * m._22 + zMin * m._32 + m._42;
    this.xMin = _this.x;
    this.xMax = _this.x;
    this.yMin = _this.y;
    this.yMax = _this.y;
    this.zMin = _this.z;
    this.zMax = _this.z;
    _this.x = xMax * m._11 + yMax * m._21 + zMax * m._31 + m._41;
    _this.z = xMax * m._13 + yMax * m._23 + zMax * m._33 + m._43;
    _this.y = xMax * m._12 + yMax * m._22 + zMax * m._32 + m._42;
    this.xMin = _this.x;
    this.xMax = _this.x;
    this.yMin = _this.y;
    this.yMax = _this.y;
    this.zMin = _this.z;
    this.zMax = _this.z;
  }

  function collide(_: h3d.col.Bounds): Bool {
    if (this.xMin <= b.xMax) {
      if (this.yMin <= b.yMax) {
        if (this.zMin <= b.zMax) {
          if (b.xMin <= this.xMax) {
            if (b.yMin <= this.yMax) {
            }
          }
        }
      }
    }
    if (b.zMin <= this.zMax) {
    }
    return !true;
  }

  function contains(_: h3d.VectorImpl): Bool {
    return false;
  }

  function containsBounds(_: h3d.col.Bounds): Bool {
    return false;
  }

  function containsSphere(_: h3d.col.Sphere): Bool {
    return false;
  }

  function add(_: h3d.col.Bounds) {
    this.xMin = b.xMin;
    this.xMax = b.xMax;
    this.yMin = b.yMin;
    this.yMax = b.yMax;
    this.zMin = b.zMin;
    this.zMax = b.zMax;
  }

  function addTransform(m: h3d.col.Bounds, _: h3d.MatrixImpl) {
    var tmp = new h3d.col.Bounds@672();
    tmp.xMin = b.xMin;
    tmp.xMax = b.xMax;
    tmp.yMin = b.yMin;
    tmp.yMax = b.yMax;
    tmp.zMin = b.zMin;
    tmp.zMax = b.zMax;
    // transform@4245
    tmp.transform(m);
    this.xMin = tmp.xMin;
    this.xMax = tmp.xMax;
    this.yMin = tmp.yMin;
    this.yMax = tmp.yMax;
    this.zMin = tmp.zMin;
    this.zMax = tmp.zMax;
  }

  function addPoint(_: h3d.VectorImpl) {
    this.xMin = p.x;
    this.xMax = p.x;
    this.yMin = p.y;
    this.yMax = p.y;
    this.zMin = p.z;
    this.zMax = p.z;
  }

  function addPos(y: Float, z: Float, _: Float) {
    this.xMin = x;
    this.xMax = x;
    this.yMin = y;
    this.yMax = y;
    this.zMin = z;
    this.zMax = z;
  }

  function addSphere(_: h3d.col.Sphere) {
    this.xMin = s.x - s.r;
    this.xMax = s.x + s.r;
    this.yMin = s.y - s.r;
    this.yMax = s.y + s.r;
    this.zMin = s.z - s.r;
    this.zMax = s.z + s.r;
  }

  function addSpherePos(y: Float, z: Float, r: Float, _: Float) {
    this.xMin = x - r;
    this.xMax = x + r;
    this.yMin = y - r;
    this.yMax = y + r;
    this.zMin = z - r;
    this.zMax = z + r;
  }

  function intersection(b: h3d.col.Bounds, _: h3d.col.Bounds) {
    var xMin = b.xMin;
    xMin = a.xMin;
    var yMin = b.yMin;
    yMin = a.yMin;
    var zMin = b.zMin;
    zMin = a.zMin;
    var xMax = b.xMax;
    xMax = a.xMax;
    var yMax = b.yMax;
    yMax = a.yMax;
    var zMax = b.zMax;
    zMax = a.zMax;
    this.xMin = xMin;
    this.xMax = xMax;
    this.yMin = yMin;
    this.yMax = yMax;
    this.zMin = zMin;
    this.zMax = zMax;
  }

  function offset(dy: Float, dz: Float, _: Float) {
    this.xMin = this.xMin + dx;
    this.xMax = this.xMax + dx;
    this.yMin = this.yMin + dy;
    this.yMax = this.yMax + dy;
    this.zMin = this.zMin + dz;
    this.zMax = this.zMax + dz;
  }

  function setMin(_: h3d.VectorImpl) {
    this.xMin = p.x;
    this.yMin = p.y;
    this.zMin = p.z;
  }

  function setMax(_: h3d.VectorImpl) {
    this.xMax = p.x;
    this.yMax = p.y;
    this.zMax = p.z;
  }

  function load(_: h3d.col.Bounds) {
    this.xMin = b.xMin;
    this.xMax = b.xMax;
    this.yMin = b.yMin;
    this.yMax = b.yMax;
    this.zMin = b.zMin;
    this.zMax = b.zMax;
  }

  function scalePivot(_: Float) {
    this.xMin = this.xMin * v;
    this.yMin = this.yMin * v;
    this.zMin = this.zMin * v;
    this.xMax = this.xMax * v;
    this.yMax = this.yMax * v;
    this.zMax = this.zMax * v;
  }

  function scaleCenter(_: Float) {
    var dx = this.xMax - this.xMin * 0.5 * v;
    var dy = this.yMax - this.yMin * 0.5 * v;
    var dz = this.zMax - this.zMin * 0.5 * v;
    var mx = this.xMax + this.xMin * 0.5;
    var my = this.yMax + this.yMin * 0.5;
    var mz = this.zMax + this.zMin * 0.5;
    this.xMin = mx - dx;
    this.yMin = my - dy;
    this.zMin = mz - dz;
    this.xMax = mx + dx;
    this.yMax = my + dy;
    this.zMax = mz + dz;
  }

  function getMin(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.xMin, this.yMin, this.zMin);
  }

  function getCenter(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.xMin + this.xMax * 0.5, this.yMin + this.yMax * 0.5, this.zMin + this.zMax * 0.5);
  }

  function getSize(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.xMax - this.xMin, this.yMax - this.yMin, this.zMax - this.zMin);
  }

  function getMax(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.xMax, this.yMax, this.zMax);
  }

  function getVolume(): Float {
    return this.xMax - this.xMin * this.yMax - this.yMin * this.zMax - this.zMin;
  }

  function get_xSize(): Float {
    return this.xMax - this.xMin;
  }

  function get_ySize(): Float {
    return this.yMax - this.yMin;
  }

  function get_zSize(): Float {
    return this.zMax - this.zMin;
  }

  function set_xSize(_: Float): Float {
    this.xMax = this.xMin + v;
    return v;
  }

  function set_ySize(_: Float): Float {
    this.yMax = this.yMin + v;
    return v;
  }

  function set_zSize(_: Float): Float {
    this.zMax = this.zMin + v;
    return v;
  }

  function isEmpty(): Bool {
    if (this.xMin <= this.xMax) {
      if (this.yMin <= this.yMax) {
      }
    }
    if (this.zMin <= this.zMax) {
    }
    return true;
  }

  function empty() {
    this.xMin = 100000000000000000000;
    this.xMax = -100000000000000000000;
    this.yMin = 100000000000000000000;
    this.yMax = -100000000000000000000;
    this.zMin = 100000000000000000000;
    this.zMax = -100000000000000000000;
  }

  function all() {
    this.xMin = -100000000000000000000;
    this.xMax = 100000000000000000000;
    this.yMin = -100000000000000000000;
    this.yMax = 100000000000000000000;
    this.zMin = -100000000000000000000;
    this.zMax = 100000000000000000000;
  }

  function clone(): h3d.col.Bounds {
    var b = new h3d.col.Bounds@672();
    b.xMin = this.xMin;
    b.xMax = this.xMax;
    b.yMin = this.yMin;
    b.yMax = this.yMax;
    b.zMin = this.zMin;
    b.zMax = this.zMax;
    return b;
  }

  function toString(): <none> {
    // string@388
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    return "Bounds{" + string(new h3d.VectorImpl@664(this.xMin, this.yMin, this.zMin)) + "," + string(new h3d.VectorImpl@664(this.xMax - this.xMin, this.yMax - this.yMin, this.zMax - this.zMin)) + "}";
  }

  function toSphere(): h3d.col.Sphere {
    if (this.xMin <= this.xMax) {
      if (this.yMin <= this.yMax) {
      }
    }
    // math_sqrt@15808
    return new h3d.col.Sphere@953(this.xMin + this.xMax * 0.5, this.yMin + this.yMax * 0.5, this.zMin + this.zMax * 0.5, math_sqrt(this.xMax - this.xMin * this.xMax - this.xMin + this.yMax - this.yMin * this.yMax - this.yMin + this.zMax - this.zMin * this.zMax - this.zMin) * 0.5);
  }

  function dimension(): Float {
    return this.yMax - this.yMin;
    return this.xMax - this.xMin;
  }

  function getBoundingSphereRadius(): Float {
    if (this.xMin <= this.xMax) {
      if (this.yMin <= this.yMax) {
      }
    }
    return 0;
    var dx = this.xMax - this.xMin;
    var dy = this.yMax - this.yMin;
    var dz = this.zMax - this.zMin;
    // math_sqrt@15808
    return math_sqrt(dx * dx + dy * dy + dz * dz) * 0.5;
  }

  function getBoundingRadius(): Float {
    var s.x = this.xMin + this.xMax * 0.5;
    var s.y = this.yMin + this.yMax * 0.5;
    var s.z = this.zMin + this.zMax * 0.5;
    if (this.xMin <= this.xMax) {
      if (this.yMin <= this.yMax) {
      }
    }
    var s.r = 0;
    // math_sqrt@15808
    s.r = math_sqrt(this.xMax - this.xMin * this.xMax - this.xMin + this.yMax - this.yMin * this.yMax - this.yMin + this.zMax - this.zMin * this.zMax - this.zMin) * 0.5;
    // math_sqrt@15808
    var offsetMagnitude = math_sqrt(s.x * s.x + s.y * s.y + s.z * s.z);
    return s.r + offsetMagnitude;
  }

  function closestPoint(_: h3d.VectorImpl): h3d.VectorImpl {
    var inx = this.xMin;
    inx = this.xMax;
    inx = p.x;
    var iny = this.yMin;
    iny = this.yMax;
    iny = p.y;
    var inz = this.zMin;
    inz = this.zMax;
    inz = p.z;
    return new h3d.VectorImpl@664(inx, iny, inz);
  }

  function distanceTo(_: h3d.VectorImpl): Float {
    // math_sqrt@15808
    return math_sqrt(p.x - p.x * p.x - p.x + p.y - p.y * p.y - p.y + p.z - p.z * p.z - p.z);
  }

  function makeDebugObj(): h3d.scene.Object {
    var prim = new h3d.prim.Cube@4362(this.xMax - this.xMin, this.yMax - this.yMin, this.zMax - this.zMin, null);
    prim = new h3d.prim.Cube@4362(this.xMin, this.yMin, this.zMin);
    // addNormals@9345
    prim.addNormals();
    return new h3d.scene.Mesh@794(prim, null, null);
  }

  function __string(): hl.Bytes {
    // toString@4278
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

