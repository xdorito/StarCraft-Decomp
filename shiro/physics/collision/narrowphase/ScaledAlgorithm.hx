// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.narrowphase.$ScaledAlgorithm extends hl.Class {

  dynamic function __constructor__(_: shiro.physics.collision.narrowphase.AlgorithmContext) {
    this.algoCtx = algoCtx;
    // closure : <none>@41378
    this.freeVec = new shiro.physics.container.Pool_shiro_physics_math_Vec3Impl@2024(shiro.physics.math.$Vec3Impl, () -> {
      return new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    });
    // closure : <none>@41379
    this.freeShapecast = new shiro.physics.container.Pool_shiro_physics_collision_ShapeCast@2028(shiro.physics.collision.$ShapeCast, () -> {
      return new shiro.physics.collision.ShapeCast@2013();
    });
  }
}

class shiro.physics.collision.narrowphase.ScaledAlgorithm {
  var algoCtx: shiro.physics.collision.narrowphase.AlgorithmContext;
  var freeVec: shiro.physics.container.Pool_shiro_physics_math_Vec3Impl;
  var freeShapecast: shiro.physics.container.Pool_shiro_physics_collision_ShapeCast;

  static function __constructor__(algoCtx: shiro.physics.collision.narrowphase.ScaledAlgorithm, _: shiro.physics.collision.narrowphase.AlgorithmContext) {
    this.algoCtx = algoCtx;
    // closure : <none>@41378
    this.freeVec = new shiro.physics.container.Pool_shiro_physics_math_Vec3Impl@2024(shiro.physics.math.$Vec3Impl, () -> {
      return new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    });
    // closure : <none>@41379
    this.freeShapecast = new shiro.physics.container.Pool_shiro_physics_collision_ShapeCast@2028(shiro.physics.collision.$ShapeCast, () -> {
      return new shiro.physics.collision.ShapeCast@2013();
    });
  }

  function collideShapeVsScaled(shape2: shiro.physics.collision.shapes.Shape, scale1: shiro.physics.collision.shapes.Shape, scale2: other, transform1: other, transform2: other, collector: other, _: shiro.physics.collision.CollideCollector): Bool {
    shape2 = shape2;
    switch (this.freeVec.count) {
      default:
        // thrown@23
        throw thrown("empty pool")
        var tmpScale2 = this.freeVec.v0;
      case 1:
        tmpScale2 = this.freeVec.v1;
      case 2:
        tmpScale2 = this.freeVec.v2;
      case 3:
        tmpScale2 = this.freeVec.v3;
    }
    this.freeVec.count++;
    this.freeVec.count = this.freeVec.count;
    tmpScale2.x = scale2.x * shape2.scale.x;
    tmpScale2.y = scale2.y * shape2.scale.y;
    tmpScale2.z = scale2.z * shape2.scale.z;
    if (this.algoCtx.collisionMatrix.length <= shape1.shapeType) {
    }
    if (null.array[shape1.shapeType].length <= shape2.shape.shapeType) {
    }
    if (null.array[shape1.shapeType].array[shape2.shape.shapeType] == null) {
      // toString@41337
      // __add__@21
      // __add__@21
      // toString@41337
      // __add__@21
      // thrown@23
      throw thrown("Can't collide between " + toString(shape1.shapeType) + " + " + toString(shape2.shape.shapeType))
    }
    var b = null.array[shape1.shapeType].array[shape2.shape.shapeType](shape1, shape2.shape, scale1, tmpScale2, transform1, transform2, collector);
    this.freeVec.count--;
    this.freeVec.count = this.freeVec.count;
    switch (this.freeVec.count) {
      default:
        // thrown@23
        throw thrown("full pool")
        this.freeVec.v0 = tmpScale2;
      case 1:
        this.freeVec.v1 = tmpScale2;
      case 2:
        this.freeVec.v2 = tmpScale2;
      case 3:
        this.freeVec.v3 = tmpScale2;
    }
    return b;
  }

  function collideScaledVsShape(shape2: shiro.physics.collision.shapes.Shape, scale1: shiro.physics.collision.shapes.Shape, scale2: other, transform1: other, transform2: other, collector: other, _: shiro.physics.collision.CollideCollector): Bool {
    shape1 = shape1;
    switch (this.freeVec.count) {
      default:
        // thrown@23
        throw thrown("empty pool")
        var tmpScale1 = this.freeVec.v0;
      case 1:
        tmpScale1 = this.freeVec.v1;
      case 2:
        tmpScale1 = this.freeVec.v2;
      case 3:
        tmpScale1 = this.freeVec.v3;
    }
    this.freeVec.count++;
    this.freeVec.count = this.freeVec.count;
    tmpScale1.x = scale1.x * shape1.scale.x;
    tmpScale1.y = scale1.y * shape1.scale.y;
    tmpScale1.z = scale1.z * shape1.scale.z;
    if (this.algoCtx.collisionMatrix.length <= shape1.shape.shapeType) {
    }
    if (null.array[shape1.shape.shapeType].length <= shape2.shapeType) {
    }
    if (null.array[shape1.shape.shapeType].array[shape2.shapeType] == null) {
      // toString@41337
      // __add__@21
      // __add__@21
      // toString@41337
      // __add__@21
      // thrown@23
      throw thrown("Can't collide between " + toString(shape1.shape.shapeType) + " + " + toString(shape2.shapeType))
    }
    var b = null.array[shape1.shape.shapeType].array[shape2.shapeType](shape1.shape, shape2, tmpScale1, scale2, transform1, transform2, collector);
    this.freeVec.count--;
    this.freeVec.count = this.freeVec.count;
    switch (this.freeVec.count) {
      default:
        // thrown@23
        throw thrown("full pool")
        this.freeVec.v0 = tmpScale1;
      case 1:
        this.freeVec.v1 = tmpScale1;
      case 2:
        this.freeVec.v2 = tmpScale1;
      case 3:
        this.freeVec.v3 = tmpScale1;
    }
    return b;
  }

  function shapecastShapeVsScaled(shape2: other, scale2: shiro.physics.collision.shapes.Shape, transform2: other, collector: other, _: shiro.physics.collision.ShapeCastCollector): Bool {
    shape2 = shape2;
    switch (this.freeVec.count) {
      default:
        // thrown@23
        throw thrown("empty pool")
        var tmpScale2 = this.freeVec.v0;
      case 1:
        tmpScale2 = this.freeVec.v1;
      case 2:
        tmpScale2 = this.freeVec.v2;
      case 3:
        tmpScale2 = this.freeVec.v3;
    }
    this.freeVec.count++;
    this.freeVec.count = this.freeVec.count;
    tmpScale2.x = scale2.x * shape2.scale.x;
    tmpScale2.y = scale2.y * shape2.scale.y;
    tmpScale2.z = scale2.z * shape2.scale.z;
    var b = if (shapeCast.shape == shape2.shape) {
      false;
    } else {
      if (this.algoCtx.shapecastMatrix.length <= shapeCast.shape.shapeType) {
      }
      if (null.array[shapeCast.shape.shapeType].length <= shape2.shape.shapeType) {
      }
      if (null.array[shapeCast.shape.shapeType].array[shape2.shape.shapeType] == null) {
        // toString@41337
        // __add__@21
        // __add__@21
        // toString@41337
        // __add__@21
        // thrown@23
        throw thrown("Can't shapecast between " + toString(shapeCast.shape.shapeType) + " + " + toString(shape2.shape.shapeType))
      }
      null.array[shapeCast.shape.shapeType].array[shape2.shape.shapeType](shapeCast, shape2.shape, tmpScale2, transform2, collector);
    };
    this.freeVec.count--;
    this.freeVec.count = this.freeVec.count;
    switch (this.freeVec.count) {
      default:
        // thrown@23
        throw thrown("full pool")
        this.freeVec.v0 = tmpScale2;
      case 1:
        this.freeVec.v1 = tmpScale2;
      case 2:
        this.freeVec.v2 = tmpScale2;
      case 3:
        this.freeVec.v3 = tmpScale2;
    }
    return b;
  }

  function shapecastScaledVsShape(shape2: other, scale2: shiro.physics.collision.shapes.Shape, transform2: other, collector: other, _: shiro.physics.collision.ShapeCastCollector): Bool {
    var shape1 = shapeCast.shape;
    switch (this.freeShapecast.count) {
      default:
        // thrown@23
        throw thrown("empty pool")
        var subShapeCast = this.freeShapecast.v0;
      case 1:
        subShapeCast = this.freeShapecast.v1;
      case 2:
        subShapeCast = this.freeShapecast.v2;
      case 3:
        subShapeCast = this.freeShapecast.v3;
    }
    this.freeShapecast.count++;
    this.freeShapecast.count = this.freeShapecast.count;
    subShapeCast.shape = shape1.shape;
    subShapeCast.direction.x = shapeCast.direction.x;
    subShapeCast.direction.y = shapeCast.direction.y;
    subShapeCast.direction.z = shapeCast.direction.z;
    subShapeCast.transform._11 = shapeCast.transform._11;
    subShapeCast.transform._12 = shapeCast.transform._12;
    subShapeCast.transform._13 = shapeCast.transform._13;
    subShapeCast.transform._14 = shapeCast.transform._14;
    subShapeCast.transform._21 = shapeCast.transform._21;
    subShapeCast.transform._22 = shapeCast.transform._22;
    subShapeCast.transform._23 = shapeCast.transform._23;
    subShapeCast.transform._24 = shapeCast.transform._24;
    subShapeCast.transform._31 = shapeCast.transform._31;
    subShapeCast.transform._32 = shapeCast.transform._32;
    subShapeCast.transform._33 = shapeCast.transform._33;
    subShapeCast.transform._34 = shapeCast.transform._34;
    subShapeCast.transform._41 = shapeCast.transform._41;
    subShapeCast.transform._42 = shapeCast.transform._42;
    subShapeCast.transform._43 = shapeCast.transform._43;
    subShapeCast.transform._44 = shapeCast.transform._44;
    subShapeCast.scale.x = shapeCast.scale.x * shape1.scale.x;
    subShapeCast.scale.y = shapeCast.scale.y * shape1.scale.y;
    subShapeCast.scale.z = shapeCast.scale.z * shape1.scale.z;
    var b = if (subShapeCast.shape == shape2) {
      false;
    } else {
      if (this.algoCtx.shapecastMatrix.length <= subShapeCast.shape.shapeType) {
      }
      if (null.array[subShapeCast.shape.shapeType].length <= shape2.shapeType) {
      }
      if (null.array[subShapeCast.shape.shapeType].array[shape2.shapeType] == null) {
        // toString@41337
        // __add__@21
        // __add__@21
        // toString@41337
        // __add__@21
        // thrown@23
        throw thrown("Can't shapecast between " + toString(subShapeCast.shape.shapeType) + " + " + toString(shape2.shapeType))
      }
      null.array[subShapeCast.shape.shapeType].array[shape2.shapeType](subShapeCast, shape2, scale2, transform2, collector);
    };
    this.freeShapecast.count--;
    this.freeShapecast.count = this.freeShapecast.count;
    switch (this.freeShapecast.count) {
      default:
        // thrown@23
        throw thrown("full pool")
        this.freeShapecast.v0 = subShapeCast;
      case 1:
        this.freeShapecast.v1 = subShapeCast;
      case 2:
        this.freeShapecast.v2 = subShapeCast;
      case 3:
        this.freeShapecast.v3 = subShapeCast;
    }
    return b;
  }

  function raycast(shape: other, scale: shiro.physics.collision.shapes.Shape, transform: other, tmpHit: other, collector: other, _: shiro.physics.collision.RayCastCollector): Bool {
    shape = shape;
    switch (this.freeVec.count) {
      default:
        // thrown@23
        throw thrown("empty pool")
        var tmpScale = this.freeVec.v0;
      case 1:
        tmpScale = this.freeVec.v1;
      case 2:
        tmpScale = this.freeVec.v2;
      case 3:
        tmpScale = this.freeVec.v3;
    }
    this.freeVec.count++;
    this.freeVec.count = this.freeVec.count;
    tmpScale.x = scale.x * shape.scale.x;
    tmpScale.y = scale.y * shape.scale.y;
    tmpScale.z = scale.z * shape.scale.z;
    if (this.algoCtx.raycastMatrix.length <= shape.shape.shapeType) {
    }
    if (this.algoCtx.raycastMatrix.array[shape.shape.shapeType] == null) {
      var b = shape.shape.<field5>(ray, tmpScale, transform, tmpHit);
      if (b) {
        switch (collector.mode.constructorIndex) {
          case 0:
            // pushEmpty@11915
            // push@302
          case 1:
            collector.curMaxFraction = tmpHit.fraction;
            // atomic_load32@31213
            if (atomic_load32(collector.results._length) == 0) {
              // pushEmpty@11915
            } else {
              // atomic_load32@31213
              if (atomic_load32(collector.results._length) == 0) {
              }
            }
            if (collector.ids.length <= 0) {
              // __expand@332
              collector.ids.__expand(0);
            }
            collector.ids.bytes[0 << 2] = collector.curId;
          case 2:
            collector.curMaxFraction = tmpHit.fraction;
            // pop@301
            if (collector.ids.pop() != null) {
              if (collector.ids.pop() != null) {
              }
            }
            if (collector.ids.pop() != collector.curId) {
              // pushEmpty@11915
              if (collector.ids.pop() != null) {
                // push@302
              }
            } else {
              // atomic_load32@31213
              if (atomic_load32(collector.results._length) == 0) {
              }
            }
            // push@302
          case 3:
            // atomic_load32@31213
            if (atomic_load32(collector.results._length) == 0) {
              // pushEmpty@11915
              // push@302
            }
            collector.canAddHit = false;
        }
        if (collector.results.pushEmpty() != null) {
          collector.results.pushEmpty().position.x = tmpHit.position.x;
          collector.results.pushEmpty().position.y = tmpHit.position.y;
          collector.results.pushEmpty().position.z = tmpHit.position.z;
          collector.results.pushEmpty().normal.x = tmpHit.normal.x;
          collector.results.pushEmpty().normal.y = tmpHit.normal.y;
          collector.results.pushEmpty().normal.z = tmpHit.normal.z;
          collector.results.pushEmpty().fraction = tmpHit.fraction;
        }
      }
    } else {
      b = this.algoCtx.raycastMatrix.array[shape.shape.shapeType](ray, shape.shape, tmpScale, transform, tmpHit, collector);
    }
    this.freeVec.count--;
    this.freeVec.count = this.freeVec.count;
    switch (this.freeVec.count) {
      default:
        // thrown@23
        throw thrown("full pool")
        this.freeVec.v0 = tmpScale;
      case 1:
        this.freeVec.v1 = tmpScale;
      case 2:
        this.freeVec.v2 = tmpScale;
      case 3:
        this.freeVec.v3 = tmpScale;
    }
    return b;
  }
}

static function <none>(): other {
  return new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
}

static function <none>(): other {
  return new shiro.physics.collision.ShapeCast@2013();
}

