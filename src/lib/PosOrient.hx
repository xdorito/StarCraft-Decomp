// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib._PosOrient.$PosOrient_Impl_ extends hl.Class {

  dynamic function fromMatrix(m: h3d.MatrixImpl) {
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

  dynamic function createFromMatrix(): other {
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(m);
    return {qw: q.w, qx: q.x, qy: q.y, qz: q.z, x: m._41, y: m._42, z: m._43};
  }

  dynamic function get_dy(): Float {
    return 2 * this.qx * this.qy + this.qz * this.qw;
  }

  dynamic function get_up(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(2 * this.qx * this.qz + this.qy * this.qw, 2 * this.qy * this.qz - this.qx * this.qw, 1 - 2 * this.qx * this.qx + this.qy * this.qy);
  }

  dynamic function set_dir(v: h3d.VectorImpl): h3d.VectorImpl {
    return v;
  }

  dynamic function createFromPosDirection(dir: h3d.VectorImpl, up: h3d.VectorImpl): other {
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(dir, up);
    return {qw: q.w, qx: q.x, qy: q.y, qz: q.z, x: pos.x, y: pos.y, z: pos.z};
  }

  dynamic function get_uz(): Float {
    return 1 - 2 * this.qx * this.qx + this.qy * this.qy;
  }

  dynamic function get_dir(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(1 - 2 * this.qy * this.qy + this.qz * this.qz, 2 * this.qx * this.qy + this.qz * this.qw, 2 * this.qx * this.qz - this.qy * this.qw);
  }

  dynamic function createFromPosLookAt(lookAt: h3d.VectorImpl): other {
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(new h3d.VectorImpl@664(lookAt.x - pos.x, lookAt.y - pos.y, lookAt.z - pos.z), null);
    return {qw: q.w, qx: q.x, qy: q.y, qz: q.z, x: pos.x, y: pos.y, z: pos.z};
  }

  dynamic function set_up(v: h3d.VectorImpl): h3d.VectorImpl {
    return v;
  }

  dynamic function get_dz(): Float {
    return 2 * this.qx * this.qz - this.qy * this.qw;
  }

  dynamic function _hx_new(): other {
    return v;
  }

  dynamic function get_pos(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x, this.y, this.z);
  }

  dynamic function lookAt(p: h3d.VectorImpl) {
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(new h3d.VectorImpl@664(p.x - this.x, p.y - this.y, p.z - this.z), null);
    this.qx = q.x;
    this.qy = q.y;
    this.qz = q.z;
    this.qw = q.w;
  }

  dynamic function toMatrix(): h3d.MatrixImpl {
    null._41 = this.x;
    null._42 = this.y;
    null._43 = this.z;
    return null;
  }

  dynamic function createFromPosQuat(q: h3d.Quat): other {
    return {qw: q.w, qx: q.x, qy: q.y, qz: q.z, x: pos.x, y: pos.y, z: pos.z};
  }

  dynamic function create(y: other, z: other, qx: other, qy: other, qz: other, qw: other): other {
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

  dynamic function clone(): other {
    return {qw: this.qw, qx: this.qx, qy: this.qy, qz: this.qz, x: this.x, y: this.y, z: this.z};
  }

  dynamic function set_qRot(v: h3d.Quat): h3d.Quat {
    this.qx = v.x;
    this.qy = v.y;
    this.qz = v.z;
    this.qw = v.w;
    return v;
  }

  dynamic function get_ux(): Float {
    return 2 * this.qx * this.qz + this.qy * this.qw;
  }

  dynamic function get_uy(): Float {
    return 2 * this.qy * this.qz - this.qx * this.qw;
  }

  dynamic function set_pos(v: h3d.VectorImpl): h3d.VectorImpl {
    this.x = v.x;
    this.y = v.y;
    this.z = v.z;
    return v;
  }

  dynamic function get_qRot(): h3d.Quat {
    return new h3d.Quat@656(this.qx, this.qy, this.qz, this.qw);
  }

  dynamic function createFromQuat(): other {
    return {qw: q.w, qx: q.x, qy: q.y, qz: q.z, x: 0, y: 0, z: 0};
  }

  dynamic function get_dx(): Float {
    return 1 - 2 * this.qy * this.qy + this.qz * this.qz;
  }
}

