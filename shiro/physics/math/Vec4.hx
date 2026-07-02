// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.math.$Vec4Impl extends hl.Class {

  dynamic function __constructor__(y: Float, z: Float, w: Float, _: Float) {
    this.x = x;
    this.y = y;
    this.z = z;
    this.w = w;
  }
}

class shiro.physics.math.Vec4Impl {
  var x: Float;
  var y: Float;
  var z: Float;
  var w: Float;

  static function __constructor__(x: other, y: Float, z: Float, w: Float, _: Float) {
    this.x = x;
    this.y = y;
    this.z = z;
    this.w = w;
  }

  function load(_: other) {
    this.x = v.x;
    this.y = v.y;
    this.z = v.z;
    this.w = v.w;
  }

  function set(y: Float, z: Float, w: Float, _: Float) {
    this.x = x;
    this.y = y;
    this.z = z;
    this.w = w;
  }

  function sub(_: other) {
    this.x = this.x - v.x;
    this.y = this.y - v.y;
    this.z = this.z - v.z;
    this.w = this.w - this.w;
  }

  function subbed(_: other): other {
    return new shiro.physics.math.Vec4Impl@1949(this.x - v.x, this.y - v.y, this.z - v.z, this.w - v.w);
  }

  function add(_: other) {
    this.x = this.x + v.x;
    this.y = this.y + v.y;
    this.z = this.z + v.z;
    this.w = this.w + v.w;
  }

  function added(_: other): other {
    return new shiro.physics.math.Vec4Impl@1949(this.x + v.x, this.y + v.y, this.z + v.z, this.w + v.w);
  }

  function scale(_: Float) {
    this.x = this.x * f;
    this.y = this.y * f;
    this.z = this.z * f;
    this.w = this.w * f;
  }

  function scaled(_: Float): other {
    return new shiro.physics.math.Vec4Impl@1949(this.x * f, this.y * f, this.z * f, this.w * f);
  }

  function divide(_: other) {
    this.x = this.x / v.x;
    this.y = this.y / v.y;
    this.z = this.z / v.z;
    this.w = this.w / v.w;
  }

  function divided(_: other): other {
    return new shiro.physics.math.Vec4Impl@1949(this.x / v.x, this.y / v.y, this.z / v.z, this.w / v.w);
  }

  function transform(_: other) {
    var px = this.x * m._11 + this.y * m._21 + this.z * m._31 + this.w * m._41;
    var py = this.x * m._12 + this.y * m._22 + this.z * m._32 + this.w * m._42;
    var pz = this.x * m._13 + this.y * m._23 + this.z * m._33 + this.w * m._43;
    var pw = this.x * m._14 + this.y * m._24 + this.z * m._34 + this.w * m._44;
    this.x = px;
    this.y = py;
    this.z = pz;
    this.w = pw;
  }

  function transformed(_: other): other {
    var px = this.x * m._11 + this.y * m._21 + this.z * m._31 + this.w * m._41;
    var py = this.x * m._12 + this.y * m._22 + this.z * m._32 + this.w * m._42;
    var pz = this.x * m._13 + this.y * m._23 + this.z * m._33 + this.w * m._43;
    var pw = this.x * m._14 + this.y * m._24 + this.z * m._34 + this.w * m._44;
    return new shiro.physics.math.Vec4Impl@1949(px, py, pz, pw);
  }

  function transform3x4(_: other) {
    var px = this.x * m._11 + this.y * m._21 + this.z * m._31 + this.w * m._41;
    var py = this.x * m._12 + this.y * m._22 + this.z * m._32 + this.w * m._42;
    var pz = this.x * m._13 + this.y * m._23 + this.z * m._33 + this.w * m._43;
    this.x = px;
    this.y = py;
    this.z = pz;
  }

  function transformed3x4(_: other): other {
    var px = this.x * m._11 + this.y * m._21 + this.z * m._31 + this.w * m._41;
    var py = this.x * m._12 + this.y * m._22 + this.z * m._32 + this.w * m._42;
    var pz = this.x * m._13 + this.y * m._23 + this.z * m._33 + this.w * m._43;
    return new shiro.physics.math.Vec4Impl@1949(px, py, pz, 0);
  }

  function transform3x3(_: other) {
    var px = this.x * m._11 + this.y * m._21 + this.z * m._31;
    var py = this.x * m._12 + this.y * m._22 + this.z * m._32;
    var pz = this.x * m._13 + this.y * m._23 + this.z * m._33;
    this.x = px;
    this.y = py;
    this.z = pz;
  }

  function transformed3x3(_: other): other {
    var px = this.x * m._11 + this.y * m._21 + this.z * m._31;
    var py = this.x * m._12 + this.y * m._22 + this.z * m._32;
    var pz = this.x * m._13 + this.y * m._23 + this.z * m._33;
    return new shiro.physics.math.Vec4Impl@1949(px, py, pz, 0);
  }

  function toString(): <none> {
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    return "{" + __alloc__(ftos(this.x, [missing expr]), [missing expr]) + "," + __alloc__(ftos(this.y, [missing expr]), [missing expr]) + "," + __alloc__(ftos(this.z, [missing expr]), [missing expr]) + "," + __alloc__(ftos(this.w, [missing expr]), [missing expr]) + "}";
  }

  function lengthSq(): Float {
    return this.x * this.x + this.y * this.y + this.z * this.z + this.w * this.w;
  }

  function __string(): hl.Bytes {
    // toString@11873
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class shiro.physics.math._Vec4.$Vec4_Impl_ extends hl.Class {

  dynamic function scale(v: Float) {
    this.x = this.x * v;
    this.y = this.y * v;
    this.z = this.z * v;
    this.w = this.w * v;
  }

  dynamic function fromHeaps(): other {
    return new shiro.physics.math.Vec4Impl@1949(v.x, v.y, v.z, v.w);
  }

  dynamic function scaledInv(v: other): other {
    return new shiro.physics.math.Vec4Impl@1949(v.x * f, v.y * f, v.z * f, v.w * f);
  }

  dynamic function _hx_new(y: other, z: other, w: other): other {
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

  dynamic function add(v: other) {
    this.x = this.x + v.x;
    this.y = this.y + v.y;
    this.z = this.z + v.z;
    this.w = this.w + v.w;
  }

  dynamic function subbed(v: other): other {
    return new shiro.physics.math.Vec4Impl@1949(this.x - v.x, this.y - v.y, this.z - v.z, this.w - v.w);
  }

  dynamic function max(v2: other): other {
    return new shiro.physics.math.Vec4Impl@1949(v2.x, v2.y, v2.z, 0);
  }

  dynamic function min(v2: other): other {
    return new shiro.physics.math.Vec4Impl@1949(v2.x, v2.y, v2.z, 0);
  }

  dynamic function toHeaps(): h3d.Vector4Impl {
    return new h3d.Vector4Impl@323(this.x, this.y, this.z, this.w);
  }

  dynamic function added(v: other): other {
    return new shiro.physics.math.Vec4Impl@1949(this.x + v.x, this.y + v.y, this.z + v.z, this.w + v.w);
  }

  dynamic function divided(v: other): other {
    return new shiro.physics.math.Vec4Impl@1949(this.x / v.x, this.y / v.y, this.z / v.z, this.w / v.w);
  }

  dynamic function scaled(v: Float): other {
    return new shiro.physics.math.Vec4Impl@1949(this.x * v, this.y * v, this.z * v, this.w * v);
  }

  dynamic function divide(v: other) {
    this.x = this.x / v.x;
    this.y = this.y / v.y;
    this.z = this.z / v.z;
    this.w = this.w / v.w;
  }

  dynamic function sub(v: other) {
    this.x = this.x - v.x;
    this.y = this.y - v.y;
    this.z = this.z - v.z;
    this.w = this.w - this.w;
  }
}

