// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib._PosOrient.PosOrient_Impl_ {

  static function fromMatrix(this: other, m: h3d.MatrixImpl) {
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(m);
    this.qx = q.x;
    this.qy = q.y;
    this.qz = q.z;
    this.qw = q.w;
    this.x = m._41;
    this.y = m._42;
    this.z = m._43;
  }

  static function createFromMatrix(m: h3d.MatrixImpl): other {
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(m);
    return {qw: q.w, qx: q.x, qy: q.y, qz: q.z, x: m._41, y: m._42, z: m._43};
  }

  static function get_dy(this: other): Float {
    return 2 * this.qx * this.qy + this.qz * this.qw;
  }

  static function get_up(this: other): h3d.VectorImpl {
    return new h3d.VectorImpl@664(2 * this.qx * this.qz + this.qy * this.qw, 2 * this.qy * this.qz - this.qx * this.qw, 1 - 2 * this.qx * this.qx + this.qy * this.qy);
  }

  static function set_dir(this: other, v: h3d.VectorImpl): h3d.VectorImpl {
    return v;
  }

  static function createFromPosDirection(pos: h3d.VectorImpl, dir: h3d.VectorImpl, up: h3d.VectorImpl): other {
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(dir, up);
    return {qw: q.w, qx: q.x, qy: q.y, qz: q.z, x: pos.x, y: pos.y, z: pos.z};
  }

  static function get_uz(this: other): Float {
    return 1 - 2 * this.qx * this.qx + this.qy * this.qy;
  }

  static function get_dir(this: other): h3d.VectorImpl {
    return new h3d.VectorImpl@664(1 - 2 * this.qy * this.qy + this.qz * this.qz, 2 * this.qx * this.qy + this.qz * this.qw, 2 * this.qx * this.qz - this.qy * this.qw);
  }

  static function createFromPosLookAt(pos: h3d.VectorImpl, lookAt: h3d.VectorImpl): other {
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(new h3d.VectorImpl@664(lookAt.x - pos.x, lookAt.y - pos.y, lookAt.z - pos.z), null);
    return {qw: q.w, qx: q.x, qy: q.y, qz: q.z, x: pos.x, y: pos.y, z: pos.z};
  }

  static function set_up(this: other, v: h3d.VectorImpl): h3d.VectorImpl {
    return v;
  }

  static function get_dz(this: other): Float {
    return 2 * this.qx * this.qz - this.qy * this.qw;
  }

  static function _hx_new(v: other): other {
    return v;
  }

  static function get_pos(this: other): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x, this.y, this.z);
  }

  static function lookAt(this: other, p: h3d.VectorImpl) {
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(new h3d.VectorImpl@664(p.x - this.x, p.y - this.y, p.z - this.z), null);
    this.qx = q.x;
    this.qy = q.y;
    this.qz = q.z;
    this.qw = q.w;
  }

  static function toMatrix(this: other): h3d.MatrixImpl {
    null._41 = this.x;
    null._42 = this.y;
    null._43 = this.z;
    return null;
  }

  static function createFromPosQuat(pos: h3d.VectorImpl, q: h3d.Quat): other {
    return {qw: q.w, qx: q.x, qy: q.y, qz: q.z, x: pos.x, y: pos.y, z: pos.z};
  }

  static function create(x: other, y: other, z: other, qx: other, qy: other, qz: other, qw: other): other {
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
    qx = if (qx == null) {
      0;
    } else {
      qx;
    };
    qy = if (qy == null) {
      0;
    } else {
      qy;
    };
    qz = if (qz == null) {
      0;
    } else {
      qz;
    };
    qw = if (qw == null) {
      1;
    } else {
      qw;
    };
    return {qw: qw, qx: qx, qy: qy, qz: qz, x: x, y: y, z: z};
  }

  static function clone(this: other): other {
    return {qw: this.qw, qx: this.qx, qy: this.qy, qz: this.qz, x: this.x, y: this.y, z: this.z};
  }

  static function set_qRot(this: other, v: h3d.Quat): h3d.Quat {
    this.qx = v.x;
    this.qy = v.y;
    this.qz = v.z;
    this.qw = v.w;
    return v;
  }

  static function get_ux(this: other): Float {
    return 2 * this.qx * this.qz + this.qy * this.qw;
  }

  static function get_uy(this: other): Float {
    return 2 * this.qy * this.qz - this.qx * this.qw;
  }

  static function set_pos(this: other, v: h3d.VectorImpl): h3d.VectorImpl {
    this.x = v.x;
    this.y = v.y;
    this.z = v.z;
    return v;
  }

  static function get_qRot(this: other): h3d.Quat {
    return new h3d.Quat@656(this.qx, this.qy, this.qz, this.qw);
  }

  static function createFromQuat(q: h3d.Quat): other {
    return {qw: q.w, qx: q.x, qy: q.y, qz: q.z, x: 0, y: 0, z: 0};
  }

  static function get_dx(this: other): Float {
    return 1 - 2 * this.qy * this.qy + this.qz * this.qz;
  }
}

