// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.narrowphase.$CompoundAlgorithm extends hl.Class {

  dynamic function __constructor__(_: shiro.physics.collision.narrowphase.AlgorithmContext) {
    this.algoCtx = algoCtx;
    // closure : <none>@41348
    this.freeVec = new shiro.physics.container.Pool_shiro_physics_math_Vec3Impl@2024(shiro.physics.math.$Vec3Impl, () -> {
      return new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    });
    // closure : <none>@41349
    this.freeMat = new shiro.physics.container.Pool_shiro_physics_math_MatImpl@2026(shiro.physics.math.$MatImpl, () -> {
      return new shiro.physics.math.MatImpl@1994();
    });
    // closure : <none>@41350
    this.freeShapecast = new shiro.physics.container.Pool_shiro_physics_collision_ShapeCast@2028(shiro.physics.collision.$ShapeCast, () -> {
      return new shiro.physics.collision.ShapeCast@2013();
    });
  }
}

class shiro.physics.collision.narrowphase.CompoundAlgorithm {
  var algoCtx: shiro.physics.collision.narrowphase.AlgorithmContext;
  var freeVec: shiro.physics.container.Pool_shiro_physics_math_Vec3Impl;
  var freeMat: shiro.physics.container.Pool_shiro_physics_math_MatImpl;
  var freeShapecast: shiro.physics.container.Pool_shiro_physics_collision_ShapeCast;

  static function __constructor__(algoCtx: shiro.physics.collision.narrowphase.CompoundAlgorithm, _: shiro.physics.collision.narrowphase.AlgorithmContext) {
    this.algoCtx = algoCtx;
    // closure : <none>@41348
    this.freeVec = new shiro.physics.container.Pool_shiro_physics_math_Vec3Impl@2024(shiro.physics.math.$Vec3Impl, () -> {
      return new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
    });
    // closure : <none>@41349
    this.freeMat = new shiro.physics.container.Pool_shiro_physics_math_MatImpl@2026(shiro.physics.math.$MatImpl, () -> {
      return new shiro.physics.math.MatImpl@1994();
    });
    // closure : <none>@41350
    this.freeShapecast = new shiro.physics.container.Pool_shiro_physics_collision_ShapeCast@2028(shiro.physics.collision.$ShapeCast, () -> {
      return new shiro.physics.collision.ShapeCast@2013();
    });
  }

  function collideShapeVsCompound(shape2: shiro.physics.collision.shapes.Shape, scale1: shiro.physics.collision.shapes.Shape, scale2: other, transform1: other, transform2: other, collector: other, _: shiro.physics.collision.CollideCollector): Bool {
    shape2 = shape2;
    var hasCollide = false;
    while (shape2.subShapes.length > 0) {
      if (shape2.subShapes.length <= 0) {
        var sub = null;
      }
      sub = shape2.subShapes.array[0];
      0++;
      switch (this.freeVec.count) {
        default:
          // thrown@23
          throw thrown("empty pool")
          var subScale = this.freeVec.v0;
        case 1:
          subScale = this.freeVec.v1;
        case 2:
          subScale = this.freeVec.v2;
        case 3:
          subScale = this.freeVec.v3;
      }
      this.freeVec.count++;
      this.freeVec.count = this.freeVec.count;
      if (!sub.isRotationIdentity) {
      }
      if (true) {
      }
      subScale.x = 1 - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z * scale2.x * 1 - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y + sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w * scale2.y * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y + sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w * scale2.z * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w + 0 * 0;
      subScale.y = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w * scale2.x * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w + 1 - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x * scale2.y * 1 - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w * scale2.z * sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w + 0 * 0;
      subScale.z = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w * scale2.x * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w * scale2.y * sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w + 1 - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y * scale2.z * 1 - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y + 0 * 0;
      switch (this.freeMat.count) {
        default:
          // thrown@23
          throw thrown("empty pool")
          var subTrans = this.freeMat.v0;
        case 1:
          subTrans = this.freeMat.v1;
        case 2:
          subTrans = this.freeMat.v2;
        case 3:
          subTrans = this.freeMat.v3;
      }
      this.freeMat.count++;
      this.freeMat.count = this.freeMat.count;
      if (!sub.isRotationIdentity) {
      }
      if (true) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      sub.transform._11 = 1 - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z;
      sub.transform._12 = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y + sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w;
      sub.transform._13 = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w;
      sub.transform._14 = 0;
      sub.transform._21 = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w;
      sub.transform._22 = 1 - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x;
      sub.transform._23 = sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w;
      sub.transform._24 = 0;
      sub.transform._31 = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w;
      sub.transform._32 = sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w;
      sub.transform._33 = 1 - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y;
      sub.transform._34 = 0;
      sub.transform._41 = 0;
      sub.transform._42 = 0;
      sub.transform._43 = 0;
      sub.transform._44 = 1;
      sub.transform._11 = sub.transform._11 + sub.position.x * scale2.x * sub.transform._14;
      sub.transform._12 = sub.transform._12 + sub.position.y * scale2.y * sub.transform._14;
      sub.transform._13 = sub.transform._13 + sub.position.z * scale2.z * sub.transform._14;
      sub.transform._21 = sub.transform._21 + sub.position.x * scale2.x * sub.transform._24;
      sub.transform._22 = sub.transform._22 + sub.position.y * scale2.y * sub.transform._24;
      sub.transform._23 = sub.transform._23 + sub.position.z * scale2.z * sub.transform._24;
      sub.transform._31 = sub.transform._31 + sub.position.x * scale2.x * sub.transform._34;
      sub.transform._32 = sub.transform._32 + sub.position.y * scale2.y * sub.transform._34;
      sub.transform._33 = sub.transform._33 + sub.position.z * scale2.z * sub.transform._34;
      sub.transform._41 = sub.transform._41 + sub.position.x * scale2.x * sub.transform._44;
      sub.transform._42 = sub.transform._42 + sub.position.y * scale2.y * sub.transform._44;
      sub.transform._43 = sub.transform._43 + sub.position.z * scale2.z * sub.transform._44;
      subTrans._11 = sub.transform._11 * transform2._11 + sub.transform._12 * transform2._21 + sub.transform._13 * transform2._31 + sub.transform._14 * transform2._41;
      subTrans._12 = sub.transform._11 * transform2._12 + sub.transform._12 * transform2._22 + sub.transform._13 * transform2._32 + sub.transform._14 * transform2._42;
      subTrans._13 = sub.transform._11 * transform2._13 + sub.transform._12 * transform2._23 + sub.transform._13 * transform2._33 + sub.transform._14 * transform2._43;
      subTrans._14 = sub.transform._11 * transform2._14 + sub.transform._12 * transform2._24 + sub.transform._13 * transform2._34 + sub.transform._14 * transform2._44;
      subTrans._21 = sub.transform._21 * transform2._11 + sub.transform._22 * transform2._21 + sub.transform._23 * transform2._31 + sub.transform._24 * transform2._41;
      subTrans._22 = sub.transform._21 * transform2._12 + sub.transform._22 * transform2._22 + sub.transform._23 * transform2._32 + sub.transform._24 * transform2._42;
      subTrans._23 = sub.transform._21 * transform2._13 + sub.transform._22 * transform2._23 + sub.transform._23 * transform2._33 + sub.transform._24 * transform2._43;
      subTrans._24 = sub.transform._21 * transform2._14 + sub.transform._22 * transform2._24 + sub.transform._23 * transform2._34 + sub.transform._24 * transform2._44;
      subTrans._31 = sub.transform._31 * transform2._11 + sub.transform._32 * transform2._21 + sub.transform._33 * transform2._31 + sub.transform._34 * transform2._41;
      subTrans._32 = sub.transform._31 * transform2._12 + sub.transform._32 * transform2._22 + sub.transform._33 * transform2._32 + sub.transform._34 * transform2._42;
      subTrans._33 = sub.transform._31 * transform2._13 + sub.transform._32 * transform2._23 + sub.transform._33 * transform2._33 + sub.transform._34 * transform2._43;
      subTrans._34 = sub.transform._31 * transform2._14 + sub.transform._32 * transform2._24 + sub.transform._33 * transform2._34 + sub.transform._34 * transform2._44;
      subTrans._41 = sub.transform._41 * transform2._11 + sub.transform._42 * transform2._21 + sub.transform._43 * transform2._31 + sub.transform._44 * transform2._41;
      subTrans._42 = sub.transform._41 * transform2._12 + sub.transform._42 * transform2._22 + sub.transform._43 * transform2._32 + sub.transform._44 * transform2._42;
      subTrans._43 = sub.transform._41 * transform2._13 + sub.transform._42 * transform2._23 + sub.transform._43 * transform2._33 + sub.transform._44 * transform2._43;
      subTrans._44 = sub.transform._41 * transform2._14 + sub.transform._42 * transform2._24 + sub.transform._43 * transform2._34 + sub.transform._44 * transform2._44;
      if (this.algoCtx.collisionMatrix.length <= shape1.shapeType) {
      }
      if (null.array[shape1.shapeType].length <= sub.shape.shapeType) {
      }
      if (null.array[shape1.shapeType].array[sub.shape.shapeType] == null) {
        // toString@41337
        // __add__@21
        // __add__@21
        // toString@41337
        // __add__@21
        // thrown@23
        throw thrown("Can't collide between " + toString(shape1.shapeType) + " + " + toString(sub.shape.shapeType))
      }
      if (null.array[shape1.shapeType].array[sub.shape.shapeType](shape1, sub.shape, scale1, subScale, transform1, subTrans, collector)) {
        hasCollide = true;
      }
      this.freeMat.count--;
      this.freeMat.count = this.freeMat.count;
      switch (this.freeMat.count) {
        default:
          // thrown@23
          throw thrown("full pool")
          this.freeMat.v0 = subTrans;
        case 1:
          this.freeMat.v1 = subTrans;
        case 2:
          this.freeMat.v2 = subTrans;
        case 3:
          this.freeMat.v3 = subTrans;
      }
      this.freeVec.count--;
      this.freeVec.count = this.freeVec.count;
      switch (this.freeVec.count) {
        default:
          // thrown@23
          throw thrown("full pool")
          this.freeVec.v0 = subScale;
        case 1:
          this.freeVec.v1 = subScale;
        case 2:
          this.freeVec.v2 = subScale;
        case 3:
          this.freeVec.v3 = subScale;
      }
    }
    return hasCollide;
  }

  function collideCompoundVsShape(shape2: shiro.physics.collision.shapes.Shape, scale1: shiro.physics.collision.shapes.Shape, scale2: other, transform1: other, transform2: other, collector: other, _: shiro.physics.collision.CollideCollector): Bool {
    shape1 = shape1;
    var hasCollide = false;
    while (shape1.subShapes.length > 0) {
      if (shape1.subShapes.length <= 0) {
        var sub = null;
      }
      sub = shape1.subShapes.array[0];
      0++;
      switch (this.freeVec.count) {
        default:
          // thrown@23
          throw thrown("empty pool")
          var subScale = this.freeVec.v0;
        case 1:
          subScale = this.freeVec.v1;
        case 2:
          subScale = this.freeVec.v2;
        case 3:
          subScale = this.freeVec.v3;
      }
      this.freeVec.count++;
      this.freeVec.count = this.freeVec.count;
      if (!sub.isRotationIdentity) {
      }
      if (true) {
      }
      subScale.x = 1 - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z * scale1.x * 1 - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y + sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w * scale1.y * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y + sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w * scale1.z * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w + 0 * 0;
      subScale.y = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w * scale1.x * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w + 1 - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x * scale1.y * 1 - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w * scale1.z * sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w + 0 * 0;
      subScale.z = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w * scale1.x * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w * scale1.y * sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w + 1 - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y * scale1.z * 1 - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y + 0 * 0;
      switch (this.freeMat.count) {
        default:
          // thrown@23
          throw thrown("empty pool")
          var subTrans = this.freeMat.v0;
        case 1:
          subTrans = this.freeMat.v1;
        case 2:
          subTrans = this.freeMat.v2;
        case 3:
          subTrans = this.freeMat.v3;
      }
      this.freeMat.count++;
      this.freeMat.count = this.freeMat.count;
      if (!sub.isRotationIdentity) {
      }
      if (true) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      sub.transform._11 = 1 - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z;
      sub.transform._12 = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y + sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w;
      sub.transform._13 = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w;
      sub.transform._14 = 0;
      sub.transform._21 = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w;
      sub.transform._22 = 1 - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x;
      sub.transform._23 = sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w;
      sub.transform._24 = 0;
      sub.transform._31 = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w;
      sub.transform._32 = sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w;
      sub.transform._33 = 1 - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y;
      sub.transform._34 = 0;
      sub.transform._41 = 0;
      sub.transform._42 = 0;
      sub.transform._43 = 0;
      sub.transform._44 = 1;
      sub.transform._11 = sub.transform._11 + sub.position.x * scale1.x * sub.transform._14;
      sub.transform._12 = sub.transform._12 + sub.position.y * scale1.y * sub.transform._14;
      sub.transform._13 = sub.transform._13 + sub.position.z * scale1.z * sub.transform._14;
      sub.transform._21 = sub.transform._21 + sub.position.x * scale1.x * sub.transform._24;
      sub.transform._22 = sub.transform._22 + sub.position.y * scale1.y * sub.transform._24;
      sub.transform._23 = sub.transform._23 + sub.position.z * scale1.z * sub.transform._24;
      sub.transform._31 = sub.transform._31 + sub.position.x * scale1.x * sub.transform._34;
      sub.transform._32 = sub.transform._32 + sub.position.y * scale1.y * sub.transform._34;
      sub.transform._33 = sub.transform._33 + sub.position.z * scale1.z * sub.transform._34;
      sub.transform._41 = sub.transform._41 + sub.position.x * scale1.x * sub.transform._44;
      sub.transform._42 = sub.transform._42 + sub.position.y * scale1.y * sub.transform._44;
      sub.transform._43 = sub.transform._43 + sub.position.z * scale1.z * sub.transform._44;
      subTrans._11 = sub.transform._11 * transform1._11 + sub.transform._12 * transform1._21 + sub.transform._13 * transform1._31 + sub.transform._14 * transform1._41;
      subTrans._12 = sub.transform._11 * transform1._12 + sub.transform._12 * transform1._22 + sub.transform._13 * transform1._32 + sub.transform._14 * transform1._42;
      subTrans._13 = sub.transform._11 * transform1._13 + sub.transform._12 * transform1._23 + sub.transform._13 * transform1._33 + sub.transform._14 * transform1._43;
      subTrans._14 = sub.transform._11 * transform1._14 + sub.transform._12 * transform1._24 + sub.transform._13 * transform1._34 + sub.transform._14 * transform1._44;
      subTrans._21 = sub.transform._21 * transform1._11 + sub.transform._22 * transform1._21 + sub.transform._23 * transform1._31 + sub.transform._24 * transform1._41;
      subTrans._22 = sub.transform._21 * transform1._12 + sub.transform._22 * transform1._22 + sub.transform._23 * transform1._32 + sub.transform._24 * transform1._42;
      subTrans._23 = sub.transform._21 * transform1._13 + sub.transform._22 * transform1._23 + sub.transform._23 * transform1._33 + sub.transform._24 * transform1._43;
      subTrans._24 = sub.transform._21 * transform1._14 + sub.transform._22 * transform1._24 + sub.transform._23 * transform1._34 + sub.transform._24 * transform1._44;
      subTrans._31 = sub.transform._31 * transform1._11 + sub.transform._32 * transform1._21 + sub.transform._33 * transform1._31 + sub.transform._34 * transform1._41;
      subTrans._32 = sub.transform._31 * transform1._12 + sub.transform._32 * transform1._22 + sub.transform._33 * transform1._32 + sub.transform._34 * transform1._42;
      subTrans._33 = sub.transform._31 * transform1._13 + sub.transform._32 * transform1._23 + sub.transform._33 * transform1._33 + sub.transform._34 * transform1._43;
      subTrans._34 = sub.transform._31 * transform1._14 + sub.transform._32 * transform1._24 + sub.transform._33 * transform1._34 + sub.transform._34 * transform1._44;
      subTrans._41 = sub.transform._41 * transform1._11 + sub.transform._42 * transform1._21 + sub.transform._43 * transform1._31 + sub.transform._44 * transform1._41;
      subTrans._42 = sub.transform._41 * transform1._12 + sub.transform._42 * transform1._22 + sub.transform._43 * transform1._32 + sub.transform._44 * transform1._42;
      subTrans._43 = sub.transform._41 * transform1._13 + sub.transform._42 * transform1._23 + sub.transform._43 * transform1._33 + sub.transform._44 * transform1._43;
      subTrans._44 = sub.transform._41 * transform1._14 + sub.transform._42 * transform1._24 + sub.transform._43 * transform1._34 + sub.transform._44 * transform1._44;
      if (this.algoCtx.collisionMatrix.length <= sub.shape.shapeType) {
      }
      if (null.array[sub.shape.shapeType].length <= shape2.shapeType) {
      }
      if (null.array[sub.shape.shapeType].array[shape2.shapeType] == null) {
        // toString@41337
        // __add__@21
        // __add__@21
        // toString@41337
        // __add__@21
        // thrown@23
        throw thrown("Can't collide between " + toString(sub.shape.shapeType) + " + " + toString(shape2.shapeType))
      }
      if (null.array[sub.shape.shapeType].array[shape2.shapeType](sub.shape, shape2, subScale, scale2, subTrans, transform2, collector)) {
        hasCollide = true;
      }
      this.freeMat.count--;
      this.freeMat.count = this.freeMat.count;
      switch (this.freeMat.count) {
        default:
          // thrown@23
          throw thrown("full pool")
          this.freeMat.v0 = subTrans;
        case 1:
          this.freeMat.v1 = subTrans;
        case 2:
          this.freeMat.v2 = subTrans;
        case 3:
          this.freeMat.v3 = subTrans;
      }
      this.freeVec.count--;
      this.freeVec.count = this.freeVec.count;
      switch (this.freeVec.count) {
        default:
          // thrown@23
          throw thrown("full pool")
          this.freeVec.v0 = subScale;
        case 1:
          this.freeVec.v1 = subScale;
        case 2:
          this.freeVec.v2 = subScale;
        case 3:
          this.freeVec.v3 = subScale;
      }
    }
    return hasCollide;
  }

  function shapecastShapeVsCompound(shape2: other, scale2: shiro.physics.collision.shapes.Shape, transform2: other, collector: other, _: shiro.physics.collision.ShapeCastCollector): Bool {
    shape2 = shape2;
    var hasCollide = false;
    while (shape2.subShapes.length > 0) {
      if (shape2.subShapes.length <= 0) {
        var sub = null;
      }
      sub = shape2.subShapes.array[0];
      0++;
      switch (this.freeVec.count) {
        default:
          // thrown@23
          throw thrown("empty pool")
          var subScale = this.freeVec.v0;
        case 1:
          subScale = this.freeVec.v1;
        case 2:
          subScale = this.freeVec.v2;
        case 3:
          subScale = this.freeVec.v3;
      }
      this.freeVec.count++;
      this.freeVec.count = this.freeVec.count;
      if (!sub.isRotationIdentity) {
      }
      if (true) {
      }
      subScale.x = 1 - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z * scale2.x * 1 - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y + sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w * scale2.y * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y + sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w * scale2.z * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w + 0 * 0;
      subScale.y = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w * scale2.x * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w + 1 - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x * scale2.y * 1 - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w * scale2.z * sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w + 0 * 0;
      subScale.z = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w * scale2.x * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w * scale2.y * sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w + 1 - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y * scale2.z * 1 - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y + 0 * 0;
      switch (this.freeMat.count) {
        default:
          // thrown@23
          throw thrown("empty pool")
          var subTrans = this.freeMat.v0;
        case 1:
          subTrans = this.freeMat.v1;
        case 2:
          subTrans = this.freeMat.v2;
        case 3:
          subTrans = this.freeMat.v3;
      }
      this.freeMat.count++;
      this.freeMat.count = this.freeMat.count;
      if (!sub.isRotationIdentity) {
      }
      if (true) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      sub.transform._11 = 1 - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z;
      sub.transform._12 = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y + sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w;
      sub.transform._13 = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w;
      sub.transform._14 = 0;
      sub.transform._21 = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w;
      sub.transform._22 = 1 - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x;
      sub.transform._23 = sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w;
      sub.transform._24 = 0;
      sub.transform._31 = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w;
      sub.transform._32 = sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w;
      sub.transform._33 = 1 - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y;
      sub.transform._34 = 0;
      sub.transform._41 = 0;
      sub.transform._42 = 0;
      sub.transform._43 = 0;
      sub.transform._44 = 1;
      sub.transform._11 = sub.transform._11 + sub.position.x * scale2.x * sub.transform._14;
      sub.transform._12 = sub.transform._12 + sub.position.y * scale2.y * sub.transform._14;
      sub.transform._13 = sub.transform._13 + sub.position.z * scale2.z * sub.transform._14;
      sub.transform._21 = sub.transform._21 + sub.position.x * scale2.x * sub.transform._24;
      sub.transform._22 = sub.transform._22 + sub.position.y * scale2.y * sub.transform._24;
      sub.transform._23 = sub.transform._23 + sub.position.z * scale2.z * sub.transform._24;
      sub.transform._31 = sub.transform._31 + sub.position.x * scale2.x * sub.transform._34;
      sub.transform._32 = sub.transform._32 + sub.position.y * scale2.y * sub.transform._34;
      sub.transform._33 = sub.transform._33 + sub.position.z * scale2.z * sub.transform._34;
      sub.transform._41 = sub.transform._41 + sub.position.x * scale2.x * sub.transform._44;
      sub.transform._42 = sub.transform._42 + sub.position.y * scale2.y * sub.transform._44;
      sub.transform._43 = sub.transform._43 + sub.position.z * scale2.z * sub.transform._44;
      subTrans._11 = sub.transform._11 * transform2._11 + sub.transform._12 * transform2._21 + sub.transform._13 * transform2._31 + sub.transform._14 * transform2._41;
      subTrans._12 = sub.transform._11 * transform2._12 + sub.transform._12 * transform2._22 + sub.transform._13 * transform2._32 + sub.transform._14 * transform2._42;
      subTrans._13 = sub.transform._11 * transform2._13 + sub.transform._12 * transform2._23 + sub.transform._13 * transform2._33 + sub.transform._14 * transform2._43;
      subTrans._14 = sub.transform._11 * transform2._14 + sub.transform._12 * transform2._24 + sub.transform._13 * transform2._34 + sub.transform._14 * transform2._44;
      subTrans._21 = sub.transform._21 * transform2._11 + sub.transform._22 * transform2._21 + sub.transform._23 * transform2._31 + sub.transform._24 * transform2._41;
      subTrans._22 = sub.transform._21 * transform2._12 + sub.transform._22 * transform2._22 + sub.transform._23 * transform2._32 + sub.transform._24 * transform2._42;
      subTrans._23 = sub.transform._21 * transform2._13 + sub.transform._22 * transform2._23 + sub.transform._23 * transform2._33 + sub.transform._24 * transform2._43;
      subTrans._24 = sub.transform._21 * transform2._14 + sub.transform._22 * transform2._24 + sub.transform._23 * transform2._34 + sub.transform._24 * transform2._44;
      subTrans._31 = sub.transform._31 * transform2._11 + sub.transform._32 * transform2._21 + sub.transform._33 * transform2._31 + sub.transform._34 * transform2._41;
      subTrans._32 = sub.transform._31 * transform2._12 + sub.transform._32 * transform2._22 + sub.transform._33 * transform2._32 + sub.transform._34 * transform2._42;
      subTrans._33 = sub.transform._31 * transform2._13 + sub.transform._32 * transform2._23 + sub.transform._33 * transform2._33 + sub.transform._34 * transform2._43;
      subTrans._34 = sub.transform._31 * transform2._14 + sub.transform._32 * transform2._24 + sub.transform._33 * transform2._34 + sub.transform._34 * transform2._44;
      subTrans._41 = sub.transform._41 * transform2._11 + sub.transform._42 * transform2._21 + sub.transform._43 * transform2._31 + sub.transform._44 * transform2._41;
      subTrans._42 = sub.transform._41 * transform2._12 + sub.transform._42 * transform2._22 + sub.transform._43 * transform2._32 + sub.transform._44 * transform2._42;
      subTrans._43 = sub.transform._41 * transform2._13 + sub.transform._42 * transform2._23 + sub.transform._43 * transform2._33 + sub.transform._44 * transform2._43;
      subTrans._44 = sub.transform._41 * transform2._14 + sub.transform._42 * transform2._24 + sub.transform._43 * transform2._34 + sub.transform._44 * transform2._44;
      if (shapeCast.shape == sub.shape) {
      }
      if (this.algoCtx.shapecastMatrix.length <= shapeCast.shape.shapeType) {
      }
      if (null.array[shapeCast.shape.shapeType].length <= sub.shape.shapeType) {
      }
      if (null.array[shapeCast.shape.shapeType].array[sub.shape.shapeType] == null) {
        // toString@41337
        // __add__@21
        // __add__@21
        // toString@41337
        // __add__@21
        // thrown@23
        throw thrown("Can't shapecast between " + toString(shapeCast.shape.shapeType) + " + " + toString(sub.shape.shapeType))
      }
      if (null.array[shapeCast.shape.shapeType].array[sub.shape.shapeType](shapeCast, sub.shape, subScale, subTrans, collector)) {
        hasCollide = true;
      }
      this.freeMat.count--;
      this.freeMat.count = this.freeMat.count;
      switch (this.freeMat.count) {
        default:
          // thrown@23
          throw thrown("full pool")
          this.freeMat.v0 = subTrans;
        case 1:
          this.freeMat.v1 = subTrans;
        case 2:
          this.freeMat.v2 = subTrans;
        case 3:
          this.freeMat.v3 = subTrans;
      }
      this.freeVec.count--;
      this.freeVec.count = this.freeVec.count;
      switch (this.freeVec.count) {
        default:
          // thrown@23
          throw thrown("full pool")
          this.freeVec.v0 = subScale;
        case 1:
          this.freeVec.v1 = subScale;
        case 2:
          this.freeVec.v2 = subScale;
        case 3:
          this.freeVec.v3 = subScale;
      }
    }
    return hasCollide;
  }

  function shapecastCompoundVsShape(shape2: other, scale2: shiro.physics.collision.shapes.Shape, transform2: other, collector: other, _: shiro.physics.collision.ShapeCastCollector): Bool {
    var shape1 = shapeCast.shape;
    // mustBeStatic@41352
    if (shape1.mustBeStatic()) {
      // string@388
      // __add__@21
      // thrown@23
      throw thrown("Can't shapecast from " + string(shape1))
    }
    var hasCollide = false;
    while (shape1.subShapes.length > 0) {
      if (shape1.subShapes.length <= 0) {
        var sub = null;
      }
      sub = shape1.subShapes.array[0];
      0++;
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
      subShapeCast.shape = sub.shape;
      subShapeCast.direction.x = shapeCast.direction.x;
      subShapeCast.direction.y = shapeCast.direction.y;
      subShapeCast.direction.z = shapeCast.direction.z;
      if (!sub.isRotationIdentity) {
      }
      if (true) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      sub.transform._11 = 1 - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z;
      sub.transform._12 = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y + sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w;
      sub.transform._13 = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w;
      sub.transform._14 = 0;
      sub.transform._21 = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w;
      sub.transform._22 = 1 - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x;
      sub.transform._23 = sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w;
      sub.transform._24 = 0;
      sub.transform._31 = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w;
      sub.transform._32 = sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w;
      sub.transform._33 = 1 - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y;
      sub.transform._34 = 0;
      sub.transform._41 = 0;
      sub.transform._42 = 0;
      sub.transform._43 = 0;
      sub.transform._44 = 1;
      sub.transform._11 = sub.transform._11 + sub.position.x * shapeCast.scale.x * sub.transform._14;
      sub.transform._12 = sub.transform._12 + sub.position.y * shapeCast.scale.y * sub.transform._14;
      sub.transform._13 = sub.transform._13 + sub.position.z * shapeCast.scale.z * sub.transform._14;
      sub.transform._21 = sub.transform._21 + sub.position.x * shapeCast.scale.x * sub.transform._24;
      sub.transform._22 = sub.transform._22 + sub.position.y * shapeCast.scale.y * sub.transform._24;
      sub.transform._23 = sub.transform._23 + sub.position.z * shapeCast.scale.z * sub.transform._24;
      sub.transform._31 = sub.transform._31 + sub.position.x * shapeCast.scale.x * sub.transform._34;
      sub.transform._32 = sub.transform._32 + sub.position.y * shapeCast.scale.y * sub.transform._34;
      sub.transform._33 = sub.transform._33 + sub.position.z * shapeCast.scale.z * sub.transform._34;
      sub.transform._41 = sub.transform._41 + sub.position.x * shapeCast.scale.x * sub.transform._44;
      sub.transform._42 = sub.transform._42 + sub.position.y * shapeCast.scale.y * sub.transform._44;
      sub.transform._43 = sub.transform._43 + sub.position.z * shapeCast.scale.z * sub.transform._44;
      subShapeCast.transform._11 = sub.transform._11 * shapeCast.transform._11 + sub.transform._12 * shapeCast.transform._21 + sub.transform._13 * shapeCast.transform._31 + sub.transform._14 * shapeCast.transform._41;
      subShapeCast.transform._12 = sub.transform._11 * shapeCast.transform._12 + sub.transform._12 * shapeCast.transform._22 + sub.transform._13 * shapeCast.transform._32 + sub.transform._14 * shapeCast.transform._42;
      subShapeCast.transform._13 = sub.transform._11 * shapeCast.transform._13 + sub.transform._12 * shapeCast.transform._23 + sub.transform._13 * shapeCast.transform._33 + sub.transform._14 * shapeCast.transform._43;
      subShapeCast.transform._14 = sub.transform._11 * shapeCast.transform._14 + sub.transform._12 * shapeCast.transform._24 + sub.transform._13 * shapeCast.transform._34 + sub.transform._14 * shapeCast.transform._44;
      subShapeCast.transform._21 = sub.transform._21 * shapeCast.transform._11 + sub.transform._22 * shapeCast.transform._21 + sub.transform._23 * shapeCast.transform._31 + sub.transform._24 * shapeCast.transform._41;
      subShapeCast.transform._22 = sub.transform._21 * shapeCast.transform._12 + sub.transform._22 * shapeCast.transform._22 + sub.transform._23 * shapeCast.transform._32 + sub.transform._24 * shapeCast.transform._42;
      subShapeCast.transform._23 = sub.transform._21 * shapeCast.transform._13 + sub.transform._22 * shapeCast.transform._23 + sub.transform._23 * shapeCast.transform._33 + sub.transform._24 * shapeCast.transform._43;
      subShapeCast.transform._24 = sub.transform._21 * shapeCast.transform._14 + sub.transform._22 * shapeCast.transform._24 + sub.transform._23 * shapeCast.transform._34 + sub.transform._24 * shapeCast.transform._44;
      subShapeCast.transform._31 = sub.transform._31 * shapeCast.transform._11 + sub.transform._32 * shapeCast.transform._21 + sub.transform._33 * shapeCast.transform._31 + sub.transform._34 * shapeCast.transform._41;
      subShapeCast.transform._32 = sub.transform._31 * shapeCast.transform._12 + sub.transform._32 * shapeCast.transform._22 + sub.transform._33 * shapeCast.transform._32 + sub.transform._34 * shapeCast.transform._42;
      subShapeCast.transform._33 = sub.transform._31 * shapeCast.transform._13 + sub.transform._32 * shapeCast.transform._23 + sub.transform._33 * shapeCast.transform._33 + sub.transform._34 * shapeCast.transform._43;
      subShapeCast.transform._34 = sub.transform._31 * shapeCast.transform._14 + sub.transform._32 * shapeCast.transform._24 + sub.transform._33 * shapeCast.transform._34 + sub.transform._34 * shapeCast.transform._44;
      subShapeCast.transform._41 = sub.transform._41 * shapeCast.transform._11 + sub.transform._42 * shapeCast.transform._21 + sub.transform._43 * shapeCast.transform._31 + sub.transform._44 * shapeCast.transform._41;
      subShapeCast.transform._42 = sub.transform._41 * shapeCast.transform._12 + sub.transform._42 * shapeCast.transform._22 + sub.transform._43 * shapeCast.transform._32 + sub.transform._44 * shapeCast.transform._42;
      subShapeCast.transform._43 = sub.transform._41 * shapeCast.transform._13 + sub.transform._42 * shapeCast.transform._23 + sub.transform._43 * shapeCast.transform._33 + sub.transform._44 * shapeCast.transform._43;
      subShapeCast.transform._44 = sub.transform._41 * shapeCast.transform._14 + sub.transform._42 * shapeCast.transform._24 + sub.transform._43 * shapeCast.transform._34 + sub.transform._44 * shapeCast.transform._44;
      if (!sub.isRotationIdentity) {
      }
      if (true) {
      }
      subShapeCast.scale.x = 1 - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z * shapeCast.scale.x * 1 - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y + sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w * shapeCast.scale.y * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y + sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w * shapeCast.scale.z * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w + 0 * 0;
      subShapeCast.scale.y = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w * shapeCast.scale.x * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w + 1 - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x * shapeCast.scale.y * 1 - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w * shapeCast.scale.z * sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w + 0 * 0;
      subShapeCast.scale.z = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w * shapeCast.scale.x * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w * shapeCast.scale.y * sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w + 1 - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y * shapeCast.scale.z * 1 - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y + 0 * 0;
      if (subShapeCast.shape == shape2) {
      }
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
      if (null.array[subShapeCast.shape.shapeType].array[shape2.shapeType](subShapeCast, shape2, scale2, transform2, collector)) {
        hasCollide = true;
      }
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
    }
    return hasCollide;
  }

  function raycast(shape: other, scale: shiro.physics.collision.shapes.Shape, transform: other, tmpHit: other, collector: other, _: shiro.physics.collision.RayCastCollector): Bool {
    shape = shape;
    var hasCollide = false;
    while (shape.subShapes.length > 0) {
      if (shape.subShapes.length <= 0) {
        var sub = null;
      }
      sub = shape.subShapes.array[0];
      0++;
      switch (this.freeVec.count) {
        default:
          // thrown@23
          throw thrown("empty pool")
          var subScale = this.freeVec.v0;
        case 1:
          subScale = this.freeVec.v1;
        case 2:
          subScale = this.freeVec.v2;
        case 3:
          subScale = this.freeVec.v3;
      }
      this.freeVec.count++;
      this.freeVec.count = this.freeVec.count;
      if (!sub.isRotationIdentity) {
      }
      if (true) {
      }
      subScale.x = 1 - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z * scale.x * 1 - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y + sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w * scale.y * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y + sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w * scale.z * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w + 0 * 0;
      subScale.y = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w * scale.x * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w + 1 - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x * scale.y * 1 - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w * scale.z * sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w + 0 * 0;
      subScale.z = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w * scale.x * sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w * scale.y * sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w + 1 - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y * scale.z * 1 - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y + 0 * 0;
      switch (this.freeMat.count) {
        default:
          // thrown@23
          throw thrown("empty pool")
          var subTrans = this.freeMat.v0;
        case 1:
          subTrans = this.freeMat.v1;
        case 2:
          subTrans = this.freeMat.v2;
        case 3:
          subTrans = this.freeMat.v3;
      }
      this.freeMat.count++;
      this.freeMat.count = this.freeMat.count;
      if (!sub.isRotationIdentity) {
      }
      if (true) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      if (false) {
      }
      sub.transform._11 = 1 - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z;
      sub.transform._12 = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y + sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w;
      sub.transform._13 = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w;
      sub.transform._14 = 0;
      sub.transform._21 = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.y - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.w;
      sub.transform._22 = 1 - sub.rotation.value.z + sub.rotation.value.z * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x;
      sub.transform._23 = sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z + sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w;
      sub.transform._24 = 0;
      sub.transform._31 = sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.z + sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.w;
      sub.transform._32 = sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.z - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.w;
      sub.transform._33 = 1 - sub.rotation.value.x + sub.rotation.value.x * sub.rotation.value.x - sub.rotation.value.y + sub.rotation.value.y * sub.rotation.value.y;
      sub.transform._34 = 0;
      sub.transform._41 = 0;
      sub.transform._42 = 0;
      sub.transform._43 = 0;
      sub.transform._44 = 1;
      sub.transform._11 = sub.transform._11 + sub.position.x * scale.x * sub.transform._14;
      sub.transform._12 = sub.transform._12 + sub.position.y * scale.y * sub.transform._14;
      sub.transform._13 = sub.transform._13 + sub.position.z * scale.z * sub.transform._14;
      sub.transform._21 = sub.transform._21 + sub.position.x * scale.x * sub.transform._24;
      sub.transform._22 = sub.transform._22 + sub.position.y * scale.y * sub.transform._24;
      sub.transform._23 = sub.transform._23 + sub.position.z * scale.z * sub.transform._24;
      sub.transform._31 = sub.transform._31 + sub.position.x * scale.x * sub.transform._34;
      sub.transform._32 = sub.transform._32 + sub.position.y * scale.y * sub.transform._34;
      sub.transform._33 = sub.transform._33 + sub.position.z * scale.z * sub.transform._34;
      sub.transform._41 = sub.transform._41 + sub.position.x * scale.x * sub.transform._44;
      sub.transform._42 = sub.transform._42 + sub.position.y * scale.y * sub.transform._44;
      sub.transform._43 = sub.transform._43 + sub.position.z * scale.z * sub.transform._44;
      subTrans._11 = sub.transform._11 * transform._11 + sub.transform._12 * transform._21 + sub.transform._13 * transform._31 + sub.transform._14 * transform._41;
      subTrans._12 = sub.transform._11 * transform._12 + sub.transform._12 * transform._22 + sub.transform._13 * transform._32 + sub.transform._14 * transform._42;
      subTrans._13 = sub.transform._11 * transform._13 + sub.transform._12 * transform._23 + sub.transform._13 * transform._33 + sub.transform._14 * transform._43;
      subTrans._14 = sub.transform._11 * transform._14 + sub.transform._12 * transform._24 + sub.transform._13 * transform._34 + sub.transform._14 * transform._44;
      subTrans._21 = sub.transform._21 * transform._11 + sub.transform._22 * transform._21 + sub.transform._23 * transform._31 + sub.transform._24 * transform._41;
      subTrans._22 = sub.transform._21 * transform._12 + sub.transform._22 * transform._22 + sub.transform._23 * transform._32 + sub.transform._24 * transform._42;
      subTrans._23 = sub.transform._21 * transform._13 + sub.transform._22 * transform._23 + sub.transform._23 * transform._33 + sub.transform._24 * transform._43;
      subTrans._24 = sub.transform._21 * transform._14 + sub.transform._22 * transform._24 + sub.transform._23 * transform._34 + sub.transform._24 * transform._44;
      subTrans._31 = sub.transform._31 * transform._11 + sub.transform._32 * transform._21 + sub.transform._33 * transform._31 + sub.transform._34 * transform._41;
      subTrans._32 = sub.transform._31 * transform._12 + sub.transform._32 * transform._22 + sub.transform._33 * transform._32 + sub.transform._34 * transform._42;
      subTrans._33 = sub.transform._31 * transform._13 + sub.transform._32 * transform._23 + sub.transform._33 * transform._33 + sub.transform._34 * transform._43;
      subTrans._34 = sub.transform._31 * transform._14 + sub.transform._32 * transform._24 + sub.transform._33 * transform._34 + sub.transform._34 * transform._44;
      subTrans._41 = sub.transform._41 * transform._11 + sub.transform._42 * transform._21 + sub.transform._43 * transform._31 + sub.transform._44 * transform._41;
      subTrans._42 = sub.transform._41 * transform._12 + sub.transform._42 * transform._22 + sub.transform._43 * transform._32 + sub.transform._44 * transform._42;
      subTrans._43 = sub.transform._41 * transform._13 + sub.transform._42 * transform._23 + sub.transform._43 * transform._33 + sub.transform._44 * transform._43;
      subTrans._44 = sub.transform._41 * transform._14 + sub.transform._42 * transform._24 + sub.transform._43 * transform._34 + sub.transform._44 * transform._44;
      if (this.algoCtx.raycastMatrix.length <= sub.shape.shapeType) {
      }
      if (this.algoCtx.raycastMatrix.array[sub.shape.shapeType] == null) {
        if (sub.shape.<field5>(ray, subScale, subTrans, tmpHit)) {
          switch (collector.mode.constructorIndex) {
            case 0:
              // pushEmpty@11915
              // push@302
            case 1:
              collector.curMaxFraction = tmpHit.fraction;
              // atomic_load32@31213
              if (atomic_load32(collector.results._length) == 0) {
                // pushEmpty@11915
              }
              // atomic_load32@31213
              if (atomic_load32(collector.results._length) == 0) {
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
              }
              // atomic_load32@31213
              if (atomic_load32(collector.results._length) == 0) {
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
      }
      if (this.algoCtx.raycastMatrix.array[sub.shape.shapeType](ray, sub.shape, subScale, subTrans, tmpHit, collector)) {
        hasCollide = true;
      }
      this.freeMat.count--;
      this.freeMat.count = this.freeMat.count;
      switch (this.freeMat.count) {
        default:
          // thrown@23
          throw thrown("full pool")
          this.freeMat.v0 = subTrans;
        case 1:
          this.freeMat.v1 = subTrans;
        case 2:
          this.freeMat.v2 = subTrans;
        case 3:
          this.freeMat.v3 = subTrans;
      }
      this.freeVec.count--;
      this.freeVec.count = this.freeVec.count;
      switch (this.freeVec.count) {
        default:
          // thrown@23
          throw thrown("full pool")
          this.freeVec.v0 = subScale;
        case 1:
          this.freeVec.v1 = subScale;
        case 2:
          this.freeVec.v2 = subScale;
        case 3:
          this.freeVec.v3 = subScale;
      }
    }
    return hasCollide;
  }
}

static function <none>(): other {
  return new shiro.physics.math.Vec3Impl@1637(0, 0, 0);
}

static function <none>(): other {
  return new shiro.physics.math.MatImpl@1994();
}

static function <none>(): other {
  return new shiro.physics.collision.ShapeCast@2013();
}

