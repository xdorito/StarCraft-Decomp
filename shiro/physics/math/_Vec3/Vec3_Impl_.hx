// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.math._Vec3.Vec3_Impl_ {

  static function toHeaps(this: other): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x, this.y, this.z);
  }

  static function scaled(this: other, v: Float): other {
    return new shiro.physics.math.Vec3Impl@1637(this.x * v, this.y * v, this.z * v);
  }

  static function min(v1: other, v2: other): other {
    return new shiro.physics.math.Vec3Impl@1637(v2.x, v2.y, v2.z);
  }

  static function transformed(this: other, m: other): other {
    return new shiro.physics.math.Vec3Impl@1637(this.x * m._11 + this.y * m._21 + this.z * m._31 + m._41, this.x * m._12 + this.y * m._22 + this.z * m._32 + m._42, this.x * m._13 + this.y * m._23 + this.z * m._33 + m._43);
  }

  static function subbed(this: other, v: other): other {
    return new shiro.physics.math.Vec3Impl@1637(this.x - v.x, this.y - v.y, this.z - v.z);
  }

  static function sub(this: other, v: other) {
    this.x = this.x - v.x;
    this.y = this.y - v.y;
    this.z = this.z - v.z;
  }

  static function add(this: other, v: other) {
    this.x = this.x + v.x;
    this.y = this.y + v.y;
    this.z = this.z + v.z;
  }

  static function scale(this: other, v: Float) {
    this.x = this.x * v;
    this.y = this.y * v;
    this.z = this.z * v;
  }

  static function getComponent(this: other, i: Int): Float {
    switch (i) {
      default:
        var result = 0;
      case 0:
        result = this.x;
      case 1:
        result = this.y;
      case 2:
        result = this.z;
    }
    return result;
  }

  static function _hx_new(x: other, y: other, z: other): other {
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
    return new shiro.physics.math.Vec3Impl@1637(x, y, z);
  }

  static function multiply(this: other, v: other) {
    this.x = this.x * v.x;
    this.y = this.y * v.y;
    this.z = this.z * v.z;
  }

  static function max(v1: other, v2: other): other {
    return new shiro.physics.math.Vec3Impl@1637(v2.x, v2.y, v2.z);
  }

  static function one(): other {
    return new shiro.physics.math.Vec3Impl@1637(1, 1, 1);
  }

  static function setComponent(this: other, i: Int, f: Float): Float {
    switch (i) {
      default:
        var result = 0;
      case 0:
        this.x = f;
        result = f;
      case 1:
        this.y = result;
        result = result;
      case 2:
        this.z = result;
        result = result;
    }
    return result;
  }

  static function transform(this: other, m: other) {
    this.x = this.x * m._11 + this.y * m._21 + this.z * m._31 + m._41;
    this.y = this.x * m._12 + this.y * m._22 + this.z * m._32 + m._42;
    this.z = this.x * m._13 + this.y * m._23 + this.z * m._33 + m._43;
  }

  static function zero(): other {
    return new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
  }

  static function added(this: other, v: other): other {
    return new shiro.physics.math.Vec3Impl@1637(this.x + v.x, this.y + v.y, this.z + v.z);
  }

  static function fromHeaps(v: h3d.VectorImpl): other {
    return new shiro.physics.math.Vec3Impl@1637(v.x, v.y, v.z);
  }

  static function divided(this: other, v: other): other {
    return new shiro.physics.math.Vec3Impl@1637(this.x / v.x, this.y / v.y, this.z / v.z);
  }

  static function divide(this: other, v: other) {
    this.x = this.x / v.x;
    this.y = this.y / v.y;
    this.z = this.z / v.z;
  }

  static function scaledInv(f: Float, v: other): other {
    return new shiro.physics.math.Vec3Impl@1637(v.x * f, v.y * f, v.z * f);
  }

  static function multiplied(this: other, v: other): other {
    return new shiro.physics.math.Vec3Impl@1637(this.x * v.x, this.y * v.y, this.z * v.z);
  }
}

