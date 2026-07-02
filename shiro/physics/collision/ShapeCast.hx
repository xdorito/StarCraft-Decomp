// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.$ShapeCast extends hl.Class {
  var DEFAULT_COLLISION_TOLERANCE: Float;

  dynamic function __constructor__() {
    this.transform._11 = 1;
    this.transform._12 = 0;
    this.transform._13 = 0;
    this.transform._14 = 0;
    this.transform._21 = 0;
    this.transform._22 = 1;
    this.transform._23 = 0;
    this.transform._24 = 0;
    this.transform._31 = 0;
    this.transform._32 = 0;
    this.transform._33 = 1;
    this.transform._34 = 0;
    this.transform._41 = 0;
    this.transform._42 = 0;
    this.transform._43 = 0;
    this.transform._44 = 1;
    this.scale.x = 1;
    this.scale.y = 1;
    this.scale.z = 1;
    this.collisionTolerance = 0.0001;
  }
}

class shiro.physics.collision.ShapeCast {
  var shape: shiro.physics.collision.shapes.Shape;
  var transform: other;
  var direction: other;
  var scale: other;
  var collisionTolerance: Float;
  static var DEFAULT_COLLISION_TOLERANCE: Float;

  static function __constructor__(_: other) {
    this.transform._11 = 1;
    this.transform._12 = 0;
    this.transform._13 = 0;
    this.transform._14 = 0;
    this.transform._21 = 0;
    this.transform._22 = 1;
    this.transform._23 = 0;
    this.transform._24 = 0;
    this.transform._31 = 0;
    this.transform._32 = 0;
    this.transform._33 = 1;
    this.transform._34 = 0;
    this.transform._41 = 0;
    this.transform._42 = 0;
    this.transform._43 = 0;
    this.transform._44 = 1;
    this.scale.x = 1;
    this.scale.y = 1;
    this.scale.z = 1;
    this.collisionTolerance = 0.0001;
  }

  function set_transform(_: other): other {
    this.transform._11 = t._11;
    this.transform._12 = t._12;
    this.transform._13 = t._13;
    this.transform._14 = t._14;
    this.transform._21 = t._21;
    this.transform._22 = t._22;
    this.transform._23 = t._23;
    this.transform._24 = t._24;
    this.transform._31 = t._31;
    this.transform._32 = t._32;
    this.transform._33 = t._33;
    this.transform._34 = t._34;
    this.transform._41 = t._41;
    this.transform._42 = t._42;
    this.transform._43 = t._43;
    this.transform._44 = t._44;
    return this.transform;
  }

  function setDirection(ly: Float, lz: Float, _: Float) {
    this.direction.x = lx;
    this.direction.y = ly;
    this.direction.z = lz;
  }

  function set_direction(_: other): other {
    this.direction.x = dir.x;
    this.direction.y = dir.y;
    this.direction.z = dir.z;
    return this.direction;
  }

  function setScale(sy: Float, sz: Float, _: Float) {
    this.scale.x = sx;
    this.scale.y = sy;
    this.scale.z = sz;
  }

  function set_scale(_: other): other {
    this.scale.x = s.x;
    this.scale.y = s.y;
    this.scale.z = s.z;
    return this.scale;
  }

  function getPoint(_: Float): other {
    return new shiro.physics.math.Vec3Impl@1637(this.transform._41 + this.direction.x * fraction, this.transform._42 + this.direction.y * fraction, this.transform._43 + this.direction.z * fraction);
  }
}

