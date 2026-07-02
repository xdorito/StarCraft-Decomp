// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.shapes.$SphereShape extends hl.Class {

  dynamic function fromHeaps(position: other, rotation: other): shiro.physics.collision.shapes.SphereShape {
    var shape = new shiro.physics.collision.shapes.SphereShape@7396(sphere.r);
    position.x = sphere.x;
    position.y = sphere.y;
    position.z = sphere.z;
    rotation.x = 0;
    rotation.y = 0;
    rotation.z = 0;
    return shape;
  }

  dynamic function __constructor__(_: Float) {
    this.shapeType = 0;
    this.radius = radius;
  }
}

class shiro.physics.collision.shapes.SphereShape extends shiro.physics.collision.shapes.ConvexShape {
  var radius: Float;

  static function fromHeaps(sphere: h3d.col.Sphere, position: other, rotation: other): shiro.physics.collision.shapes.SphereShape {
    var shape = new shiro.physics.collision.shapes.SphereShape@7396(sphere.r);
    position.x = sphere.x;
    position.y = sphere.y;
    position.z = sphere.z;
    rotation.x = 0;
    rotation.y = 0;
    rotation.z = 0;
    return shape;
  }

  static function __constructor__(radius: shiro.physics.collision.shapes.SphereShape, _: Float) {
    this.shapeType = 0;
    this.radius = radius;
  }

  function toString(): <none> {
    return "Sphere";
  }

  function getLocalBounds(): other {
    return new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(-this.radius, -this.radius, -this.radius), new shiro.physics.math.Vec3Impl@1637(this.radius, this.radius, this.radius));
  }

  function getLocalBoundsToBuffer(_: other) {
    out.min.x = -this.radius;
    out.min.y = -this.radius;
    out.min.z = -this.radius;
    out.max.x = this.radius;
    out.max.y = this.radius;
    out.max.z = this.radius;
  }

  function getSurfaceNormal(_: other): other {
    // math_sqrt@15808
    return new shiro.physics.math.Vec3Impl@1637(localPos.x * 1 / math_sqrt(localPos.x * localPos.x + localPos.y * localPos.y + localPos.z * localPos.z), localPos.y * 1 / math_sqrt(localPos.x * localPos.x + localPos.y * localPos.y + localPos.z * localPos.z), localPos.z * 1 / math_sqrt(localPos.x * localPos.x + localPos.y * localPos.y + localPos.z * localPos.z));
  }

  function raycast(scale: other, transform: other, infos: other, _: other): Bool {
    var spherePos.x = 0;
    var spherePos.y = 0;
    var spherePos.z = 0;
    spherePos.x = transform._41;
    spherePos.y = transform._42;
    spherePos.z = transform._43;
    var _this.x = ray.origin.x - spherePos.x;
    var _this.y = ray.origin.y - spherePos.y;
    var _this.z = ray.origin.z - spherePos.z;
    var tdirection = ray.direction;
    var fraction = 340282347000000000000000000000000000000;
    fraction = 340282347000000000000000000000000000000;
    if (0 <= _this.x * tdirection.x + _this.y * tdirection.y + _this.z * tdirection.z * _this.x * tdirection.x + _this.y * tdirection.y + _this.z * tdirection.z - tdirection.x * tdirection.x + tdirection.y * tdirection.y + tdirection.z * tdirection.z * _this.x * _this.x + _this.y * _this.y + _this.z * _this.z - this.radius * scale.x * this.radius * scale.x) {
    }
    fraction = 340282347000000000000000000000000000000;
    // math_sqrt@15808
    fraction = -_this.x * tdirection.x + _this.y * tdirection.y + _this.z * tdirection.z - math_sqrt(_this.x * tdirection.x + _this.y * tdirection.y + _this.z * tdirection.z * _this.x * tdirection.x + _this.y * tdirection.y + _this.z * tdirection.z - tdirection.x * tdirection.x + tdirection.y * tdirection.y + tdirection.z * tdirection.z * _this.x * _this.x + _this.y * _this.y + _this.z * _this.z - this.radius * scale.x * this.radius * scale.x) / tdirection.x * tdirection.x + tdirection.y * tdirection.y + tdirection.z * tdirection.z;
    infos.position.x = ray.origin.x + ray.direction.x * fraction;
    infos.position.y = ray.origin.y + ray.direction.y * fraction;
    infos.position.z = ray.origin.z + ray.direction.z * fraction;
    // math_sqrt@15808
    infos.normal.x = infos.position.x - spherePos.x * 1 / math_sqrt(infos.position.x - spherePos.x * infos.position.x - spherePos.x + infos.position.y - spherePos.y * infos.position.y - spherePos.y + infos.position.z - spherePos.z * infos.position.z - spherePos.z);
    infos.normal.y = infos.position.y - spherePos.y * 1 / math_sqrt(infos.position.x - spherePos.x * infos.position.x - spherePos.x + infos.position.y - spherePos.y * infos.position.y - spherePos.y + infos.position.z - spherePos.z * infos.position.z - spherePos.z);
    infos.normal.z = infos.position.z - spherePos.z * 1 / math_sqrt(infos.position.x - spherePos.x * infos.position.x - spherePos.x + infos.position.y - spherePos.y * infos.position.y - spherePos.y + infos.position.z - spherePos.z * infos.position.z - spherePos.z);
    infos.fraction = fraction;
    return true;
    return false;
  }

  function isScaleValid(_: other): Bool {
    if (0.000001 <= scale.x) {
      if (0.000001 <= scale.y) {
        if (0.000001 <= scale.z) {
        }
        return false;
      }
    }
    return false;
  }

  function makeScaleValid(_: other) {
    scale.x = -0.000001;
    scale.y = -0.000001;
    scale.z = -0.000001;
    scale.x = scale.x + scale.y + scale.z / 3;
    scale.y = scale.x + scale.y + scale.z / 3;
    scale.z = scale.x + scale.y + scale.z / 3;
  }

  function getSupportClass(): hl.Class {
    return shiro.physics.collision.shapes.$SphereSupport;
  }
}

class shiro.physics.collision.shapes.$SphereSupport extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@12142
    __constructor__(this);
  }
}

class shiro.physics.collision.shapes.SphereSupport extends shiro.physics.collision.shapes.ConvexSupport {
  var radius: Float;

  static function __constructor__(_: shiro.physics.collision.shapes.SphereSupport) {
    // __constructor__@12142
    __constructor__(this);
  }

  function init(scale: shiro.physics.collision.shapes.Shape, _: other) {
    var sphere = shape;
    this.radius = sphere.radius * scale.x;
  }

  function getSupportWithMargin(out: other, _: other) {
    // math_sqrt@15808
    var len = math_sqrt(dir.x * dir.x + dir.y * dir.y + dir.z * dir.z);
    out.x = dir.x * this.radius / len;
    out.y = dir.y * this.radius / len;
    out.z = dir.z * this.radius / len;
    out.x = 0;
    out.y = 0;
    out.z = 0;
  }

  function getSupport(out: other, _: other) {
    out.x = 0;
    out.y = 0;
    out.z = 0;
  }

  function getMargin(): Float {
    return this.radius;
  }
}

