// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.shapes.$ConvexHullShape extends hl.Class {

  dynamic function __constructor__(indices: hl.types.ArrayBytes_hl_F32, _: hl.types.ArrayBytes_Int) {
    this.shapeType = 4;
    this.points = points;
    this.indices = indices;
    if (points.length <= 0) {
    }
    if (points.length <= 1) {
    }
    if (points.length <= 2) {
    }
    var bounds = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(points.bytes[0 << 2], points.bytes[1 << 2], points.bytes[2 << 2]), new shiro.physics.math.Vec3Impl@1637(points.bytes[0 << 2], points.bytes[1 << 2], points.bytes[2 << 2]));
    while (points.length / 3 > 1) {
      var i = 1;
      i++;
      var pos = i * 3;
      reg17++;
      if (points.length <= pos) {
      }
      reg17++;
      if (points.length <= reg17) {
      }
      if (points.length <= reg17) {
      }
      bounds.min.x = points.bytes[pos << 2];
      bounds.min.y = points.bytes[reg17 << 2];
      bounds.min.z = points.bytes[reg17 << 2];
      bounds.max.x = reg23;
      bounds.max.y = reg24;
      bounds.max.z = reg25;
    }
    this.localBounds = bounds;
  }

  dynamic function fromHeaps(): shiro.physics.collision.shapes.ConvexHullShape {
    var shape = new shiro.physics.collision.shapes.ConvexHullShape@7067(poly.buffer, poly.indexes);
    return shape;
  }
}

class shiro.physics.collision.shapes.ConvexHullShape extends shiro.physics.collision.shapes.ConvexPolyhedronShape {
  var points: hl.types.ArrayBytes_hl_F32;
  var indices: hl.types.ArrayBytes_Int;
  var localBounds: other;

  static function __constructor__(points: shiro.physics.collision.shapes.ConvexHullShape, indices: hl.types.ArrayBytes_hl_F32, _: hl.types.ArrayBytes_Int) {
    this.shapeType = 4;
    this.points = points;
    this.indices = indices;
    if (points.length <= 0) {
    }
    if (points.length <= 1) {
    }
    if (points.length <= 2) {
    }
    var bounds = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(points.bytes[0 << 2], points.bytes[1 << 2], points.bytes[2 << 2]), new shiro.physics.math.Vec3Impl@1637(points.bytes[0 << 2], points.bytes[1 << 2], points.bytes[2 << 2]));
    while (points.length / 3 > 1) {
      var i = 1;
      i++;
      var pos = i * 3;
      reg17++;
      if (points.length <= pos) {
      }
      reg17++;
      if (points.length <= reg17) {
      }
      if (points.length <= reg17) {
      }
      bounds.min.x = points.bytes[pos << 2];
      bounds.min.y = points.bytes[reg17 << 2];
      bounds.min.z = points.bytes[reg17 << 2];
      bounds.max.x = reg23;
      bounds.max.y = reg24;
      bounds.max.z = reg25;
    }
    this.localBounds = bounds;
  }

  static function fromHeaps(poly: h3d.col.PolygonBuffer): shiro.physics.collision.shapes.ConvexHullShape {
    var shape = new shiro.physics.collision.shapes.ConvexHullShape@7067(poly.buffer, poly.indexes);
    return shape;
  }

  function toString(): <none> {
    return "ConvexHull";
  }

  function getLocalBounds(): other {
    return this.localBounds;
  }

  function getLocalBoundsToBuffer(_: other) {
    out.min.x = this.localBounds.min.x;
    out.min.y = this.localBounds.min.y;
    out.min.z = this.localBounds.min.z;
    out.max.x = this.localBounds.max.x;
    out.max.y = this.localBounds.max.y;
    out.max.z = this.localBounds.max.z;
  }

  function getSurfaceNormal(_: other): other {
    // thrown@23
    throw thrown("Not implemented")
  }

  function raycast(scale: other, transform: other, infos: other, _: other): Bool {
    var invTransform._11 = transform._22 * transform._33 * transform._44 - transform._22 * transform._34 * transform._43 - transform._32 * transform._23 * transform._44 + transform._32 * transform._24 * transform._43 + transform._42 * transform._23 * transform._34 - transform._42 * transform._24 * transform._33;
    var invTransform._12 = -transform._12 * transform._33 * transform._44 + transform._12 * transform._34 * transform._43 + transform._32 * transform._13 * transform._44 - transform._32 * transform._14 * transform._43 - transform._42 * transform._13 * transform._34 + transform._42 * transform._14 * transform._33;
    var invTransform._13 = transform._12 * transform._23 * transform._44 - transform._12 * transform._24 * transform._43 - transform._22 * transform._13 * transform._44 + transform._22 * transform._14 * transform._43 + transform._42 * transform._13 * transform._24 - transform._42 * transform._14 * transform._23;
    var invTransform._14 = -transform._12 * transform._23 * transform._34 + transform._12 * transform._24 * transform._33 + transform._22 * transform._13 * transform._34 - transform._22 * transform._14 * transform._33 - transform._32 * transform._13 * transform._24 + transform._32 * transform._14 * transform._23;
    var invTransform._21 = -transform._21 * transform._33 * transform._44 + transform._21 * transform._34 * transform._43 + transform._31 * transform._23 * transform._44 - transform._31 * transform._24 * transform._43 - transform._41 * transform._23 * transform._34 + transform._41 * transform._24 * transform._33;
    var invTransform._22 = transform._11 * transform._33 * transform._44 - transform._11 * transform._34 * transform._43 - transform._31 * transform._13 * transform._44 + transform._31 * transform._14 * transform._43 + transform._41 * transform._13 * transform._34 - transform._41 * transform._14 * transform._33;
    var invTransform._23 = -transform._11 * transform._23 * transform._44 + transform._11 * transform._24 * transform._43 + transform._21 * transform._13 * transform._44 - transform._21 * transform._14 * transform._43 - transform._41 * transform._13 * transform._24 + transform._41 * transform._14 * transform._23;
    var invTransform._24 = transform._11 * transform._23 * transform._34 - transform._11 * transform._24 * transform._33 - transform._21 * transform._13 * transform._34 + transform._21 * transform._14 * transform._33 + transform._31 * transform._13 * transform._24 - transform._31 * transform._14 * transform._23;
    var invTransform._31 = transform._21 * transform._32 * transform._44 - transform._21 * transform._34 * transform._42 - transform._31 * transform._22 * transform._44 + transform._31 * transform._24 * transform._42 + transform._41 * transform._22 * transform._34 - transform._41 * transform._24 * transform._32;
    var invTransform._32 = -transform._11 * transform._32 * transform._44 + transform._11 * transform._34 * transform._42 + transform._31 * transform._12 * transform._44 - transform._31 * transform._14 * transform._42 - transform._41 * transform._12 * transform._34 + transform._41 * transform._14 * transform._32;
    var invTransform._33 = transform._11 * transform._22 * transform._44 - transform._11 * transform._24 * transform._42 - transform._21 * transform._12 * transform._44 + transform._21 * transform._14 * transform._42 + transform._41 * transform._12 * transform._24 - transform._41 * transform._14 * transform._22;
    var invTransform._34 = -transform._11 * transform._22 * transform._34 + transform._11 * transform._24 * transform._32 + transform._21 * transform._12 * transform._34 - transform._21 * transform._14 * transform._32 - transform._31 * transform._12 * transform._24 + transform._31 * transform._14 * transform._22;
    var invTransform._41 = -transform._21 * transform._32 * transform._43 + transform._21 * transform._33 * transform._42 + transform._31 * transform._22 * transform._43 - transform._31 * transform._23 * transform._42 - transform._41 * transform._22 * transform._33 + transform._41 * transform._23 * transform._32;
    var invTransform._42 = transform._11 * transform._32 * transform._43 - transform._11 * transform._33 * transform._42 - transform._31 * transform._12 * transform._43 + transform._31 * transform._13 * transform._42 + transform._41 * transform._12 * transform._33 - transform._41 * transform._13 * transform._32;
    var invTransform._43 = -transform._11 * transform._22 * transform._43 + transform._11 * transform._23 * transform._42 + transform._21 * transform._12 * transform._43 - transform._21 * transform._13 * transform._42 - transform._41 * transform._12 * transform._23 + transform._41 * transform._13 * transform._22;
    var invTransform._44 = transform._11 * transform._22 * transform._33 - transform._11 * transform._23 * transform._32 - transform._21 * transform._12 * transform._33 + transform._21 * transform._13 * transform._32 + transform._31 * transform._12 * transform._23 - transform._31 * transform._13 * transform._22;
    invTransform._11 = invTransform._11 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._12 = invTransform._12 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._13 = invTransform._13 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._14 = invTransform._14 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._21 = invTransform._21 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._22 = invTransform._22 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._23 = invTransform._23 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._24 = invTransform._24 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._31 = invTransform._31 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._32 = invTransform._32 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._33 = invTransform._33 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._34 = invTransform._34 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._41 = invTransform._41 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._42 = invTransform._42 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._43 = invTransform._43 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    invTransform._44 = invTransform._44 * 1 / transform._11 * invTransform._11 + transform._12 * invTransform._21 + transform._13 * invTransform._31 + transform._14 * invTransform._41;
    var torigin.x = ray.origin.x * invTransform._11 + ray.origin.y * invTransform._21 + ray.origin.z * invTransform._31 + invTransform._41;
    var torigin.y = ray.origin.x * invTransform._12 + ray.origin.y * invTransform._22 + ray.origin.z * invTransform._32 + invTransform._42;
    var torigin.z = ray.origin.x * invTransform._13 + ray.origin.y * invTransform._23 + ray.origin.z * invTransform._33 + invTransform._43;
    var _this.x = ray.direction.x * invTransform._11 + ray.direction.y * invTransform._21 + ray.direction.z * invTransform._31;
    var _this.y = ray.direction.x * invTransform._12 + ray.direction.y * invTransform._22 + ray.direction.z * invTransform._32;
    var _this.z = ray.direction.x * invTransform._13 + ray.direction.y * invTransform._23 + ray.direction.z * invTransform._33;
    var best = 340282347000000000000000000000000000000;
    var bestTriIndex = 0;
    // math_floor@619
    var triCount = math_floor(this.indices.length / 3);
    while (triCount > 0) {
      var triIndex = 0;
      triIndex++;
      reg64++;
      if (this.indices.length <= triIndex * 3) {
      }
      reg65++;
      if (this.points.length <= this.indices.bytes[0 << 2] * 3) {
      }
      reg65++;
      if (this.points.length <= reg65) {
      }
      if (this.points.length <= reg65) {
      }
      reg65++;
      if (this.indices.length <= reg64) {
      }
      reg67++;
      if (this.points.length <= this.indices.bytes[0 << 2] * 3) {
      }
      reg67++;
      if (this.points.length <= reg67) {
      }
      if (this.points.length <= reg67) {
      }
      reg67++;
      if (this.indices.length <= reg65) {
      }
      reg70++;
      if (this.points.length <= this.indices.bytes[0 << 2] * 3) {
      }
      reg70++;
      if (this.points.length <= reg70) {
      }
      if (this.points.length <= reg70) {
      }
      var tri.shapeType = 5;
      var t = 340282347000000000000000000000000000000;
      if (0 <= torigin.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * _this.y * this.points.bytes[reg70 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z - _this.z * this.points.bytes[reg70 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y + torigin.y - this.points.bytes[reg65 << 2] * scale.y * _this.z * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - _this.x * this.points.bytes[reg70 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z + torigin.z - this.points.bytes[reg65 << 2] * scale.z * _this.x * this.points.bytes[reg70 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y - _this.y * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * 1 / this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * _this.y * this.points.bytes[reg70 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z - _this.z * this.points.bytes[reg70 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y + this.points.bytes[reg67 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y * _this.z * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - _this.x * this.points.bytes[reg70 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z + this.points.bytes[reg67 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z * _this.x * this.points.bytes[reg70 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y - _this.y * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x) {
        if (0 <= _this.x * torigin.y - this.points.bytes[reg65 << 2] * scale.y * this.points.bytes[reg67 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z - torigin.z - this.points.bytes[reg65 << 2] * scale.z * this.points.bytes[reg67 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y + _this.y * torigin.z - this.points.bytes[reg65 << 2] * scale.z * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - torigin.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * this.points.bytes[reg67 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z + _this.z * torigin.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * this.points.bytes[reg67 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y - torigin.y - this.points.bytes[reg65 << 2] * scale.y * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * 1 / this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * _this.y * this.points.bytes[reg70 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z - _this.z * this.points.bytes[reg70 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y + this.points.bytes[reg67 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y * _this.z * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - _this.x * this.points.bytes[reg70 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z + this.points.bytes[reg67 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z * _this.x * this.points.bytes[reg70 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y - _this.y * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x) {
          if (torigin.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * _this.y * this.points.bytes[reg70 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z - _this.z * this.points.bytes[reg70 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y + torigin.y - this.points.bytes[reg65 << 2] * scale.y * _this.z * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - _this.x * this.points.bytes[reg70 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z + torigin.z - this.points.bytes[reg65 << 2] * scale.z * _this.x * this.points.bytes[reg70 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y - _this.y * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * 1 / this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * _this.y * this.points.bytes[reg70 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z - _this.z * this.points.bytes[reg70 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y + this.points.bytes[reg67 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y * _this.z * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - _this.x * this.points.bytes[reg70 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z + this.points.bytes[reg67 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z * _this.x * this.points.bytes[reg70 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y - _this.y * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x + _this.x * torigin.y - this.points.bytes[reg65 << 2] * scale.y * this.points.bytes[reg67 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z - torigin.z - this.points.bytes[reg65 << 2] * scale.z * this.points.bytes[reg67 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y + _this.y * torigin.z - this.points.bytes[reg65 << 2] * scale.z * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - torigin.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * this.points.bytes[reg67 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z + _this.z * torigin.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * this.points.bytes[reg67 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y - torigin.y - this.points.bytes[reg65 << 2] * scale.y * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * 1 / this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * _this.y * this.points.bytes[reg70 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z - _this.z * this.points.bytes[reg70 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y + this.points.bytes[reg67 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y * _this.z * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - _this.x * this.points.bytes[reg70 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z + this.points.bytes[reg67 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z * _this.x * this.points.bytes[reg70 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y - _this.y * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x <= 1) {
          }
        }
      }
      t = this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * torigin.y - this.points.bytes[reg65 << 2] * scale.y * this.points.bytes[reg67 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z - torigin.z - this.points.bytes[reg65 << 2] * scale.z * this.points.bytes[reg67 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y + this.points.bytes[reg70 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y * torigin.z - this.points.bytes[reg65 << 2] * scale.z * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - torigin.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * this.points.bytes[reg67 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z + this.points.bytes[reg70 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z * torigin.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * this.points.bytes[reg67 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y - torigin.y - this.points.bytes[reg65 << 2] * scale.y * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * 1 / this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * _this.y * this.points.bytes[reg70 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z - _this.z * this.points.bytes[reg70 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y + this.points.bytes[reg67 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y * _this.z * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - _this.x * this.points.bytes[reg70 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z + this.points.bytes[reg67 << 2] * scale.z - this.points.bytes[reg65 << 2] * scale.z * _this.x * this.points.bytes[reg70 << 2] * scale.y - this.points.bytes[reg65 << 2] * scale.y - _this.y * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x;
      best = t;
      bestTriIndex = triIndex;
    }
    infos.fraction = best;
    infos.position.x = ray.origin.x + ray.direction.x * best;
    infos.position.y = ray.origin.y + ray.direction.y * best;
    infos.position.z = ray.origin.z + ray.direction.z * best;
    reg60++;
    if (this.indices.length <= bestTriIndex * 3) {
    }
    reg61++;
    if (this.points.length <= this.indices.bytes[0 << 2] * 3) {
    }
    reg61++;
    if (this.points.length <= reg61) {
    }
    if (this.points.length <= reg61) {
    }
    reg61++;
    if (this.indices.length <= reg60) {
    }
    reg62++;
    if (this.points.length <= this.indices.bytes[0 << 2] * 3) {
    }
    reg62++;
    if (this.points.length <= reg62) {
    }
    if (this.points.length <= reg62) {
    }
    reg62++;
    if (this.indices.length <= reg61) {
    }
    reg64++;
    if (this.points.length <= this.indices.bytes[0 << 2] * 3) {
    }
    reg64++;
    if (this.points.length <= reg64) {
    }
    if (this.points.length <= reg64) {
    }
    tri.shapeType = 5;
    // math_sqrt@15808
    if (math_sqrt(this.points.bytes[reg62 << 2] * scale.y - this.points.bytes[reg61 << 2] * scale.y * this.points.bytes[reg64 << 2] * scale.z - this.points.bytes[reg61 << 2] * scale.z - this.points.bytes[reg62 << 2] * scale.z - this.points.bytes[reg61 << 2] * scale.z * this.points.bytes[reg64 << 2] * scale.y - this.points.bytes[reg61 << 2] * scale.y * this.points.bytes[reg62 << 2] * scale.y - this.points.bytes[reg61 << 2] * scale.y * this.points.bytes[reg64 << 2] * scale.z - this.points.bytes[reg61 << 2] * scale.z - this.points.bytes[reg62 << 2] * scale.z - this.points.bytes[reg61 << 2] * scale.z * this.points.bytes[reg64 << 2] * scale.y - this.points.bytes[reg61 << 2] * scale.y + this.points.bytes[reg62 << 2] * scale.z - this.points.bytes[reg61 << 2] * scale.z * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * this.points.bytes[reg64 << 2] * scale.z - this.points.bytes[reg61 << 2] * scale.z * this.points.bytes[reg62 << 2] * scale.z - this.points.bytes[reg61 << 2] * scale.z * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * this.points.bytes[reg64 << 2] * scale.z - this.points.bytes[reg61 << 2] * scale.z + this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * this.points.bytes[reg64 << 2] * scale.y - this.points.bytes[reg61 << 2] * scale.y - this.points.bytes[reg62 << 2] * scale.y - this.points.bytes[reg61 << 2] * scale.y * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x * this.points.bytes[reg64 << 2] * scale.y - this.points.bytes[reg61 << 2] * scale.y - this.points.bytes[reg62 << 2] * scale.y - this.points.bytes[reg61 << 2] * scale.y * this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x - this.points.bytes[this.indices.bytes[0 << 2] * 3 << 2] * scale.x) != 0) {
    }
    infos.normal.x = 0 * transform._11 + 0 * transform._21 + 1 * transform._31;
    infos.normal.y = 0 * transform._12 + 0 * transform._22 + 1 * transform._32;
    infos.normal.z = 0 * transform._13 + 0 * transform._23 + 1 * transform._33;
    return true;
    return false;
  }

  function getTriangle(_: Int): shiro.physics.collision.shapes.TriangleShape {
    var indices = this.indices;
    var points = this.points;
    var i = triIndex * 3;
    reg6++;
    if (indices.length <= i) {
    }
    var i0 = indices.bytes[0 << 2] * 3;
    reg7++;
    if (points.length <= i0) {
    }
    reg7++;
    if (points.length <= reg7) {
    }
    if (points.length <= reg7) {
    }
    reg7++;
    if (indices.length <= reg6) {
    }
    var i1 = indices.bytes[0 << 2] * 3;
    reg10++;
    if (points.length <= i1) {
    }
    reg10++;
    if (points.length <= reg10) {
    }
    if (points.length <= reg10) {
    }
    reg10++;
    if (indices.length <= reg7) {
    }
    var i2 = indices.bytes[0 << 2] * 3;
    reg16++;
    if (points.length <= i2) {
    }
    reg16++;
    if (points.length <= reg16) {
    }
    if (points.length <= reg16) {
    }
    return new shiro.physics.collision.shapes.TriangleShape@36096(new shiro.physics.math.Vec3Impl@1637(points.bytes[i0 << 2], points.bytes[reg7 << 2], points.bytes[reg7 << 2]), new shiro.physics.math.Vec3Impl@1637(points.bytes[i1 << 2], points.bytes[reg10 << 2], points.bytes[reg10 << 2]), new shiro.physics.math.Vec3Impl@1637(points.bytes[i2 << 2], points.bytes[reg16 << 2], points.bytes[reg16 << 2]));
  }

  function isScaleValid(_: other): Bool {
    if (0.000001 <= scale.x) {
      if (0.000001 <= scale.y) {
      }
    }
    if (0.000001 <= scale.z) {
    }
    return !true;
  }

  function makeScaleValid(_: other) {
    scale.x = -0.000001;
    scale.y = -0.000001;
    scale.z = -0.000001;
  }

  function getSupportClass(): hl.Class {
    return shiro.physics.collision.shapes.$ConvexHullSupport;
  }
}

class shiro.physics.collision.shapes.$ConvexHullSupport extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@12142
    __constructor__(this);
  }
}

class shiro.physics.collision.shapes.ConvexHullSupport extends shiro.physics.collision.shapes.ConvexSupport {
  var convex: shiro.physics.collision.shapes.ConvexHullShape;
  var scale: other;

  static function __constructor__(_: shiro.physics.collision.shapes.ConvexHullSupport) {
    // __constructor__@12142
    __constructor__(this);
  }

  function init(scale: shiro.physics.collision.shapes.Shape, _: other) {
    var convex = shape;
    this.convex = convex;
    this.scale.x = scale.x;
    this.scale.y = scale.y;
    this.scale.z = scale.z;
  }

  function getSupportWithMargin(out: other, _: other) {
    out.x = 0;
    out.y = 0;
    out.z = 0;
    while (this.convex.points.length / 3 > 0) {
      reg12++;
      reg14++;
      if (this.convex.points.length <= 0 * 3) {
      }
      reg14++;
      if (this.convex.points.length <= reg14) {
      }
      if (this.convex.points.length <= reg14) {
      }
      out.x = this.convex.points.bytes[0 * 3 << 2] * this.scale.x;
      out.y = this.convex.points.bytes[reg14 << 2] * this.scale.y;
      out.z = this.convex.points.bytes[reg14 << 2] * this.scale.z;
    }
  }

  function getSupport(out: other, _: other) {
    var bestDot = -340282347000000000000000000000000000000;
    out.x = 0;
    out.y = 0;
    out.z = 0;
    var points = this.convex.points;
    var scale = this.scale;
    while (points.length / 3 > 0) {
      var i = 0;
      i++;
      var pos = i * 3;
      reg14++;
      if (points.length <= pos) {
      }
      reg14++;
      if (points.length <= reg14) {
      }
      if (points.length <= reg14) {
      }
      var _this.x = points.bytes[pos << 2] * scale.x;
      var _this.y = points.bytes[reg14 << 2] * scale.y;
      var _this.z = points.bytes[reg14 << 2] * scale.z;
      var dot = _this.x * dir.x + _this.y * dir.y + _this.z * dir.z;
      bestDot = dot;
      out.x = _this.x;
      out.y = _this.y;
      out.z = _this.z;
    }
  }

  function getMargin(): Float {
    return 0;
  }
}

