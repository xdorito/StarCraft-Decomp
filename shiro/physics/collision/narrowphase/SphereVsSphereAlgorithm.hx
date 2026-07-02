// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.narrowphase.$SphereVsSphereAlgorithm extends hl.Class {

  dynamic function testCollision(shape2: shiro.physics.collision.shapes.Shape, scale1: other, scale2: other, transform1: other, transform2: other, collector: shiro.physics.collision.CollideCollector): Bool {
    var _this.x = transform2._41 - transform1._41;
    var _this.y = transform2._42 - transform1._42;
    var _this.z = transform2._43 - transform1._43;
    var lengthSq = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    shape1 = shape1;
    shape2 = shape2;
    var radius1 = shape1.radius * scale1.x;
    var radius2 = shape2.radius * scale2.x;
    var sumRadius = radius1 + radius2;
    var sumRadius2 = sumRadius * sumRadius;
    // math_sqrt@15808
    var penetrationDepth = sumRadius - math_sqrt(lengthSq);
    // math_sqrt@15808
    var normal = new shiro.physics.math.Vec3Impl@1637(_this.x * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z), _this.y * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z), _this.z * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z));
    normal = new shiro.physics.math.Vec3Impl@1637(0, 0, 1);
    var p1.x = normal.x * radius1 + transform1._41;
    var p1.y = normal.y * radius1 + transform1._42;
    var p1.z = normal.z * radius1 + transform1._43;
    var p2.x = normal.x * -radius2 + transform2._41;
    var p2.y = normal.y * -radius2 + transform2._42;
    var p2.z = normal.z * -radius2 + transform2._43;
    switch (collector.mode.constructorIndex) {
      case 0:
        // pushEmpty@11995
        // push@302
      case 1:
        collector.curMaxFraction = -penetrationDepth;
        // atomic_load32@31213
        if (atomic_load32(collector.results._length) == 0) {
          // pushEmpty@11995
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
        collector.curMaxFraction = -penetrationDepth;
        // pop@301
        if (collector.ids.pop() != null) {
          if (collector.ids.pop() != null) {
          }
        }
        if (collector.ids.pop() != collector.curId) {
          // pushEmpty@11995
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
          // pushEmpty@11995
          // push@302
        }
        collector.canAddHit = false;
    }
    if (collector.results.pushEmpty() != null) {
      collector.results.pushEmpty().contactPointOn1.x = p1.x;
      collector.results.pushEmpty().contactPointOn1.y = p1.y;
      collector.results.pushEmpty().contactPointOn1.z = p1.z;
      collector.results.pushEmpty().contactPointOn2.x = p2.x;
      collector.results.pushEmpty().contactPointOn2.y = p2.y;
      collector.results.pushEmpty().contactPointOn2.z = p2.z;
      collector.results.pushEmpty().normal.x = normal.x;
      collector.results.pushEmpty().normal.y = normal.y;
      collector.results.pushEmpty().normal.z = normal.z;
      collector.results.pushEmpty().penetration = penetrationDepth;
    }
    return true;
    return false;
  }
}

class shiro.physics.collision.narrowphase.SphereVsSphereAlgorithm {

  static function testCollision(shape1: shiro.physics.collision.shapes.Shape, shape2: shiro.physics.collision.shapes.Shape, scale1: other, scale2: other, transform1: other, transform2: other, collector: shiro.physics.collision.CollideCollector): Bool {
    var _this.x = transform2._41 - transform1._41;
    var _this.y = transform2._42 - transform1._42;
    var _this.z = transform2._43 - transform1._43;
    var lengthSq = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    shape1 = shape1;
    shape2 = shape2;
    var radius1 = shape1.radius * scale1.x;
    var radius2 = shape2.radius * scale2.x;
    var sumRadius = radius1 + radius2;
    var sumRadius2 = sumRadius * sumRadius;
    // math_sqrt@15808
    var penetrationDepth = sumRadius - math_sqrt(lengthSq);
    // math_sqrt@15808
    var normal = new shiro.physics.math.Vec3Impl@1637(_this.x * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z), _this.y * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z), _this.z * 1 / math_sqrt(_this.x * _this.x + _this.y * _this.y + _this.z * _this.z));
    normal = new shiro.physics.math.Vec3Impl@1637(0, 0, 1);
    var p1.x = normal.x * radius1 + transform1._41;
    var p1.y = normal.y * radius1 + transform1._42;
    var p1.z = normal.z * radius1 + transform1._43;
    var p2.x = normal.x * -radius2 + transform2._41;
    var p2.y = normal.y * -radius2 + transform2._42;
    var p2.z = normal.z * -radius2 + transform2._43;
    switch (collector.mode.constructorIndex) {
      case 0:
        // pushEmpty@11995
        // push@302
      case 1:
        collector.curMaxFraction = -penetrationDepth;
        // atomic_load32@31213
        if (atomic_load32(collector.results._length) == 0) {
          // pushEmpty@11995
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
        collector.curMaxFraction = -penetrationDepth;
        // pop@301
        if (collector.ids.pop() != null) {
          if (collector.ids.pop() != null) {
          }
        }
        if (collector.ids.pop() != collector.curId) {
          // pushEmpty@11995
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
          // pushEmpty@11995
          // push@302
        }
        collector.canAddHit = false;
    }
    if (collector.results.pushEmpty() != null) {
      collector.results.pushEmpty().contactPointOn1.x = p1.x;
      collector.results.pushEmpty().contactPointOn1.y = p1.y;
      collector.results.pushEmpty().contactPointOn1.z = p1.z;
      collector.results.pushEmpty().contactPointOn2.x = p2.x;
      collector.results.pushEmpty().contactPointOn2.y = p2.y;
      collector.results.pushEmpty().contactPointOn2.z = p2.z;
      collector.results.pushEmpty().normal.x = normal.x;
      collector.results.pushEmpty().normal.y = normal.y;
      collector.results.pushEmpty().normal.z = normal.z;
      collector.results.pushEmpty().penetration = penetrationDepth;
    }
    return true;
    return false;
  }
}

