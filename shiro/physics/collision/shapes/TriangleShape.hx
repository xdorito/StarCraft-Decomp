// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.shapes.$TriangleShape extends hl.Class {

  dynamic function __constructor__(v1: other, v2: other, _: other) {
    this.shapeType = 5;
    this.v0 = v0;
    this.v1 = v1;
    this.v2 = v2;
  }
}

class shiro.physics.collision.shapes.$TriangleSupport extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@12142
    __constructor__(this);
  }
}

class shiro.physics.collision.shapes.TriangleShape extends shiro.physics.collision.shapes.ConvexShape {
  var v0: other;
  var v1: other;
  var v2: other;

  static function __constructor__(v0: shiro.physics.collision.shapes.TriangleShape, v1: other, v2: other, _: other) {
    this.shapeType = 5;
    this.v0 = v0;
    this.v1 = v1;
    this.v2 = v2;
  }

  function toString(): <none> {
    return "Triangle";
  }

  function getLocalBounds(): other {
    return new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.v2.x, this.v2.y, this.v2.z), new shiro.physics.math.Vec3Impl@1637(this.v2.x, this.v2.y, this.v2.z));
  }

  function getLocalBoundsToBuffer(_: other) {
    out.min.x = this.v2.x;
    out.min.y = this.v2.y;
    out.min.z = this.v2.z;
    out.max.x = this.v2.x;
    out.max.y = this.v2.y;
    out.max.z = this.v2.z;
  }

  function getSurfaceNormal(_: other): other {
    var cross = new shiro.physics.math.Vec3Impl@1637(this.v1.y - this.v0.y * this.v2.z - this.v0.z - this.v1.z - this.v0.z * this.v2.y - this.v0.y, this.v1.z - this.v0.z * this.v2.x - this.v0.x - this.v1.x - this.v0.x * this.v2.z - this.v0.z, this.v1.x - this.v0.x * this.v2.y - this.v0.y - this.v1.y - this.v0.y * this.v2.x - this.v0.x);
    // math_sqrt@15808
    var len = math_sqrt(cross.x * cross.x + cross.y * cross.y + cross.z * cross.z);
    if (len != 0) {
      cross.x = cross.x * 1 / len;
      cross.y = cross.y * 1 / len;
      cross.z = cross.z * 1 / len;
    } else {
      cross.x = 0;
      cross.y = 0;
      cross.z = 1;
    }
    return cross;
  }

  function raycast(scale: other, transform: other, infos: other, _: other): Bool {
    var invTransform._11 = transform._22 * transform._33 * transform._44 - transform._22 * transform._34 * transform._43 - transform._32 * transform._23 * transform._44 + transform._32 * transform._24 * transform._43 + transform._42 * transform._23 * transform._34 - transform._42 * transform._24 * transform._33;
    var invTransform._12 = -transform._12 * transform._33 * transform._44 + transform._12 * transform._34 * transform._43 + transform._32 * transform._13 * transform._44 - transform._32 * transform._14 * transform._43 - transform._42 * transform._13 * transform._34 + transform._42 * transform._14 * transform._33;
    var invTransform._13 = transform._12 * transform._23 * transform._44 - transform._12 * transform._24 * transform._43 - transform._22 * transform._13 * transform._44 + transform._22 * transform._14 * transform._43 + transform._42 * transform._13 * transform._24 - transform._42 * transform._14 * transform._23;
    var invTransform._14 = -transform._12 * transform._23 * transform._34 + transform._12 * transform._24 * transform._33 + transform._22 * transform._13 * transform._34 - transform._22 * transform._14 * transform._33 - transform._32 * transform._13 * transform._24 + transform._32 * transform._14 * transform._23;
    var invTransform._21 = -transform._21 * transform._33 * transform._44 + transform._21 * transform._34 * transform._43 + transform._31 * transform._23 * transform._44 - transform._31 * transform._24 * transform._43 - transform._41 * transform._23 * transform._34 + transform._41 * transform._24 * transform._33;
    var invTransform._22 = transform._11 * transform._33 * transform._44 - transform._11 * transform._34 * transform._43 - transform._31 * transform._13 * transform._44 + transform._31 * transform._14 * transform._43 + transform._41 * transform._13 * transform._34 - transform._41 * transform._14 * transform._33;
    var invTransform._23 = -transform._11 * transform._23 * transform._44 + transform._11 * transform._24 * transform._43 + transform._21 * transform._13 * transform._44 - transform._21 * transform._14 * transform._43 - transform._41 * transform._13 * transform._24 + transform._41 * transform._14 * transform._23;
    var invTransform._24 = transform._11 * transform._23 * transform._34 - transform._11 * transform._24 * transform._33 - transform._21 * transform._13 * transform._34 + transform._21 * transform._14 * transform._33 + transform._31 * transform._13 * transform._24 - transform._31 * transform._14 * transform._23;
    var invTransform._31 = transform._21 * transform._32 * transform._44 - transform._21 * transform._34 * transform._42 - transform._31 * transform._22 * transform._44 + transform._31 * transform._24 * transform._42 + transform._41 * transform._22 * transform._34 - transform._41 * transform._24 * transform._32;
    var invTransform._32 = -transform._11 * transform._32 * transform._44 + transform._11 * transform._34 * transform._42 + transform._31 * transform._12 * transform._44 - transform._31 * transform._14 * transform._42 - transform._41 * transform._12 * transform._34 + transform._41 * transform._14 * transform._32;
    var invTransform._33 = transform._11 * transform._22 * transform._44 - transform._11 * transform._24 * transform._42 - transform._21 * transform._12 * transform._44 + transform._21 * transform._14 * transform._42 + transform._41 * transform._12 * transform._24 - transform._41 * transform._14 * transform._22;
    var invTransform._34 = -transform._11 * transform._22 * transform._34 + transform._11 * transform._24 * transform._32 + transform._21 * transform._12 * transform._34 - transform._21 * transform._14 * transform._32 - transform._31 * transform._12 * transform._24 + transform._31 * transform._14 * transform._22;
    var invTransform._41 = -transform._21 * transform._32 * transform._43 + transform._21 * transform._33 * transform._42 + transform._31 * transform._22 * transform._43 - transform._31 * transform._23 * transform._42 - transform._41 * transform._22 * transform._33 + transform._41 * transform._23 * transform._32;
    var invTransform._42 = transform._11 * transform._32 * transform._43 - transform._11 * transform._33 * transform._42 - transform._31 * transform._12 * transform._43 + transform._31 * transform._13 * transform._42 + transform._41 * transform._12 * transform._33 - transform._41 * transform._13 * transform._32;
    var invTransform._43 = -transform._11 * transform._22 * transform._43 + transform._11 * transform._23 * transform._42 + transform._21 * transform._12 * transform._43 - transform._21 * transform._13 * transform._42 - transform._41 * transform._12 * transform._23 + transform._41 * transform._13 * transform._22;
    var invTransform._44 = transform._11 * transform._22 * transform._33 - transform._11 * transform._23 * transform._32 - transform._21 * transform._12 * transform._33 + transform._21 * transform._13 * transform._32 + transform._31 * transform._12 * transform._23 - transform._31 * transform._13 * transform._22;
    invTransform._11 = invTransform._11 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._12 = invTransform._12 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._13 = invTransform._13 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._14 = invTransform._14 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._21 = invTransform._21 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._22 = invTransform._22 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._23 = invTransform._23 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._24 = invTransform._24 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._31 = invTransform._31 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._32 = invTransform._32 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._33 = invTransform._33 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._34 = invTransform._34 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._41 = invTransform._41 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._42 = invTransform._42 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._43 = invTransform._43 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._44 = invTransform._44 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    var torigin.x = ray.origin.x * invTransform._11 + ray.origin.y * invTransform._21 + ray.origin.z * invTransform._31 + invTransform._41;
    var torigin.y = ray.origin.x * invTransform._12 + ray.origin.y * invTransform._22 + ray.origin.z * invTransform._32 + invTransform._42;
    var torigin.z = ray.origin.x * invTransform._13 + ray.origin.y * invTransform._23 + ray.origin.z * invTransform._33 + invTransform._43;
    var _this.x = ray.direction.x * invTransform._11 + ray.direction.y * invTransform._21 + ray.direction.z * invTransform._31;
    var _this.y = ray.direction.x * invTransform._12 + ray.direction.y * invTransform._22 + ray.direction.z * invTransform._32;
    var _this.z = ray.direction.x * invTransform._13 + ray.direction.y * invTransform._23 + ray.direction.z * invTransform._33;
    var fraction = 340282347000000000000000000000000000000;
    if (0 <= torigin.x - this.v0.x * scale.x * _this.y * this.v2.z * scale.z - this.v0.z * scale.z - _this.z * this.v2.y * scale.y - this.v0.y * scale.y + torigin.y - this.v0.y * scale.y * _this.z * this.v2.x * scale.x - this.v0.x * scale.x - _this.x * this.v2.z * scale.z - this.v0.z * scale.z + torigin.z - this.v0.z * scale.z * _this.x * this.v2.y * scale.y - this.v0.y * scale.y - _this.y * this.v2.x * scale.x - this.v0.x * scale.x * 1 / this.v1.x * scale.x - this.v0.x * scale.x * _this.y * this.v2.z * scale.z - this.v0.z * scale.z - _this.z * this.v2.y * scale.y - this.v0.y * scale.y + this.v1.y * scale.y - this.v0.y * scale.y * _this.z * this.v2.x * scale.x - this.v0.x * scale.x - _this.x * this.v2.z * scale.z - this.v0.z * scale.z + this.v1.z * scale.z - this.v0.z * scale.z * _this.x * this.v2.y * scale.y - this.v0.y * scale.y - _this.y * this.v2.x * scale.x - this.v0.x * scale.x) {
      if (0 <= _this.x * torigin.y - this.v0.y * scale.y * this.v1.z * scale.z - this.v0.z * scale.z - torigin.z - this.v0.z * scale.z * this.v1.y * scale.y - this.v0.y * scale.y + _this.y * torigin.z - this.v0.z * scale.z * this.v1.x * scale.x - this.v0.x * scale.x - torigin.x - this.v0.x * scale.x * this.v1.z * scale.z - this.v0.z * scale.z + _this.z * torigin.x - this.v0.x * scale.x * this.v1.y * scale.y - this.v0.y * scale.y - torigin.y - this.v0.y * scale.y * this.v1.x * scale.x - this.v0.x * scale.x * 1 / this.v1.x * scale.x - this.v0.x * scale.x * _this.y * this.v2.z * scale.z - this.v0.z * scale.z - _this.z * this.v2.y * scale.y - this.v0.y * scale.y + this.v1.y * scale.y - this.v0.y * scale.y * _this.z * this.v2.x * scale.x - this.v0.x * scale.x - _this.x * this.v2.z * scale.z - this.v0.z * scale.z + this.v1.z * scale.z - this.v0.z * scale.z * _this.x * this.v2.y * scale.y - this.v0.y * scale.y - _this.y * this.v2.x * scale.x - this.v0.x * scale.x) {
        if (torigin.x - this.v0.x * scale.x * _this.y * this.v2.z * scale.z - this.v0.z * scale.z - _this.z * this.v2.y * scale.y - this.v0.y * scale.y + torigin.y - this.v0.y * scale.y * _this.z * this.v2.x * scale.x - this.v0.x * scale.x - _this.x * this.v2.z * scale.z - this.v0.z * scale.z + torigin.z - this.v0.z * scale.z * _this.x * this.v2.y * scale.y - this.v0.y * scale.y - _this.y * this.v2.x * scale.x - this.v0.x * scale.x * 1 / this.v1.x * scale.x - this.v0.x * scale.x * _this.y * this.v2.z * scale.z - this.v0.z * scale.z - _this.z * this.v2.y * scale.y - this.v0.y * scale.y + this.v1.y * scale.y - this.v0.y * scale.y * _this.z * this.v2.x * scale.x - this.v0.x * scale.x - _this.x * this.v2.z * scale.z - this.v0.z * scale.z + this.v1.z * scale.z - this.v0.z * scale.z * _this.x * this.v2.y * scale.y - this.v0.y * scale.y - _this.y * this.v2.x * scale.x - this.v0.x * scale.x + _this.x * torigin.y - this.v0.y * scale.y * this.v1.z * scale.z - this.v0.z * scale.z - torigin.z - this.v0.z * scale.z * this.v1.y * scale.y - this.v0.y * scale.y + _this.y * torigin.z - this.v0.z * scale.z * this.v1.x * scale.x - this.v0.x * scale.x - torigin.x - this.v0.x * scale.x * this.v1.z * scale.z - this.v0.z * scale.z + _this.z * torigin.x - this.v0.x * scale.x * this.v1.y * scale.y - this.v0.y * scale.y - torigin.y - this.v0.y * scale.y * this.v1.x * scale.x - this.v0.x * scale.x * 1 / this.v1.x * scale.x - this.v0.x * scale.x * _this.y * this.v2.z * scale.z - this.v0.z * scale.z - _this.z * this.v2.y * scale.y - this.v0.y * scale.y + this.v1.y * scale.y - this.v0.y * scale.y * _this.z * this.v2.x * scale.x - this.v0.x * scale.x - _this.x * this.v2.z * scale.z - this.v0.z * scale.z + this.v1.z * scale.z - this.v0.z * scale.z * _this.x * this.v2.y * scale.y - this.v0.y * scale.y - _this.y * this.v2.x * scale.x - this.v0.x * scale.x <= 1) {
        }
      }
    }
    fraction = this.v2.x * scale.x - this.v0.x * scale.x * torigin.y - this.v0.y * scale.y * this.v1.z * scale.z - this.v0.z * scale.z - torigin.z - this.v0.z * scale.z * this.v1.y * scale.y - this.v0.y * scale.y + this.v2.y * scale.y - this.v0.y * scale.y * torigin.z - this.v0.z * scale.z * this.v1.x * scale.x - this.v0.x * scale.x - torigin.x - this.v0.x * scale.x * this.v1.z * scale.z - this.v0.z * scale.z + this.v2.z * scale.z - this.v0.z * scale.z * torigin.x - this.v0.x * scale.x * this.v1.y * scale.y - this.v0.y * scale.y - torigin.y - this.v0.y * scale.y * this.v1.x * scale.x - this.v0.x * scale.x * 1 / this.v1.x * scale.x - this.v0.x * scale.x * _this.y * this.v2.z * scale.z - this.v0.z * scale.z - _this.z * this.v2.y * scale.y - this.v0.y * scale.y + this.v1.y * scale.y - this.v0.y * scale.y * _this.z * this.v2.x * scale.x - this.v0.x * scale.x - _this.x * this.v2.z * scale.z - this.v0.z * scale.z + this.v1.z * scale.z - this.v0.z * scale.z * _this.x * this.v2.y * scale.y - this.v0.y * scale.y - _this.y * this.v2.x * scale.x - this.v0.x * scale.x;
    infos.position.x = ray.origin.x + ray.direction.x * fraction;
    infos.position.y = ray.origin.y + ray.direction.y * fraction;
    infos.position.z = ray.origin.z + ray.direction.z * fraction;
    // math_sqrt@15808
    if (math_sqrt(this.v1.y - this.v0.y * this.v2.z - this.v0.z - this.v1.z - this.v0.z * this.v2.y - this.v0.y * this.v1.y - this.v0.y * this.v2.z - this.v0.z - this.v1.z - this.v0.z * this.v2.y - this.v0.y + this.v1.z - this.v0.z * this.v2.x - this.v0.x - this.v1.x - this.v0.x * this.v2.z - this.v0.z * this.v1.z - this.v0.z * this.v2.x - this.v0.x - this.v1.x - this.v0.x * this.v2.z - this.v0.z + this.v1.x - this.v0.x * this.v2.y - this.v0.y - this.v1.y - this.v0.y * this.v2.x - this.v0.x * this.v1.x - this.v0.x * this.v2.y - this.v0.y - this.v1.y - this.v0.y * this.v2.x - this.v0.x) != 0) {
    }
    infos.normal.x = 0 * transform._11 + 0 * transform._21 + 1 * transform._31;
    infos.normal.y = 0 * transform._12 + 0 * transform._22 + 1 * transform._32;
    infos.normal.z = 0 * transform._13 + 0 * transform._23 + 1 * transform._33;
    infos.fraction = fraction;
    return true;
    return false;
  }

  function isScaleValid(_: other): Bool {
    if (0.000001 <= scale.x) {
      if (0.000001 <= scale.y) {
      }
    }
    if (0.000001 <= scale.z) {
    }
    return !true;
  }

  function makeScaleValid(_: other) {
    scale.x = -0.000001;
    scale.y = -0.000001;
    scale.z = -0.000001;
  }

  function getSupportClass(): hl.Class {
    return shiro.physics.collision.shapes.$TriangleSupport;
  }

  function scaled(_: other): shiro.physics.collision.shapes.TriangleShape {
    return new shiro.physics.collision.shapes.TriangleShape@36096(new shiro.physics.math.Vec3Impl@1637(this.v0.x * scale.x, this.v0.y * scale.y, this.v0.z * scale.z), new shiro.physics.math.Vec3Impl@1637(this.v1.x * scale.x, this.v1.y * scale.y, this.v1.z * scale.z), new shiro.physics.math.Vec3Impl@1637(this.v2.x * scale.x, this.v2.y * scale.y, this.v2.z * scale.z));
  }
}

class shiro.physics.collision.shapes.TriangleSupport extends shiro.physics.collision.shapes.ConvexSupport {
  var v0: other;
  var v1: other;
  var v2: other;

  static function __constructor__(_: shiro.physics.collision.shapes.TriangleSupport) {
    // __constructor__@12142
    __constructor__(this);
  }

  function init(scale: shiro.physics.collision.shapes.Shape, _: other) {
    var tri = shape;
    this.v0.x = tri.v0.x * scale.x;
    this.v0.y = tri.v0.y * scale.y;
    this.v0.z = tri.v0.z * scale.z;
    this.v1.x = tri.v1.x * scale.x;
    this.v1.y = tri.v1.y * scale.y;
    this.v1.z = tri.v1.z * scale.z;
    this.v2.x = tri.v2.x * scale.x;
    this.v2.y = tri.v2.y * scale.y;
    this.v2.z = tri.v2.z * scale.z;
  }

  function getSupportWithMargin(out: other, _: other) {
    out.x = this.v0.x;
    out.y = this.v0.y;
    out.z = this.v0.z;
    out.x = this.v2.x;
    out.y = this.v2.y;
    out.z = this.v2.z;
    out.x = this.v1.x;
    out.y = this.v1.y;
    out.z = this.v1.z;
    out.x = this.v2.x;
    out.y = this.v2.y;
    out.z = this.v2.z;
    // math_sqrt@15808
    var len = math_sqrt(dir.x * dir.x + dir.y * dir.y + dir.z * dir.z);
    out.x = out.x + dir.x * 0 / len;
    out.y = out.y + dir.y * 0 / len;
    out.z = out.z + dir.z * 0 / len;
  }

  function getSupport(out: other, _: other) {
    var d1 = this.v0.x * dir.x + this.v0.y * dir.y + this.v0.z * dir.z;
    var d2 = this.v1.x * dir.x + this.v1.y * dir.y + this.v1.z * dir.z;
    var d3 = this.v2.x * dir.x + this.v2.y * dir.y + this.v2.z * dir.z;
    out.x = this.v0.x;
    out.y = this.v0.y;
    out.z = this.v0.z;
    out.x = this.v2.x;
    out.y = this.v2.y;
    out.z = this.v2.z;
    out.x = this.v1.x;
    out.y = this.v1.y;
    out.z = this.v1.z;
    out.x = this.v2.x;
    out.y = this.v2.y;
    out.z = this.v2.z;
  }

  function getMargin(): Float {
    return 0;
  }
}

