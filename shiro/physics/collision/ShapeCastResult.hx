// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.$ShapeCastResult extends hl.Class {

  dynamic function __constructor__() {
    this.contactPointOn1 = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    this.contactPointOn2 = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    this.penetrationAxis = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    this.penetration = 0;
    this.fraction = 0;
  }
}

class shiro.physics.collision.ShapeCastResult {
  var contactPointOn1: other;
  var contactPointOn2: other;
  var penetrationAxis: other;
  var penetration: Float;
  var fraction: Float;

  static function __constructor__(_: other) {
    this.contactPointOn1 = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    this.contactPointOn2 = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    this.penetrationAxis = new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    this.penetration = 0;
    this.fraction = 0;
  }

  function getNormal(): other {
    // math_sqrt@15808
    return new shiro.physics.math.Vec3Impl@1637(this.penetrationAxis.x * 1 / math_sqrt(this.penetrationAxis.x * this.penetrationAxis.x + this.penetrationAxis.y * this.penetrationAxis.y + this.penetrationAxis.z * this.penetrationAxis.z) * -1, this.penetrationAxis.y * 1 / math_sqrt(this.penetrationAxis.x * this.penetrationAxis.x + this.penetrationAxis.y * this.penetrationAxis.y + this.penetrationAxis.z * this.penetrationAxis.z) * -1, this.penetrationAxis.z * 1 / math_sqrt(this.penetrationAxis.x * this.penetrationAxis.x + this.penetrationAxis.y * this.penetrationAxis.y + this.penetrationAxis.z * this.penetrationAxis.z) * -1);
  }

  function load(_: other) {
    this.contactPointOn1.x = s.contactPointOn1.x;
    this.contactPointOn1.y = s.contactPointOn1.y;
    this.contactPointOn1.z = s.contactPointOn1.z;
    this.contactPointOn2.x = s.contactPointOn2.x;
    this.contactPointOn2.y = s.contactPointOn2.y;
    this.contactPointOn2.z = s.contactPointOn2.z;
    this.penetrationAxis.x = s.penetrationAxis.x;
    this.penetrationAxis.y = s.penetrationAxis.y;
    this.penetrationAxis.z = s.penetrationAxis.z;
    this.penetration = s.penetration;
    this.fraction = s.fraction;
  }

  function clone(): other {
    var c = new shiro.physics.collision.ShapeCastResult@31844();
    c.contactPointOn1 = this.contactPointOn1;
    c.contactPointOn2 = this.contactPointOn2;
    c.penetrationAxis = this.penetrationAxis;
    c.penetration = this.penetration;
    c.fraction = this.fraction;
    return c;
  }
}

