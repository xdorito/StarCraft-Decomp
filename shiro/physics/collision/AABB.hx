// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.$AABB extends hl.Class {

  dynamic function empty(): other {
    return new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(340282347000000000000000000000000000000, 340282347000000000000000000000000000000, 340282347000000000000000000000000000000), new shiro.physics.math.Vec3Impl@1637(-340282347000000000000000000000000000000, -340282347000000000000000000000000000000, -340282347000000000000000000000000000000));
  }

  dynamic function __constructor__(max: other, _: other) {
    this.min = min;
    this.max = max;
  }
}

class shiro.physics.collision.AABB {
  var min: other;
  var max: other;

  static function empty(): other {
    return new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(340282347000000000000000000000000000000, 340282347000000000000000000000000000000, 340282347000000000000000000000000000000), new shiro.physics.math.Vec3Impl@1637(-340282347000000000000000000000000000000, -340282347000000000000000000000000000000, -340282347000000000000000000000000000000));
  }

  static function __constructor__(min: other, max: other, _: other) {
    this.min = min;
    this.max = max;
  }

  function load(_: other) {
    this.min.x = b.min.x;
    this.min.y = b.min.y;
    this.min.z = b.min.z;
    this.max.x = b.max.x;
    this.max.y = b.max.y;
    this.max.z = b.max.z;
  }

  function collide(_: other): Bool {
    if (this.min.x <= b.max.x) {
      if (this.min.y <= b.max.y) {
        if (this.min.z <= b.max.z) {
          if (b.min.x <= this.max.x) {
            if (b.min.y <= this.max.y) {
            }
          }
        }
      }
    }
    if (b.min.z <= this.max.z) {
    }
    return !true;
  }

  function containsAABB(_: other): Bool {
    return false;
  }

  function raycast(_: other): Float {
    if (this.max.z - ray.origin.z / ray.direction.z <= reg21) {
    }
    return 340282347000000000000000000000000000000;
    return this.max.z - ray.origin.z / ray.direction.z;
  }

  function getCenter(): other {
    return new shiro.physics.math.Vec3Impl@1637(this.min.x + this.max.x * 0.5, this.min.y + this.max.y * 0.5, this.min.z + this.max.z * 0.5);
  }

  function getExtent(): other {
    return new shiro.physics.math.Vec3Impl@1637(this.max.x - this.min.x, this.max.y - this.min.y, this.max.z - this.min.z);
  }

  function getVolume(): Float {
    var extent.x = this.max.x - this.min.x;
    var extent.y = this.max.y - this.min.y;
    var extent.z = this.max.z - this.min.z;
    return extent.x * extent.y * extent.z;
  }

  function offset(_: other): other {
    this.min.x = this.min.x + v.x;
    this.min.y = this.min.y + v.y;
    this.min.z = this.min.z + v.z;
    this.max.x = this.max.x + v.x;
    this.max.y = this.max.y + v.y;
    this.max.z = this.max.z + v.z;
    return this;
  }

  function clone(): other {
    return new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.min.x, this.min.y, this.min.z), new shiro.physics.math.Vec3Impl@1637(this.max.x, this.max.y, this.max.z));
  }

  function merge(_: other) {
    this.min.x = a.min.x;
    this.min.y = a.min.y;
    this.min.z = a.min.z;
    this.max.x = a.max.x;
    this.max.y = a.max.y;
    this.max.z = a.max.z;
  }

  function mergeTwo(b: other, _: other) {
    this.min.x = b.min.x;
    this.min.y = b.min.y;
    this.min.z = b.min.z;
    this.max.x = b.max.x;
    this.max.y = b.max.y;
    this.max.z = b.max.z;
  }

  function addPos(_: other) {
    this.min.x = pos.x;
    this.min.y = pos.y;
    this.min.z = pos.z;
    this.max.x = pos.x;
    this.max.y = pos.y;
    this.max.z = pos.z;
  }

  function enlargeWithExtent(_: other) {
    this.min.x = this.min.x - extent.x;
    this.min.y = this.min.y - extent.y;
    this.min.z = this.min.z - extent.z;
    this.max.x = this.max.x + extent.x;
    this.max.y = this.max.y + extent.y;
    this.max.z = this.max.z + extent.z;
  }

  function scale(_: other) {
    this.min.x = this.min.x * v.x;
    this.min.y = this.min.y * v.y;
    this.min.z = this.min.z * v.z;
    this.max.x = this.max.x * v.x;
    this.max.y = this.max.y * v.y;
    this.max.z = this.max.z * v.z;
  }

  function scaled(_: other): other {
    var c = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.min.x, this.min.y, this.min.z), new shiro.physics.math.Vec3Impl@1637(this.max.x, this.max.y, this.max.z));
    c.min.x = c.min.x * v.x;
    c.min.y = c.min.y * v.y;
    c.min.z = c.min.z * v.z;
    c.max.x = c.max.x * v.x;
    c.max.y = c.max.y * v.y;
    c.max.z = c.max.z * v.z;
    return c;
  }

  function transform(_: other) {
    var oldMin.x = this.min.x;
    var oldMin.y = this.min.y;
    var oldMin.z = this.min.z;
    var oldMax.x = this.max.x;
    var oldMax.y = this.max.y;
    var oldMax.z = this.max.z;
    var offset.x = 0;
    var offset.y = 0;
    var offset.z = 0;
    offset.x = m._41;
    offset.y = m._42;
    offset.z = m._43;
    this.min.x = offset.x;
    this.min.y = offset.y;
    this.min.z = offset.z;
    this.max.x = offset.x;
    this.max.y = offset.y;
    this.max.z = offset.z;
    var _this.x = m._11;
    var _this.y = m._12;
    var _this.z = m._13;
    var a.x = _this.x * oldMin.x;
    var a.y = _this.y * oldMin.x;
    var a.z = _this.z * oldMin.x;
    var b.x = _this.x * oldMax.x;
    var b.y = _this.y * oldMax.x;
    var b.z = _this.z * oldMax.x;
    this.min.x = this.min.x + b.x;
    this.min.y = this.min.y + b.y;
    this.min.z = this.min.z + b.z;
    this.max.x = this.max.x + reg29;
    this.max.y = this.max.y + reg30;
    this.max.z = this.max.z + reg31;
    _this.x = m._21;
    _this.y = m._22;
    _this.z = m._23;
    a.x = _this.x * oldMin.y;
    a.y = _this.y * oldMin.y;
    a.z = _this.z * oldMin.y;
    b.x = _this.x * oldMax.y;
    b.y = _this.y * oldMax.y;
    b.z = _this.z * oldMax.y;
    this.min.x = this.min.x + b.x;
    this.min.y = this.min.y + b.y;
    this.min.z = this.min.z + b.z;
    this.max.x = this.max.x + reg36;
    this.max.y = this.max.y + reg37;
    this.max.z = this.max.z + reg38;
    _this.x = m._31;
    _this.y = m._32;
    _this.z = m._33;
    a.x = _this.x * oldMin.z;
    a.y = _this.y * oldMin.z;
    a.z = _this.z * oldMin.z;
    b.x = _this.x * oldMax.z;
    b.y = _this.y * oldMax.z;
    b.z = _this.z * oldMax.z;
    this.min.x = this.min.x + b.x;
    this.min.y = this.min.y + b.y;
    this.min.z = this.min.z + b.z;
    this.max.x = this.max.x + reg40;
    this.max.y = this.max.y + reg41;
    this.max.z = this.max.z + reg42;
  }

  function transformed(_: other): other {
    var c = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.min.x, this.min.y, this.min.z), new shiro.physics.math.Vec3Impl@1637(this.max.x, this.max.y, this.max.z));
    c.min.x = m._41;
    c.min.y = m._42;
    c.min.z = m._43;
    c.max.x = m._41;
    c.max.y = m._42;
    c.max.z = m._43;
    c.min.x = c.min.x + m._11 * c.max.x;
    c.min.y = c.min.y + m._12 * c.max.x;
    c.min.z = c.min.z + m._13 * c.max.x;
    c.max.x = c.max.x + reg33;
    c.max.y = c.max.y + reg34;
    c.max.z = c.max.z + reg35;
    c.min.x = c.min.x + m._21 * c.max.y;
    c.min.y = c.min.y + m._22 * c.max.y;
    c.min.z = c.min.z + m._23 * c.max.y;
    c.max.x = c.max.x + reg40;
    c.max.y = c.max.y + reg41;
    c.max.z = c.max.z + reg42;
    c.min.x = c.min.x + m._31 * c.max.z;
    c.min.y = c.min.y + m._32 * c.max.z;
    c.min.z = c.min.z + m._33 * c.max.z;
    c.max.x = c.max.x + reg44;
    c.max.y = c.max.y + reg45;
    c.max.z = c.max.z + reg46;
    return c;
  }

  function toString(): <none> {
    // string@388
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    return "{min:" + string(this.min) + ",max:" + string(this.max) + "}";
  }

  function __string(): hl.Bytes {
    // toString@12109
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

