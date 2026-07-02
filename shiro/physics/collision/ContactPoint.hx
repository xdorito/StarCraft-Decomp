// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.$ContactPoint extends hl.Class {

  dynamic function __constructor__() {
    this.contactPointOn1 = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    this.contactPointOn2 = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    this.normal = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    this.penetration = 0;
  }
}

class shiro.physics.collision.ContactPoint {
  var contactPointOn1: other;
  var contactPointOn2: other;
  var normal: other;
  var penetration: Float;

  static function __constructor__(_: shiro.physics.collision.ContactPoint) {
    this.contactPointOn1 = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    this.contactPointOn2 = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    this.normal = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    this.penetration = 0;
  }

  function load(_: shiro.physics.collision.ContactPoint) {
    this.contactPointOn1.x = v.contactPointOn1.x;
    this.contactPointOn1.y = v.contactPointOn1.y;
    this.contactPointOn1.z = v.contactPointOn1.z;
    this.contactPointOn2.x = v.contactPointOn2.x;
    this.contactPointOn2.y = v.contactPointOn2.y;
    this.contactPointOn2.z = v.contactPointOn2.z;
    this.normal.x = v.normal.x;
    this.normal.y = v.normal.y;
    this.normal.z = v.normal.z;
    this.penetration = v.penetration;
  }
}

