// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.narrowphase.$EmptyAlgorithm extends hl.Class {

  dynamic function collideShapeVsEmpty(shape2: shiro.physics.collision.shapes.Shape, scale1: other, scale2: other, transform1: other, transform2: other, collector: shiro.physics.collision.CollideCollector): Bool {
    return false;
  }

  dynamic function collideEmptyVsShape(shape2: shiro.physics.collision.shapes.Shape, scale1: other, scale2: other, transform1: other, transform2: other, collector: shiro.physics.collision.CollideCollector): Bool {
    return false;
  }

  dynamic function shapecastShapeVsEmpty(shape2: shiro.physics.collision.shapes.Shape, scale2: other, transform2: other, collector: shiro.physics.collision.ShapeCastCollector): Bool {
    return false;
  }

  dynamic function shapecastEmptyVsShape(shape2: shiro.physics.collision.shapes.Shape, scale2: other, transform2: other, collector: shiro.physics.collision.ShapeCastCollector): Bool {
    return false;
  }
}

class shiro.physics.collision.narrowphase.EmptyAlgorithm {

  static function collideShapeVsEmpty(shape1: shiro.physics.collision.shapes.Shape, shape2: shiro.physics.collision.shapes.Shape, scale1: other, scale2: other, transform1: other, transform2: other, collector: shiro.physics.collision.CollideCollector): Bool {
    return false;
  }

  static function collideEmptyVsShape(shape1: shiro.physics.collision.shapes.Shape, shape2: shiro.physics.collision.shapes.Shape, scale1: other, scale2: other, transform1: other, transform2: other, collector: shiro.physics.collision.CollideCollector): Bool {
    return false;
  }

  static function shapecastShapeVsEmpty(shapeCast: other, shape2: shiro.physics.collision.shapes.Shape, scale2: other, transform2: other, collector: shiro.physics.collision.ShapeCastCollector): Bool {
    return false;
  }

  static function shapecastEmptyVsShape(shapeCast: other, shape2: shiro.physics.collision.shapes.Shape, scale2: other, transform2: other, collector: shiro.physics.collision.ShapeCastCollector): Bool {
    return false;
  }
}

