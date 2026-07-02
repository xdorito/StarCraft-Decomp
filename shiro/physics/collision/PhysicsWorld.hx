// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision._PhysicsWorld.$RayCastVisitor extends hl.Class {

  dynamic function __constructor__() {
    this.algoCtx = new shiro.physics.collision.narrowphase.AlgorithmContext@1998();
  }
}

class shiro.physics.collision._PhysicsWorld.$ShapeCastVisitor extends hl.Class {

  dynamic function __constructor__() {
    this.algoCtx = new shiro.physics.collision.narrowphase.AlgorithmContext@1998();
  }
}

class shiro.physics.collision._PhysicsWorld.$CollideVisitor extends hl.Class {

  dynamic function __constructor__() {
    this.algoCtx = new shiro.physics.collision.narrowphase.AlgorithmContext@1998();
  }
}

class shiro.physics.collision._PhysicsWorld.$BroadphaseVisitor extends hl.Class {

  dynamic function __constructor__() {}
}

class shiro.physics.collision._PhysicsWorld.$WorkerData extends hl.Class {

  dynamic function __constructor__(_: Int) {
    this.collector = new shiro.physics.collision.CollideCollector@1997();
    this.broadphaseVisitor = new shiro.physics.collision._PhysicsWorld.BroadphaseVisitor@35990();
    this.algoCtx = new shiro.physics.collision.narrowphase.AlgorithmContext@1998();
  }
}

class shiro.physics.collision.$PhysicsWorld extends hl.Class {

  dynamic function __constructor__(profiler: Int, _: shiro.physics.utils.Profiler) {
    this.enableThreading = false;
    this.workerCount = 4;
    this.profiler = profiler;
    this.bodies = new shiro.physics.container.PhysicsContainer_shiro_physics_collision_Body@1989(shiro.physics.collision.$Body, maxBodies);
    this.tree = new shiro.physics.collision.broadphase.AABBTree@1926(0, null);
    if (!this.enableThreading) {
      // alloc_array@333
      this.workersData = alloc_array([missing expr], 1);
      this.workersData[0] = new shiro.physics.collision._PhysicsWorld.WorkerData@35994(this.bodies.capacity);
    } else {
      // alloc_array@333
      this.workersData = alloc_array([missing expr], this.workerCount + 1);
      // get_maxBodiesPerWorker@11883
      while (this.workerCount > 0) {
        reg19++;
        this.workersData[0] = new shiro.physics.collision._PhysicsWorld.WorkerData@35994(this.get_maxBodiesPerWorker());
      }
      this.workersData[this.workerCount] = new shiro.physics.collision._PhysicsWorld.WorkerData@35994(this.bodies.capacity - this.get_maxBodiesPerWorker() * this.workerCount);
    }
  }
}

class shiro.physics.collision.PhysicsWorld {
  var bodies: shiro.physics.container.PhysicsContainer_shiro_physics_collision_Body;
  var tree: shiro.physics.collision.broadphase.AABBTree;
  var jobSystem: shiro.physics.utils.JobSystem;
  var workersData: other;
  var workerCount: Int;
  var enableThreading: Bool;
  var profiler: shiro.physics.utils.Profiler;
  var collideVisitor: shiro.physics.collision._PhysicsWorld.CollideVisitor;
  var collideCollector: shiro.physics.collision.CollideCollector;
  var shapeCastVisitor: shiro.physics.collision._PhysicsWorld.ShapeCastVisitor;
  var shapeCastCollector: shiro.physics.collision.ShapeCastCollector;
  var rayCastVisitor: shiro.physics.collision._PhysicsWorld.RayCastVisitor;
  var rayCastCollector: shiro.physics.collision.RayCastCollector;

  static function __constructor__(maxBodies: shiro.physics.collision.PhysicsWorld, profiler: Int, _: shiro.physics.utils.Profiler) {
    this.enableThreading = false;
    this.workerCount = 4;
    this.profiler = profiler;
    this.bodies = new shiro.physics.container.PhysicsContainer_shiro_physics_collision_Body@1989(shiro.physics.collision.$Body, maxBodies);
    this.tree = new shiro.physics.collision.broadphase.AABBTree@1926(0, null);
    if (!this.enableThreading) {
      // alloc_array@333
      this.workersData = alloc_array([missing expr], 1);
      this.workersData[0] = new shiro.physics.collision._PhysicsWorld.WorkerData@35994(this.bodies.capacity);
    } else {
      // alloc_array@333
      this.workersData = alloc_array([missing expr], this.workerCount + 1);
      // get_maxBodiesPerWorker@11883
      while (this.workerCount > 0) {
        reg19++;
        this.workersData[0] = new shiro.physics.collision._PhysicsWorld.WorkerData@35994(this.get_maxBodiesPerWorker());
      }
      this.workersData[this.workerCount] = new shiro.physics.collision._PhysicsWorld.WorkerData@35994(this.bodies.capacity - this.get_maxBodiesPerWorker() * this.workerCount);
    }
  }

  function get_maxBodiesPerWorker(): Int {
    // math_floor@619
    return math_floor(this.bodies.capacity / this.workerCount + 1);
  }

  function get_bodiesPerWorker(): Int {
    // math_floor@619
    return math_floor(this.bodies.length / this.workerCount + 1);
  }

  function set_workerCount(_: Int): Int {
    if (v != this.workerCount) {
      if (this.enableThreading) {
        // shutdown@12225
        this.jobSystem.shutdown();
        this.jobSystem = new shiro.physics.utils.JobSystem@1990(v);
        this.workerCount = v;
        if (!this.enableThreading) {
          // alloc_array@333
          this.workersData = alloc_array([missing expr], 1);
          this.workersData[0] = new shiro.physics.collision._PhysicsWorld.WorkerData@35994(this.bodies.capacity);
        } else {
          // alloc_array@333
          this.workersData = alloc_array([missing expr], this.workerCount + 1);
          // get_maxBodiesPerWorker@11883
          while (this.workerCount > 0) {
            reg15++;
            this.workersData[0] = new shiro.physics.collision._PhysicsWorld.WorkerData@35994(this.get_maxBodiesPerWorker());
          }
          this.workersData[this.workerCount] = new shiro.physics.collision._PhysicsWorld.WorkerData@35994(this.bodies.capacity - this.get_maxBodiesPerWorker() * this.workerCount);
        }
      }
    }
    return this.workerCount;
  }

  function set_enableThreading(_: Bool): Bool {
    if (v != this.enableThreading) {
      if (v) {
        this.jobSystem = new shiro.physics.utils.JobSystem@1990(this.workerCount);
      } else {
        // shutdown@12225
        this.jobSystem.shutdown();
        this.jobSystem = null;
      }
      this.enableThreading = v;
      if (!this.enableThreading) {
        // alloc_array@333
        this.workersData = alloc_array([missing expr], 1);
        this.workersData[0] = new shiro.physics.collision._PhysicsWorld.WorkerData@35994(this.bodies.capacity);
      } else {
        // alloc_array@333
        this.workersData = alloc_array([missing expr], this.workerCount + 1);
        // get_maxBodiesPerWorker@11883
        while (this.workerCount > 0) {
          reg16++;
          this.workersData[0] = new shiro.physics.collision._PhysicsWorld.WorkerData@35994(this.get_maxBodiesPerWorker());
        }
        this.workersData[this.workerCount] = new shiro.physics.collision._PhysicsWorld.WorkerData@35994(this.bodies.capacity - this.get_maxBodiesPerWorker() * this.workerCount);
      }
    }
    return this.enableThreading;
  }

  function addBody(_: shiro.physics.collision.Body): Int {
    // create@12231
    var id = this.bodies.create();
    // get@12233
    var body = this.bodies.get(id);
    // load@11804
    body.load(bodyToAdd);
    if (body.transformChanged) {
      body.transform._11 = 1 - body.rotation.value.y + body.rotation.value.y * body.rotation.value.y - body.rotation.value.z + body.rotation.value.z * body.rotation.value.z;
      body.transform._12 = body.rotation.value.x + body.rotation.value.x * body.rotation.value.y + body.rotation.value.z + body.rotation.value.z * body.rotation.value.w;
      body.transform._13 = body.rotation.value.x + body.rotation.value.x * body.rotation.value.z - body.rotation.value.y + body.rotation.value.y * body.rotation.value.w;
      body.transform._14 = 0;
      body.transform._21 = body.rotation.value.x + body.rotation.value.x * body.rotation.value.y - body.rotation.value.z + body.rotation.value.z * body.rotation.value.w;
      body.transform._22 = 1 - body.rotation.value.z + body.rotation.value.z * body.rotation.value.z - body.rotation.value.x + body.rotation.value.x * body.rotation.value.x;
      body.transform._23 = body.rotation.value.y + body.rotation.value.y * body.rotation.value.z + body.rotation.value.x + body.rotation.value.x * body.rotation.value.w;
      body.transform._24 = 0;
      body.transform._31 = body.rotation.value.x + body.rotation.value.x * body.rotation.value.z + body.rotation.value.y + body.rotation.value.y * body.rotation.value.w;
      body.transform._32 = body.rotation.value.y + body.rotation.value.y * body.rotation.value.z - body.rotation.value.x + body.rotation.value.x * body.rotation.value.w;
      body.transform._33 = 1 - body.rotation.value.x + body.rotation.value.x * body.rotation.value.x - body.rotation.value.y + body.rotation.value.y * body.rotation.value.y;
      body.transform._34 = 0;
      body.transform._41 = 0;
      body.transform._42 = 0;
      body.transform._43 = 0;
      body.transform._44 = 1;
      body.transform._11 = body.transform._11 + body.position.x * body.transform._14;
      body.transform._12 = body.transform._12 + body.position.y * body.transform._14;
      body.transform._13 = body.transform._13 + body.position.z * body.transform._14;
      body.transform._21 = body.transform._21 + body.position.x * body.transform._24;
      body.transform._22 = body.transform._22 + body.position.y * body.transform._24;
      body.transform._23 = body.transform._23 + body.position.z * body.transform._24;
      body.transform._31 = body.transform._31 + body.position.x * body.transform._34;
      body.transform._32 = body.transform._32 + body.position.y * body.transform._34;
      body.transform._33 = body.transform._33 + body.position.z * body.transform._34;
      body.transform._41 = body.transform._41 + body.position.x * body.transform._44;
      body.transform._42 = body.transform._42 + body.position.y * body.transform._44;
      body.transform._43 = body.transform._43 + body.position.z * body.transform._44;
    }
    // allocNode@12064
    if (0 <= this.tree.allocNode()) {
      // atomic_load32@31213
      if (atomic_load32(this.tree.nodes._length) > this.tree.allocNode()) {
      }
    }
    this.tree.nodes.container[this.tree.allocNode()].aabb.min.x = body.transform._41 + body.transform._11 * body.shape.<field2>().max.x * body.scale.x + body.transform._21 * body.shape.<field2>().max.y * body.scale.y + body.transform._31 * body.shape.<field2>().max.z * body.scale.z - body.transform._41 + reg48 + reg62 + reg76 - body.transform._41 + body.transform._11 * body.shape.<field2>().max.x * body.scale.x + body.transform._21 * body.shape.<field2>().max.y * body.scale.y + body.transform._31 * body.shape.<field2>().max.z * body.scale.z * this.tree.aabbInflate * 0.5;
    this.tree.nodes.container[this.tree.allocNode()].aabb.min.y = body.transform._42 + body.transform._12 * body.shape.<field2>().max.x * body.scale.x + body.transform._22 * body.shape.<field2>().max.y * body.scale.y + body.transform._32 * body.shape.<field2>().max.z * body.scale.z - body.transform._42 + reg49 + reg63 + reg77 - body.transform._42 + body.transform._12 * body.shape.<field2>().max.x * body.scale.x + body.transform._22 * body.shape.<field2>().max.y * body.scale.y + body.transform._32 * body.shape.<field2>().max.z * body.scale.z * this.tree.aabbInflate * 0.5;
    this.tree.nodes.container[this.tree.allocNode()].aabb.min.z = body.transform._43 + body.transform._13 * body.shape.<field2>().max.x * body.scale.x + body.transform._23 * body.shape.<field2>().max.y * body.scale.y + body.transform._33 * body.shape.<field2>().max.z * body.scale.z - body.transform._43 + reg50 + reg64 + reg78 - body.transform._43 + body.transform._13 * body.shape.<field2>().max.x * body.scale.x + body.transform._23 * body.shape.<field2>().max.y * body.scale.y + body.transform._33 * body.shape.<field2>().max.z * body.scale.z * this.tree.aabbInflate * 0.5;
    this.tree.nodes.container[this.tree.allocNode()].aabb.max.x = body.transform._41 + reg48 + reg62 + reg76 + body.transform._41 + reg48 + reg62 + reg76 - body.transform._41 + body.transform._11 * body.shape.<field2>().max.x * body.scale.x + body.transform._21 * body.shape.<field2>().max.y * body.scale.y + body.transform._31 * body.shape.<field2>().max.z * body.scale.z * this.tree.aabbInflate * 0.5;
    this.tree.nodes.container[this.tree.allocNode()].aabb.max.y = body.transform._42 + reg49 + reg63 + reg77 + body.transform._42 + reg49 + reg63 + reg77 - body.transform._42 + body.transform._12 * body.shape.<field2>().max.x * body.scale.x + body.transform._22 * body.shape.<field2>().max.y * body.scale.y + body.transform._32 * body.shape.<field2>().max.z * body.scale.z * this.tree.aabbInflate * 0.5;
    this.tree.nodes.container[this.tree.allocNode()].aabb.max.z = body.transform._43 + reg50 + reg64 + reg78 + body.transform._43 + reg50 + reg64 + reg78 - body.transform._43 + body.transform._13 * body.shape.<field2>().max.x * body.scale.x + body.transform._23 * body.shape.<field2>().max.y * body.scale.y + body.transform._33 * body.shape.<field2>().max.z * body.scale.z * this.tree.aabbInflate * 0.5;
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
    this.tree.nodes.container[this.tree.allocNode()].bodyID = id;
    body.nodeID = this.tree.allocNode();
    return id;
  }

  function getBody(_: Int): shiro.physics.collision.Body {
    // get@12233
    return this.bodies.get(id);
  }

  function removeBody(_: Int) {
    // get@12233
    var body = this.bodies.get(id);
    // removeBody@12067
    this.tree.removeBody(body.nodeID);
    body.userData = null;
    body.shape = null;
    // remove@12232
    this.bodies.remove(id);
  }

  function collide(scale: shiro.physics.collision.shapes.Shape, transform: other, callback: other, collisionMask: Function, mode: other, _: other) {
    collisionMask = if (collisionMask == null) {
      -1;
    } else {
      collisionMask;
    };
    if (mode == null) {
    }
    if (this.collideVisitor == null) {
      this.collideVisitor = new shiro.physics.collision._PhysicsWorld.CollideVisitor@1993();
      this.collideCollector = new shiro.physics.collision.CollideCollector@1997();
    }
    // init@11981
    this.collideCollector.init(340282347000000000000000000000000000000, [unknown enum variant]);
    // init@12212
    init(this.collideVisitor, shape, scale, transform, this, this.collideCollector, collisionMask);
    // walkTree_shiro_physics_collision__PhysicsWorld_CollideVisitor@12054
    this.tree.walkTree_shiro_physics_collision__PhysicsWorld_CollideVisitor(this.collideVisitor);
    // atomic_load32@31213
    while (atomic_load32(this.collideCollector.results._length) > 0) {
      reg20++;
      if (0 <= 0) {
        // atomic_load32@31213
        if (atomic_load32(this.collideCollector.results._length) > 0) {
        }
      }
      if (this.collideCollector.ids.length <= 0) {
      }
    }
  }

  function shapecast(callback: other, maxFraction: Function, collisionMask: other, mode: other, _: other) {
    maxFraction = if (maxFraction == null) {
      340282347000000000000000000000000000000;
    } else {
      maxFraction;
    };
    collisionMask = if (collisionMask == null) {
      -1;
    } else {
      collisionMask;
    };
    if (mode == null) {
    }
    if (this.shapeCastVisitor == null) {
      this.shapeCastVisitor = new shiro.physics.collision._PhysicsWorld.ShapeCastVisitor@2031();
      this.shapeCastCollector = new shiro.physics.collision.ShapeCastCollector@2016();
    }
    // init@11955
    this.shapeCastCollector.init(maxFraction, [unknown enum variant]);
    // init@12208
    init(this.shapeCastVisitor, shapeCast, this, this.shapeCastCollector, collisionMask);
    // walkTree_shiro_physics_collision__PhysicsWorld_ShapeCastVisitor@12056
    this.tree.walkTree_shiro_physics_collision__PhysicsWorld_ShapeCastVisitor(this.shapeCastVisitor);
    // atomic_load32@31213
    while (atomic_load32(this.shapeCastCollector.results._length) > 0) {
      reg18++;
      if (0 <= 0) {
        // atomic_load32@31213
        if (atomic_load32(this.shapeCastCollector.results._length) > 0) {
        }
      }
      if (this.shapeCastCollector.ids.length <= 0) {
      }
    }
  }

  function raycast(callback: other, maxFraction: Function, collisionMask: other, mode: other, _: other) {
    maxFraction = if (maxFraction == null) {
      340282347000000000000000000000000000000;
    } else {
      maxFraction;
    };
    collisionMask = if (collisionMask == null) {
      -1;
    } else {
      collisionMask;
    };
    if (mode == null) {
    }
    if (this.rayCastVisitor == null) {
      this.rayCastVisitor = new shiro.physics.collision._PhysicsWorld.RayCastVisitor@2032();
      this.rayCastCollector = new shiro.physics.collision.RayCastCollector@2021();
    }
    // init@11901
    this.rayCastCollector.init(maxFraction, [unknown enum variant]);
    // init@11928
    init(this.rayCastVisitor, ray, this, this.rayCastCollector, collisionMask);
    // walkTree_shiro_physics_collision__PhysicsWorld_RayCastVisitor@12057
    this.tree.walkTree_shiro_physics_collision__PhysicsWorld_RayCastVisitor(this.rayCastVisitor);
    // atomic_load32@31213
    while (atomic_load32(this.rayCastCollector.results._length) > 0) {
      reg18++;
      if (0 <= 0) {
        // atomic_load32@31213
        if (atomic_load32(this.rayCastCollector.results._length) > 0) {
        }
      }
      if (this.rayCastCollector.ids.length <= 0) {
      }
    }
  }

  function update() {
    while (this.bodies.length > 0) {
      reg5++;
      var b = this.bodies.container[0];
      if (b.motionType == [unknown enum variant]) {
        continue;
      }
      if (b.transformChanged) {
        b.transform._11 = 1 - b.rotation.value.y + b.rotation.value.y * b.rotation.value.y - b.rotation.value.z + b.rotation.value.z * b.rotation.value.z;
        b.transform._12 = b.rotation.value.x + b.rotation.value.x * b.rotation.value.y + b.rotation.value.z + b.rotation.value.z * b.rotation.value.w;
        b.transform._13 = b.rotation.value.x + b.rotation.value.x * b.rotation.value.z - b.rotation.value.y + b.rotation.value.y * b.rotation.value.w;
        b.transform._14 = 0;
        b.transform._21 = b.rotation.value.x + b.rotation.value.x * b.rotation.value.y - b.rotation.value.z + b.rotation.value.z * b.rotation.value.w;
        b.transform._22 = 1 - b.rotation.value.z + b.rotation.value.z * b.rotation.value.z - b.rotation.value.x + b.rotation.value.x * b.rotation.value.x;
        b.transform._23 = b.rotation.value.y + b.rotation.value.y * b.rotation.value.z + b.rotation.value.x + b.rotation.value.x * b.rotation.value.w;
        b.transform._24 = 0;
        b.transform._31 = b.rotation.value.x + b.rotation.value.x * b.rotation.value.z + b.rotation.value.y + b.rotation.value.y * b.rotation.value.w;
        b.transform._32 = b.rotation.value.y + b.rotation.value.y * b.rotation.value.z - b.rotation.value.x + b.rotation.value.x * b.rotation.value.w;
        b.transform._33 = 1 - b.rotation.value.x + b.rotation.value.x * b.rotation.value.x - b.rotation.value.y + b.rotation.value.y * b.rotation.value.y;
        b.transform._34 = 0;
        b.transform._41 = 0;
        b.transform._42 = 0;
        b.transform._43 = 0;
        b.transform._44 = 1;
        b.transform._11 = b.transform._11 + b.position.x * b.transform._14;
        b.transform._12 = b.transform._12 + b.position.y * b.transform._14;
        b.transform._13 = b.transform._13 + b.position.z * b.transform._14;
        b.transform._21 = b.transform._21 + b.position.x * b.transform._24;
        b.transform._22 = b.transform._22 + b.position.y * b.transform._24;
        b.transform._23 = b.transform._23 + b.position.z * b.transform._24;
        b.transform._31 = b.transform._31 + b.position.x * b.transform._34;
        b.transform._32 = b.transform._32 + b.position.y * b.transform._34;
        b.transform._33 = b.transform._33 + b.position.z * b.transform._34;
        b.transform._41 = b.transform._41 + b.position.x * b.transform._44;
        b.transform._42 = b.transform._42 + b.position.y * b.transform._44;
        b.transform._43 = b.transform._43 + b.position.z * b.transform._44;
      }
      var aabb = new shiro.physics.collision.AABB@1919(new shiro.physics.math.Vec3Impl@1637(b.shape.<field2>().min.x * b.scale.x, b.shape.<field2>().min.y * b.scale.y, b.shape.<field2>().min.z * b.scale.z), new shiro.physics.math.Vec3Impl@1637(b.shape.<field2>().max.x * b.scale.x, b.shape.<field2>().max.y * b.scale.y, b.shape.<field2>().max.z * b.scale.z));
      aabb.min.x = b.transform._41;
      aabb.min.y = b.transform._42;
      aabb.min.z = b.transform._43;
      aabb.max.x = b.transform._41;
      aabb.max.y = b.transform._42;
      aabb.max.z = b.transform._43;
      aabb.min.x = aabb.min.x + b.transform._11 * aabb.max.x;
      aabb.min.y = aabb.min.y + b.transform._12 * aabb.max.x;
      aabb.min.z = aabb.min.z + b.transform._13 * aabb.max.x;
      aabb.max.x = aabb.max.x + reg56;
      aabb.max.y = aabb.max.y + reg57;
      aabb.max.z = aabb.max.z + reg58;
      aabb.min.x = aabb.min.x + b.transform._21 * aabb.max.y;
      aabb.min.y = aabb.min.y + b.transform._22 * aabb.max.y;
      aabb.min.z = aabb.min.z + b.transform._23 * aabb.max.y;
      aabb.max.x = aabb.max.x + reg63;
      aabb.max.y = aabb.max.y + reg64;
      aabb.max.z = aabb.max.z + reg65;
      aabb.min.x = aabb.min.x + b.transform._31 * aabb.max.z;
      aabb.min.y = aabb.min.y + b.transform._32 * aabb.max.z;
      aabb.min.z = aabb.min.z + b.transform._33 * aabb.max.z;
      aabb.max.x = aabb.max.x + reg67;
      aabb.max.y = aabb.max.y + reg68;
      aabb.max.z = aabb.max.z + reg69;
      if (0 <= b.nodeID) {
        // atomic_load32@31213
        if (atomic_load32(this.tree.nodes._length) > b.nodeID) {
        }
      }
      // isLeaf@41335
      if (0 <= b.nodeID) {
        // atomic_load32@31213
        if (atomic_load32(this.tree.nodes._length) > b.nodeID) {
        }
      }
      if (0 <= this.tree.nodes.container[b.nodeID].height) {
      }
      if (0 <= b.nodeID) {
        // atomic_load32@31213
        if (atomic_load32(this.tree.nodes._length) > b.nodeID) {
        }
      }
      if (aabb.max.z > this.tree.nodes.container[b.nodeID].aabb.max.z) {
        // removeLeafNode@12070
        this.tree.removeLeafNode(b.nodeID);
        if (0 <= b.nodeID) {
          // atomic_load32@31213
          if (atomic_load32(this.tree.nodes._length) > b.nodeID) {
          }
        }
        this.tree.nodes.container[b.nodeID].aabb = aabb;
        this.tree.nodes.container[b.nodeID].aabb.min.x = aabb.min.x - aabb.max.x - aabb.min.x * this.tree.aabbInflate * 0.5;
        this.tree.nodes.container[b.nodeID].aabb.min.y = aabb.min.y - aabb.max.y - aabb.min.y * this.tree.aabbInflate * 0.5;
        this.tree.nodes.container[b.nodeID].aabb.min.z = aabb.min.z - aabb.max.z - aabb.min.z * this.tree.aabbInflate * 0.5;
        this.tree.nodes.container[b.nodeID].aabb.max.x = aabb.max.x + aabb.max.x - aabb.min.x * this.tree.aabbInflate * 0.5;
        this.tree.nodes.container[b.nodeID].aabb.max.y = aabb.max.y + aabb.max.y - aabb.min.y * this.tree.aabbInflate * 0.5;
        this.tree.nodes.container[b.nodeID].aabb.max.z = aabb.max.z + aabb.max.z - aabb.min.z * this.tree.aabbInflate * 0.5;
        if (0 <= b.nodeID) {
          // atomic_load32@31213
          if (atomic_load32(this.tree.nodes._length) > b.nodeID) {
          }
        }
        // insertLeafNode@12069
        this.tree.insertLeafNode(b.nodeID);
      }
    }
  }

  function findCollisionsByPair(_: Function) {
    // findCollisions@11898
    this.findCollisions();
    while (this.workersData.length > 0) {
      var w = this.workersData[0];
      0++;
      // alloc_bytes@14396
      // allocI32@53
      while (w.collector.body1Infos.length > 0) {
        if (w.collector.body1Infos.length <= 0) {
        }
        0++;
        while (w.collector.body1Infos.array[0].start > 0) {
          0++;
          // push@302
        }
      }
      // atomic_load32@31213
      while (atomic_load32(w.collector.results._length) > w.collector.body1Infos.array[0].start) {
        w.collector.body1Infos.array[0].start++;
        // push@302
      }
      // atomic_load32@31213
      if (atomic_load32(w.collector.results._length) > 0) {
        // atomic_load32@31213
        if (allocI32(alloc_bytes(0), 0).length <= 0) {
        }
        if (w.collector.ids.length <= 0) {
        }
        while (atomic_load32(w.collector.results._length) > 1) {
          reg26++;
          if (allocI32(alloc_bytes(0), 0).length <= 1) {
          }
          if (w.collector.ids.length <= 1) {
          }
          if (allocI32(alloc_bytes(0), 0).bytes[0 << 2] == allocI32(alloc_bytes(0), 0).bytes[1 << 2]) {
          }
          if (w.collector.ids.bytes[1 << 2] != w.collector.ids.bytes[0 << 2]) {
            callback(w.collector.results, 0, 1 - 0, allocI32(alloc_bytes(0), 0).bytes[0 << 2], w.collector.ids.bytes[0 << 2]);
          }
        }
        callback(w.collector.results, 1, reg25 - 1, allocI32(alloc_bytes(0), 0).bytes[1 << 2], w.collector.ids.bytes[1 << 2]);
      }
    }
  }

  function mark(_: <none>) {}

  function initWorkerData() {
    var bodyCount = this.bodies.capacity;
    if (!this.enableThreading) {
      // alloc_array@333
      this.workersData = alloc_array([missing expr], 1);
      this.workersData[0] = new shiro.physics.collision._PhysicsWorld.WorkerData@35994(bodyCount);
    } else {
      // alloc_array@333
      this.workersData = alloc_array([missing expr], this.workerCount + 1);
      // get_maxBodiesPerWorker@11883
      var maxBodiesPerWorker = this.get_maxBodiesPerWorker();
      while (this.workerCount > 0) {
        var i = 0;
        i++;
        this.workersData[i] = new shiro.physics.collision._PhysicsWorld.WorkerData@35994(maxBodiesPerWorker);
      }
      this.workersData[this.workerCount] = new shiro.physics.collision._PhysicsWorld.WorkerData@35994(bodyCount - maxBodiesPerWorker * this.workerCount);
    }
  }

  function jobFindCollisions(start: Int, end: Int, _: Int) {
    var visitor = this.workersData[workerID].broadphaseVisitor;
    while (end > start) {
      var i = start;
      i++;
      // at@12234
      var b = this.bodies.at(i);
      if (b.motionType != [unknown enum variant]) {
        continue;
      }
      var collector = this.workersData[workerID].collector;
      // atomic_load32@31213
      // push@64
      // getTreeNode@12072
      // closure : processPair@11899
      // init@12218
      visitor.init(this.tree.getTreeNode(b.nodeID), this.processPair, workerID);
      // walkTree_shiro_physics_collision__PhysicsWorld_BroadphaseVisitor@12053
      this.tree.walkTree_shiro_physics_collision__PhysicsWorld_BroadphaseVisitor(visitor);
    }
  }

  function findCollisions() {
    while (this.workersData.length > 0) {
      var w = this.workersData[0];
      0++;
      // reset@12217
      w.reset();
    }
    if (this.enableThreading) {
      // get_bodiesPerWorker@11884
      var bodiesPerWorker = reg1.get_bodiesPerWorker();
      w = 0;
      while (this.workerCount > w) {
        w++;
        // closure capture
        <construct0>().0 = bodiesPerWorker;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@41338
        // runJob@12223
        this.jobSystem.runJob((wid: other, _: Int) -> {
          // jobFindCollisions@11897
          wid.1.jobFindCollisions(reg1, wid.0 * reg1, wid.0 * reg1 + 1);
        });
      }
      // jobFindCollisions@11897
      reg1.jobFindCollisions(this.workerCount, bodiesPerWorker * this.workerCount, this.bodies.length);
      // waitForJob@12224
      this.jobSystem.waitForJob();
    } else {
      // jobFindCollisions@11897
      reg1.jobFindCollisions(0, 0, this.bodies.length);
    }
  }

  function processPair(b2: Int, workerID: Int, _: Int) {
    var collector = this.workersData[workerID].collector;
    var algoCtx = this.workersData[workerID].algoCtx;
    // get@12233
    var body1 = this.bodies.get(b1);
    // get@12233
    var body2 = this.bodies.get(b2);
    if (b1 <= b2) {
    }
    if (body2.motionType != [unknown enum variant]) {
      if (body1.collisionGroup && body2.collisionMask != 0) {
      }
    }
    var shouldCollide = if (body2.collisionGroup && body1.collisionMask != 0) {
      true;
    } else {
      false;
    };
    if (shouldCollide) {
      collector.curId = b2;
      if (collector.mode == [unknown enum variant]) {
        collector.curMaxFraction = collector.maxFraction;
      }
      if (body1.transformChanged) {
        body1.transform._11 = 1 - body1.rotation.value.y + body1.rotation.value.y * body1.rotation.value.y - body1.rotation.value.z + body1.rotation.value.z * body1.rotation.value.z;
        body1.transform._12 = body1.rotation.value.x + body1.rotation.value.x * body1.rotation.value.y + body1.rotation.value.z + body1.rotation.value.z * body1.rotation.value.w;
        body1.transform._13 = body1.rotation.value.x + body1.rotation.value.x * body1.rotation.value.z - body1.rotation.value.y + body1.rotation.value.y * body1.rotation.value.w;
        body1.transform._14 = 0;
        body1.transform._21 = body1.rotation.value.x + body1.rotation.value.x * body1.rotation.value.y - body1.rotation.value.z + body1.rotation.value.z * body1.rotation.value.w;
        body1.transform._22 = 1 - body1.rotation.value.z + body1.rotation.value.z * body1.rotation.value.z - body1.rotation.value.x + body1.rotation.value.x * body1.rotation.value.x;
        body1.transform._23 = body1.rotation.value.y + body1.rotation.value.y * body1.rotation.value.z + body1.rotation.value.x + body1.rotation.value.x * body1.rotation.value.w;
        body1.transform._24 = 0;
        body1.transform._31 = body1.rotation.value.x + body1.rotation.value.x * body1.rotation.value.z + body1.rotation.value.y + body1.rotation.value.y * body1.rotation.value.w;
        body1.transform._32 = body1.rotation.value.y + body1.rotation.value.y * body1.rotation.value.z - body1.rotation.value.x + body1.rotation.value.x * body1.rotation.value.w;
        body1.transform._33 = 1 - body1.rotation.value.x + body1.rotation.value.x * body1.rotation.value.x - body1.rotation.value.y + body1.rotation.value.y * body1.rotation.value.y;
        body1.transform._34 = 0;
        body1.transform._41 = 0;
        body1.transform._42 = 0;
        body1.transform._43 = 0;
        body1.transform._44 = 1;
        body1.transform._11 = body1.transform._11 + body1.position.x * body1.transform._14;
        body1.transform._12 = body1.transform._12 + body1.position.y * body1.transform._14;
        body1.transform._13 = body1.transform._13 + body1.position.z * body1.transform._14;
        body1.transform._21 = body1.transform._21 + body1.position.x * body1.transform._24;
        body1.transform._22 = body1.transform._22 + body1.position.y * body1.transform._24;
        body1.transform._23 = body1.transform._23 + body1.position.z * body1.transform._24;
        body1.transform._31 = body1.transform._31 + body1.position.x * body1.transform._34;
        body1.transform._32 = body1.transform._32 + body1.position.y * body1.transform._34;
        body1.transform._33 = body1.transform._33 + body1.position.z * body1.transform._34;
        body1.transform._41 = body1.transform._41 + body1.position.x * body1.transform._44;
        body1.transform._42 = body1.transform._42 + body1.position.y * body1.transform._44;
        body1.transform._43 = body1.transform._43 + body1.position.z * body1.transform._44;
      }
      if (body2.transformChanged) {
        body2.transform._11 = 1 - body2.rotation.value.y + body2.rotation.value.y * body2.rotation.value.y - body2.rotation.value.z + body2.rotation.value.z * body2.rotation.value.z;
        body2.transform._12 = body2.rotation.value.x + body2.rotation.value.x * body2.rotation.value.y + body2.rotation.value.z + body2.rotation.value.z * body2.rotation.value.w;
        body2.transform._13 = body2.rotation.value.x + body2.rotation.value.x * body2.rotation.value.z - body2.rotation.value.y + body2.rotation.value.y * body2.rotation.value.w;
        body2.transform._14 = 0;
        body2.transform._21 = body2.rotation.value.x + body2.rotation.value.x * body2.rotation.value.y - body2.rotation.value.z + body2.rotation.value.z * body2.rotation.value.w;
        body2.transform._22 = 1 - body2.rotation.value.z + body2.rotation.value.z * body2.rotation.value.z - body2.rotation.value.x + body2.rotation.value.x * body2.rotation.value.x;
        body2.transform._23 = body2.rotation.value.y + body2.rotation.value.y * body2.rotation.value.z + body2.rotation.value.x + body2.rotation.value.x * body2.rotation.value.w;
        body2.transform._24 = 0;
        body2.transform._31 = body2.rotation.value.x + body2.rotation.value.x * body2.rotation.value.z + body2.rotation.value.y + body2.rotation.value.y * body2.rotation.value.w;
        body2.transform._32 = body2.rotation.value.y + body2.rotation.value.y * body2.rotation.value.z - body2.rotation.value.x + body2.rotation.value.x * body2.rotation.value.w;
        body2.transform._33 = 1 - body2.rotation.value.x + body2.rotation.value.x * body2.rotation.value.x - body2.rotation.value.y + body2.rotation.value.y * body2.rotation.value.y;
        body2.transform._34 = 0;
        body2.transform._41 = 0;
        body2.transform._42 = 0;
        body2.transform._43 = 0;
        body2.transform._44 = 1;
        body2.transform._11 = body2.transform._11 + body2.position.x * body2.transform._14;
        body2.transform._12 = body2.transform._12 + body2.position.y * body2.transform._14;
        body2.transform._13 = body2.transform._13 + body2.position.z * body2.transform._14;
        body2.transform._21 = body2.transform._21 + body2.position.x * body2.transform._24;
        body2.transform._22 = body2.transform._22 + body2.position.y * body2.transform._24;
        body2.transform._23 = body2.transform._23 + body2.position.z * body2.transform._24;
        body2.transform._31 = body2.transform._31 + body2.position.x * body2.transform._34;
        body2.transform._32 = body2.transform._32 + body2.position.y * body2.transform._34;
        body2.transform._33 = body2.transform._33 + body2.position.z * body2.transform._34;
        body2.transform._41 = body2.transform._41 + body2.position.x * body2.transform._44;
        body2.transform._42 = body2.transform._42 + body2.position.y * body2.transform._44;
        body2.transform._43 = body2.transform._43 + body2.position.z * body2.transform._44;
      }
      if (algoCtx.collisionMatrix.length <= body1.shape.shapeType) {
      }
      if (null.array[body1.shape.shapeType].length <= body2.shape.shapeType) {
      }
      if (null.array[body1.shape.shapeType].array[body2.shape.shapeType] == null) {
        // toString@41337
        // __add__@21
        // __add__@21
        // toString@41337
        // __add__@21
        // thrown@23
        throw thrown("Can't collide between " + toString(body1.shape.shapeType) + " + " + toString(body2.shape.shapeType))
      }
      collector.curId = -1;
      if (collector.mode == [unknown enum variant]) {
        collector.curMaxFraction = collector.maxFraction;
      }
    }
  }
}

class shiro.physics.collision._PhysicsWorld.CollideVisitor extends shiro.physics.collision.broadphase.TreeVisitor {
  var shape: shiro.physics.collision.shapes.Shape;
  var scale: other;
  var transform: other;
  var world: shiro.physics.collision.PhysicsWorld;
  var collector: shiro.physics.collision.CollideCollector;
  var collisionMask: Int;
  var algoCtx: shiro.physics.collision.narrowphase.AlgorithmContext;
  var shapeAABB: other;

  static function __constructor__(_: shiro.physics.collision._PhysicsWorld.CollideVisitor) {
    this.algoCtx = new shiro.physics.collision.narrowphase.AlgorithmContext@1998();
  }

  function init(scale: shiro.physics.collision.shapes.Shape, transform: other, world: other, collector: shiro.physics.collision.PhysicsWorld, collisionMask: shiro.physics.collision.CollideCollector, _: Int) {
    this.shape = shape;
    this.scale = scale;
    this.transform = transform;
    this.world = world;
    this.collector = collector;
    this.collisionMask = collisionMask;
    shape.<field3>(this.shapeAABB);
    this.shapeAABB.min.x = transform._41;
    this.shapeAABB.min.y = transform._42;
    this.shapeAABB.min.z = transform._43;
    this.shapeAABB.max.x = transform._41;
    this.shapeAABB.max.y = transform._42;
    this.shapeAABB.max.z = transform._43;
    this.shapeAABB.min.x = this.shapeAABB.min.x + transform._11 * this.shapeAABB.max.x;
    this.shapeAABB.min.y = this.shapeAABB.min.y + transform._12 * this.shapeAABB.max.x;
    this.shapeAABB.min.z = this.shapeAABB.min.z + transform._13 * this.shapeAABB.max.x;
    this.shapeAABB.max.x = this.shapeAABB.max.x + reg35;
    this.shapeAABB.max.y = this.shapeAABB.max.y + reg36;
    this.shapeAABB.max.z = this.shapeAABB.max.z + reg37;
    this.shapeAABB.min.x = this.shapeAABB.min.x + transform._21 * this.shapeAABB.max.y;
    this.shapeAABB.min.y = this.shapeAABB.min.y + transform._22 * this.shapeAABB.max.y;
    this.shapeAABB.min.z = this.shapeAABB.min.z + transform._23 * this.shapeAABB.max.y;
    this.shapeAABB.max.x = this.shapeAABB.max.x + reg42;
    this.shapeAABB.max.y = this.shapeAABB.max.y + reg43;
    this.shapeAABB.max.z = this.shapeAABB.max.z + reg44;
    this.shapeAABB.min.x = this.shapeAABB.min.x + transform._31 * this.shapeAABB.max.z;
    this.shapeAABB.min.y = this.shapeAABB.min.y + transform._32 * this.shapeAABB.max.z;
    this.shapeAABB.min.z = this.shapeAABB.min.z + transform._33 * this.shapeAABB.max.z;
    this.shapeAABB.max.x = this.shapeAABB.max.x + reg46;
    this.shapeAABB.max.y = this.shapeAABB.max.y + reg47;
    this.shapeAABB.max.z = this.shapeAABB.max.z + reg48;
  }

  function visitNode(_: other): Bool {
    if (node.aabb.min.x <= this.shapeAABB.max.x) {
      if (node.aabb.min.y <= this.shapeAABB.max.y) {
        if (node.aabb.min.z <= this.shapeAABB.max.z) {
          if (this.shapeAABB.min.x <= node.aabb.max.x) {
            if (this.shapeAABB.min.y <= node.aabb.max.y) {
            }
          }
        }
      }
    }
    if (this.shapeAABB.min.z <= node.aabb.max.z) {
    }
    return !true;
  }

  function visitBody(_: other): Bool {
    var id = node.bodyID;
    // get@12233
    var body = this.world.bodies.get(id);
    if (body.collisionGroup && this.collisionMask != 0) {
      if (node.aabb.min.x <= this.shapeAABB.max.x) {
        if (node.aabb.min.y <= this.shapeAABB.max.y) {
          if (node.aabb.min.z <= this.shapeAABB.max.z) {
            if (this.shapeAABB.min.x <= node.aabb.max.x) {
              if (this.shapeAABB.min.y <= node.aabb.max.y) {
              }
            }
          }
        }
      }
      if (this.shapeAABB.min.z <= node.aabb.max.z) {
      }
    }
    if (false) {
      this.collector.curId = id;
      if (this.collector.mode == [unknown enum variant]) {
        this.collector.curMaxFraction = this.collector.maxFraction;
      }
      if (body.transformChanged) {
        body.transform._11 = 1 - body.rotation.value.y + body.rotation.value.y * body.rotation.value.y - body.rotation.value.z + body.rotation.value.z * body.rotation.value.z;
        body.transform._12 = body.rotation.value.x + body.rotation.value.x * body.rotation.value.y + body.rotation.value.z + body.rotation.value.z * body.rotation.value.w;
        body.transform._13 = body.rotation.value.x + body.rotation.value.x * body.rotation.value.z - body.rotation.value.y + body.rotation.value.y * body.rotation.value.w;
        body.transform._14 = 0;
        body.transform._21 = body.rotation.value.x + body.rotation.value.x * body.rotation.value.y - body.rotation.value.z + body.rotation.value.z * body.rotation.value.w;
        body.transform._22 = 1 - body.rotation.value.z + body.rotation.value.z * body.rotation.value.z - body.rotation.value.x + body.rotation.value.x * body.rotation.value.x;
        body.transform._23 = body.rotation.value.y + body.rotation.value.y * body.rotation.value.z + body.rotation.value.x + body.rotation.value.x * body.rotation.value.w;
        body.transform._24 = 0;
        body.transform._31 = body.rotation.value.x + body.rotation.value.x * body.rotation.value.z + body.rotation.value.y + body.rotation.value.y * body.rotation.value.w;
        body.transform._32 = body.rotation.value.y + body.rotation.value.y * body.rotation.value.z - body.rotation.value.x + body.rotation.value.x * body.rotation.value.w;
        body.transform._33 = 1 - body.rotation.value.x + body.rotation.value.x * body.rotation.value.x - body.rotation.value.y + body.rotation.value.y * body.rotation.value.y;
        body.transform._34 = 0;
        body.transform._41 = 0;
        body.transform._42 = 0;
        body.transform._43 = 0;
        body.transform._44 = 1;
        body.transform._11 = body.transform._11 + body.position.x * body.transform._14;
        body.transform._12 = body.transform._12 + body.position.y * body.transform._14;
        body.transform._13 = body.transform._13 + body.position.z * body.transform._14;
        body.transform._21 = body.transform._21 + body.position.x * body.transform._24;
        body.transform._22 = body.transform._22 + body.position.y * body.transform._24;
        body.transform._23 = body.transform._23 + body.position.z * body.transform._24;
        body.transform._31 = body.transform._31 + body.position.x * body.transform._34;
        body.transform._32 = body.transform._32 + body.position.y * body.transform._34;
        body.transform._33 = body.transform._33 + body.position.z * body.transform._34;
        body.transform._41 = body.transform._41 + body.position.x * body.transform._44;
        body.transform._42 = body.transform._42 + body.position.y * body.transform._44;
        body.transform._43 = body.transform._43 + body.position.z * body.transform._44;
      }
      if (this.algoCtx.collisionMatrix.length <= this.shape.shapeType) {
      }
      if (null.array[this.shape.shapeType].length <= body.shape.shapeType) {
      }
      if (null.array[this.shape.shapeType].array[body.shape.shapeType] == null) {
        // toString@41337
        // __add__@21
        // __add__@21
        // toString@41337
        // __add__@21
        // thrown@23
        throw thrown("Can't collide between " + toString(this.shape.shapeType) + " + " + toString(body.shape.shapeType))
      }
      this.collector.curId = -1;
      if (this.collector.mode == [unknown enum variant]) {
        this.collector.curMaxFraction = this.collector.maxFraction;
      }
    }
    return this.collector.canAddHit;
  }
}

class shiro.physics.collision._PhysicsWorld.ShapeCastVisitor extends shiro.physics.collision.broadphase.TreeVisitor {
  var shapeCast: other;
  var collisionMask: Int;
  var collector: shiro.physics.collision.ShapeCastCollector;
  var world: shiro.physics.collision.PhysicsWorld;
  var algoCtx: shiro.physics.collision.narrowphase.AlgorithmContext;
  var ray: other;
  var halfExtent: other;
  var aabb: other;

  static function __constructor__(_: shiro.physics.collision._PhysicsWorld.ShapeCastVisitor) {
    this.algoCtx = new shiro.physics.collision.narrowphase.AlgorithmContext@1998();
  }

  function init(world: other, collector: shiro.physics.collision.PhysicsWorld, collisionMask: shiro.physics.collision.ShapeCastCollector, _: Int) {
    this.shapeCast = shapeCast;
    this.collisionMask = collisionMask;
    this.collector = collector;
    this.world = world;
    shapeCast.shape.<field3>(this.aabb);
    this.aabb.min.x = shapeCast.transform._41;
    this.aabb.min.y = shapeCast.transform._42;
    this.aabb.min.z = shapeCast.transform._43;
    this.aabb.max.x = shapeCast.transform._41;
    this.aabb.max.y = shapeCast.transform._42;
    this.aabb.max.z = shapeCast.transform._43;
    this.aabb.min.x = this.aabb.min.x + shapeCast.transform._11 * this.aabb.max.x;
    this.aabb.min.y = this.aabb.min.y + shapeCast.transform._12 * this.aabb.max.x;
    this.aabb.min.z = this.aabb.min.z + shapeCast.transform._13 * this.aabb.max.x;
    this.aabb.max.x = this.aabb.max.x + reg35;
    this.aabb.max.y = this.aabb.max.y + reg36;
    this.aabb.max.z = this.aabb.max.z + reg37;
    this.aabb.min.x = this.aabb.min.x + shapeCast.transform._21 * this.aabb.max.y;
    this.aabb.min.y = this.aabb.min.y + shapeCast.transform._22 * this.aabb.max.y;
    this.aabb.min.z = this.aabb.min.z + shapeCast.transform._23 * this.aabb.max.y;
    this.aabb.max.x = this.aabb.max.x + reg42;
    this.aabb.max.y = this.aabb.max.y + reg43;
    this.aabb.max.z = this.aabb.max.z + reg44;
    this.aabb.min.x = this.aabb.min.x + shapeCast.transform._31 * this.aabb.max.z;
    this.aabb.min.y = this.aabb.min.y + shapeCast.transform._32 * this.aabb.max.z;
    this.aabb.min.z = this.aabb.min.z + shapeCast.transform._33 * this.aabb.max.z;
    this.aabb.max.x = this.aabb.max.x + reg46;
    this.aabb.max.y = this.aabb.max.y + reg47;
    this.aabb.max.z = this.aabb.max.z + reg48;
    this.ray.direction.x = shapeCast.direction.x;
    this.ray.direction.y = shapeCast.direction.y;
    this.ray.direction.z = shapeCast.direction.z;
    this.ray.origin.x = this.aabb.min.x + this.aabb.max.x * 0.5;
    this.ray.origin.y = this.aabb.min.y + this.aabb.max.y * 0.5;
    this.ray.origin.z = this.aabb.min.z + this.aabb.max.z * 0.5;
    this.halfExtent.x = this.aabb.max.x - this.aabb.min.x * 0.5;
    this.halfExtent.y = this.aabb.max.y - this.aabb.min.y * 0.5;
    this.halfExtent.z = this.aabb.max.z - this.aabb.min.z * 0.5;
  }

  function visitNode(_: other): Bool {
    if (node.aabb.max.z + this.halfExtent.z - this.ray.origin.z / this.ray.direction.z <= reg29) {
    }
    return false;
  }

  function visitBody(_: other): Bool {
    var id = node.bodyID;
    // get@12233
    var body = this.world.bodies.get(id);
    if (body.collisionGroup && this.collisionMask != 0) {
    }
    if (node.aabb.max.z + this.halfExtent.z - this.ray.origin.z / this.ray.direction.z <= reg39) {
    }
    if (false) {
      this.collector.curId = id;
      if (this.collector.mode == [unknown enum variant]) {
        this.collector.curMaxFraction = this.collector.maxFraction;
      }
      if (body.transformChanged) {
        body.transform._11 = 1 - body.rotation.value.y + body.rotation.value.y * body.rotation.value.y - body.rotation.value.z + body.rotation.value.z * body.rotation.value.z;
        body.transform._12 = body.rotation.value.x + body.rotation.value.x * body.rotation.value.y + body.rotation.value.z + body.rotation.value.z * body.rotation.value.w;
        body.transform._13 = body.rotation.value.x + body.rotation.value.x * body.rotation.value.z - body.rotation.value.y + body.rotation.value.y * body.rotation.value.w;
        body.transform._14 = 0;
        body.transform._21 = body.rotation.value.x + body.rotation.value.x * body.rotation.value.y - body.rotation.value.z + body.rotation.value.z * body.rotation.value.w;
        body.transform._22 = 1 - body.rotation.value.z + body.rotation.value.z * body.rotation.value.z - body.rotation.value.x + body.rotation.value.x * body.rotation.value.x;
        body.transform._23 = body.rotation.value.y + body.rotation.value.y * body.rotation.value.z + body.rotation.value.x + body.rotation.value.x * body.rotation.value.w;
        body.transform._24 = 0;
        body.transform._31 = body.rotation.value.x + body.rotation.value.x * body.rotation.value.z + body.rotation.value.y + body.rotation.value.y * body.rotation.value.w;
        body.transform._32 = body.rotation.value.y + body.rotation.value.y * body.rotation.value.z - body.rotation.value.x + body.rotation.value.x * body.rotation.value.w;
        body.transform._33 = 1 - body.rotation.value.x + body.rotation.value.x * body.rotation.value.x - body.rotation.value.y + body.rotation.value.y * body.rotation.value.y;
        body.transform._34 = 0;
        body.transform._41 = 0;
        body.transform._42 = 0;
        body.transform._43 = 0;
        body.transform._44 = 1;
        body.transform._11 = body.transform._11 + body.position.x * body.transform._14;
        body.transform._12 = body.transform._12 + body.position.y * body.transform._14;
        body.transform._13 = body.transform._13 + body.position.z * body.transform._14;
        body.transform._21 = body.transform._21 + body.position.x * body.transform._24;
        body.transform._22 = body.transform._22 + body.position.y * body.transform._24;
        body.transform._23 = body.transform._23 + body.position.z * body.transform._24;
        body.transform._31 = body.transform._31 + body.position.x * body.transform._34;
        body.transform._32 = body.transform._32 + body.position.y * body.transform._34;
        body.transform._33 = body.transform._33 + body.position.z * body.transform._34;
        body.transform._41 = body.transform._41 + body.position.x * body.transform._44;
        body.transform._42 = body.transform._42 + body.position.y * body.transform._44;
        body.transform._43 = body.transform._43 + body.position.z * body.transform._44;
      }
      if (this.shapeCast.shape != body.shape) {
        if (this.algoCtx.shapecastMatrix.length <= this.shapeCast.shape.shapeType) {
        }
        if (null.array[this.shapeCast.shape.shapeType].length <= body.shape.shapeType) {
        }
        if (null.array[this.shapeCast.shape.shapeType].array[body.shape.shapeType] == null) {
          // toString@41337
          // __add__@21
          // __add__@21
          // toString@41337
          // __add__@21
          // thrown@23
          throw thrown("Can't shapecast between " + toString(this.shapeCast.shape.shapeType) + " + " + toString(body.shape.shapeType))
        }
      }
      this.collector.curId = -1;
      if (this.collector.mode == [unknown enum variant]) {
        this.collector.curMaxFraction = this.collector.maxFraction;
      }
    }
    return this.collector.canAddHit;
  }
}

class shiro.physics.collision._PhysicsWorld.RayCastVisitor extends shiro.physics.collision.broadphase.TreeVisitor {
  var ray: other;
  var world: shiro.physics.collision.PhysicsWorld;
  var collector: shiro.physics.collision.RayCastCollector;
  var collisionMask: Int;
  var algoCtx: shiro.physics.collision.narrowphase.AlgorithmContext;
  var hitResult: other;

  static function __constructor__(_: shiro.physics.collision._PhysicsWorld.RayCastVisitor) {
    this.algoCtx = new shiro.physics.collision.narrowphase.AlgorithmContext@1998();
  }

  function init(world: other, collector: shiro.physics.collision.PhysicsWorld, collisionMask: shiro.physics.collision.RayCastCollector, _: Int) {
    this.ray = ray;
    this.world = world;
    this.collector = collector;
    this.collisionMask = collisionMask;
  }

  function visitNode(_: other): Bool {
    if (node.aabb.max.z - this.ray.origin.z / this.ray.direction.z <= reg23) {
    }
    return false;
  }

  function visitBody(_: other): Bool {
    var id = node.bodyID;
    // get@12233
    var body = this.world.bodies.get(id);
    if (body.collisionGroup && this.collisionMask != 0) {
    }
    if (node.aabb.max.z - this.ray.origin.z / this.ray.direction.z <= reg34) {
    }
    if (false) {
      this.collector.curId = id;
      if (this.collector.mode == [unknown enum variant]) {
        this.collector.curMaxFraction = this.collector.maxFraction;
      }
      if (body.transformChanged) {
        body.transform._11 = 1 - body.rotation.value.y + body.rotation.value.y * body.rotation.value.y - body.rotation.value.z + body.rotation.value.z * body.rotation.value.z;
        body.transform._12 = body.rotation.value.x + body.rotation.value.x * body.rotation.value.y + body.rotation.value.z + body.rotation.value.z * body.rotation.value.w;
        body.transform._13 = body.rotation.value.x + body.rotation.value.x * body.rotation.value.z - body.rotation.value.y + body.rotation.value.y * body.rotation.value.w;
        body.transform._14 = 0;
        body.transform._21 = body.rotation.value.x + body.rotation.value.x * body.rotation.value.y - body.rotation.value.z + body.rotation.value.z * body.rotation.value.w;
        body.transform._22 = 1 - body.rotation.value.z + body.rotation.value.z * body.rotation.value.z - body.rotation.value.x + body.rotation.value.x * body.rotation.value.x;
        body.transform._23 = body.rotation.value.y + body.rotation.value.y * body.rotation.value.z + body.rotation.value.x + body.rotation.value.x * body.rotation.value.w;
        body.transform._24 = 0;
        body.transform._31 = body.rotation.value.x + body.rotation.value.x * body.rotation.value.z + body.rotation.value.y + body.rotation.value.y * body.rotation.value.w;
        body.transform._32 = body.rotation.value.y + body.rotation.value.y * body.rotation.value.z - body.rotation.value.x + body.rotation.value.x * body.rotation.value.w;
        body.transform._33 = 1 - body.rotation.value.x + body.rotation.value.x * body.rotation.value.x - body.rotation.value.y + body.rotation.value.y * body.rotation.value.y;
        body.transform._34 = 0;
        body.transform._41 = 0;
        body.transform._42 = 0;
        body.transform._43 = 0;
        body.transform._44 = 1;
        body.transform._11 = body.transform._11 + body.position.x * body.transform._14;
        body.transform._12 = body.transform._12 + body.position.y * body.transform._14;
        body.transform._13 = body.transform._13 + body.position.z * body.transform._14;
        body.transform._21 = body.transform._21 + body.position.x * body.transform._24;
        body.transform._22 = body.transform._22 + body.position.y * body.transform._24;
        body.transform._23 = body.transform._23 + body.position.z * body.transform._24;
        body.transform._31 = body.transform._31 + body.position.x * body.transform._34;
        body.transform._32 = body.transform._32 + body.position.y * body.transform._34;
        body.transform._33 = body.transform._33 + body.position.z * body.transform._34;
        body.transform._41 = body.transform._41 + body.position.x * body.transform._44;
        body.transform._42 = body.transform._42 + body.position.y * body.transform._44;
        body.transform._43 = body.transform._43 + body.position.z * body.transform._44;
      }
      if (this.algoCtx.raycastMatrix.length <= body.shape.shapeType) {
      }
      if (this.algoCtx.raycastMatrix.array[body.shape.shapeType] == null) {
        if (body.shape.<field5>(this.ray, body.scale, body.transform, this.hitResult)) {
          switch (this.collector.mode.constructorIndex) {
            case 0:
              // pushEmpty@11915
              // push@302
            case 1:
              this.collector.curMaxFraction = this.hitResult.fraction;
              // atomic_load32@31213
              if (atomic_load32(this.collector.results._length) == 0) {
                // pushEmpty@11915
              } else {
                // atomic_load32@31213
                if (atomic_load32(this.collector.results._length) == 0) {
                }
              }
              if (this.collector.ids.length <= 0) {
                // __expand@332
                this.collector.ids.__expand(0);
              }
              this.collector.ids.bytes[0 << 2] = this.collector.curId;
            case 2:
              this.collector.curMaxFraction = this.hitResult.fraction;
              // pop@301
              if (this.collector.ids.pop() != null) {
                if (this.collector.ids.pop() != null) {
                }
              }
              if (this.collector.ids.pop() != this.collector.curId) {
                // pushEmpty@11915
                if (this.collector.ids.pop() != null) {
                  // push@302
                }
              } else {
                // atomic_load32@31213
                if (atomic_load32(this.collector.results._length) == 0) {
                }
              }
              // push@302
            case 3:
              // atomic_load32@31213
              if (atomic_load32(this.collector.results._length) == 0) {
                // pushEmpty@11915
                // push@302
              }
              this.collector.canAddHit = false;
          }
          if (this.collector.results.pushEmpty() != null) {
            this.collector.results.pushEmpty().position.x = this.hitResult.position.x;
            this.collector.results.pushEmpty().position.y = this.hitResult.position.y;
            this.collector.results.pushEmpty().position.z = this.hitResult.position.z;
            this.collector.results.pushEmpty().normal.x = this.hitResult.normal.x;
            this.collector.results.pushEmpty().normal.y = this.hitResult.normal.y;
            this.collector.results.pushEmpty().normal.z = this.hitResult.normal.z;
            this.collector.results.pushEmpty().fraction = this.hitResult.fraction;
          }
        }
      }
      this.collector.curId = -1;
      if (this.collector.mode == [unknown enum variant]) {
        this.collector.curMaxFraction = this.collector.maxFraction;
      }
    }
    return this.collector.canAddHit;
  }
}

class shiro.physics.collision._PhysicsWorld.BroadphaseVisitor extends shiro.physics.collision.broadphase.TreeVisitor {
  var b1: Int;
  var aabb: other;
  var processPair: Function;
  var workerID: Int;

  static function __constructor__(_: shiro.physics.collision._PhysicsWorld.BroadphaseVisitor) {}

  function init(processPair: other, workerID: Function, _: Int) {
    this.b1 = node.bodyID;
    this.aabb = node.aabb;
    this.processPair = processPair;
    this.workerID = workerID;
  }

  function visitNode(_: other): Bool {
    if (this.aabb.min.x <= node.aabb.max.x) {
      if (this.aabb.min.y <= node.aabb.max.y) {
        if (this.aabb.min.z <= node.aabb.max.z) {
          if (node.aabb.min.x <= this.aabb.max.x) {
            if (node.aabb.min.y <= this.aabb.max.y) {
            }
          }
        }
      }
    }
    if (node.aabb.min.z <= this.aabb.max.z) {
    }
    return !true;
  }

  function visitBody(_: other): Bool {
    if (this.aabb.min.x <= body.aabb.max.x) {
      if (this.aabb.min.y <= body.aabb.max.y) {
        if (this.aabb.min.z <= body.aabb.max.z) {
          if (body.aabb.min.x <= this.aabb.max.x) {
            if (body.aabb.min.y <= this.aabb.max.y) {
              if (body.aabb.min.z <= this.aabb.max.z) {
                this.processPair(this.b1, body.bodyID, this.workerID);
              }
            }
          }
        }
      }
    }
    return true;
  }
}

class shiro.physics.collision._PhysicsWorld.WorkerData {
  var collector: shiro.physics.collision.CollideCollector;
  var broadphaseVisitor: shiro.physics.collision._PhysicsWorld.BroadphaseVisitor;
  var algoCtx: shiro.physics.collision.narrowphase.AlgorithmContext;

  static function __constructor__(bodyCount: shiro.physics.collision._PhysicsWorld.WorkerData, _: Int) {
    this.collector = new shiro.physics.collision.CollideCollector@1997();
    this.broadphaseVisitor = new shiro.physics.collision._PhysicsWorld.BroadphaseVisitor@35990();
    this.algoCtx = new shiro.physics.collision.narrowphase.AlgorithmContext@1998();
  }

  function reset() {
    // init@11981
    this.collector.init(340282347000000000000000000000000000000, [unknown enum variant]);
  }
}

static function <none>(wid: other, _: Int) {
  // jobFindCollisions@11897
  wid.1.jobFindCollisions(reg1, wid.0 * reg1, wid.0 * reg1 + 1);
}

