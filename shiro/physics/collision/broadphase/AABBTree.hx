// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.broadphase._AABBTree.$DebugVisitor extends hl.Class {

  dynamic function __constructor__() {
    this.root = new h3d.scene.Object@653(null);
    this.rand = new hxd.Rand@940(0);
  }
}

class shiro.physics.collision.broadphase.$AABBTree extends hl.Class {

  dynamic function __constructor__(initSize: Float, _: other) {
    initSize = if (initSize == null) {
      16;
    } else {
      initSize;
    };
    this.aabbInflate = aabbInflate;
    // init@12061
    this.init(initSize);
  }
}

class shiro.physics.collision.broadphase.AABBTree {
  var nodes: shiro.physics.container.StaticArray_shiro_physics_collision_broadphase_TreeNode;
  var rootID: Int;
  var freeID: Int;
  var allocatedNodeCount: Int;
  var nodeCount: Int;
  var aabbInflate: Float;
  var debugVisitor: shiro.physics.collision.broadphase._AABBTree.DebugVisitor;

  static function __constructor__(aabbInflate: shiro.physics.collision.broadphase.AABBTree, initSize: Float, _: other) {
    initSize = if (initSize == null) {
      16;
    } else {
      initSize;
    };
    this.aabbInflate = aabbInflate;
    // init@12061
    this.init(initSize);
  }

  function walkTree_shiro_physics_collision__PhysicsWorld_BroadphaseVisitor(_: shiro.physics.collision._PhysicsWorld.BroadphaseVisitor) {
    if (this.nodeCount == 0) {
      return;
    }
    if (visitor.inUse) {
      // thrown@23
      throw thrown("Can't use already in-use Visitor!")
    }
    visitor.inUse = true;
    var stack = visitor.stack;
    if (stack != null) {
    }
    if (this.nodeCount > stack.length) {
      // alloc_array@333
      stack = alloc_array([missing expr], this.nodeCount);
      visitor.stack = stack;
    }
    stack[0] = this.rootID;
    var cursor = 1;
    while (cursor > 0) {
      cursor--;
      var id = stack[cursor];
      if (id == -1) {
        continue;
      }
      if (0 <= id) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > id) {
        }
      }
      var nodeToVisit = this.nodes.container[id];
      // isLeaf@41335
      if (nodeToVisit.isLeaf()) {
        // visitBody@12220
        if (!visitor.visitBody(nodeToVisit)) {
          break;
        }
      }
      // visitNode@12219
      if (visitor.visitNode(nodeToVisit)) {
        reg13++;
        stack[cursor] = nodeToVisit.leftChild;
        reg13++;
        stack[reg13] = nodeToVisit.rightChild;
      }
    }
    visitor.inUse = false;
  }

  function walkTree_shiro_physics_collision__PhysicsWorld_CollideVisitor(_: shiro.physics.collision._PhysicsWorld.CollideVisitor) {
    if (this.nodeCount == 0) {
      return;
    }
    if (visitor.inUse) {
      // thrown@23
      throw thrown("Can't use already in-use Visitor!")
    }
    visitor.inUse = true;
    var stack = visitor.stack;
    if (stack != null) {
    }
    if (this.nodeCount > stack.length) {
      // alloc_array@333
      stack = alloc_array([missing expr], this.nodeCount);
      visitor.stack = stack;
    }
    stack[0] = this.rootID;
    var cursor = 1;
    while (cursor > 0) {
      cursor--;
      var id = stack[cursor];
      if (id == -1) {
        continue;
      }
      if (0 <= id) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > id) {
        }
      }
      var nodeToVisit = this.nodes.container[id];
      // isLeaf@41335
      if (nodeToVisit.isLeaf()) {
        // visitBody@12214
        if (!visitor.visitBody(nodeToVisit)) {
          break;
        }
      }
      // visitNode@12213
      if (visitor.visitNode(nodeToVisit)) {
        reg13++;
        stack[cursor] = nodeToVisit.leftChild;
        reg13++;
        stack[reg13] = nodeToVisit.rightChild;
      }
    }
    visitor.inUse = false;
  }

  function walkTree_shiro_physics_collision_broadphase__AABBTree_DebugVisitor(_: shiro.physics.collision.broadphase._AABBTree.DebugVisitor) {
    if (this.nodeCount == 0) {
      return;
    }
    if (visitor.inUse) {
      // thrown@23
      throw thrown("Can't use already in-use Visitor!")
    }
    visitor.inUse = true;
    var stack = visitor.stack;
    if (stack != null) {
    }
    if (this.nodeCount > stack.length) {
      // alloc_array@333
      stack = alloc_array([missing expr], this.nodeCount);
      visitor.stack = stack;
    }
    stack[0] = this.rootID;
    var cursor = 1;
    while (cursor > 0) {
      cursor--;
      var id = stack[cursor];
      if (id == -1) {
        continue;
      }
      if (0 <= id) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > id) {
        }
      }
      var nodeToVisit = this.nodes.container[id];
      // isLeaf@41335
      if (nodeToVisit.isLeaf()) {
        // init@6200
        visitor.rand.init(nodeToVisit.height);
        visitor.rand.seed = 36969 * visitor.rand.seed && 65535 + visitor.rand.seed >> 16;
        visitor.rand.seed2 = 18000 * visitor.rand.seed2 && 65535 + visitor.rand.seed2 >> 16;
        var _this.x = visitor.rand.seed << 16 + visitor.rand.seed2 && 1073741823 % 10007 / 10007;
        visitor.rand.seed = 36969 * visitor.rand.seed && 65535 + visitor.rand.seed >> 16;
        visitor.rand.seed2 = 18000 * visitor.rand.seed2 && 65535 + visitor.rand.seed2 >> 16;
        var _this.y = visitor.rand.seed << 16 + visitor.rand.seed2 && 1073741823 % 10007 / 10007;
        visitor.rand.seed = 36969 * visitor.rand.seed && 65535 + visitor.rand.seed >> 16;
        visitor.rand.seed2 = 18000 * visitor.rand.seed2 && 65535 + visitor.rand.seed2 >> 16;
        var _this.z = visitor.rand.seed << 16 + visitor.rand.seed2 && 1073741823 % 10007 / 10007;
        new h3d.col.Bounds@672().xMax = nodeToVisit.aabb.max.x;
        new h3d.col.Bounds@672().yMax = nodeToVisit.aabb.max.y;
        new h3d.col.Bounds@672().zMax = nodeToVisit.aabb.max.z;
        new h3d.col.Bounds@672().xMin = nodeToVisit.aabb.min.x;
        new h3d.col.Bounds@672().yMin = nodeToVisit.aabb.min.y;
        new h3d.col.Bounds@672().zMin = nodeToVisit.aabb.min.z;
      }
      reg13++;
      stack[cursor] = nodeToVisit.leftChild;
      reg13++;
      stack[reg13] = nodeToVisit.rightChild;
    }
  }

  function walkTree_shiro_physics_collision__PhysicsWorld_ShapeCastVisitor(_: shiro.physics.collision._PhysicsWorld.ShapeCastVisitor) {
    if (this.nodeCount == 0) {
      return;
    }
    if (visitor.inUse) {
      // thrown@23
      throw thrown("Can't use already in-use Visitor!")
    }
    visitor.inUse = true;
    var stack = visitor.stack;
    if (stack != null) {
    }
    if (this.nodeCount > stack.length) {
      // alloc_array@333
      stack = alloc_array([missing expr], this.nodeCount);
      visitor.stack = stack;
    }
    stack[0] = this.rootID;
    var cursor = 1;
    while (cursor > 0) {
      cursor--;
      var id = stack[cursor];
      if (id == -1) {
        continue;
      }
      if (0 <= id) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > id) {
        }
      }
      var nodeToVisit = this.nodes.container[id];
      // isLeaf@41335
      if (nodeToVisit.isLeaf()) {
        // visitBody@12210
        if (!visitor.visitBody(nodeToVisit)) {
          break;
        }
      }
      // visitNode@12209
      if (visitor.visitNode(nodeToVisit)) {
        reg13++;
        stack[cursor] = nodeToVisit.leftChild;
        reg13++;
        stack[reg13] = nodeToVisit.rightChild;
      }
    }
    visitor.inUse = false;
  }

  function walkTree_shiro_physics_collision__PhysicsWorld_RayCastVisitor(_: shiro.physics.collision._PhysicsWorld.RayCastVisitor) {
    if (this.nodeCount == 0) {
      return;
    }
    if (visitor.inUse) {
      // thrown@23
      throw thrown("Can't use already in-use Visitor!")
    }
    visitor.inUse = true;
    var stack = visitor.stack;
    if (stack != null) {
    }
    if (this.nodeCount > stack.length) {
      // alloc_array@333
      stack = alloc_array([missing expr], this.nodeCount);
      visitor.stack = stack;
    }
    stack[0] = this.rootID;
    var cursor = 1;
    while (cursor > 0) {
      cursor--;
      var id = stack[cursor];
      if (id == -1) {
        continue;
      }
      if (0 <= id) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > id) {
        }
      }
      var nodeToVisit = this.nodes.container[id];
      // isLeaf@41335
      if (nodeToVisit.isLeaf()) {
        // visitBody@11930
        if (!visitor.visitBody(nodeToVisit)) {
          break;
        }
      }
      // visitNode@11929
      if (visitor.visitNode(nodeToVisit)) {
        reg13++;
        stack[cursor] = nodeToVisit.leftChild;
        reg13++;
        stack[reg13] = nodeToVisit.rightChild;
      }
    }
    visitor.inUse = false;
  }

  function walkTree_shiro_physics_collision_narrowphase_MeshRayCastVisitor(_: shiro.physics.collision.narrowphase.MeshRayCastVisitor) {
    if (this.nodeCount == 0) {
      return;
    }
    if (visitor.inUse) {
      // thrown@23
      throw thrown("Can't use already in-use Visitor!")
    }
    visitor.inUse = true;
    var stack = visitor.stack;
    if (stack != null) {
    }
    if (this.nodeCount > stack.length) {
      // alloc_array@333
      stack = alloc_array([missing expr], this.nodeCount);
      visitor.stack = stack;
    }
    stack[0] = this.rootID;
    var cursor = 1;
    while (cursor > 0) {
      cursor--;
      var id = stack[cursor];
      if (id == -1) {
        continue;
      }
      if (0 <= id) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > id) {
        }
      }
      var nodeToVisit = this.nodes.container[id];
      // isLeaf@41335
      if (nodeToVisit.isLeaf()) {
        // visitBody@12032
        if (!visitor.visitBody(nodeToVisit)) {
          break;
        }
      }
      // visitNode@12031
      if (visitor.visitNode(nodeToVisit)) {
        reg13++;
        stack[cursor] = nodeToVisit.leftChild;
        reg13++;
        stack[reg13] = nodeToVisit.rightChild;
      }
    }
    visitor.inUse = false;
  }

  function walkTree_shiro_physics_collision_narrowphase_MeshShapeCastVisitor(_: shiro.physics.collision.narrowphase.MeshShapeCastVisitor) {
    if (this.nodeCount == 0) {
      return;
    }
    if (visitor.inUse) {
      // thrown@23
      throw thrown("Can't use already in-use Visitor!")
    }
    visitor.inUse = true;
    var stack = visitor.stack;
    if (stack != null) {
    }
    if (this.nodeCount > stack.length) {
      // alloc_array@333
      stack = alloc_array([missing expr], this.nodeCount);
      visitor.stack = stack;
    }
    stack[0] = this.rootID;
    var cursor = 1;
    while (cursor > 0) {
      cursor--;
      var id = stack[cursor];
      if (id == -1) {
        continue;
      }
      if (0 <= id) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > id) {
        }
      }
      var nodeToVisit = this.nodes.container[id];
      // isLeaf@41335
      if (nodeToVisit.isLeaf()) {
        // visitBody@12131
        if (!visitor.visitBody(nodeToVisit)) {
          break;
        }
      }
      // visitNode@12130
      if (visitor.visitNode(nodeToVisit)) {
        reg13++;
        stack[cursor] = nodeToVisit.leftChild;
        reg13++;
        stack[reg13] = nodeToVisit.rightChild;
      }
    }
    visitor.inUse = false;
  }

  function walkTree_shiro_physics_collision_narrowphase_MeshCollideVisitor(_: shiro.physics.collision.narrowphase.MeshCollideVisitor) {
    if (this.nodeCount == 0) {
      return;
    }
    if (visitor.inUse) {
      // thrown@23
      throw thrown("Can't use already in-use Visitor!")
    }
    visitor.inUse = true;
    var stack = visitor.stack;
    if (stack != null) {
    }
    if (this.nodeCount > stack.length) {
      // alloc_array@333
      stack = alloc_array([missing expr], this.nodeCount);
      visitor.stack = stack;
    }
    stack[0] = this.rootID;
    var cursor = 1;
    while (cursor > 0) {
      cursor--;
      var id = stack[cursor];
      if (id == -1) {
        continue;
      }
      if (0 <= id) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > id) {
        }
      }
      var nodeToVisit = this.nodes.container[id];
      // isLeaf@41335
      if (nodeToVisit.isLeaf()) {
        // visitBody@12203
        if (!visitor.visitBody(nodeToVisit)) {
          break;
        }
      }
      // visitNode@12202
      if (visitor.visitNode(nodeToVisit)) {
        reg13++;
        stack[cursor] = nodeToVisit.leftChild;
        reg13++;
        stack[reg13] = nodeToVisit.rightChild;
      }
    }
    visitor.inUse = false;
  }

  function init(_: Int) {
    this.rootID = -1;
    this.nodeCount = 0;
    this.allocatedNodeCount = initSize;
    this.nodes = new shiro.physics.container.StaticArray_shiro_physics_collision_broadphase_TreeNode@1927(shiro.physics.collision.broadphase.$TreeNode, this.allocatedNodeCount);
    while (this.allocatedNodeCount > 0) {
      var i = 0;
      i++;
      // pushEmpty@12081
      var n = this.nodes.pushEmpty();
      n.nextID = i + 1;
      n.height = -1;
    }
    if (0 <= this.allocatedNodeCount - 1) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > this.allocatedNodeCount - 1) {
      }
    }
    var lastNode = this.nodes.container[this.allocatedNodeCount - 1];
    lastNode.nextID = -1;
    lastNode.height = -1;
    this.freeID = 0;
  }

  function reset(_: other) {
    initSize = if (initSize == null) {
      16;
    } else {
      initSize;
    };
    // init@12061
    this.init(initSize);
  }

  function addBody(id: other, _: Int): Int {
    // allocNode@12064
    var nodeID = this.allocNode();
    if (0 <= nodeID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > nodeID) {
      }
    }
    this.nodes.container[nodeID].aabb.min.x = aabb.min.x - aabb.max.x - aabb.min.x * this.aabbInflate * 0.5;
    this.nodes.container[nodeID].aabb.min.y = aabb.min.y - aabb.max.y - aabb.min.y * this.aabbInflate * 0.5;
    this.nodes.container[nodeID].aabb.min.z = aabb.min.z - aabb.max.z - aabb.min.z * this.aabbInflate * 0.5;
    this.nodes.container[nodeID].aabb.max.x = aabb.max.x + aabb.max.x - aabb.min.x * this.aabbInflate * 0.5;
    this.nodes.container[nodeID].aabb.max.y = aabb.max.y + aabb.max.y - aabb.min.y * this.aabbInflate * 0.5;
    this.nodes.container[nodeID].aabb.max.z = aabb.max.z + aabb.max.z - aabb.min.z * this.aabbInflate * 0.5;
    this.nodes.container[nodeID].height = 0;
    // insertLeafNode@12069
    this.insertLeafNode(nodeID);
    if (0 <= nodeID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > nodeID) {
      }
    }
    // isLeaf@41335
    if (0 <= nodeID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > nodeID) {
      }
    }
    var node = this.nodes.container[nodeID];
    node.bodyID = id;
    return nodeID;
  }

  function allocNode(): Int {
    if (this.freeID == -1) {
      this.allocatedNodeCount = this.allocatedNodeCount * 2;
      // resize@12080
      this.nodes.resize(this.allocatedNodeCount);
      while (this.allocatedNodeCount > this.nodeCount) {
        var i = this.nodeCount;
        i++;
        // pushEmpty@12081
        var n = this.nodes.pushEmpty();
        n.nextID = i + 1;
        n.height = -1;
      }
      if (0 <= this.allocatedNodeCount - 1) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > this.allocatedNodeCount - 1) {
        }
      }
      var lastNode = this.nodes.container[this.allocatedNodeCount - 1];
      lastNode.nextID = -1;
      lastNode.height = -1;
      this.freeID = this.nodeCount;
    }
    var id = this.freeID;
    if (0 <= id) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > id) {
      }
    }
    var node = this.nodes.container[id];
    this.freeID = node.nextID;
    node.nextID = -1;
    node.height = 0;
    this.nodeCount++;
    this.nodeCount = this.nodeCount;
    return id;
  }

  function releaseNode(_: Int) {
    if (0 <= nodeID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > nodeID) {
      }
    }
    if (0 <= this.nodes.container[nodeID].height) {
    }
    if (0 <= nodeID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > nodeID) {
      }
    }
    var node = this.nodes.container[nodeID];
    node.nextID = this.freeID;
    node.height = -1;
    this.freeID = nodeID;
    this.nodeCount--;
    this.nodeCount = this.nodeCount;
  }

  function addObjectInternal(_: other): Int {
    // allocNode@12064
    var nodeID = this.allocNode();
    var gap.x = aabb.max.x - aabb.min.x * this.aabbInflate * 0.5;
    var gap.y = aabb.max.y - aabb.min.y * this.aabbInflate * 0.5;
    var gap.z = aabb.max.z - aabb.min.z * this.aabbInflate * 0.5;
    if (0 <= nodeID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > nodeID) {
      }
    }
    var node = this.nodes.container[nodeID];
    node.aabb.min.x = aabb.min.x - gap.x;
    node.aabb.min.y = aabb.min.y - gap.y;
    node.aabb.min.z = aabb.min.z - gap.z;
    node.aabb.max.x = aabb.max.x + gap.x;
    node.aabb.max.y = aabb.max.y + gap.y;
    node.aabb.max.z = aabb.max.z + gap.z;
    node.height = 0;
    // insertLeafNode@12069
    this.insertLeafNode(nodeID);
    if (0 <= nodeID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > nodeID) {
      }
    }
    // isLeaf@41335
    return nodeID;
  }

  function removeBody(_: Int) {
    if (0 <= nodeID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > nodeID) {
      }
    }
    // isLeaf@41335
    // removeLeafNode@12070
    this.removeLeafNode(nodeID);
    // releaseNode@12065
    this.releaseNode(nodeID);
  }

  function updateBody(aabb: Int, forceReinsert: other, _: Bool): Bool {
    if (0 <= nodeID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > nodeID) {
      }
    }
    // isLeaf@41335
    if (0 <= nodeID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > nodeID) {
      }
    }
    if (0 <= this.nodes.container[nodeID].height) {
    }
    if (!forceReinsert) {
      if (0 <= nodeID) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > nodeID) {
        }
      }
    }
    if (false) {
      return false;
    }
    // removeLeafNode@12070
    this.removeLeafNode(nodeID);
    if (0 <= nodeID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > nodeID) {
      }
    }
    var node = this.nodes.container[nodeID];
    node.aabb = aabb;
    var gap.x = aabb.max.x - aabb.min.x * this.aabbInflate * 0.5;
    var gap.y = aabb.max.y - aabb.min.y * this.aabbInflate * 0.5;
    var gap.z = aabb.max.z - aabb.min.z * this.aabbInflate * 0.5;
    node.aabb.min.x = aabb.min.x - gap.x;
    node.aabb.min.y = aabb.min.y - gap.y;
    node.aabb.min.z = aabb.min.z - gap.z;
    node.aabb.max.x = aabb.max.x + gap.x;
    node.aabb.max.y = aabb.max.y + gap.y;
    node.aabb.max.z = aabb.max.z + gap.z;
    if (0 <= nodeID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > nodeID) {
      }
    }
    // insertLeafNode@12069
    this.insertLeafNode(nodeID);
    return true;
  }

  function insertLeafNode(_: Int) {
    if (this.rootID == -1) {
      this.rootID = nodeID;
      if (0 <= this.rootID) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > this.rootID) {
        }
      }
      this.nodes.container[this.rootID].nextID = -1;
      return;
    }
    if (0 <= nodeID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > nodeID) {
      }
    }
    var node = this.nodes.container[nodeID];
    var curID = this.rootID;
    while (true) {
      if (0 <= curID) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > curID) {
        }
      }
      // isLeaf@41335
      if (this.nodes.container[curID].isLeaf()) {
        break;
      }
      if (0 <= curID) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > curID) {
        }
      }
      var curNode = this.nodes.container[curID];
      var leftChild = curNode.leftChild;
      var rightChild = curNode.rightChild;
      var volumeAABB = curNode.aabb.max.x - curNode.aabb.min.x * curNode.aabb.max.y - curNode.aabb.min.y * curNode.aabb.max.z - curNode.aabb.min.z;
      var mergeVolume = node.aabb.max.x - node.aabb.min.x * node.aabb.max.y - node.aabb.min.y * node.aabb.max.z - node.aabb.min.z;
      var costS = 2 * mergeVolume;
      var costI = 2 * mergeVolume - volumeAABB;
      if (0 <= leftChild) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > leftChild) {
        }
      }
      var leftNode = this.nodes.container[leftChild];
      // isLeaf@41335
      if (leftNode.isLeaf()) {
        var costLeft = leftNode.aabb.max.x - leftNode.aabb.min.x * leftNode.aabb.max.y - leftNode.aabb.min.y * leftNode.aabb.max.z - leftNode.aabb.min.z + costI;
      }
      var leftChildVolume = leftNode.aabb.max.x - leftNode.aabb.min.x * leftNode.aabb.max.y - leftNode.aabb.min.y * leftNode.aabb.max.z - leftNode.aabb.min.z;
      costLeft = costI + leftNode.aabb.max.x - leftNode.aabb.min.x * leftNode.aabb.max.y - leftNode.aabb.min.y * leftNode.aabb.max.z - leftNode.aabb.min.z - leftChildVolume;
      if (0 <= rightChild) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > rightChild) {
        }
      }
      var rightNode = this.nodes.container[rightChild];
      // isLeaf@41335
      if (rightNode.isLeaf()) {
        var costRight = rightNode.aabb.max.x - rightNode.aabb.min.x * rightNode.aabb.max.y - rightNode.aabb.min.y * rightNode.aabb.max.z - rightNode.aabb.min.z + costI;
      }
      var rightChildVolume = rightNode.aabb.max.x - rightNode.aabb.min.x * rightNode.aabb.max.y - rightNode.aabb.min.y * rightNode.aabb.max.z - rightNode.aabb.min.z;
      costRight = costI + rightNode.aabb.max.x - rightNode.aabb.min.x * rightNode.aabb.max.y - rightNode.aabb.min.y * rightNode.aabb.max.z - rightNode.aabb.min.z - rightChildVolume;
      break;
      curID = rightChild;
    }
    // allocNode@12064
    var newParentNodeID = this.allocNode();
    if (0 <= newParentNodeID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > newParentNodeID) {
      }
    }
    var newParentNode = this.nodes.container[newParentNodeID];
    if (0 <= curID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > curID) {
      }
    }
    var siblingNode = this.nodes.container[curID];
    var oldParentNodeID = siblingNode.nextID;
    if (0 <= nodeID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > nodeID) {
      }
    }
    node = this.nodes.container[nodeID];
    newParentNode.nextID = oldParentNodeID;
    newParentNode.aabb.min.x = reg75;
    newParentNode.aabb.min.y = reg76;
    newParentNode.aabb.min.z = reg77;
    newParentNode.aabb.max.x = reg75;
    newParentNode.aabb.max.y = reg76;
    newParentNode.aabb.max.z = reg77;
    newParentNode.height = siblingNode.height + 1;
    if (oldParentNodeID != -1) {
      if (0 <= oldParentNodeID) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > oldParentNodeID) {
        }
      }
      var oldParentNode = this.nodes.container[oldParentNodeID];
      // isLeaf@41335
      if (oldParentNode.leftChild == curID) {
        oldParentNode.leftChild = newParentNodeID;
      } else {
        oldParentNode.rightChild = newParentNodeID;
      }
      newParentNode.leftChild = curID;
      newParentNode.rightChild = nodeID;
      siblingNode.nextID = newParentNodeID;
      node.nextID = newParentNodeID;
    } else {
      newParentNode.leftChild = curID;
      newParentNode.rightChild = nodeID;
      siblingNode.nextID = newParentNodeID;
      node.nextID = newParentNodeID;
      this.rootID = newParentNodeID;
    }
    curID = node.nextID;
    if (0 <= curID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > curID) {
      }
    }
    // isLeaf@41335
    while (curID != -1) {
      // balanceSubTreeAtNode@12071
      curID = this.balanceSubTreeAtNode(curID);
      if (0 <= curID) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > curID) {
        }
      }
      curNode = this.nodes.container[curID];
      if (0 <= nodeID) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > nodeID) {
        }
      }
      // isLeaf@41335
      if (0 <= curID) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > curID) {
        }
      }
      // isLeaf@41335
      leftChild = curNode.leftChild;
      rightChild = curNode.rightChild;
      if (0 <= leftChild) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > leftChild) {
        }
      }
      if (0 <= rightChild) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > rightChild) {
        }
      }
      if (this.nodes.container[leftChild].height > this.nodes.container[rightChild].height) {
      }
      curNode.height = this.nodes.container[rightChild].height + 1;
      if (0 <= leftChild) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > leftChild) {
        }
      }
      if (0 <= rightChild) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > rightChild) {
        }
      }
      curNode.aabb.min.x = this.nodes.container[rightChild].aabb.min.x;
      curNode.aabb.min.y = this.nodes.container[rightChild].aabb.min.y;
      curNode.aabb.min.z = this.nodes.container[rightChild].aabb.min.z;
      curNode.aabb.max.x = this.nodes.container[rightChild].aabb.max.x;
      curNode.aabb.max.y = this.nodes.container[rightChild].aabb.max.y;
      curNode.aabb.max.z = this.nodes.container[rightChild].aabb.max.z;
      if (0 <= curID) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > curID) {
        }
      }
      curID = this.nodes.container[curID].nextID;
    }
    if (0 <= nodeID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > nodeID) {
      }
    }
    // isLeaf@41335
  }

  function removeLeafNode(_: Int) {
    if (0 <= nodeID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > nodeID) {
      }
    }
    // isLeaf@41335
    if (this.rootID == nodeID) {
      this.rootID = -1;
      return;
    }
    if (0 <= nodeID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > nodeID) {
      }
    }
    var node = this.nodes.container[nodeID];
    var parentID = node.nextID;
    if (0 <= parentID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > parentID) {
      }
    }
    var parentNode = this.nodes.container[parentID];
    var grandParentNodeID = parentNode.nextID;
    var siblingNodeID = if (parentNode.leftChild == nodeID) {
      parentNode.rightChild;
    } else {
      parentNode.leftChild;
    };
    if (0 <= siblingNodeID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > siblingNodeID) {
      }
    }
    var siblingNode = this.nodes.container[siblingNodeID];
    if (grandParentNodeID != -1) {
      if (0 <= grandParentNodeID) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > grandParentNodeID) {
        }
      }
      var grandParentNode = this.nodes.container[grandParentNodeID];
      if (grandParentNode.leftChild == parentID) {
        grandParentNode.leftChild = siblingNodeID;
      } else {
        grandParentNode.rightChild = siblingNodeID;
      }
      siblingNode.nextID = grandParentNodeID;
      // releaseNode@12065
      this.releaseNode(parentID);
      var curID = grandParentNodeID;
      while (curID != -1) {
        // balanceSubTreeAtNode@12071
        curID = this.balanceSubTreeAtNode(curID);
        if (0 <= curID) {
          // atomic_load32@31213
          if (atomic_load32(this.nodes._length) > curID) {
          }
        }
        // isLeaf@41335
        if (0 <= curID) {
          // atomic_load32@31213
          if (atomic_load32(this.nodes._length) > curID) {
          }
        }
        var curNode = this.nodes.container[curID];
        var leftChild = curNode.leftChild;
        var rightChild = curNode.rightChild;
        if (0 <= leftChild) {
          // atomic_load32@31213
          if (atomic_load32(this.nodes._length) > leftChild) {
          }
        }
        var leftNode = this.nodes.container[leftChild];
        if (0 <= rightChild) {
          // atomic_load32@31213
          if (atomic_load32(this.nodes._length) > rightChild) {
          }
        }
        var rightNode = this.nodes.container[rightChild];
        curNode.aabb.min.x = rightNode.aabb.min.x;
        curNode.aabb.min.y = rightNode.aabb.min.y;
        curNode.aabb.min.z = rightNode.aabb.min.z;
        curNode.aabb.max.x = rightNode.aabb.max.x;
        curNode.aabb.max.y = rightNode.aabb.max.y;
        curNode.aabb.max.z = rightNode.aabb.max.z;
        if (leftNode.height > rightNode.height) {
        }
        curNode.height = rightNode.height + 1;
        if (0 <= curID) {
          // atomic_load32@31213
          if (atomic_load32(this.nodes._length) > curID) {
          }
        }
        curID = this.nodes.container[curID].nextID;
      }
    } else {
      this.rootID = siblingNodeID;
      siblingNode.nextID = -1;
      // releaseNode@12065
      this.releaseNode(parentID);
    }
  }

  function balanceSubTreeAtNode(_: Int): Int {
    if (0 <= nodeID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > nodeID) {
      }
    }
    var nodeA = this.nodes.container[nodeID];
    // isLeaf@41335
    if (!nodeA.isLeaf()) {
    }
    if (2 > nodeA.height) {
      return nodeID;
    }
    var nodeBID = nodeA.leftChild;
    var nodeCID = nodeA.rightChild;
    if (0 <= nodeBID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > nodeBID) {
      }
    }
    var nodeB = this.nodes.container[nodeBID];
    if (0 <= nodeCID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > nodeCID) {
      }
    }
    var nodeC = this.nodes.container[nodeCID];
    var balanceFactor = nodeC.height - nodeB.height;
    if (balanceFactor > 1) {
      // isLeaf@41335
      var nodeFID = nodeC.leftChild;
      var nodeGID = nodeC.rightChild;
      if (0 <= nodeFID) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > nodeFID) {
        }
      }
      var nodeF = this.nodes.container[nodeFID];
      if (0 <= nodeGID) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > nodeGID) {
        }
      }
      var nodeG = this.nodes.container[nodeGID];
      nodeC.leftChild = nodeID;
      nodeC.nextID = nodeA.nextID;
      nodeA.nextID = nodeCID;
      if (nodeC.nextID != -1) {
        if (0 <= nodeC.nextID) {
          // atomic_load32@31213
          if (atomic_load32(this.nodes._length) > nodeC.nextID) {
          }
        }
        if (this.nodes.container[nodeC.nextID].leftChild == nodeID) {
          if (0 <= nodeC.nextID) {
            // atomic_load32@31213
            if (atomic_load32(this.nodes._length) > nodeC.nextID) {
            }
          }
          this.nodes.container[nodeC.nextID].leftChild = nodeCID;
        } else {
          if (0 <= nodeC.nextID) {
            // atomic_load32@31213
            if (atomic_load32(this.nodes._length) > nodeC.nextID) {
            }
          }
          if (this.nodes.container[nodeC.nextID].rightChild == nodeID) {
          }
          if (0 <= nodeC.nextID) {
            // atomic_load32@31213
            if (atomic_load32(this.nodes._length) > nodeC.nextID) {
            }
          }
          this.nodes.container[nodeC.nextID].rightChild = nodeCID;
        }
      } else {
        this.rootID = nodeCID;
      }
      // isLeaf@41335
      // isLeaf@41335
      if (nodeF.height > nodeG.height) {
        nodeC.rightChild = nodeFID;
        nodeA.rightChild = nodeGID;
        nodeG.nextID = nodeID;
      }
    }
    nodeA.aabb.min.x = nodeG.aabb.min.x;
    nodeA.aabb.min.y = nodeG.aabb.min.y;
    nodeA.aabb.min.z = nodeG.aabb.min.z;
    nodeA.aabb.max.x = nodeG.aabb.max.x;
    nodeA.aabb.max.y = nodeG.aabb.max.y;
    nodeA.aabb.max.z = nodeG.aabb.max.z;
    nodeC.aabb.min.x = nodeF.aabb.min.x;
    nodeC.aabb.min.y = nodeF.aabb.min.y;
    nodeC.aabb.min.z = nodeF.aabb.min.z;
    nodeC.aabb.max.x = nodeF.aabb.max.x;
    nodeC.aabb.max.y = nodeF.aabb.max.y;
    nodeC.aabb.max.z = nodeF.aabb.max.z;
    if (nodeB.height > nodeG.height) {
    }
    nodeA.height = nodeG.height + 1;
    if (nodeA.height > nodeF.height) {
    }
    nodeC.height = nodeF.height + 1;
    nodeC.rightChild = nodeGID;
    nodeA.rightChild = nodeFID;
    nodeF.nextID = nodeID;
    nodeA.aabb.min.x = nodeF.aabb.min.x;
    nodeA.aabb.min.y = nodeF.aabb.min.y;
    nodeA.aabb.min.z = nodeF.aabb.min.z;
    nodeA.aabb.max.x = nodeF.aabb.max.x;
    nodeA.aabb.max.y = nodeF.aabb.max.y;
    nodeA.aabb.max.z = nodeF.aabb.max.z;
    nodeC.aabb.min.x = nodeG.aabb.min.x;
    nodeC.aabb.min.y = nodeG.aabb.min.y;
    nodeC.aabb.min.z = nodeG.aabb.min.z;
    nodeC.aabb.max.x = nodeG.aabb.max.x;
    nodeC.aabb.max.y = nodeG.aabb.max.y;
    nodeC.aabb.max.z = nodeG.aabb.max.z;
    if (nodeB.height > nodeF.height) {
    }
    nodeA.height = nodeF.height + 1;
    if (nodeA.height > nodeG.height) {
    }
    nodeC.height = nodeG.height + 1;
    return nodeCID;
    if (-1 > balanceFactor) {
      // isLeaf@41335
      nodeFID = nodeB.leftChild;
      nodeGID = nodeB.rightChild;
      if (0 <= nodeFID) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > nodeFID) {
        }
      }
      nodeF = this.nodes.container[nodeFID];
      if (0 <= nodeGID) {
        // atomic_load32@31213
        if (atomic_load32(this.nodes._length) > nodeGID) {
        }
      }
      nodeG = this.nodes.container[nodeGID];
      nodeB.leftChild = nodeID;
      nodeB.nextID = nodeA.nextID;
      nodeA.nextID = nodeBID;
      if (nodeB.nextID != -1) {
        if (0 <= nodeB.nextID) {
          // atomic_load32@31213
          if (atomic_load32(this.nodes._length) > nodeB.nextID) {
          }
        }
        if (this.nodes.container[nodeB.nextID].leftChild == nodeID) {
          if (0 <= nodeB.nextID) {
            // atomic_load32@31213
            if (atomic_load32(this.nodes._length) > nodeB.nextID) {
            }
          }
          this.nodes.container[nodeB.nextID].leftChild = nodeBID;
        } else {
          if (0 <= nodeB.nextID) {
            // atomic_load32@31213
            if (atomic_load32(this.nodes._length) > nodeB.nextID) {
            }
          }
          if (this.nodes.container[nodeB.nextID].rightChild == nodeID) {
          }
          if (0 <= nodeB.nextID) {
            // atomic_load32@31213
            if (atomic_load32(this.nodes._length) > nodeB.nextID) {
            }
          }
          this.nodes.container[nodeB.nextID].rightChild = nodeBID;
        }
      } else {
        this.rootID = nodeBID;
      }
      // isLeaf@41335
      // isLeaf@41335
      if (nodeF.height > nodeG.height) {
        nodeB.rightChild = nodeFID;
        nodeA.leftChild = nodeGID;
        nodeG.nextID = nodeID;
      }
    }
    nodeA.aabb.min.x = nodeG.aabb.min.x;
    nodeA.aabb.min.y = nodeG.aabb.min.y;
    nodeA.aabb.min.z = nodeG.aabb.min.z;
    nodeA.aabb.max.x = nodeG.aabb.max.x;
    nodeA.aabb.max.y = nodeG.aabb.max.y;
    nodeA.aabb.max.z = nodeG.aabb.max.z;
    nodeB.aabb.min.x = nodeF.aabb.min.x;
    nodeB.aabb.min.y = nodeF.aabb.min.y;
    nodeB.aabb.min.z = nodeF.aabb.min.z;
    nodeB.aabb.max.x = nodeF.aabb.max.x;
    nodeB.aabb.max.y = nodeF.aabb.max.y;
    nodeB.aabb.max.z = nodeF.aabb.max.z;
    if (nodeC.height > nodeG.height) {
    }
    nodeA.height = nodeG.height + 1;
    if (nodeA.height > nodeF.height) {
    }
    nodeB.height = nodeF.height + 1;
    nodeB.rightChild = nodeGID;
    nodeA.leftChild = nodeFID;
    nodeF.nextID = nodeID;
    nodeA.aabb.min.x = nodeF.aabb.min.x;
    nodeA.aabb.min.y = nodeF.aabb.min.y;
    nodeA.aabb.min.z = nodeF.aabb.min.z;
    nodeA.aabb.max.x = nodeF.aabb.max.x;
    nodeA.aabb.max.y = nodeF.aabb.max.y;
    nodeA.aabb.max.z = nodeF.aabb.max.z;
    nodeB.aabb.min.x = nodeG.aabb.min.x;
    nodeB.aabb.min.y = nodeG.aabb.min.y;
    nodeB.aabb.min.z = nodeG.aabb.min.z;
    nodeB.aabb.max.x = nodeG.aabb.max.x;
    nodeB.aabb.max.y = nodeG.aabb.max.y;
    nodeB.aabb.max.z = nodeG.aabb.max.z;
    if (nodeC.height > nodeF.height) {
    }
    nodeA.height = nodeF.height + 1;
    if (nodeA.height > nodeG.height) {
    }
    nodeB.height = nodeG.height + 1;
    return nodeBID;
    return nodeID;
  }

  function getTreeNode(_: Int): other {
    if (0 <= nodeID) {
      // atomic_load32@31213
      if (atomic_load32(this.nodes._length) > nodeID) {
      }
    }
    return this.nodes.container[nodeID];
  }

  function makeDebugObj(): h3d.scene.Object {
    if (this.debugVisitor == null) {
      this.debugVisitor = new shiro.physics.collision.broadphase._AABBTree.DebugVisitor@1931();
    }
    // removeChildren@3916
    this.debugVisitor.root.removeChildren();
    // walkTree_shiro_physics_collision_broadphase__AABBTree_DebugVisitor@12055
    this.walkTree_shiro_physics_collision_broadphase__AABBTree_DebugVisitor(this.debugVisitor);
    return this.debugVisitor.root;
  }
}

class shiro.physics.collision.broadphase._AABBTree.DebugVisitor extends shiro.physics.collision.broadphase.TreeVisitor {
  var root: h3d.scene.Object;
  var rand: hxd.Rand;

  static function __constructor__(_: shiro.physics.collision.broadphase._AABBTree.DebugVisitor) {
    this.root = new h3d.scene.Object@653(null);
    this.rand = new hxd.Rand@940(0);
  }

  function init() {
    // removeChildren@3916
    this.root.removeChildren();
  }

  function toBounds(_: other): h3d.col.Bounds {
    var bounds = new h3d.col.Bounds@672();
    bounds.xMax = aabb.max.x;
    bounds.yMax = aabb.max.y;
    bounds.zMax = aabb.max.z;
    bounds.xMin = aabb.min.x;
    bounds.yMin = aabb.min.y;
    bounds.zMin = aabb.min.z;
    return bounds;
  }

  function visitNode(_: other): Bool {
    // init@6200
    this.rand.init(node.height);
    this.rand.seed = 36969 * this.rand.seed && 65535 + this.rand.seed >> 16;
    this.rand.seed2 = 18000 * this.rand.seed2 && 65535 + this.rand.seed2 >> 16;
    this.rand.seed = 36969 * this.rand.seed && 65535 + this.rand.seed >> 16;
    this.rand.seed2 = 18000 * this.rand.seed2 && 65535 + this.rand.seed2 >> 16;
    this.rand.seed = 36969 * this.rand.seed && 65535 + this.rand.seed >> 16;
    this.rand.seed2 = 18000 * this.rand.seed2 && 65535 + this.rand.seed2 >> 16;
    new h3d.col.Bounds@672().xMax = node.aabb.max.x;
    new h3d.col.Bounds@672().yMax = node.aabb.max.y;
    new h3d.col.Bounds@672().zMax = node.aabb.max.z;
    new h3d.col.Bounds@672().xMin = node.aabb.min.x;
    new h3d.col.Bounds@672().yMin = node.aabb.min.y;
    new h3d.col.Bounds@672().zMin = node.aabb.min.z;
    return true;
  }

  function visitBody(_: other): Bool {
    // init@6200
    this.rand.init(body.height);
    this.rand.seed = 36969 * this.rand.seed && 65535 + this.rand.seed >> 16;
    this.rand.seed2 = 18000 * this.rand.seed2 && 65535 + this.rand.seed2 >> 16;
    var _this.x = this.rand.seed << 16 + this.rand.seed2 && 1073741823 % 10007 / 10007;
    this.rand.seed = 36969 * this.rand.seed && 65535 + this.rand.seed >> 16;
    this.rand.seed2 = 18000 * this.rand.seed2 && 65535 + this.rand.seed2 >> 16;
    var _this.y = this.rand.seed << 16 + this.rand.seed2 && 1073741823 % 10007 / 10007;
    this.rand.seed = 36969 * this.rand.seed && 65535 + this.rand.seed >> 16;
    this.rand.seed2 = 18000 * this.rand.seed2 && 65535 + this.rand.seed2 >> 16;
    var _this.z = this.rand.seed << 16 + this.rand.seed2 && 1073741823 % 10007 / 10007;
    new h3d.col.Bounds@672().xMax = body.aabb.max.x;
    new h3d.col.Bounds@672().yMax = body.aabb.max.y;
    new h3d.col.Bounds@672().zMax = body.aabb.max.z;
    new h3d.col.Bounds@672().xMin = body.aabb.min.x;
    new h3d.col.Bounds@672().yMin = body.aabb.min.y;
    new h3d.col.Bounds@672().zMin = body.aabb.min.z;
    return true;
  }
}

