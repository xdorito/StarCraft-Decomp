// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.math._Vec4.Vec4_Impl_ {

  static function scale(this: other, v: Float) {
    this.x = this.x * v;
    this.y = this.y * v;
    this.z = this.z * v;
    this.w = this.w * v;
  }

  static function fromHeaps(v: h3d.Vector4Impl): other {
    return new shiro.physics.math.Vec4Impl@1949(v.x, v.y, v.z, v.w);
  }

  static function scaledInv(f: Float, v: other): other {
    return new shiro.physics.math.Vec4Impl@1949(v.x * f, v.y * f, v.z * f, v.w * f);
  }

  static function _hx_new(x: other, y: other, z: other, w: other): other {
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
      0;
    } else {
      w;
    };
    return new shiro.physics.math.Vec4Impl@1949(x, y, z, w);
  }

  static function add(this: other, v: other) {
    this.x = this.x + v.x;
    this.y = this.y + v.y;
    this.z = this.z + v.z;
    this.w = this.w + v.w;
  }

  static function subbed(this: other, v: other): other {
    return new shiro.physics.math.Vec4Impl@1949(this.x - v.x, this.y - v.y, this.z - v.z, this.w - v.w);
  }

  static function max(v1: other, v2: other): other {
    return new shiro.physics.math.Vec4Impl@1949(v2.x, v2.y, v2.z, 0);
  }

  static function min(v1: other, v2: other): other {
    return new shiro.physics.math.Vec4Impl@1949(v2.x, v2.y, v2.z, 0);
  }

  static function toHeaps(this: other): h3d.Vector4Impl {
    return new h3d.Vector4Impl@323(this.x, this.y, this.z, this.w);
  }

  static function added(this: other, v: other): other {
    return new shiro.physics.math.Vec4Impl@1949(this.x + v.x, this.y + v.y, this.z + v.z, this.w + v.w);
  }

  static function divided(this: other, v: other): other {
    return new shiro.physics.math.Vec4Impl@1949(this.x / v.x, this.y / v.y, this.z / v.z, this.w / v.w);
  }

  static function scaled(this: other, v: Float): other {
    return new shiro.physics.math.Vec4Impl@1949(this.x * v, this.y * v, this.z * v, this.w * v);
  }

  static function divide(this: other, v: other) {
    this.x = this.x / v.x;
    this.y = this.y / v.y;
    this.z = this.z / v.z;
    this.w = this.w / v.w;
  }

  static function sub(this: other, v: other) {
    this.x = this.x - v.x;
    this.y = this.y - v.y;
    this.z = this.z - v.z;
    this.w = this.w - this.w;
  }
}

