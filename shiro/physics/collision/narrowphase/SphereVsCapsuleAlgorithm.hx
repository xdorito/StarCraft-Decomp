// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.narrowphase.$SphereVsCapsuleAlgorithm extends hl.Class {

  dynamic function testCollision2(shape2: shiro.physics.collision.shapes.Shape, scale1: other, scale2: other, transform1: other, transform2: other, collector: shiro.physics.collision.CollideCollector): Bool {
    // collideSphereVsCapsule@41388
    var r = collideSphereVsCapsule(shape2, shape1, scale2, scale1, transform2, transform1);
    if (r != null) {
      switch (collector.mode.constructorIndex) {
        case 0:
          // pushEmpty@11995
          // push@302
        case 1:
          collector.curMaxFraction = -r.penetration;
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
          collector.curMaxFraction = -r.penetration;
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
        collector.results.pushEmpty().contactPointOn1.x = r.contactPointOn2.x;
        collector.results.pushEmpty().contactPointOn1.y = r.contactPointOn2.y;
        collector.results.pushEmpty().contactPointOn1.z = r.contactPointOn2.z;
        collector.results.pushEmpty().contactPointOn2.x = r.contactPointOn1.x;
        collector.results.pushEmpty().contactPointOn2.y = r.contactPointOn1.y;
        collector.results.pushEmpty().contactPointOn2.z = r.contactPointOn1.z;
        collector.results.pushEmpty().normal.x = r.normal.x * -1;
        collector.results.pushEmpty().normal.y = r.normal.y * -1;
        collector.results.pushEmpty().normal.z = r.normal.z * -1;
        collector.results.pushEmpty().penetration = r.penetration;
      }
      return true;
    }
    return false;
  }

  dynamic function testCollision(shape2: shiro.physics.collision.shapes.Shape, scale1: other, scale2: other, transform1: other, transform2: other, collector: shiro.physics.collision.CollideCollector): Bool {
    // collideSphereVsCapsule@41388
    var r = collideSphereVsCapsule(shape1, shape2, scale1, scale2, transform1, transform2);
    if (r != null) {
      switch (collector.mode.constructorIndex) {
        case 0:
          // pushEmpty@11995
          // push@302
        case 1:
          collector.curMaxFraction = -r.penetration;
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
          collector.curMaxFraction = -r.penetration;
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
        collector.results.pushEmpty().contactPointOn1.x = r.contactPointOn1.x;
        collector.results.pushEmpty().contactPointOn1.y = r.contactPointOn1.y;
        collector.results.pushEmpty().contactPointOn1.z = r.contactPointOn1.z;
        collector.results.pushEmpty().contactPointOn2.x = r.contactPointOn2.x;
        collector.results.pushEmpty().contactPointOn2.y = r.contactPointOn2.y;
        collector.results.pushEmpty().contactPointOn2.z = r.contactPointOn2.z;
        collector.results.pushEmpty().normal.x = r.normal.x;
        collector.results.pushEmpty().normal.y = r.normal.y;
        collector.results.pushEmpty().normal.z = r.normal.z;
        collector.results.pushEmpty().penetration = r.penetration;
      }
      return true;
    }
    return false;
  }

  dynamic function collideSphereVsCapsule(shape2: shiro.physics.collision.shapes.Shape, scale1: other, scale2: other, transform1: other, transform2: other): shiro.physics.collision.ContactPoint {
    var sphereShape = shape1;
    var capsuleShape = shape2;
    var capsuleHalfHeight = capsuleShape.halfHeight * scale2.x;
    var sphereRadius = sphereShape.radius * scale1.x;
    var capsuleRadius = capsuleShape.radius * scale2.x;
    var worldToCapsuleTransform._11 = transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33;
    var worldToCapsuleTransform._12 = -transform2._12 * transform2._33 * transform2._44 + transform2._12 * transform2._34 * transform2._43 + transform2._32 * transform2._13 * transform2._44 - transform2._32 * transform2._14 * transform2._43 - transform2._42 * transform2._13 * transform2._34 + transform2._42 * transform2._14 * transform2._33;
    var worldToCapsuleTransform._13 = transform2._12 * transform2._23 * transform2._44 - transform2._12 * transform2._24 * transform2._43 - transform2._22 * transform2._13 * transform2._44 + transform2._22 * transform2._14 * transform2._43 + transform2._42 * transform2._13 * transform2._24 - transform2._42 * transform2._14 * transform2._23;
    var worldToCapsuleTransform._14 = -transform2._12 * transform2._23 * transform2._34 + transform2._12 * transform2._24 * transform2._33 + transform2._22 * transform2._13 * transform2._34 - transform2._22 * transform2._14 * transform2._33 - transform2._32 * transform2._13 * transform2._24 + transform2._32 * transform2._14 * transform2._23;
    var worldToCapsuleTransform._21 = -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33;
    var worldToCapsuleTransform._22 = transform2._11 * transform2._33 * transform2._44 - transform2._11 * transform2._34 * transform2._43 - transform2._31 * transform2._13 * transform2._44 + transform2._31 * transform2._14 * transform2._43 + transform2._41 * transform2._13 * transform2._34 - transform2._41 * transform2._14 * transform2._33;
    var worldToCapsuleTransform._23 = -transform2._11 * transform2._23 * transform2._44 + transform2._11 * transform2._24 * transform2._43 + transform2._21 * transform2._13 * transform2._44 - transform2._21 * transform2._14 * transform2._43 - transform2._41 * transform2._13 * transform2._24 + transform2._41 * transform2._14 * transform2._23;
    var worldToCapsuleTransform._24 = transform2._11 * transform2._23 * transform2._34 - transform2._11 * transform2._24 * transform2._33 - transform2._21 * transform2._13 * transform2._34 + transform2._21 * transform2._14 * transform2._33 + transform2._31 * transform2._13 * transform2._24 - transform2._31 * transform2._14 * transform2._23;
    var worldToCapsuleTransform._31 = transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32;
    var worldToCapsuleTransform._32 = -transform2._11 * transform2._32 * transform2._44 + transform2._11 * transform2._34 * transform2._42 + transform2._31 * transform2._12 * transform2._44 - transform2._31 * transform2._14 * transform2._42 - transform2._41 * transform2._12 * transform2._34 + transform2._41 * transform2._14 * transform2._32;
    var worldToCapsuleTransform._33 = transform2._11 * transform2._22 * transform2._44 - transform2._11 * transform2._24 * transform2._42 - transform2._21 * transform2._12 * transform2._44 + transform2._21 * transform2._14 * transform2._42 + transform2._41 * transform2._12 * transform2._24 - transform2._41 * transform2._14 * transform2._22;
    var worldToCapsuleTransform._34 = -transform2._11 * transform2._22 * transform2._34 + transform2._11 * transform2._24 * transform2._32 + transform2._21 * transform2._12 * transform2._34 - transform2._21 * transform2._14 * transform2._32 - transform2._31 * transform2._12 * transform2._24 + transform2._31 * transform2._14 * transform2._22;
    var worldToCapsuleTransform._41 = -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var worldToCapsuleTransform._42 = transform2._11 * transform2._32 * transform2._43 - transform2._11 * transform2._33 * transform2._42 - transform2._31 * transform2._12 * transform2._43 + transform2._31 * transform2._13 * transform2._42 + transform2._41 * transform2._12 * transform2._33 - transform2._41 * transform2._13 * transform2._32;
    var worldToCapsuleTransform._43 = -transform2._11 * transform2._22 * transform2._43 + transform2._11 * transform2._23 * transform2._42 + transform2._21 * transform2._12 * transform2._43 - transform2._21 * transform2._13 * transform2._42 - transform2._41 * transform2._12 * transform2._23 + transform2._41 * transform2._13 * transform2._22;
    var worldToCapsuleTransform._44 = transform2._11 * transform2._22 * transform2._33 - transform2._11 * transform2._23 * transform2._32 - transform2._21 * transform2._12 * transform2._33 + transform2._21 * transform2._13 * transform2._32 + transform2._31 * transform2._12 * transform2._23 - transform2._31 * transform2._13 * transform2._22;
    worldToCapsuleTransform._11 = worldToCapsuleTransform._11 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._12 = worldToCapsuleTransform._12 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._13 = worldToCapsuleTransform._13 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._14 = worldToCapsuleTransform._14 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._21 = worldToCapsuleTransform._21 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._22 = worldToCapsuleTransform._22 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._23 = worldToCapsuleTransform._23 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._24 = worldToCapsuleTransform._24 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._31 = worldToCapsuleTransform._31 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._32 = worldToCapsuleTransform._32 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._33 = worldToCapsuleTransform._33 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._34 = worldToCapsuleTransform._34 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._41 = worldToCapsuleTransform._41 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._42 = worldToCapsuleTransform._42 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._43 = worldToCapsuleTransform._43 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._44 = worldToCapsuleTransform._44 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    var _this._11 = transform1._11 * worldToCapsuleTransform._11 + transform1._12 * worldToCapsuleTransform._21 + transform1._13 * worldToCapsuleTransform._31 + transform1._14 * worldToCapsuleTransform._41;
    var _this._12 = transform1._11 * worldToCapsuleTransform._12 + transform1._12 * worldToCapsuleTransform._22 + transform1._13 * worldToCapsuleTransform._32 + transform1._14 * worldToCapsuleTransform._42;
    var _this._13 = transform1._11 * worldToCapsuleTransform._13 + transform1._12 * worldToCapsuleTransform._23 + transform1._13 * worldToCapsuleTransform._33 + transform1._14 * worldToCapsuleTransform._43;
    var _this._14 = transform1._11 * worldToCapsuleTransform._14 + transform1._12 * worldToCapsuleTransform._24 + transform1._13 * worldToCapsuleTransform._34 + transform1._14 * worldToCapsuleTransform._44;
    var _this._21 = transform1._21 * worldToCapsuleTransform._11 + transform1._22 * worldToCapsuleTransform._21 + transform1._23 * worldToCapsuleTransform._31 + transform1._24 * worldToCapsuleTransform._41;
    var _this._22 = transform1._21 * worldToCapsuleTransform._12 + transform1._22 * worldToCapsuleTransform._22 + transform1._23 * worldToCapsuleTransform._32 + transform1._24 * worldToCapsuleTransform._42;
    var _this._23 = transform1._21 * worldToCapsuleTransform._13 + transform1._22 * worldToCapsuleTransform._23 + transform1._23 * worldToCapsuleTransform._33 + transform1._24 * worldToCapsuleTransform._43;
    var _this._24 = transform1._21 * worldToCapsuleTransform._14 + transform1._22 * worldToCapsuleTransform._24 + transform1._23 * worldToCapsuleTransform._34 + transform1._24 * worldToCapsuleTransform._44;
    var _this._31 = transform1._31 * worldToCapsuleTransform._11 + transform1._32 * worldToCapsuleTransform._21 + transform1._33 * worldToCapsuleTransform._31 + transform1._34 * worldToCapsuleTransform._41;
    var _this._32 = transform1._31 * worldToCapsuleTransform._12 + transform1._32 * worldToCapsuleTransform._22 + transform1._33 * worldToCapsuleTransform._32 + transform1._34 * worldToCapsuleTransform._42;
    var _this._33 = transform1._31 * worldToCapsuleTransform._13 + transform1._32 * worldToCapsuleTransform._23 + transform1._33 * worldToCapsuleTransform._33 + transform1._34 * worldToCapsuleTransform._43;
    var _this._34 = transform1._31 * worldToCapsuleTransform._14 + transform1._32 * worldToCapsuleTransform._24 + transform1._33 * worldToCapsuleTransform._34 + transform1._34 * worldToCapsuleTransform._44;
    var _this._41 = transform1._41 * worldToCapsuleTransform._11 + transform1._42 * worldToCapsuleTransform._21 + transform1._43 * worldToCapsuleTransform._31 + transform1._44 * worldToCapsuleTransform._41;
    var _this._42 = transform1._41 * worldToCapsuleTransform._12 + transform1._42 * worldToCapsuleTransform._22 + transform1._43 * worldToCapsuleTransform._32 + transform1._44 * worldToCapsuleTransform._42;
    var _this._43 = transform1._41 * worldToCapsuleTransform._13 + transform1._42 * worldToCapsuleTransform._23 + transform1._43 * worldToCapsuleTransform._33 + transform1._44 * worldToCapsuleTransform._43;
    var _this._44 = transform1._41 * worldToCapsuleTransform._14 + transform1._42 * worldToCapsuleTransform._24 + transform1._43 * worldToCapsuleTransform._34 + transform1._44 * worldToCapsuleTransform._44;
    var sphereCenter.x = 0;
    var sphereCenter.y = 0;
    var sphereCenter.z = 0;
    var capsuleSegA.x = 0;
    var capsuleSegA.y = 0;
    var capsuleSegA.z = -capsuleHalfHeight;
    var capsuleSegB.x = 0;
    var capsuleSegB.y = 0;
    var closestPointOnSegment.x = 0;
    var closestPointOnSegment.y = 0;
    var closestPointOnSegment.z = 0;
    closestPointOnSegment.x = capsuleSegA.x;
    closestPointOnSegment.y = capsuleSegA.y;
    closestPointOnSegment.z = capsuleSegA.z;
    closestPointOnSegment.x = closestPointOnSegment.x + capsuleSegB.x - capsuleSegA.x * 1;
    closestPointOnSegment.y = closestPointOnSegment.y + capsuleSegB.y - capsuleSegA.y * 1;
    closestPointOnSegment.z = closestPointOnSegment.z + capsuleHalfHeight - capsuleSegA.z * 1;
    var _this.x = closestPointOnSegment.x - _this._41;
    var _this.y = closestPointOnSegment.y - _this._42;
    var _this.z = closestPointOnSegment.z - _this._43;
    var sphereSegmentDistanceSquare = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var sumRadius = sphereRadius + capsuleRadius;
    _this.x = 0;
    _this.y = 0;
    _this.z = 0;
    _this.x = 0;
    _this.y = 0;
    _this.z = 0;
    _this.x = 0;
    _this.y = 0;
    _this.z = 0;
    // math_sqrt@15808
    var sphereSegmentDistance = math_sqrt(sphereSegmentDistanceSquare);
    _this.x = _this.x * 1 / sphereSegmentDistance;
    _this.y = _this.y * 1 / sphereSegmentDistance;
    _this.z = _this.z * 1 / sphereSegmentDistance;
    var penetration = sumRadius - sphereSegmentDistance;
    return null;
    _this.x = _this._41 + _this.x * sphereRadius * transform2._11 + _this._42 + _this.y * sphereRadius * transform2._21 + _this._43 + _this.z * sphereRadius * transform2._31 + transform2._41;
    _this.y = _this._41 + _this.x * sphereRadius * transform2._12 + _this._42 + _this.y * sphereRadius * transform2._22 + _this._43 + _this.z * sphereRadius * transform2._32 + transform2._42;
    _this.z = _this._41 + _this.x * sphereRadius * transform2._13 + _this._42 + _this.y * sphereRadius * transform2._23 + _this._43 + _this.z * sphereRadius * transform2._33 + transform2._43;
    _this.x = closestPointOnSegment.x - _this.x * capsuleRadius * transform2._11 + closestPointOnSegment.y - _this.y * capsuleRadius * transform2._21 + closestPointOnSegment.z - _this.z * capsuleRadius * transform2._31 + transform2._41;
    _this.y = closestPointOnSegment.x - _this.x * capsuleRadius * transform2._12 + closestPointOnSegment.y - _this.y * capsuleRadius * transform2._22 + closestPointOnSegment.z - _this.z * capsuleRadius * transform2._32 + transform2._42;
    _this.z = closestPointOnSegment.x - _this.x * capsuleRadius * transform2._13 + closestPointOnSegment.y - _this.y * capsuleRadius * transform2._23 + closestPointOnSegment.z - _this.z * capsuleRadius * transform2._33 + transform2._43;
    _this.x = _this.x * transform2._11 + _this.y * transform2._21 + _this.z * transform2._31;
    _this.y = _this.x * transform2._12 + _this.y * transform2._22 + _this.z * transform2._32;
    _this.z = _this.x * transform2._13 + _this.y * transform2._23 + _this.z * transform2._33;
    // math_sqrt@15808
    _this.x = capsuleSegB.x - closestPointOnSegment.x * 1 / math_sqrt(capsuleSegB.x - closestPointOnSegment.x * capsuleSegB.x - closestPointOnSegment.x + capsuleSegB.y - closestPointOnSegment.y * capsuleSegB.y - closestPointOnSegment.y + capsuleHalfHeight - closestPointOnSegment.z * capsuleHalfHeight - closestPointOnSegment.z);
    _this.y = capsuleSegB.y - closestPointOnSegment.y * 1 / math_sqrt(capsuleSegB.x - closestPointOnSegment.x * capsuleSegB.x - closestPointOnSegment.x + capsuleSegB.y - closestPointOnSegment.y * capsuleSegB.y - closestPointOnSegment.y + capsuleHalfHeight - closestPointOnSegment.z * capsuleHalfHeight - closestPointOnSegment.z);
    _this.z = capsuleHalfHeight - closestPointOnSegment.z * 1 / math_sqrt(capsuleSegB.x - closestPointOnSegment.x * capsuleSegB.x - closestPointOnSegment.x + capsuleSegB.y - closestPointOnSegment.y * capsuleSegB.y - closestPointOnSegment.y + capsuleHalfHeight - closestPointOnSegment.z * capsuleHalfHeight - closestPointOnSegment.z);
    var vec1.x = 1;
    var vec1.y = 0;
    var vec1.z = 0;
    var vec2.x = 0;
    var vec2.y = 1;
    var vec2.z = 0;
    var cosA1 = -_this.x;
    cosA1 = _this.x;
    var cosA2 = -_this.y;
    cosA2 = _this.y;
    penetration = sumRadius;
    return null;
    _this.x = 0;
    _this.y = 0;
    _this.z = 0;
    _this.x = cosA2 * vec1.z - _this.z * vec1.y;
    _this.y = _this.z * vec1.x - cosA1 * vec1.z;
    _this.z = cosA1 * vec1.y - cosA2 * vec1.x;
    _this.x = cosA2 * vec2.z - _this.z * vec2.y;
    _this.y = _this.z * vec2.x - cosA1 * vec2.z;
    _this.z = cosA1 * vec2.y - cosA2 * vec2.x;
    _this.x = _this.x * transform2._11 + _this.y * transform2._21 + _this.z * transform2._31;
    _this.y = _this.x * transform2._12 + _this.y * transform2._22 + _this.z * transform2._32;
    _this.z = _this.x * transform2._13 + _this.y * transform2._23 + _this.z * transform2._33;
    _this.x = _this._41 + _this.x * sphereRadius * transform2._11 + _this._42 + _this.y * sphereRadius * transform2._21 + _this._43 + _this.z * sphereRadius * transform2._31 + transform2._41;
    _this.y = _this._41 + _this.x * sphereRadius * transform2._12 + _this._42 + _this.y * sphereRadius * transform2._22 + _this._43 + _this.z * sphereRadius * transform2._32 + transform2._42;
    _this.z = _this._41 + _this.x * sphereRadius * transform2._13 + _this._42 + _this.y * sphereRadius * transform2._23 + _this._43 + _this.z * sphereRadius * transform2._33 + transform2._43;
    _this.x = _this._41 - _this.x * capsuleRadius * transform2._11 + _this._42 - _this.y * capsuleRadius * transform2._21 + _this._43 - _this.z * capsuleRadius * transform2._31 + transform2._41;
    _this.y = _this._41 - _this.x * capsuleRadius * transform2._12 + _this._42 - _this.y * capsuleRadius * transform2._22 + _this._43 - _this.z * capsuleRadius * transform2._32 + transform2._42;
    _this.z = _this._41 - _this.x * capsuleRadius * transform2._13 + _this._42 - _this.y * capsuleRadius * transform2._23 + _this._43 - _this.z * capsuleRadius * transform2._33 + transform2._43;
    var result = new shiro.physics.collision.ContactPoint@9741();
    result.contactPointOn1.x = _this.x;
    result.contactPointOn1.y = _this.y;
    result.contactPointOn1.z = _this.z;
    result.contactPointOn2.x = _this.x;
    result.contactPointOn2.y = _this.y;
    result.contactPointOn2.z = _this.z;
    result.normal.x = _this.x;
    result.normal.y = _this.y;
    result.normal.z = _this.z;
    result.penetration = penetration;
    return result;
    return null;
  }
}

class shiro.physics.collision.narrowphase.SphereVsCapsuleAlgorithm {

  static function testCollision2(shape1: shiro.physics.collision.shapes.Shape, shape2: shiro.physics.collision.shapes.Shape, scale1: other, scale2: other, transform1: other, transform2: other, collector: shiro.physics.collision.CollideCollector): Bool {
    // collideSphereVsCapsule@41388
    var r = collideSphereVsCapsule(shape2, shape1, scale2, scale1, transform2, transform1);
    if (r != null) {
      switch (collector.mode.constructorIndex) {
        case 0:
          // pushEmpty@11995
          // push@302
        case 1:
          collector.curMaxFraction = -r.penetration;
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
          collector.curMaxFraction = -r.penetration;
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
        collector.results.pushEmpty().contactPointOn1.x = r.contactPointOn2.x;
        collector.results.pushEmpty().contactPointOn1.y = r.contactPointOn2.y;
        collector.results.pushEmpty().contactPointOn1.z = r.contactPointOn2.z;
        collector.results.pushEmpty().contactPointOn2.x = r.contactPointOn1.x;
        collector.results.pushEmpty().contactPointOn2.y = r.contactPointOn1.y;
        collector.results.pushEmpty().contactPointOn2.z = r.contactPointOn1.z;
        collector.results.pushEmpty().normal.x = r.normal.x * -1;
        collector.results.pushEmpty().normal.y = r.normal.y * -1;
        collector.results.pushEmpty().normal.z = r.normal.z * -1;
        collector.results.pushEmpty().penetration = r.penetration;
      }
      return true;
    }
    return false;
  }

  static function testCollision(shape1: shiro.physics.collision.shapes.Shape, shape2: shiro.physics.collision.shapes.Shape, scale1: other, scale2: other, transform1: other, transform2: other, collector: shiro.physics.collision.CollideCollector): Bool {
    // collideSphereVsCapsule@41388
    var r = collideSphereVsCapsule(shape1, shape2, scale1, scale2, transform1, transform2);
    if (r != null) {
      switch (collector.mode.constructorIndex) {
        case 0:
          // pushEmpty@11995
          // push@302
        case 1:
          collector.curMaxFraction = -r.penetration;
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
          collector.curMaxFraction = -r.penetration;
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
        collector.results.pushEmpty().contactPointOn1.x = r.contactPointOn1.x;
        collector.results.pushEmpty().contactPointOn1.y = r.contactPointOn1.y;
        collector.results.pushEmpty().contactPointOn1.z = r.contactPointOn1.z;
        collector.results.pushEmpty().contactPointOn2.x = r.contactPointOn2.x;
        collector.results.pushEmpty().contactPointOn2.y = r.contactPointOn2.y;
        collector.results.pushEmpty().contactPointOn2.z = r.contactPointOn2.z;
        collector.results.pushEmpty().normal.x = r.normal.x;
        collector.results.pushEmpty().normal.y = r.normal.y;
        collector.results.pushEmpty().normal.z = r.normal.z;
        collector.results.pushEmpty().penetration = r.penetration;
      }
      return true;
    }
    return false;
  }

  static function collideSphereVsCapsule(shape1: shiro.physics.collision.shapes.Shape, shape2: shiro.physics.collision.shapes.Shape, scale1: other, scale2: other, transform1: other, transform2: other): shiro.physics.collision.ContactPoint {
    var sphereShape = shape1;
    var capsuleShape = shape2;
    var capsuleHalfHeight = capsuleShape.halfHeight * scale2.x;
    var sphereRadius = sphereShape.radius * scale1.x;
    var capsuleRadius = capsuleShape.radius * scale2.x;
    var worldToCapsuleTransform._11 = transform2._22 * transform2._33 * transform2._44 - transform2._22 * transform2._34 * transform2._43 - transform2._32 * transform2._23 * transform2._44 + transform2._32 * transform2._24 * transform2._43 + transform2._42 * transform2._23 * transform2._34 - transform2._42 * transform2._24 * transform2._33;
    var worldToCapsuleTransform._12 = -transform2._12 * transform2._33 * transform2._44 + transform2._12 * transform2._34 * transform2._43 + transform2._32 * transform2._13 * transform2._44 - transform2._32 * transform2._14 * transform2._43 - transform2._42 * transform2._13 * transform2._34 + transform2._42 * transform2._14 * transform2._33;
    var worldToCapsuleTransform._13 = transform2._12 * transform2._23 * transform2._44 - transform2._12 * transform2._24 * transform2._43 - transform2._22 * transform2._13 * transform2._44 + transform2._22 * transform2._14 * transform2._43 + transform2._42 * transform2._13 * transform2._24 - transform2._42 * transform2._14 * transform2._23;
    var worldToCapsuleTransform._14 = -transform2._12 * transform2._23 * transform2._34 + transform2._12 * transform2._24 * transform2._33 + transform2._22 * transform2._13 * transform2._34 - transform2._22 * transform2._14 * transform2._33 - transform2._32 * transform2._13 * transform2._24 + transform2._32 * transform2._14 * transform2._23;
    var worldToCapsuleTransform._21 = -transform2._21 * transform2._33 * transform2._44 + transform2._21 * transform2._34 * transform2._43 + transform2._31 * transform2._23 * transform2._44 - transform2._31 * transform2._24 * transform2._43 - transform2._41 * transform2._23 * transform2._34 + transform2._41 * transform2._24 * transform2._33;
    var worldToCapsuleTransform._22 = transform2._11 * transform2._33 * transform2._44 - transform2._11 * transform2._34 * transform2._43 - transform2._31 * transform2._13 * transform2._44 + transform2._31 * transform2._14 * transform2._43 + transform2._41 * transform2._13 * transform2._34 - transform2._41 * transform2._14 * transform2._33;
    var worldToCapsuleTransform._23 = -transform2._11 * transform2._23 * transform2._44 + transform2._11 * transform2._24 * transform2._43 + transform2._21 * transform2._13 * transform2._44 - transform2._21 * transform2._14 * transform2._43 - transform2._41 * transform2._13 * transform2._24 + transform2._41 * transform2._14 * transform2._23;
    var worldToCapsuleTransform._24 = transform2._11 * transform2._23 * transform2._34 - transform2._11 * transform2._24 * transform2._33 - transform2._21 * transform2._13 * transform2._34 + transform2._21 * transform2._14 * transform2._33 + transform2._31 * transform2._13 * transform2._24 - transform2._31 * transform2._14 * transform2._23;
    var worldToCapsuleTransform._31 = transform2._21 * transform2._32 * transform2._44 - transform2._21 * transform2._34 * transform2._42 - transform2._31 * transform2._22 * transform2._44 + transform2._31 * transform2._24 * transform2._42 + transform2._41 * transform2._22 * transform2._34 - transform2._41 * transform2._24 * transform2._32;
    var worldToCapsuleTransform._32 = -transform2._11 * transform2._32 * transform2._44 + transform2._11 * transform2._34 * transform2._42 + transform2._31 * transform2._12 * transform2._44 - transform2._31 * transform2._14 * transform2._42 - transform2._41 * transform2._12 * transform2._34 + transform2._41 * transform2._14 * transform2._32;
    var worldToCapsuleTransform._33 = transform2._11 * transform2._22 * transform2._44 - transform2._11 * transform2._24 * transform2._42 - transform2._21 * transform2._12 * transform2._44 + transform2._21 * transform2._14 * transform2._42 + transform2._41 * transform2._12 * transform2._24 - transform2._41 * transform2._14 * transform2._22;
    var worldToCapsuleTransform._34 = -transform2._11 * transform2._22 * transform2._34 + transform2._11 * transform2._24 * transform2._32 + transform2._21 * transform2._12 * transform2._34 - transform2._21 * transform2._14 * transform2._32 - transform2._31 * transform2._12 * transform2._24 + transform2._31 * transform2._14 * transform2._22;
    var worldToCapsuleTransform._41 = -transform2._21 * transform2._32 * transform2._43 + transform2._21 * transform2._33 * transform2._42 + transform2._31 * transform2._22 * transform2._43 - transform2._31 * transform2._23 * transform2._42 - transform2._41 * transform2._22 * transform2._33 + transform2._41 * transform2._23 * transform2._32;
    var worldToCapsuleTransform._42 = transform2._11 * transform2._32 * transform2._43 - transform2._11 * transform2._33 * transform2._42 - transform2._31 * transform2._12 * transform2._43 + transform2._31 * transform2._13 * transform2._42 + transform2._41 * transform2._12 * transform2._33 - transform2._41 * transform2._13 * transform2._32;
    var worldToCapsuleTransform._43 = -transform2._11 * transform2._22 * transform2._43 + transform2._11 * transform2._23 * transform2._42 + transform2._21 * transform2._12 * transform2._43 - transform2._21 * transform2._13 * transform2._42 - transform2._41 * transform2._12 * transform2._23 + transform2._41 * transform2._13 * transform2._22;
    var worldToCapsuleTransform._44 = transform2._11 * transform2._22 * transform2._33 - transform2._11 * transform2._23 * transform2._32 - transform2._21 * transform2._12 * transform2._33 + transform2._21 * transform2._13 * transform2._32 + transform2._31 * transform2._12 * transform2._23 - transform2._31 * transform2._13 * transform2._22;
    worldToCapsuleTransform._11 = worldToCapsuleTransform._11 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._12 = worldToCapsuleTransform._12 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._13 = worldToCapsuleTransform._13 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._14 = worldToCapsuleTransform._14 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._21 = worldToCapsuleTransform._21 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._22 = worldToCapsuleTransform._22 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._23 = worldToCapsuleTransform._23 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._24 = worldToCapsuleTransform._24 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._31 = worldToCapsuleTransform._31 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._32 = worldToCapsuleTransform._32 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._33 = worldToCapsuleTransform._33 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._34 = worldToCapsuleTransform._34 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._41 = worldToCapsuleTransform._41 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._42 = worldToCapsuleTransform._42 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._43 = worldToCapsuleTransform._43 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    worldToCapsuleTransform._44 = worldToCapsuleTransform._44 * 1 / transform2._11 * worldToCapsuleTransform._11 + transform2._12 * worldToCapsuleTransform._21 + transform2._13 * worldToCapsuleTransform._31 + transform2._14 * worldToCapsuleTransform._41;
    var _this._11 = transform1._11 * worldToCapsuleTransform._11 + transform1._12 * worldToCapsuleTransform._21 + transform1._13 * worldToCapsuleTransform._31 + transform1._14 * worldToCapsuleTransform._41;
    var _this._12 = transform1._11 * worldToCapsuleTransform._12 + transform1._12 * worldToCapsuleTransform._22 + transform1._13 * worldToCapsuleTransform._32 + transform1._14 * worldToCapsuleTransform._42;
    var _this._13 = transform1._11 * worldToCapsuleTransform._13 + transform1._12 * worldToCapsuleTransform._23 + transform1._13 * worldToCapsuleTransform._33 + transform1._14 * worldToCapsuleTransform._43;
    var _this._14 = transform1._11 * worldToCapsuleTransform._14 + transform1._12 * worldToCapsuleTransform._24 + transform1._13 * worldToCapsuleTransform._34 + transform1._14 * worldToCapsuleTransform._44;
    var _this._21 = transform1._21 * worldToCapsuleTransform._11 + transform1._22 * worldToCapsuleTransform._21 + transform1._23 * worldToCapsuleTransform._31 + transform1._24 * worldToCapsuleTransform._41;
    var _this._22 = transform1._21 * worldToCapsuleTransform._12 + transform1._22 * worldToCapsuleTransform._22 + transform1._23 * worldToCapsuleTransform._32 + transform1._24 * worldToCapsuleTransform._42;
    var _this._23 = transform1._21 * worldToCapsuleTransform._13 + transform1._22 * worldToCapsuleTransform._23 + transform1._23 * worldToCapsuleTransform._33 + transform1._24 * worldToCapsuleTransform._43;
    var _this._24 = transform1._21 * worldToCapsuleTransform._14 + transform1._22 * worldToCapsuleTransform._24 + transform1._23 * worldToCapsuleTransform._34 + transform1._24 * worldToCapsuleTransform._44;
    var _this._31 = transform1._31 * worldToCapsuleTransform._11 + transform1._32 * worldToCapsuleTransform._21 + transform1._33 * worldToCapsuleTransform._31 + transform1._34 * worldToCapsuleTransform._41;
    var _this._32 = transform1._31 * worldToCapsuleTransform._12 + transform1._32 * worldToCapsuleTransform._22 + transform1._33 * worldToCapsuleTransform._32 + transform1._34 * worldToCapsuleTransform._42;
    var _this._33 = transform1._31 * worldToCapsuleTransform._13 + transform1._32 * worldToCapsuleTransform._23 + transform1._33 * worldToCapsuleTransform._33 + transform1._34 * worldToCapsuleTransform._43;
    var _this._34 = transform1._31 * worldToCapsuleTransform._14 + transform1._32 * worldToCapsuleTransform._24 + transform1._33 * worldToCapsuleTransform._34 + transform1._34 * worldToCapsuleTransform._44;
    var _this._41 = transform1._41 * worldToCapsuleTransform._11 + transform1._42 * worldToCapsuleTransform._21 + transform1._43 * worldToCapsuleTransform._31 + transform1._44 * worldToCapsuleTransform._41;
    var _this._42 = transform1._41 * worldToCapsuleTransform._12 + transform1._42 * worldToCapsuleTransform._22 + transform1._43 * worldToCapsuleTransform._32 + transform1._44 * worldToCapsuleTransform._42;
    var _this._43 = transform1._41 * worldToCapsuleTransform._13 + transform1._42 * worldToCapsuleTransform._23 + transform1._43 * worldToCapsuleTransform._33 + transform1._44 * worldToCapsuleTransform._43;
    var _this._44 = transform1._41 * worldToCapsuleTransform._14 + transform1._42 * worldToCapsuleTransform._24 + transform1._43 * worldToCapsuleTransform._34 + transform1._44 * worldToCapsuleTransform._44;
    var sphereCenter.x = 0;
    var sphereCenter.y = 0;
    var sphereCenter.z = 0;
    var capsuleSegA.x = 0;
    var capsuleSegA.y = 0;
    var capsuleSegA.z = -capsuleHalfHeight;
    var capsuleSegB.x = 0;
    var capsuleSegB.y = 0;
    var closestPointOnSegment.x = 0;
    var closestPointOnSegment.y = 0;
    var closestPointOnSegment.z = 0;
    closestPointOnSegment.x = capsuleSegA.x;
    closestPointOnSegment.y = capsuleSegA.y;
    closestPointOnSegment.z = capsuleSegA.z;
    closestPointOnSegment.x = closestPointOnSegment.x + capsuleSegB.x - capsuleSegA.x * 1;
    closestPointOnSegment.y = closestPointOnSegment.y + capsuleSegB.y - capsuleSegA.y * 1;
    closestPointOnSegment.z = closestPointOnSegment.z + capsuleHalfHeight - capsuleSegA.z * 1;
    var _this.x = closestPointOnSegment.x - _this._41;
    var _this.y = closestPointOnSegment.y - _this._42;
    var _this.z = closestPointOnSegment.z - _this._43;
    var sphereSegmentDistanceSquare = _this.x * _this.x + _this.y * _this.y + _this.z * _this.z;
    var sumRadius = sphereRadius + capsuleRadius;
    _this.x = 0;
    _this.y = 0;
    _this.z = 0;
    _this.x = 0;
    _this.y = 0;
    _this.z = 0;
    _this.x = 0;
    _this.y = 0;
    _this.z = 0;
    // math_sqrt@15808
    var sphereSegmentDistance = math_sqrt(sphereSegmentDistanceSquare);
    _this.x = _this.x * 1 / sphereSegmentDistance;
    _this.y = _this.y * 1 / sphereSegmentDistance;
    _this.z = _this.z * 1 / sphereSegmentDistance;
    var penetration = sumRadius - sphereSegmentDistance;
    return null;
    _this.x = _this._41 + _this.x * sphereRadius * transform2._11 + _this._42 + _this.y * sphereRadius * transform2._21 + _this._43 + _this.z * sphereRadius * transform2._31 + transform2._41;
    _this.y = _this._41 + _this.x * sphereRadius * transform2._12 + _this._42 + _this.y * sphereRadius * transform2._22 + _this._43 + _this.z * sphereRadius * transform2._32 + transform2._42;
    _this.z = _this._41 + _this.x * sphereRadius * transform2._13 + _this._42 + _this.y * sphereRadius * transform2._23 + _this._43 + _this.z * sphereRadius * transform2._33 + transform2._43;
    _this.x = closestPointOnSegment.x - _this.x * capsuleRadius * transform2._11 + closestPointOnSegment.y - _this.y * capsuleRadius * transform2._21 + closestPointOnSegment.z - _this.z * capsuleRadius * transform2._31 + transform2._41;
    _this.y = closestPointOnSegment.x - _this.x * capsuleRadius * transform2._12 + closestPointOnSegment.y - _this.y * capsuleRadius * transform2._22 + closestPointOnSegment.z - _this.z * capsuleRadius * transform2._32 + transform2._42;
    _this.z = closestPointOnSegment.x - _this.x * capsuleRadius * transform2._13 + closestPointOnSegment.y - _this.y * capsuleRadius * transform2._23 + closestPointOnSegment.z - _this.z * capsuleRadius * transform2._33 + transform2._43;
    _this.x = _this.x * transform2._11 + _this.y * transform2._21 + _this.z * transform2._31;
    _this.y = _this.x * transform2._12 + _this.y * transform2._22 + _this.z * transform2._32;
    _this.z = _this.x * transform2._13 + _this.y * transform2._23 + _this.z * transform2._33;
    // math_sqrt@15808
    _this.x = capsuleSegB.x - closestPointOnSegment.x * 1 / math_sqrt(capsuleSegB.x - closestPointOnSegment.x * capsuleSegB.x - closestPointOnSegment.x + capsuleSegB.y - closestPointOnSegment.y * capsuleSegB.y - closestPointOnSegment.y + capsuleHalfHeight - closestPointOnSegment.z * capsuleHalfHeight - closestPointOnSegment.z);
    _this.y = capsuleSegB.y - closestPointOnSegment.y * 1 / math_sqrt(capsuleSegB.x - closestPointOnSegment.x * capsuleSegB.x - closestPointOnSegment.x + capsuleSegB.y - closestPointOnSegment.y * capsuleSegB.y - closestPointOnSegment.y + capsuleHalfHeight - closestPointOnSegment.z * capsuleHalfHeight - closestPointOnSegment.z);
    _this.z = capsuleHalfHeight - closestPointOnSegment.z * 1 / math_sqrt(capsuleSegB.x - closestPointOnSegment.x * capsuleSegB.x - closestPointOnSegment.x + capsuleSegB.y - closestPointOnSegment.y * capsuleSegB.y - closestPointOnSegment.y + capsuleHalfHeight - closestPointOnSegment.z * capsuleHalfHeight - closestPointOnSegment.z);
    var vec1.x = 1;
    var vec1.y = 0;
    var vec1.z = 0;
    var vec2.x = 0;
    var vec2.y = 1;
    var vec2.z = 0;
    var cosA1 = -_this.x;
    cosA1 = _this.x;
    var cosA2 = -_this.y;
    cosA2 = _this.y;
    penetration = sumRadius;
    return null;
    _this.x = 0;
    _this.y = 0;
    _this.z = 0;
    _this.x = cosA2 * vec1.z - _this.z * vec1.y;
    _this.y = _this.z * vec1.x - cosA1 * vec1.z;
    _this.z = cosA1 * vec1.y - cosA2 * vec1.x;
    _this.x = cosA2 * vec2.z - _this.z * vec2.y;
    _this.y = _this.z * vec2.x - cosA1 * vec2.z;
    _this.z = cosA1 * vec2.y - cosA2 * vec2.x;
    _this.x = _this.x * transform2._11 + _this.y * transform2._21 + _this.z * transform2._31;
    _this.y = _this.x * transform2._12 + _this.y * transform2._22 + _this.z * transform2._32;
    _this.z = _this.x * transform2._13 + _this.y * transform2._23 + _this.z * transform2._33;
    _this.x = _this._41 + _this.x * sphereRadius * transform2._11 + _this._42 + _this.y * sphereRadius * transform2._21 + _this._43 + _this.z * sphereRadius * transform2._31 + transform2._41;
    _this.y = _this._41 + _this.x * sphereRadius * transform2._12 + _this._42 + _this.y * sphereRadius * transform2._22 + _this._43 + _this.z * sphereRadius * transform2._32 + transform2._42;
    _this.z = _this._41 + _this.x * sphereRadius * transform2._13 + _this._42 + _this.y * sphereRadius * transform2._23 + _this._43 + _this.z * sphereRadius * transform2._33 + transform2._43;
    _this.x = _this._41 - _this.x * capsuleRadius * transform2._11 + _this._42 - _this.y * capsuleRadius * transform2._21 + _this._43 - _this.z * capsuleRadius * transform2._31 + transform2._41;
    _this.y = _this._41 - _this.x * capsuleRadius * transform2._12 + _this._42 - _this.y * capsuleRadius * transform2._22 + _this._43 - _this.z * capsuleRadius * transform2._32 + transform2._42;
    _this.z = _this._41 - _this.x * capsuleRadius * transform2._13 + _this._42 - _this.y * capsuleRadius * transform2._23 + _this._43 - _this.z * capsuleRadius * transform2._33 + transform2._43;
    var result = new shiro.physics.collision.ContactPoint@9741();
    result.contactPointOn1.x = _this.x;
    result.contactPointOn1.y = _this.y;
    result.contactPointOn1.z = _this.z;
    result.contactPointOn2.x = _this.x;
    result.contactPointOn2.y = _this.y;
    result.contactPointOn2.z = _this.z;
    result.normal.x = _this.x;
    result.normal.y = _this.y;
    result.normal.z = _this.z;
    result.penetration = penetration;
    return result;
    return null;
  }
}

