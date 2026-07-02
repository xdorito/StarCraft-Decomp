// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.shapes.$EmptyShape extends hl.Class {

  dynamic function __constructor__() {
    this.shapeType = 9;
  }
}

class shiro.physics.collision.shapes.EmptyShape extends shiro.physics.collision.shapes.Shape {

  static function __constructor__(_: shiro.physics.collision.shapes.EmptyShape) {
    this.shapeType = 9;
  }

  function toString(): <none> {
    return "Empty";
  }

  function getLocalBounds(): other {
    return new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(340282347000000000000000000000000000000, 340282347000000000000000000000000000000, 340282347000000000000000000000000000000), new shiro.physics.math.Vec3Impl@1637(-340282347000000000000000000000000000000, -340282347000000000000000000000000000000, -340282347000000000000000000000000000000));
  }

  function getLocalBoundsToBuffer(_: other) {
    out.min.x = 340282347000000000000000000000000000000;
    out.min.y = 340282347000000000000000000000000000000;
    out.min.z = 340282347000000000000000000000000000000;
    out.max.x = -340282347000000000000000000000000000000;
    out.max.y = -340282347000000000000000000000000000000;
    out.max.z = -340282347000000000000000000000000000000;
  }

  function getSurfaceNormal(_: other): other {
    return new shiro.physics.math.Vec3Impl@1637(0, 0, 1);
  }

  function raycast(scale: other, transform: other, infos: other, _: other): Bool {
    return false;
  }

  function isScaleValid(_: other): Bool {
    return true;
  }

  function makeScaleValid(_: other) {}
}

