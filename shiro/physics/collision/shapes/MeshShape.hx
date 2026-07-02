// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.shapes.$MeshShape extends hl.Class {

  dynamic function __constructor__(indices: hl.types.ArrayBytes_hl_F32, _: hl.types.ArrayBytes_Int) {
    this.shapeType = 6;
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
      bounds.max.x = reg28;
      bounds.max.y = reg29;
      bounds.max.z = reg30;
    }
    this.localBounds = bounds;
    // math_floor@619
    var triCount = math_floor(indices.length / 3);
    this.tree = new shiro.physics.collision.broadphase.AABBTree@1926(0, triCount);
    this.triangles = new shiro.physics.container.StaticArray_shiro_physics_collision_shapes_TriangleShape@1932(shiro.physics.collision.shapes.$TriangleShape, reg5);
    while (reg5 > 0) {
      var triIndex = 0;
      triIndex++;
      // pushEmpty@12043
      var tri = this.triangles.pushEmpty();
      i = triIndex * 3;
      reg37++;
      if (indices.length <= i) {
      }
      var i0 = indices.bytes[0 << 2] * 3;
      reg38++;
      if (points.length <= i0) {
      }
      var p0.x = points.bytes[i0 << 2];
      reg38++;
      if (points.length <= reg38) {
      }
      var p0.y = points.bytes[reg38 << 2];
      if (points.length <= reg38) {
      }
      var p0.z = points.bytes[reg38 << 2];
      reg38++;
      if (indices.length <= reg37) {
      }
      var i1 = indices.bytes[0 << 2] * 3;
      reg39++;
      if (points.length <= i1) {
      }
      var p1.x = points.bytes[i1 << 2];
      reg39++;
      if (points.length <= reg39) {
      }
      var p1.y = points.bytes[reg39 << 2];
      if (points.length <= reg39) {
      }
      var p1.z = points.bytes[reg39 << 2];
      if (indices.length <= reg38) {
      }
      var i2 = indices.bytes[reg38 << 2] * 3;
      reg40++;
      if (points.length <= i2) {
      }
      var p2.x = points.bytes[i2 << 2];
      reg40++;
      if (points.length <= reg40) {
      }
      var p2.y = points.bytes[reg40 << 2];
      if (points.length <= reg40) {
      }
      var p2.z = points.bytes[reg40 << 2];
      tri.v0.x = p0.x;
      tri.v0.y = p0.y;
      tri.v0.z = p0.z;
      tri.v1.x = p1.x;
      tri.v1.y = p1.y;
      tri.v1.z = p1.z;
      tri.v2.x = p2.x;
      tri.v2.y = p2.y;
      tri.v2.z = p2.z;
      // allocNode@12064
      if (0 <= this.tree.allocNode()) {
        // atomic_load32@31213
        if (atomic_load32(this.tree.nodes._length) > this.tree.allocNode()) {
        }
      }
      this.tree.nodes.container[this.tree.allocNode()].aabb.min.x = tri.v2.x - tri.v2.x - tri.v2.x * this.tree.aabbInflate * 0.5;
      this.tree.nodes.container[this.tree.allocNode()].aabb.min.y = tri.v2.y - tri.v2.y - tri.v2.y * this.tree.aabbInflate * 0.5;
      this.tree.nodes.container[this.tree.allocNode()].aabb.min.z = tri.v2.z - tri.v2.z - tri.v2.z * this.tree.aabbInflate * 0.5;
      this.tree.nodes.container[this.tree.allocNode()].aabb.max.x = tri.v2.x + tri.v2.x - tri.v2.x * this.tree.aabbInflate * 0.5;
      this.tree.nodes.container[this.tree.allocNode()].aabb.max.y = tri.v2.y + tri.v2.y - tri.v2.y * this.tree.aabbInflate * 0.5;
      this.tree.nodes.container[this.tree.allocNode()].aabb.max.z = tri.v2.z + tri.v2.z - tri.v2.z * this.tree.aabbInflate * 0.5;
      this.tree.nodes.container[this.tree.allocNode()].height = 0;
      // insertLeafNode@12069
      this.tree.insertLeafNode(this.tree.allocNode());
      if (0 <= this.tree.allocNode()) {
        // atomic_load32@31213
        if (atomic_load32(this.tree.nodes._length) > this.tree.allocNode()) {
        }
      }
      // isLeaf@41335
      if (0 <= this.tree.allocNode()) {
        // atomic_load32@31213
        if (atomic_load32(this.tree.nodes._length) > this.tree.allocNode()) {
        }
      }
      this.tree.nodes.container[this.tree.allocNode()].bodyID = triIndex;
    }
  }

  dynamic function fromHeaps(): shiro.physics.collision.shapes.MeshShape {
    var shape = new shiro.physics.collision.shapes.MeshShape@1925(poly.buffer, poly.indexes);
    return shape;
  }
}

class shiro.physics.collision.shapes.MeshShape extends shiro.physics.collision.shapes.Shape {
  var points: hl.types.ArrayBytes_hl_F32;
  var indices: hl.types.ArrayBytes_Int;
  var localBounds: other;
  var tree: shiro.physics.collision.broadphase.AABBTree;
  var triangles: shiro.physics.container.StaticArray_shiro_physics_collision_shapes_TriangleShape;

  static function __constructor__(points: shiro.physics.collision.shapes.MeshShape, indices: hl.types.ArrayBytes_hl_F32, _: hl.types.ArrayBytes_Int) {
    this.shapeType = 6;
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
      bounds.max.x = reg28;
      bounds.max.y = reg29;
      bounds.max.z = reg30;
    }
    this.localBounds = bounds;
    // math_floor@619
    var triCount = math_floor(indices.length / 3);
    this.tree = new shiro.physics.collision.broadphase.AABBTree@1926(0, triCount);
    this.triangles = new shiro.physics.container.StaticArray_shiro_physics_collision_shapes_TriangleShape@1932(shiro.physics.collision.shapes.$TriangleShape, reg5);
    while (reg5 > 0) {
      var triIndex = 0;
      triIndex++;
      // pushEmpty@12043
      var tri = this.triangles.pushEmpty();
      i = triIndex * 3;
      reg37++;
      if (indices.length <= i) {
      }
      var i0 = indices.bytes[0 << 2] * 3;
      reg38++;
      if (points.length <= i0) {
      }
      var p0.x = points.bytes[i0 << 2];
      reg38++;
      if (points.length <= reg38) {
      }
      var p0.y = points.bytes[reg38 << 2];
      if (points.length <= reg38) {
      }
      var p0.z = points.bytes[reg38 << 2];
      reg38++;
      if (indices.length <= reg37) {
      }
      var i1 = indices.bytes[0 << 2] * 3;
      reg39++;
      if (points.length <= i1) {
      }
      var p1.x = points.bytes[i1 << 2];
      reg39++;
      if (points.length <= reg39) {
      }
      var p1.y = points.bytes[reg39 << 2];
      if (points.length <= reg39) {
      }
      var p1.z = points.bytes[reg39 << 2];
      if (indices.length <= reg38) {
      }
      var i2 = indices.bytes[reg38 << 2] * 3;
      reg40++;
      if (points.length <= i2) {
      }
      var p2.x = points.bytes[i2 << 2];
      reg40++;
      if (points.length <= reg40) {
      }
      var p2.y = points.bytes[reg40 << 2];
      if (points.length <= reg40) {
      }
      var p2.z = points.bytes[reg40 << 2];
      tri.v0.x = p0.x;
      tri.v0.y = p0.y;
      tri.v0.z = p0.z;
      tri.v1.x = p1.x;
      tri.v1.y = p1.y;
      tri.v1.z = p1.z;
      tri.v2.x = p2.x;
      tri.v2.y = p2.y;
      tri.v2.z = p2.z;
      // allocNode@12064
      if (0 <= this.tree.allocNode()) {
        // atomic_load32@31213
        if (atomic_load32(this.tree.nodes._length) > this.tree.allocNode()) {
        }
      }
      this.tree.nodes.container[this.tree.allocNode()].aabb.min.x = tri.v2.x - tri.v2.x - tri.v2.x * this.tree.aabbInflate * 0.5;
      this.tree.nodes.container[this.tree.allocNode()].aabb.min.y = tri.v2.y - tri.v2.y - tri.v2.y * this.tree.aabbInflate * 0.5;
      this.tree.nodes.container[this.tree.allocNode()].aabb.min.z = tri.v2.z - tri.v2.z - tri.v2.z * this.tree.aabbInflate * 0.5;
      this.tree.nodes.container[this.tree.allocNode()].aabb.max.x = tri.v2.x + tri.v2.x - tri.v2.x * this.tree.aabbInflate * 0.5;
      this.tree.nodes.container[this.tree.allocNode()].aabb.max.y = tri.v2.y + tri.v2.y - tri.v2.y * this.tree.aabbInflate * 0.5;
      this.tree.nodes.container[this.tree.allocNode()].aabb.max.z = tri.v2.z + tri.v2.z - tri.v2.z * this.tree.aabbInflate * 0.5;
      this.tree.nodes.container[this.tree.allocNode()].height = 0;
      // insertLeafNode@12069
      this.tree.insertLeafNode(this.tree.allocNode());
      if (0 <= this.tree.allocNode()) {
        // atomic_load32@31213
        if (atomic_load32(this.tree.nodes._length) > this.tree.allocNode()) {
        }
      }
      // isLeaf@41335
      if (0 <= this.tree.allocNode()) {
        // atomic_load32@31213
        if (atomic_load32(this.tree.nodes._length) > this.tree.allocNode()) {
        }
      }
      this.tree.nodes.container[this.tree.allocNode()].bodyID = triIndex;
    }
  }

  static function fromHeaps(poly: h3d.col.PolygonBuffer): shiro.physics.collision.shapes.MeshShape {
    var shape = new shiro.physics.collision.shapes.MeshShape@1925(poly.buffer, poly.indexes);
    return shape;
  }

  function toString(): <none> {
    return "Mesh";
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
    // thrown@23
    throw thrown("Should not be called directly")
  }

  function getTriangle(_: Int): shiro.physics.collision.shapes.TriangleShape {
    if (0 <= triIndex) {
      // atomic_load32@31213
      if (atomic_load32(this.triangles._length) > triIndex) {
      }
    }
    return this.triangles.container[triIndex];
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
}

