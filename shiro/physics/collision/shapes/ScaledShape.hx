// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.shapes.$ScaledShape extends hl.Class {

  dynamic function __constructor__(scale: shiro.physics.collision.shapes.Shape, _: other) {
    this.shapeType = 8;
    this.shape = shape;
    this.scale = scale;
  }
}

class shiro.physics.collision.shapes.ScaledShape extends shiro.physics.collision.shapes.Shape {
  var shape: shiro.physics.collision.shapes.Shape;
  var scale: other;
  var tmpVec: other;

  static function __constructor__(shape: shiro.physics.collision.shapes.ScaledShape, scale: shiro.physics.collision.shapes.Shape, _: other) {
    this.shapeType = 8;
    this.shape = shape;
    this.scale = scale;
  }

  function toString(): <none> {
    // __add__@21
    // __add__@21
    return "Scaled(" + this.shape.shapeType() + ")";
  }

  function getLocalBounds(): other {
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x, this.shape.<field2>().min.y, this.shape.<field2>().min.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x, this.shape.<field2>().max.y, this.shape.<field2>().max.z)).min.x = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x, this.shape.<field2>().min.y, this.shape.<field2>().min.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x, this.shape.<field2>().max.y, this.shape.<field2>().max.z)).min.x * this.scale.x;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x, this.shape.<field2>().min.y, this.shape.<field2>().min.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x, this.shape.<field2>().max.y, this.shape.<field2>().max.z)).min.y = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x, this.shape.<field2>().min.y, this.shape.<field2>().min.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x, this.shape.<field2>().max.y, this.shape.<field2>().max.z)).min.y * this.scale.y;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x, this.shape.<field2>().min.y, this.shape.<field2>().min.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x, this.shape.<field2>().max.y, this.shape.<field2>().max.z)).min.z = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x, this.shape.<field2>().min.y, this.shape.<field2>().min.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x, this.shape.<field2>().max.y, this.shape.<field2>().max.z)).min.z * this.scale.z;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x, this.shape.<field2>().min.y, this.shape.<field2>().min.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x, this.shape.<field2>().max.y, this.shape.<field2>().max.z)).max.x = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x, this.shape.<field2>().min.y, this.shape.<field2>().min.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x, this.shape.<field2>().max.y, this.shape.<field2>().max.z)).max.x * this.scale.x;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x, this.shape.<field2>().min.y, this.shape.<field2>().min.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x, this.shape.<field2>().max.y, this.shape.<field2>().max.z)).max.y = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x, this.shape.<field2>().min.y, this.shape.<field2>().min.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x, this.shape.<field2>().max.y, this.shape.<field2>().max.z)).max.y * this.scale.y;
    new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x, this.shape.<field2>().min.y, this.shape.<field2>().min.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x, this.shape.<field2>().max.y, this.shape.<field2>().max.z)).max.z = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x, this.shape.<field2>().min.y, this.shape.<field2>().min.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x, this.shape.<field2>().max.y, this.shape.<field2>().max.z)).max.z * this.scale.z;
    return new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().min.x, this.shape.<field2>().min.y, this.shape.<field2>().min.z), new shiro.physics.math.Vec3Impl@1637(this.shape.<field2>().max.x, this.shape.<field2>().max.y, this.shape.<field2>().max.z));
  }

  function getLocalBoundsToBuffer(_: other) {
    this.shape.<field3>(out);
    out.min.x = out.min.x * this.scale.x;
    out.min.y = out.min.y * this.scale.y;
    out.min.z = out.min.z * this.scale.z;
    out.max.x = out.max.x * this.scale.x;
    out.max.y = out.max.y * this.scale.y;
    out.max.z = out.max.z * this.scale.z;
  }

  function getSurfaceNormal(_: other): other {
    this.tmpVec.x = localPos.x / this.scale.x;
    this.tmpVec.y = localPos.y / this.scale.y;
    this.tmpVec.z = localPos.z / this.scale.z;
    var normal = this.shape.<field4>(this.tmpVec);
    // math_sqrt@15808
    return new shiro.physics.math.Vec3Impl@1637(normal.x / this.scale.x * 1 / math_sqrt(normal.x / this.scale.x * normal.x / this.scale.x + normal.y / this.scale.y * normal.y / this.scale.y + normal.z / this.scale.z * normal.z / this.scale.z), normal.y / this.scale.y * 1 / math_sqrt(normal.x / this.scale.x * normal.x / this.scale.x + normal.y / this.scale.y * normal.y / this.scale.y + normal.z / this.scale.z * normal.z / this.scale.z), normal.z / this.scale.z * 1 / math_sqrt(normal.x / this.scale.x * normal.x / this.scale.x + normal.y / this.scale.y * normal.y / this.scale.y + normal.z / this.scale.z * normal.z / this.scale.z));
  }

  function raycast(scale: other, transform: other, infos: other, _: other): Bool {
    // thrown@23
    throw thrown("Should not be called directly")
  }

  function isScaleValid(_: other): Bool {
    this.tmpVec.x = scale.x * this.scale.x;
    this.tmpVec.y = scale.y * this.scale.y;
    this.tmpVec.z = scale.z * this.scale.z;
    return this.shape.<field6>(this.tmpVec);
  }

  function makeScaleValid(_: other) {
    this.tmpVec.x = scale.x * this.scale.x;
    this.tmpVec.y = scale.y * this.scale.y;
    this.tmpVec.z = scale.z * this.scale.z;
    this.shape.<field7>(this.tmpVec);
    scale.x = this.tmpVec.x / this.scale.x;
    scale.y = this.tmpVec.y / this.scale.y;
    scale.z = this.tmpVec.z / this.scale.z;
  }
}

