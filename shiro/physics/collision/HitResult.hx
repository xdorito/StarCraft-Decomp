// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.$HitResult extends hl.Class {

  dynamic function __constructor__() {
    this.position = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    this.normal = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    this.fraction = 0;
  }
}

class shiro.physics.collision.HitResult {
  var position: other;
  var normal: other;
  var fraction: Float;

  static function __constructor__(_: other) {
    this.position = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    this.normal = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    this.fraction = 0;
  }

  function clone(): other {
    var c = new shiro.physics.collision.HitResult@31851();
    c.position.x = this.position.x;
    c.position.y = this.position.y;
    c.position.z = this.position.z;
    c.normal.x = this.normal.x;
    c.normal.y = this.normal.y;
    c.normal.z = this.normal.z;
    c.fraction = this.fraction;
    return c;
  }

  function load(_: other) {
    this.position.x = v.position.x;
    this.position.y = v.position.y;
    this.position.z = v.position.z;
    this.normal.x = v.normal.x;
    this.normal.y = v.normal.y;
    this.normal.z = v.normal.z;
    this.fraction = v.fraction;
  }
}

