// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d._Vector4.Vector4_Impl_ {

  static function sub(this: h3d.Vector4Impl, v: h3d.Vector4Impl): h3d.Vector4Impl {
    return new h3d.Vector4Impl@323(this.x - v.x, this.y - v.y, this.z - v.z, this.w - v.w);
  }

  static function _hx_new(x: other, y: other, z: other, w: other): h3d.Vector4Impl {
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
    w = if (w == null) {
      1;
    } else {
      w;
    };
    return new h3d.Vector4Impl@323(x, y, z, w);
  }

  static function transform(this: h3d.Vector4Impl, m: h3d.MatrixImpl) {
    this.x = this.x * m._11 + this.y * m._21 + this.z * m._31 + this.w * m._41;
    this.y = this.x * m._12 + this.y * m._22 + this.z * m._32 + this.w * m._42;
    this.z = this.x * m._13 + this.y * m._23 + this.z * m._33 + this.w * m._43;
    this.w = this.x * m._14 + this.y * m._24 + this.z * m._34 + this.w * m._44;
  }

  static function add(this: h3d.Vector4Impl, v: h3d.Vector4Impl): h3d.Vector4Impl {
    return new h3d.Vector4Impl@323(this.x + v.x, this.y + v.y, this.z + v.z, this.w + v.w);
  }

  static function fromArray(a: hl.types.ArrayBytes_Float): h3d.Vector4Impl {
    var r = new h3d.Vector4Impl@323(0, 0, 0, 1);
    if (a.length > 0) {
      if (a.length <= 0) {
      }
    }
    if (a.length > 1) {
      if (a.length <= 1) {
      }
    }
    if (a.length > 2) {
      if (a.length <= 2) {
      }
    }
    if (a.length > 3) {
      if (a.length <= 3) {
      }
    }
    return r;
  }

  static function transformed(this: h3d.Vector4Impl, m: h3d.MatrixImpl): h3d.Vector4Impl {
    return new h3d.Vector4Impl@323(this.x * m._11 + this.y * m._21 + this.z * m._31 + this.w * m._41, this.x * m._12 + this.y * m._22 + this.z * m._32 + this.w * m._42, this.x * m._13 + this.y * m._23 + this.z * m._33 + this.w * m._43, this.x * m._14 + this.y * m._24 + this.z * m._34 + this.w * m._44);
  }

  static function fromColor(c: Int, scale: other): h3d.Vector4Impl {
    scale = if (scale == null) {
      1;
    } else {
      scale;
    };
    var s = scale / 255;
    return new h3d.Vector4Impl@323(c >> 16 && 255 * s, c >> 8 && 255 * s, c && 255 * s, c >> 24 * s);
  }
}

