// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.col.$OrientedBounds extends hl.Class {

  dynamic function __constructor__() {
    this.hz = 0.5;
    this.hy = 0.5;
    this.hx = 0.5;
    this.zz = 1;
    this.zy = 0;
    this.zx = 0;
    this.yz = 0;
    this.yy = 1;
    this.yx = 0;
    this.xz = 0;
    this.xy = 0;
    this.xx = 1;
    this.centerZ = 0;
    this.centerY = 0;
    this.centerX = 0;
  }
}

class h3d.col.OrientedBounds extends h3d.col.Collider {
  var centerX: Float;
  var centerY: Float;
  var centerZ: Float;
  var xx: Float;
  var xy: Float;
  var xz: Float;
  var yx: Float;
  var yy: Float;
  var yz: Float;
  var zx: Float;
  var zy: Float;
  var zz: Float;
  var hx: Float;
  var hy: Float;
  var hz: Float;

  static function __constructor__(_: h3d.col.OrientedBounds) {
    this.hz = 0.5;
    this.hy = 0.5;
    this.hx = 0.5;
    this.zz = 1;
    this.zy = 0;
    this.zx = 0;
    this.yz = 0;
    this.yy = 1;
    this.yx = 0;
    this.xz = 0;
    this.xy = 0;
    this.xx = 1;
    this.centerZ = 0;
    this.centerY = 0;
    this.centerX = 0;
  }

  function setMatrix(_: h3d.MatrixImpl) {
    var s.x = 0;
    var s.y = 0;
    var s.z = 0;
    // math_sqrt@15808
    s.x = math_sqrt(m._11 * m._11 + m._12 * m._12 + m._13 * m._13);
    // math_sqrt@15808
    s.y = math_sqrt(m._21 * m._21 + m._22 * m._22 + m._23 * m._23);
    // math_sqrt@15808
    s.z = math_sqrt(m._31 * m._31 + m._32 * m._32 + m._33 * m._33);
    s.x = s.x * -1;
    s.y = s.y * -1;
    s.z = s.z * -1;
    var isx = 1 / s.x;
    var isy = 1 / s.y;
    var isz = 1 / s.z;
    this.centerX = m._41;
    this.centerY = m._42;
    this.centerZ = m._43;
    this.hx = s.x / 2;
    this.hy = s.y / 2;
    this.hz = s.z / 2;
    this.xx = m._11 * isx;
    this.xy = m._12 * isx;
    this.xz = m._13 * isx;
    this.yx = m._21 * isy;
    this.yy = m._22 * isy;
    this.yz = m._23 * isy;
    this.zx = m._31 * isz;
    this.zy = m._32 * isz;
    this.zz = m._33 * isz;
  }

  function getMatrix(): h3d.MatrixImpl {
    var m = I();
    var s.x = this.hx * 2;
    var s.y = this.hy * 2;
    var s.z = this.hz * 2;
    m._11 = this.xx * s.x;
    m._12 = this.xy * s.x;
    m._13 = this.xz * s.x;
    m._21 = this.yx * s.y;
    m._22 = this.yy * s.y;
    m._23 = this.yz * s.y;
    m._31 = this.zx * s.z;
    m._32 = this.zy * s.z;
    m._33 = this.zz * s.z;
    // translate@4157
    m.translate(this.centerX, this.centerY, this.centerZ);
    return m;
  }

  function setEulerAngles(y: Float, z: Float, _: Float) {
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
    this.xx = cy * cz;
    this.xy = sx * sy * cz + cx * sz;
    this.xz = -cx * sy * cz + sx * sz;
    this.yx = -cy * sz;
    this.yy = -sx * sy * sz + cx * cz;
    this.yz = cx * sy * sz + sx * cz;
    this.zx = sy;
    this.zy = -sx * cy;
    this.zz = cx * cy;
  }

  function collideOrientedBounds(_: h3d.col.OrientedBounds): Bool {
    var _this.x = this.xx;
    var _this.y = this.xy;
    var _this.z = this.xz;
    _this.x = this.yx;
    _this.y = this.yy;
    _this.z = this.yz;
    _this.x = this.zx;
    _this.y = this.zy;
    _this.z = this.zz;
    var bx.x = other.xx;
    var bx.y = other.xy;
    var bx.z = other.xz;
    var by.x = other.yx;
    var by.y = other.yy;
    var by.z = other.yz;
    var bz.x = other.zx;
    var bz.y = other.zy;
    var bz.z = other.zz;
    var R00 = _this.x * bx.x + _this.y * bx.y + _this.z * bx.z;
    var R01 = _this.x * by.x + _this.y * by.y + _this.z * by.z;
    var R02 = _this.x * bz.x + _this.y * bz.y + _this.z * bz.z;
    var R10 = _this.x * bx.x + _this.y * bx.y + _this.z * bx.z;
    var R11 = _this.x * by.x + _this.y * by.y + _this.z * by.z;
    var R12 = _this.x * bz.x + _this.y * bz.y + _this.z * bz.z;
    var R20 = _this.x * bx.x + _this.y * bx.y + _this.z * bx.z;
    var R21 = _this.x * by.x + _this.y * by.y + _this.z * by.z;
    var R22 = _this.x * bz.x + _this.y * bz.y + _this.z * bz.z;
    var ac.x = this.centerX;
    var ac.y = this.centerY;
    var ac.z = this.centerZ;
    var bc.x = other.centerX;
    var bc.y = other.centerY;
    var bc.z = other.centerZ;
    _this.x = bc.x - ac.x;
    _this.y = bc.y - ac.y;
    _this.z = bc.z - ac.z;
    var tx = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var ty = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var tz = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var absR00 = R00 + 0.0000000001;
    var absR01 = R01 + 0.0000000001;
    var absR02 = R02 + 0.0000000001;
    var absR10 = R10 + 0.0000000001;
    var absR11 = R11 + 0.0000000001;
    var absR12 = R12 + 0.0000000001;
    var absR20 = R20 + 0.0000000001;
    var absR21 = R21 + 0.0000000001;
    var absR22 = R22 + 0.0000000001;
    var ra = this.hx;
    var rb = other.hx * absR00 + other.hy * absR01 + other.hz * absR02;
    return false;
    ra = this.hy;
    rb = other.hx * absR10 + other.hy * absR11 + other.hz * absR12;
    return false;
    ra = this.hz;
    rb = other.hx * absR20 + other.hy * absR21 + other.hz * absR22;
    return false;
    ra = this.hx * absR00 + this.hy * absR10 + this.hz * absR20;
    rb = other.hx;
    return false;
    ra = this.hx * absR01 + this.hy * absR11 + this.hz * absR21;
    rb = other.hy;
    return false;
    ra = this.hx * absR02 + this.hy * absR12 + this.hz * absR22;
    rb = other.hz;
    return false;
    ra = this.hy * absR20 + this.hz * absR10;
    rb = other.hy * absR02 + other.hz * absR01;
    return false;
    ra = this.hy * absR21 + this.hz * absR11;
    rb = other.hx * absR02 + other.hz * absR00;
    return false;
    ra = this.hy * absR22 + this.hz * absR12;
    rb = other.hx * absR01 + other.hy * absR00;
    return false;
    ra = this.hx * absR20 + this.hz * absR00;
    rb = other.hy * absR12 + other.hz * absR11;
    return false;
    ra = this.hx * absR21 + this.hz * absR01;
    rb = other.hx * absR12 + other.hz * absR10;
    return false;
    ra = this.hx * absR22 + this.hz * absR02;
    rb = other.hx * absR11 + other.hy * absR10;
    return false;
    ra = this.hx * absR10 + this.hy * absR00;
    rb = other.hy * absR22 + other.hz * absR21;
    return false;
    ra = this.hx * absR11 + this.hy * absR01;
    rb = other.hx * absR22 + other.hz * absR20;
    return false;
    ra = this.hx * absR12 + this.hy * absR02;
    rb = other.hx * absR21 + other.hy * absR20;
    return false;
    return true;
  }

  function rayIntersection(bestMatch: h3d.col.Ray, _: Bool): Float {
    var dx = r.px - this.centerX;
    var dy = r.py - this.centerY;
    var dz = r.pz - this.centerZ;
    var rpx = dx * this.xx + dy * this.xy + dz * this.xz;
    var rpy = dx * this.yx + dy * this.yy + dz * this.yz;
    var rpz = dx * this.zx + dy * this.zy + dz * this.zz;
    var rlx = r.lx * this.xx + r.ly * this.xy + r.lz * this.xz;
    var rly = r.lx * this.yx + r.ly * this.yy + r.lz * this.yz;
    var rlz = r.lx * this.zx + r.ly * this.zy + r.lz * this.zz;
    var tmin = 0;
    var tmax = $Math.POSITIVE_INFINITY;
    if (-this.hx <= rpx) {
    }
    return -1;
    var ood = 1 / reg15;
    var t1 = -this.hx - rpx * ood;
    var t2 = this.hx - rpx * ood;
    var tmp = t2;
    t2 = t1;
    t1 = tmp;
    tmin = t1;
    tmax = t2;
    return -1;
    if (-this.hy <= rpy) {
    }
    return -1;
    ood = 1 / reg15;
    t1 = -this.hy - rpy * ood;
    t2 = this.hy - rpy * ood;
    tmp = t2;
    t2 = t1;
    t1 = tmp;
    tmin = t1;
    tmax = t2;
    return -1;
    if (-this.hz <= rpz) {
    }
    return -1;
    ood = 1 / reg15;
    t1 = -this.hz - rpz * ood;
    t2 = this.hz - rpz * ood;
    tmp = t2;
    t2 = t1;
    t1 = tmp;
    tmin = t1;
    tmax = t2;
    return -1;
    return tmin;
  }

  function contains(_: h3d.VectorImpl): Bool {
    var dx = p.x - this.centerX;
    var dy = p.y - this.centerY;
    var dz = p.z - this.centerZ;
    var rpx = dx * this.xx + dy * this.xy + dz * this.xz;
    var rpy = dx * this.yx + dy * this.yy + dz * this.yz;
    var rpz = dx * this.zx + dy * this.zy + dz * this.zz;
    if (false) {
    }
    return false;
    return false;
  }

  function inFrustum(m: h3d.col.Frustum, _: h3d.MatrixImpl): Bool {
    if (m != null) {
      // thrown@23
      throw thrown("Not implemented")
    }
    // hasOrientedBounds@4210
    return f.hasOrientedBounds(this);
  }

  function hasSphere(_: h3d.col.Sphere): Bool {
    var dx = s.x - this.centerX;
    var dy = s.y - this.centerY;
    var dz = s.z - this.centerZ;
    var rpx = dx * this.xx + dy * this.xy + dz * this.xz;
    var rpy = dx * this.yx + dy * this.yy + dz * this.yz;
    var rpz = dx * this.zx + dy * this.zy + dz * this.zz;
    if (false) {
    }
    return false;
    return false;
  }

  function inSphere(_: h3d.col.Sphere): Bool {
    var sp.x = s.x;
    var sp.y = s.y;
    var sp.z = s.z;
    var rr = s.r * s.r;
    var _this.x = this.centerX + this.xx * -1 * this.hx + this.yx * -1 * this.hy + this.zx * -1 * this.hz;
    var _this.y = this.centerY + this.xy * -1 * this.hx + this.yy * -1 * this.hy + this.zy * -1 * this.hz;
    var _this.z = this.centerZ + this.xz * -1 * this.hx + this.yz * -1 * this.hy + this.zz * -1 * this.hz;
    return false;
    _this.x = this.centerX + this.xx * 1 * this.hx + this.yx * -1 * this.hy + this.zx * -1 * this.hz;
    _this.y = this.centerY + this.xy * 1 * this.hx + this.yy * -1 * this.hy + this.zy * -1 * this.hz;
    _this.z = this.centerZ + this.xz * 1 * this.hx + this.yz * -1 * this.hy + this.zz * -1 * this.hz;
    return false;
    _this.x = this.centerX + this.xx * -1 * this.hx + this.yx * 1 * this.hy + this.zx * -1 * this.hz;
    _this.y = this.centerY + this.xy * -1 * this.hx + this.yy * 1 * this.hy + this.zy * -1 * this.hz;
    _this.z = this.centerZ + this.xz * -1 * this.hx + this.yz * 1 * this.hy + this.zz * -1 * this.hz;
    return false;
    _this.x = this.centerX + this.xx * 1 * this.hx + this.yx * 1 * this.hy + this.zx * -1 * this.hz;
    _this.y = this.centerY + this.xy * 1 * this.hx + this.yy * 1 * this.hy + this.zy * -1 * this.hz;
    _this.z = this.centerZ + this.xz * 1 * this.hx + this.yz * 1 * this.hy + this.zz * -1 * this.hz;
    return false;
    _this.x = this.centerX + this.xx * -1 * this.hx + this.yx * -1 * this.hy + this.zx * 1 * this.hz;
    _this.y = this.centerY + this.xy * -1 * this.hx + this.yy * -1 * this.hy + this.zy * 1 * this.hz;
    _this.z = this.centerZ + this.xz * -1 * this.hx + this.yz * -1 * this.hy + this.zz * 1 * this.hz;
    return false;
    _this.x = this.centerX + this.xx * 1 * this.hx + this.yx * -1 * this.hy + this.zx * 1 * this.hz;
    _this.y = this.centerY + this.xy * 1 * this.hx + this.yy * -1 * this.hy + this.zy * 1 * this.hz;
    _this.z = this.centerZ + this.xz * 1 * this.hx + this.yz * -1 * this.hy + this.zz * 1 * this.hz;
    return false;
    _this.x = this.centerX + this.xx * -1 * this.hx + this.yx * 1 * this.hy + this.zx * 1 * this.hz;
    _this.y = this.centerY + this.xy * -1 * this.hx + this.yy * 1 * this.hy + this.zy * 1 * this.hz;
    _this.z = this.centerZ + this.xz * -1 * this.hx + this.yz * 1 * this.hy + this.zz * 1 * this.hz;
    return false;
    _this.x = this.centerX + this.xx * 1 * this.hx + this.yx * 1 * this.hy + this.zx * 1 * this.hz;
    _this.y = this.centerY + this.xy * 1 * this.hx + this.yy * 1 * this.hy + this.zy * 1 * this.hz;
    _this.z = this.centerZ + this.xz * 1 * this.hx + this.yz * 1 * this.hy + this.zz * 1 * this.hz;
    return false;
    return true;
  }

  function dimension(): Float {
    return 2 * this.hx;
  }

  function getVertice(_: Int): h3d.VectorImpl {
    var sx = i && 1 * 2 - 1;
    var sy = i >> 1 && 1 * 2 - 1;
    var sz = i >> 2 && 1 * 2 - 1;
    var ax.x = this.xx;
    var ax.y = this.xy;
    var ax.z = this.xz;
    var ay.x = this.yx;
    var ay.y = this.yy;
    var ay.z = this.yz;
    var az.x = this.zx;
    var az.y = this.zy;
    var az.z = this.zz;
    var c.x = this.centerX;
    var c.y = this.centerY;
    var c.z = this.centerZ;
    ax.x = ax.x * sx * this.hx;
    ax.y = ax.y * sx * this.hx;
    ax.z = ax.z * sx * this.hx;
    ay.x = ay.x * sy * this.hy;
    ay.y = ay.y * sy * this.hy;
    ay.z = ay.z * sy * this.hy;
    az.x = az.x * sz * this.hz;
    az.y = az.y * sz * this.hz;
    az.z = az.z * sz * this.hz;
    return new h3d.VectorImpl@664(c.x + ax.x + ay.x + az.x, c.y + ax.y + ay.y + az.y, c.z + ax.z + ay.z + az.z);
  }

  function getVertices(_: hl.types.ArrayObj): hl.types.ArrayObj {
    out = if (out != null) {
      out;
    } else {
      // alloc_array@333
      // <none>@334
      <none>(alloc_array([missing expr], 0));
    };
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    return out;
  }

  function closestPoint(_: h3d.VectorImpl): h3d.VectorImpl {
    // thrown@23
    throw thrown("not implemented")
  }

  function testPlane(_: h3d.col.Plane): Float {
    var _this.x = p.nx;
    var _this.y = p.ny;
    var _this.z = p.nz;
    var ax.x = this.xx;
    var ax.y = this.xy;
    var ax.z = this.xz;
    var ay.x = this.yx;
    var ay.y = this.yy;
    var ay.z = this.yz;
    var az.x = this.zx;
    var az.y = this.zy;
    var az.z = this.zz;
    var c.x = this.centerX;
    var c.y = this.centerY;
    var c.z = this.centerZ;
    var r = this.hx * _this.x * ax.x + _this.y * ax.y + _this.z * ax.z + this.hy * _this.x * ay.x + _this.y * ay.y + _this.z * ay.z + this.hz * _this.x * az.x + _this.y * az.y + _this.z * az.z;
    var s = _this.x * c.x + _this.y * c.y + _this.z * c.z - p.d;
    return s + r;
  }

  function makeDebugObj(): h3d.scene.Object {
    var g = new h3d.scene.Graphics@2284(null);
    // getVertices@16962
    var verts = this.getVertices(null);
    // lineStyle@4447
    g.lineStyle(1, 16777215, 1);
    if (verts.length <= 0) {
    }
    if (verts.length <= 0) {
    }
    if (verts.length <= 0) {
    }
    // moveTo@4451
    g.moveTo(verts.array[0].x, verts.array[0].y, verts.array[0].z);
    if (verts.length <= 4) {
    }
    if (verts.length <= 4) {
    }
    if (verts.length <= 4) {
    }
    // lineTo@4453
    g.lineTo(verts.array[4].x, verts.array[4].y, verts.array[4].z);
    if (verts.length <= 1) {
    }
    if (verts.length <= 1) {
    }
    if (verts.length <= 1) {
    }
    // moveTo@4451
    g.moveTo(verts.array[1].x, verts.array[1].y, verts.array[1].z);
    if (verts.length <= 5) {
    }
    if (verts.length <= 5) {
    }
    if (verts.length <= 5) {
    }
    // lineTo@4453
    g.lineTo(verts.array[5].x, verts.array[5].y, verts.array[5].z);
    if (verts.length <= 2) {
    }
    if (verts.length <= 2) {
    }
    if (verts.length <= 2) {
    }
    // moveTo@4451
    g.moveTo(verts.array[2].x, verts.array[2].y, verts.array[2].z);
    if (verts.length <= 6) {
    }
    if (verts.length <= 6) {
    }
    if (verts.length <= 6) {
    }
    // lineTo@4453
    g.lineTo(verts.array[6].x, verts.array[6].y, verts.array[6].z);
    if (verts.length <= 3) {
    }
    if (verts.length <= 3) {
    }
    if (verts.length <= 3) {
    }
    // moveTo@4451
    g.moveTo(verts.array[3].x, verts.array[3].y, verts.array[3].z);
    if (verts.length <= 7) {
    }
    if (verts.length <= 7) {
    }
    if (verts.length <= 7) {
    }
    // lineTo@4453
    g.lineTo(verts.array[7].x, verts.array[7].y, verts.array[7].z);
    if (verts.length <= 0) {
    }
    if (verts.length <= 0) {
    }
    if (verts.length <= 0) {
    }
    // moveTo@4451
    g.moveTo(verts.array[0].x, verts.array[0].y, verts.array[0].z);
    if (verts.length <= 1) {
    }
    if (verts.length <= 1) {
    }
    if (verts.length <= 1) {
    }
    // lineTo@4453
    g.lineTo(verts.array[1].x, verts.array[1].y, verts.array[1].z);
    if (verts.length <= 3) {
    }
    if (verts.length <= 3) {
    }
    if (verts.length <= 3) {
    }
    // lineTo@4453
    g.lineTo(verts.array[3].x, verts.array[3].y, verts.array[3].z);
    if (verts.length <= 2) {
    }
    if (verts.length <= 2) {
    }
    if (verts.length <= 2) {
    }
    // lineTo@4453
    g.lineTo(verts.array[2].x, verts.array[2].y, verts.array[2].z);
    if (verts.length <= 0) {
    }
    if (verts.length <= 0) {
    }
    if (verts.length <= 0) {
    }
    // lineTo@4453
    g.lineTo(verts.array[0].x, verts.array[0].y, verts.array[0].z);
    if (verts.length <= 4) {
    }
    if (verts.length <= 4) {
    }
    if (verts.length <= 4) {
    }
    // moveTo@4451
    g.moveTo(verts.array[4].x, verts.array[4].y, verts.array[4].z);
    if (verts.length <= 5) {
    }
    if (verts.length <= 5) {
    }
    if (verts.length <= 5) {
    }
    // lineTo@4453
    g.lineTo(verts.array[5].x, verts.array[5].y, verts.array[5].z);
    if (verts.length <= 7) {
    }
    if (verts.length <= 7) {
    }
    if (verts.length <= 7) {
    }
    // lineTo@4453
    g.lineTo(verts.array[7].x, verts.array[7].y, verts.array[7].z);
    if (verts.length <= 6) {
    }
    if (verts.length <= 6) {
    }
    if (verts.length <= 6) {
    }
    // lineTo@4453
    g.lineTo(verts.array[6].x, verts.array[6].y, verts.array[6].z);
    if (verts.length <= 4) {
    }
    if (verts.length <= 4) {
    }
    if (verts.length <= 4) {
    }
    // lineTo@4453
    g.lineTo(verts.array[4].x, verts.array[4].y, verts.array[4].z);
    return g;
  }
}

