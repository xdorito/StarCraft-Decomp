// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.math.$Vec3Impl extends hl.Class {

  dynamic function __constructor__(y: Float, z: Float, _: Float) {
    this.x = x;
    this.y = y;
    this.z = z;
  }
}

class shiro.physics.math.Vec3Impl {
  var x: Float;
  var y: Float;
  var z: Float;

  static function __constructor__(x: other, y: Float, z: Float, _: Float) {
    this.x = x;
    this.y = y;
    this.z = z;
  }

  function load(_: other) {
    this.x = v.x;
    this.y = v.y;
    this.z = v.z;
  }

  function set(y: Float, z: Float, _: Float) {
    this.x = x;
    this.y = y;
    this.z = z;
  }

  function clone(): other {
    return new shiro.physics.math.Vec3Impl@1637(this.x, this.y, this.z);
  }

  function sub(_: other) {
    this.x = this.x - v.x;
    this.y = this.y - v.y;
    this.z = this.z - v.z;
  }

  function subbed(_: other): other {
    return new shiro.physics.math.Vec3Impl@1637(this.x - v.x, this.y - v.y, this.z - v.z);
  }

  function add(_: other) {
    this.x = this.x + v.x;
    this.y = this.y + v.y;
    this.z = this.z + v.z;
  }

  function added(_: other): other {
    return new shiro.physics.math.Vec3Impl@1637(this.x + v.x, this.y + v.y, this.z + v.z);
  }

  function scale(_: Float) {
    this.x = this.x * f;
    this.y = this.y * f;
    this.z = this.z * f;
  }

  function scaled(_: Float): other {
    return new shiro.physics.math.Vec3Impl@1637(this.x * f, this.y * f, this.z * f);
  }

  function multiply(_: other) {
    this.x = this.x * v.x;
    this.y = this.y * v.y;
    this.z = this.z * v.z;
  }

  function multiplied(_: other): other {
    return new shiro.physics.math.Vec3Impl@1637(this.x * v.x, this.y * v.y, this.z * v.z);
  }

  function divide(_: other) {
    this.x = this.x / v.x;
    this.y = this.y / v.y;
    this.z = this.z / v.z;
  }

  function divided(_: other): other {
    return new shiro.physics.math.Vec3Impl@1637(this.x / v.x, this.y / v.y, this.z / v.z);
  }

  function normalize() {
    // math_sqrt@15808
    this.x = this.x * 1 / math_sqrt(this.x * this.x + this.y * this.y + this.z * this.z);
    this.y = this.y * 1 / math_sqrt(this.x * this.x + this.y * this.y + this.z * this.z);
    this.z = this.z * 1 / math_sqrt(this.x * this.x + this.y * this.y + this.z * this.z);
  }

  function normalized(): other {
    // math_sqrt@15808
    return new shiro.physics.math.Vec3Impl@1637(this.x * 1 / math_sqrt(this.x * this.x + this.y * this.y + this.z * this.z), this.y * 1 / math_sqrt(this.x * this.x + this.y * this.y + this.z * this.z), this.z * 1 / math_sqrt(this.x * this.x + this.y * this.y + this.z * this.z));
  }

  function normalizedOr(_: other): other {
    var v = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    var lenSq = this.x * this.x + this.y * this.y + this.z * this.z;
    v.x = alternate.x;
    v.y = alternate.y;
    v.z = alternate.z;
    // math_sqrt@15808
    v.x = this.x * 1 / math_sqrt(lenSq);
    v.y = this.y * 1 / math_sqrt(lenSq);
    v.z = this.z * 1 / math_sqrt(lenSq);
    return v;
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
    return "{" + __alloc__(ftos(this.x, [missing expr]), [missing expr]) + "," + __alloc__(ftos(this.y, [missing expr]), [missing expr]) + "," + __alloc__(ftos(this.z, [missing expr]), [missing expr]) + "}";
  }

  function lengthSq(): Float {
    return this.x * this.x + this.y * this.y + this.z * this.z;
  }

  function length(): Float {
    // math_sqrt@15808
    return math_sqrt(this.x * this.x + this.y * this.y + this.z * this.z);
  }

  function isClose(maxDistSq: other, _: Float): Bool {
    return false;
  }

  function isNearZero(): Bool {
    return false;
  }

  function hasNaN(): Bool {
    // math_isnan@622
    if (!math_isnan(this.x)) {
      // math_isnan@622
      if (!math_isnan(this.y)) {
        // math_isnan@622
      }
    }
    if (!math_isnan(this.z)) {
    }
    return true;
  }

  function getNormalizedPerpendicular(): other {
    var result = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    // math_sqrt@15808
    var invLen = 1 / math_sqrt(this.x * this.x + this.z * this.z);
    result.x = this.z * invLen;
    result.y = 0 * invLen;
    result.z = -this.x * invLen;
    // math_sqrt@15808
    invLen = math_sqrt(this.y * this.y + this.z * this.z);
    result.x = 0 * invLen;
    result.y = this.z * invLen;
    result.z = -this.y * invLen;
    return result;
  }

  function transform(_: other) {
    var px = this.x * m._11 + this.y * m._21 + this.z * m._31 + m._41;
    var py = this.x * m._12 + this.y * m._22 + this.z * m._32 + m._42;
    var pz = this.x * m._13 + this.y * m._23 + this.z * m._33 + m._43;
    this.x = px;
    this.y = py;
    this.z = pz;
  }

  function transformed(_: other): other {
    var px = this.x * m._11 + this.y * m._21 + this.z * m._31 + m._41;
    var py = this.x * m._12 + this.y * m._22 + this.z * m._32 + m._42;
    var pz = this.x * m._13 + this.y * m._23 + this.z * m._33 + m._43;
    return new shiro.physics.math.Vec3Impl@1637(px, py, pz);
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
    return new shiro.physics.math.Vec3Impl@1637(px, py, pz);
  }

  function transform3x3Transposed(_: other) {
    var px = this.x * m._11 + this.y * m._12 + this.z * m._13;
    var py = this.x * m._21 + this.y * m._22 + this.z * m._23;
    var pz = this.x * m._31 + this.y * m._32 + this.z * m._33;
    this.x = px;
    this.y = py;
    this.z = pz;
  }

  function transformed3x3Transposed(_: other): other {
    var px = this.x * m._11 + this.y * m._12 + this.z * m._13;
    var py = this.x * m._21 + this.y * m._22 + this.z * m._23;
    var pz = this.x * m._31 + this.y * m._32 + this.z * m._33;
    return new shiro.physics.math.Vec3Impl@1637(px, py, pz);
  }

  function dot(_: other): Float {
    return this.x * b.x + this.y * b.y + this.z * b.z;
  }

  function cross(_: other): other {
    return new shiro.physics.math.Vec3Impl@1637(this.y * b.z - this.z * b.y, this.z * b.x - this.x * b.z, this.x * b.y - this.y * b.x);
  }

  function equals(_: other): Bool {
    if (this.x == v.x) {
      if (this.y == v.y) {
      }
    }
    if (this.z == v.z) {
    }
    return false;
  }

  function abs(): other {
    return new shiro.physics.math.Vec3Impl@1637(this.x, this.y, this.z);
  }

  function getLowestComponentIndex(): Int {
    return 2;
    return 0;
    return 2;
    return 1;
  }

  function getHighestComponentIndex(): Int {
    return 2;
    return 0;
    return 2;
    return 1;
  }

  function __string(): hl.Bytes {
    // toString@10331
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class shiro.physics.math._Vec3.$Vec3_Impl_ extends hl.Class {

  dynamic function toHeaps(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x, this.y, this.z);
  }

  dynamic function scaled(v: Float): other {
    return new shiro.physics.math.Vec3Impl@1637(this.x * v, this.y * v, this.z * v);
  }

  dynamic function min(v2: other): other {
    return new shiro.physics.math.Vec3Impl@1637(v2.x, v2.y, v2.z);
  }

  dynamic function transformed(m: other): other {
    return new shiro.physics.math.Vec3Impl@1637(this.x * m._11 + this.y * m._21 + this.z * m._31 + m._41, this.x * m._12 + this.y * m._22 + this.z * m._32 + m._42, this.x * m._13 + this.y * m._23 + this.z * m._33 + m._43);
  }

  dynamic function subbed(v: other): other {
    return new shiro.physics.math.Vec3Impl@1637(this.x - v.x, this.y - v.y, this.z - v.z);
  }

  dynamic function sub(v: other) {
    this.x = this.x - v.x;
    this.y = this.y - v.y;
    this.z = this.z - v.z;
  }

  dynamic function add(v: other) {
    this.x = this.x + v.x;
    this.y = this.y + v.y;
    this.z = this.z + v.z;
  }

  dynamic function scale(v: Float) {
    this.x = this.x * v;
    this.y = this.y * v;
    this.z = this.z * v;
  }

  dynamic function getComponent(i: Int): Float {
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

  dynamic function _hx_new(y: other, z: other): other {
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

  dynamic function multiply(v: other) {
    this.x = this.x * v.x;
    this.y = this.y * v.y;
    this.z = this.z * v.z;
  }

  dynamic function max(v2: other): other {
    return new shiro.physics.math.Vec3Impl@1637(v2.x, v2.y, v2.z);
  }

  dynamic function one(): other {
    return new shiro.physics.math.Vec3Impl@1637(1, 1, 1);
  }

  dynamic function setComponent(i: Int, f: Float): Float {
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

  dynamic function transform(m: other) {
    this.x = this.x * m._11 + this.y * m._21 + this.z * m._31 + m._41;
    this.y = this.x * m._12 + this.y * m._22 + this.z * m._32 + m._42;
    this.z = this.x * m._13 + this.y * m._23 + this.z * m._33 + m._43;
  }

  dynamic function zero(): other {
    return new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
  }

  dynamic function added(v: other): other {
    return new shiro.physics.math.Vec3Impl@1637(this.x + v.x, this.y + v.y, this.z + v.z);
  }

  dynamic function fromHeaps(): other {
    return new shiro.physics.math.Vec3Impl@1637(v.x, v.y, v.z);
  }

  dynamic function divided(v: other): other {
    return new shiro.physics.math.Vec3Impl@1637(this.x / v.x, this.y / v.y, this.z / v.z);
  }

  dynamic function divide(v: other) {
    this.x = this.x / v.x;
    this.y = this.y / v.y;
    this.z = this.z / v.z;
  }

  dynamic function scaledInv(v: other): other {
    return new shiro.physics.math.Vec3Impl@1637(v.x * f, v.y * f, v.z * f);
  }

  dynamic function multiplied(v: other): other {
    return new shiro.physics.math.Vec3Impl@1637(this.x * v.x, this.y * v.y, this.z * v.z);
  }
}

