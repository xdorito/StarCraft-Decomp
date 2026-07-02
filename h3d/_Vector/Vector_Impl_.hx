// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d._Vector.Vector_Impl_ {

  static function transform(this: h3d.VectorImpl, m: h3d.MatrixImpl) {
    this.x = this.x * m._11 + this.y * m._21 + this.z * m._31 + m._41;
    this.y = this.x * m._12 + this.y * m._22 + this.z * m._32 + m._42;
    this.z = this.x * m._13 + this.y * m._23 + this.z * m._33 + m._43;
  }

  static function toVector(this: h3d.VectorImpl): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x, this.y, this.z);
  }

  static function transformed(this: h3d.VectorImpl, m: h3d.MatrixImpl): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x * m._11 + this.y * m._21 + this.z * m._31 + m._41, this.x * m._12 + this.y * m._22 + this.z * m._32 + m._42, this.x * m._13 + this.y * m._23 + this.z * m._33 + m._43);
  }

  static function fromArray(a: hl.types.ArrayBytes_Float): h3d.VectorImpl {
    var r = new h3d.VectorImpl@664(0, 0, 0);
    if (a.length > 0) {
      if (a.length <= 0) {
      }
      r.x = a.bytes[0 << 3];
    }
    if (a.length > 1) {
      if (a.length <= 1) {
      }
      r.y = a.bytes[1 << 3];
    }
    if (a.length > 2) {
      if (a.length <= 2) {
      }
      r.z = a.bytes[2 << 3];
    }
    return r;
  }

  static function scaledInv(f: Float, v: h3d.VectorImpl): h3d.VectorImpl {
    return new h3d.VectorImpl@664(v.x * f, v.y * f, v.z * f);
  }

  static function _hx_new(x: other, y: other, z: other): h3d.VectorImpl {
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
    return new h3d.VectorImpl@664(x, y, z);
  }

  static function fromColor(c: Int, scale: other): h3d.VectorImpl {
    scale = if (scale == null) {
      1;
    } else {
      scale;
    };
    var s = scale / 255;
    return new h3d.VectorImpl@664(c >> 16 && 255 * s, c >> 8 && 255 * s, c && 255 * s);
  }

  static function add(this: h3d.VectorImpl, v: h3d.VectorImpl): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x + v.x, this.y + v.y, this.z + v.z);
  }

  static function scale(this: h3d.VectorImpl, v: Float) {
    this.x = this.x * v;
    this.y = this.y * v;
    this.z = this.z * v;
  }

  static function scaled(this: h3d.VectorImpl, v: Float): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x * v, this.y * v, this.z * v);
  }

  static function sub(this: h3d.VectorImpl, v: h3d.VectorImpl): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x - v.x, this.y - v.y, this.z - v.z);
  }

  static function toPoint(this: h3d.VectorImpl): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x, this.y, this.z);
  }
}

