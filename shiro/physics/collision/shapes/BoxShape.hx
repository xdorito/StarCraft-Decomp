// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.shapes.$BoxShape extends hl.Class {

  dynamic function __constructor__(_: other) {
    this.shapeType = 1;
    this.halfExtent = halfExtent;
  }

  dynamic function fromHeaps(position: other, rotation: other): shiro.physics.collision.shapes.BoxShape {
    // getMatrix@16952
    var m = box.getMatrix();
    // math_sqrt@15808
    // math_sqrt@15808
    // math_sqrt@15808
    var halfExtent.x = math_sqrt(m._11 * m._11 + m._12 * m._12 + m._13 * m._13) * -1 * 0.5;
    var halfExtent.y = math_sqrt(m._21 * m._21 + m._22 * m._22 + m._23 * m._23) * -1 * 0.5;
    var halfExtent.z = math_sqrt(m._31 * m._31 + m._32 * m._32 + m._33 * m._33) * -1 * 0.5;
    var pos.x = 0;
    var pos.y = 0;
    var pos.z = 0;
    pos.x = m._41;
    pos.y = m._42;
    pos.z = m._43;
    // getEulerAngles@4187
    var rot = m.getEulerAngles();
    var shape = new shiro.physics.collision.shapes.BoxShape@4879(new shiro.physics.math.Vec3Impl@1637(halfExtent.x, halfExtent.y, halfExtent.z));
    position.x = pos.x;
    position.y = pos.y;
    position.z = pos.z;
    rotation.x = rot.x;
    rotation.y = rot.y;
    rotation.z = rot.z;
    return shape;
  }
}

class shiro.physics.collision.shapes.BoxShape extends shiro.physics.collision.shapes.ConvexPolyhedronShape {
  var halfExtent: other;

  static function __constructor__(halfExtent: shiro.physics.collision.shapes.BoxShape, _: other) {
    this.shapeType = 1;
    this.halfExtent = halfExtent;
  }

  static function fromHeaps(box: h3d.col.OrientedBounds, position: other, rotation: other): shiro.physics.collision.shapes.BoxShape {
    // getMatrix@16952
    var m = box.getMatrix();
    // math_sqrt@15808
    // math_sqrt@15808
    // math_sqrt@15808
    var halfExtent.x = math_sqrt(m._11 * m._11 + m._12 * m._12 + m._13 * m._13) * -1 * 0.5;
    var halfExtent.y = math_sqrt(m._21 * m._21 + m._22 * m._22 + m._23 * m._23) * -1 * 0.5;
    var halfExtent.z = math_sqrt(m._31 * m._31 + m._32 * m._32 + m._33 * m._33) * -1 * 0.5;
    var pos.x = 0;
    var pos.y = 0;
    var pos.z = 0;
    pos.x = m._41;
    pos.y = m._42;
    pos.z = m._43;
    // getEulerAngles@4187
    var rot = m.getEulerAngles();
    var shape = new shiro.physics.collision.shapes.BoxShape@4879(new shiro.physics.math.Vec3Impl@1637(halfExtent.x, halfExtent.y, halfExtent.z));
    position.x = pos.x;
    position.y = pos.y;
    position.z = pos.z;
    rotation.x = rot.x;
    rotation.y = rot.y;
    rotation.z = rot.z;
    return shape;
  }

  function toString(): <none> {
    return "Box";
  }

  function getLocalBounds(): other {
    return new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.halfExtent.x * -1, this.halfExtent.y * -1, this.halfExtent.z * -1), new shiro.physics.math.Vec3Impl@1637(this.halfExtent.x, this.halfExtent.y, this.halfExtent.z));
  }

  function getLocalBoundsToBuffer(_: other) {
    out.min.x = this.halfExtent.x * -1;
    out.min.y = this.halfExtent.y * -1;
    out.min.z = this.halfExtent.z * -1;
    out.max.x = this.halfExtent.x;
    out.max.y = this.halfExtent.y;
    out.max.z = this.halfExtent.z;
  }

  function getSurfaceNormal(_: other): other {
    var index = 2;
    index = 0;
    index = 2;
    index = 1;
    var normal = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    switch (index) {
      case 0:
      case 1:
      case 2:
    }
    switch (index) {
      case 0:
        normal.x = -1;
      case 1:
        normal.y = -1;
      case 2:
        normal.z = -1;
    }
    return normal;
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
    var tdirection.x = ray.direction.x * invTransform._11 + ray.direction.y * invTransform._21 + ray.direction.z * invTransform._31;
    var tdirection.y = ray.direction.x * invTransform._12 + ray.direction.y * invTransform._22 + ray.direction.z * invTransform._32;
    var tdirection.z = ray.direction.x * invTransform._13 + ray.direction.y * invTransform._23 + ray.direction.z * invTransform._33;
    if (this.halfExtent.z * scale.z - torigin.z / tdirection.z <= reg70) {
    }
    var fraction = 340282347000000000000000000000000000000;
    fraction = this.halfExtent.z * scale.z - torigin.z / tdirection.z;
    infos.position.x = ray.origin.x + ray.direction.x * fraction;
    infos.position.y = ray.origin.y + ray.direction.y * fraction;
    infos.position.z = ray.origin.z + ray.direction.z * fraction;
    switch (1) {
      case 0:
      case 1:
      case 2:
    }
    switch (1) {
      case 0:
      case 1:
      case 2:
    }
    infos.normal.x = -1 * transform._11 + reg98 * transform._21 + reg99 * transform._31;
    infos.normal.y = -1 * transform._12 + reg98 * transform._22 + reg99 * transform._32;
    infos.normal.z = -1 * transform._13 + reg98 * transform._23 + reg99 * transform._33;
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
    return shiro.physics.collision.shapes.$BoxSupport;
  }
}

class shiro.physics.collision.shapes.$BoxSupport extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@12142
    __constructor__(this);
  }
}

class shiro.physics.collision.shapes.BoxSupport extends shiro.physics.collision.shapes.ConvexSupport {
  var halfExtent: other;

  static function __constructor__(_: shiro.physics.collision.shapes.BoxSupport) {
    // __constructor__@12142
    __constructor__(this);
  }

  function init(scale: shiro.physics.collision.shapes.Shape, _: other) {
    var box = shape;
    this.halfExtent.x = box.halfExtent.x * scale.x;
    this.halfExtent.y = box.halfExtent.y * scale.y;
    this.halfExtent.z = box.halfExtent.z * scale.z;
  }

  function getSupportWithMargin(out: other, _: other) {
    out.x = this.halfExtent.x;
    out.y = this.halfExtent.y;
    out.z = this.halfExtent.z;
  }

  function getSupport(out: other, _: other) {
    var halfExtent.x = this.halfExtent.x;
    var halfExtent.y = this.halfExtent.y;
    var halfExtent.z = this.halfExtent.z;
    var margin = 0.005;
    halfExtent.x = halfExtent.x - margin;
    halfExtent.y = halfExtent.y - margin;
    halfExtent.z = halfExtent.z - margin;
    out.x = halfExtent.x;
    out.y = halfExtent.y;
    out.z = halfExtent.z;
  }

  function getMargin(): Float {
    return 0.005;
  }
}

