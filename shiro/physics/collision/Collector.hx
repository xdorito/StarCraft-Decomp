// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.$Collector_shiro_physics_collision_HitResult extends hl.Class {

  dynamic function __constructor__(_: hl.Class) {
    this.results = new shiro.physics.container.StaticArray_shiro_physics_collision_HitResult@2020(cl, 1);
    // alloc_bytes@14396
    // allocI32@53
    this.ids = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.body1Infos = <none>(alloc_array([missing expr], 0));
  }
}

class shiro.physics.collision.$RayCastCollector extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@11911
    __constructor__(this, shiro.physics.collision.$HitResult);
  }
}

class shiro.physics.collision.$Collector_shiro_physics_collision_ShapeCastResult extends hl.Class {

  dynamic function __constructor__(_: hl.Class) {
    this.results = new shiro.physics.container.StaticArray_shiro_physics_collision_ShapeCastResult@2015(cl, 1);
    // alloc_bytes@14396
    // allocI32@53
    this.ids = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.body1Infos = <none>(alloc_array([missing expr], 0));
  }
}

class shiro.physics.collision.$ShapeCastCollector extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@11965
    __constructor__(this, shiro.physics.collision.$ShapeCastResult);
  }
}

class shiro.physics.collision.$Collector_shiro_physics_collision_ContactPoint extends hl.Class {

  dynamic function __constructor__(_: hl.Class) {
    this.results = new shiro.physics.container.StaticArray_shiro_physics_collision_ContactPoint@1996(cl, 1);
    // alloc_bytes@14396
    // allocI32@53
    this.ids = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.body1Infos = <none>(alloc_array([missing expr], 0));
  }
}

class shiro.physics.collision.$CollideCollector extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@11991
    __constructor__(this, shiro.physics.collision.$ContactPoint);
  }
}

class shiro.physics.collision.Collector_shiro_physics_collision_ContactPoint {
  var results: shiro.physics.container.StaticArray_shiro_physics_collision_ContactPoint;
  var ids: hl.types.ArrayBytes_Int;
  var body1Infos: hl.types.ArrayObj;
  var maxFraction: Float;
  var mode: other;
  var curId: Int;
  var curMaxFraction: Float;
  var canAddHit: Bool;

  static function __constructor__(cl: shiro.physics.collision.Collector_shiro_physics_collision_ContactPoint, _: hl.Class) {
    this.results = new shiro.physics.container.StaticArray_shiro_physics_collision_ContactPoint@1996(cl, 1);
    // alloc_bytes@14396
    // allocI32@53
    this.ids = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.body1Infos = <none>(alloc_array([missing expr], 0));
  }

  function get_length(): Int {
    // atomic_load32@31213
    return atomic_load32(this.results._length);
  }

  function init(mode: Float, _: other) {
    // atomic_store32@31214
    // resize@321
    this.ids.resize(0);
    // resize@83
    this.body1Infos.resize(0);
    this.maxFraction = maxFraction;
    this.mode = mode;
    this.curId = -1;
    this.curMaxFraction = maxFraction;
    this.canAddHit = true;
  }

  function setBody1(_: Int) {
    // atomic_load32@31213
    // push@64
  }

  function onBody(_: Int) {
    this.curId = id;
    if (this.mode == [unknown enum variant]) {
      this.curMaxFraction = this.maxFraction;
    }
  }

  function onBodyEnd() {
    this.curId = -1;
    if (this.mode == [unknown enum variant]) {
      this.curMaxFraction = this.maxFraction;
    }
  }

  function getCurrentMaxFraction(): Float {
    return this.curMaxFraction;
  }

  function hasResult(): Bool {
    // atomic_load32@31213
    if (atomic_load32(this.results._length) > 0) {
    }
    return false;
  }

  function iterResult(_: Function) {
    // atomic_load32@31213
    while (atomic_load32(this.results._length) > 0) {
      var i = 0;
      i++;
      if (0 <= i) {
        // atomic_load32@31213
        if (atomic_load32(this.results._length) > i) {
        }
      }
      if (this.ids.length <= i) {
      }
      callback(this.results.container[i], this.ids.bytes[i << 2]);
    }
  }

  function iterResultsByBody(_: Function) {
    // atomic_load32@31213
    if (atomic_load32(this.results._length) > 0) {
      // atomic_load32@31213
      var len = atomic_load32(this.results._length);
      var b2 = if (this.ids.length <= 0) {
        0;
      } else {
        this.ids.bytes[b2 << 2];
      };
      var start = 0;
      while (len > 1) {
        var i = 1;
        i++;
        if (this.ids.length <= i) {
          var ib2 = 0;
        }
        ib2 = this.ids.bytes[i << 2];
        if (ib2 != b2) {
          callback(this.results, start, i - start, b2);
          b2 = ib2;
          start = i;
        }
      }
      callback(this.results, start, reg13 - start, b2);
    }
  }

  function iterResultsByPair(_: Function) {
    var b1Id = -1;
    var start = 0;
    // alloc_bytes@14396
    // allocI32@53
    var b1Ids = allocI32(alloc_bytes(0), 0);
    while (this.body1Infos.length > 0) {
      if (this.body1Infos.length <= 0) {
        var b1 = null;
      }
      b1 = this.body1Infos.array[0];
      0++;
      var i = start;
      while (b1.start > i) {
        i++;
        // push@302
      }
      b1Id = b1.id;
      start = b1.start;
    }
    i = start;
    // atomic_load32@31213
    while (atomic_load32(this.results._length) > i) {
      i++;
      // push@302
    }
    // atomic_load32@31213
    if (atomic_load32(this.results._length) > 0) {
      // atomic_load32@31213
      var len = atomic_load32(this.results._length);
      b1 = if (b1Ids.length <= 0) {
        0;
      } else {
        b1Ids.bytes[b1 << 2];
      };
      var b2 = if (this.ids.length <= 0) {
        0;
      } else {
        this.ids.bytes[b2 << 2];
      };
      start = 0;
      while (len > 1) {
        i = 1;
        i++;
        if (b1Ids.length <= i) {
          var ib1 = 0;
        }
        ib1 = b1Ids.bytes[i << 2];
        if (this.ids.length <= i) {
          var ib2 = 0;
        }
        ib2 = this.ids.bytes[i << 2];
        if (b1 == ib1) {
        }
        if (ib2 != b2) {
          callback(this.results, start, i - start, b1, b2);
          b1 = ib1;
          b2 = ib2;
          start = i;
        }
      }
      callback(this.results, start, reg21 - start, b1, b2);
    }
  }

  function findSlotToAddHit(_: Float): shiro.physics.collision.ContactPoint {
    var r = null;
    switch (this.mode.constructorIndex) {
      case 0:
        // pushEmpty@11995
        r = this.results.pushEmpty();
        // push@302
      case 1:
        this.curMaxFraction = fraction;
        // atomic_load32@31213
        r = if (atomic_load32(this.results._length) == 0) {
          // pushEmpty@11995
          this.results.pushEmpty();
        } else {
          // atomic_load32@31213
          if (atomic_load32(this.results._length) == 0) {
          }
          this.results.container[atomic_load32(this.results._length) - 1];
        };
        if (this.ids.length <= 0) {
          // __expand@332
          this.ids.__expand(0);
        }
        this.ids.bytes[0 << 2] = this.curId;
      case 2:
        this.curMaxFraction = fraction;
        // pop@301
        var lastId = this.ids.pop();
        if (lastId != null) {
          if (lastId != null) {
          }
        }
        if (lastId != this.curId) {
          // pushEmpty@11995
          r = this.results.pushEmpty();
          if (lastId != null) {
            // push@302
          }
        } else {
          // atomic_load32@31213
          if (atomic_load32(this.results._length) == 0) {
          }
          r = this.results.container[atomic_load32(this.results._length) - 1];
        }
        // push@302
      case 3:
        // atomic_load32@31213
        if (atomic_load32(this.results._length) == 0) {
          // pushEmpty@11995
          r = this.results.pushEmpty();
          // push@302
        }
        this.canAddHit = false;
    }
    return r;
  }
}

class shiro.physics.collision.CollideCollector extends shiro.physics.collision.Collector_shiro_physics_collision_ContactPoint {

  static function __constructor__(_: shiro.physics.collision.CollideCollector) {
    // __constructor__@11991
    __constructor__(this, shiro.physics.collision.$ContactPoint);
  }

  function addHit(p2: other, normal: other, penetration: other, _: Float) {
    var r = null;
    switch (this.mode.constructorIndex) {
      case 0:
        // pushEmpty@11995
        r = this.results.pushEmpty();
        // push@302
      case 1:
        this.curMaxFraction = -penetration;
        // atomic_load32@31213
        r = if (atomic_load32(this.results._length) == 0) {
          // pushEmpty@11995
          this.results.pushEmpty();
        } else {
          // atomic_load32@31213
          if (atomic_load32(this.results._length) == 0) {
          }
          this.results.container[atomic_load32(this.results._length) - 1];
        };
        if (this.ids.length <= 0) {
          // __expand@332
          this.ids.__expand(0);
        }
        this.ids.bytes[0 << 2] = this.curId;
      case 2:
        this.curMaxFraction = -penetration;
        // pop@301
        if (this.ids.pop() != null) {
          if (this.ids.pop() != null) {
          }
        }
        if (this.ids.pop() != this.curId) {
          // pushEmpty@11995
          r = this.results.pushEmpty();
          if (this.ids.pop() != null) {
            // push@302
          }
        } else {
          // atomic_load32@31213
          if (atomic_load32(this.results._length) == 0) {
          }
          r = this.results.container[atomic_load32(this.results._length) - 1];
        }
        // push@302
      case 3:
        // atomic_load32@31213
        if (atomic_load32(this.results._length) == 0) {
          // pushEmpty@11995
          r = this.results.pushEmpty();
          // push@302
        }
        this.canAddHit = false;
    }
    if (r != null) {
      r.contactPointOn1.x = p1.x;
      r.contactPointOn1.y = p1.y;
      r.contactPointOn1.z = p1.z;
      r.contactPointOn2.x = p2.x;
      r.contactPointOn2.y = p2.y;
      r.contactPointOn2.z = p2.z;
      r.normal.x = normal.x;
      r.normal.y = normal.y;
      r.normal.z = normal.z;
      r.penetration = penetration;
    }
  }
}

class shiro.physics.collision.Collector_shiro_physics_collision_ShapeCastResult {
  var results: shiro.physics.container.StaticArray_shiro_physics_collision_ShapeCastResult;
  var ids: hl.types.ArrayBytes_Int;
  var body1Infos: hl.types.ArrayObj;
  var maxFraction: Float;
  var mode: other;
  var curId: Int;
  var curMaxFraction: Float;
  var canAddHit: Bool;

  static function __constructor__(cl: shiro.physics.collision.Collector_shiro_physics_collision_ShapeCastResult, _: hl.Class) {
    this.results = new shiro.physics.container.StaticArray_shiro_physics_collision_ShapeCastResult@2015(cl, 1);
    // alloc_bytes@14396
    // allocI32@53
    this.ids = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.body1Infos = <none>(alloc_array([missing expr], 0));
  }

  function get_length(): Int {
    // atomic_load32@31213
    return atomic_load32(this.results._length);
  }

  function init(mode: Float, _: other) {
    // atomic_store32@31214
    // resize@321
    this.ids.resize(0);
    // resize@83
    this.body1Infos.resize(0);
    this.maxFraction = maxFraction;
    this.mode = mode;
    this.curId = -1;
    this.curMaxFraction = maxFraction;
    this.canAddHit = true;
  }

  function setBody1(_: Int) {
    // atomic_load32@31213
    // push@64
  }

  function onBody(_: Int) {
    this.curId = id;
    if (this.mode == [unknown enum variant]) {
      this.curMaxFraction = this.maxFraction;
    }
  }

  function onBodyEnd() {
    this.curId = -1;
    if (this.mode == [unknown enum variant]) {
      this.curMaxFraction = this.maxFraction;
    }
  }

  function getCurrentMaxFraction(): Float {
    return this.curMaxFraction;
  }

  function hasResult(): Bool {
    // atomic_load32@31213
    if (atomic_load32(this.results._length) > 0) {
    }
    return false;
  }

  function iterResult(_: Function) {
    // atomic_load32@31213
    while (atomic_load32(this.results._length) > 0) {
      var i = 0;
      i++;
      if (0 <= i) {
        // atomic_load32@31213
        if (atomic_load32(this.results._length) > i) {
        }
      }
      if (this.ids.length <= i) {
      }
      callback(this.results.container[i], this.ids.bytes[i << 2]);
    }
  }

  function iterResultsByBody(_: Function) {
    // atomic_load32@31213
    if (atomic_load32(this.results._length) > 0) {
      // atomic_load32@31213
      var len = atomic_load32(this.results._length);
      var b2 = if (this.ids.length <= 0) {
        0;
      } else {
        this.ids.bytes[b2 << 2];
      };
      var start = 0;
      while (len > 1) {
        var i = 1;
        i++;
        if (this.ids.length <= i) {
          var ib2 = 0;
        }
        ib2 = this.ids.bytes[i << 2];
        if (ib2 != b2) {
          callback(this.results, start, i - start, b2);
          b2 = ib2;
          start = i;
        }
      }
      callback(this.results, start, reg13 - start, b2);
    }
  }

  function iterResultsByPair(_: Function) {
    var b1Id = -1;
    var start = 0;
    // alloc_bytes@14396
    // allocI32@53
    var b1Ids = allocI32(alloc_bytes(0), 0);
    while (this.body1Infos.length > 0) {
      if (this.body1Infos.length <= 0) {
        var b1 = null;
      }
      b1 = this.body1Infos.array[0];
      0++;
      var i = start;
      while (b1.start > i) {
        i++;
        // push@302
      }
      b1Id = b1.id;
      start = b1.start;
    }
    i = start;
    // atomic_load32@31213
    while (atomic_load32(this.results._length) > i) {
      i++;
      // push@302
    }
    // atomic_load32@31213
    if (atomic_load32(this.results._length) > 0) {
      // atomic_load32@31213
      var len = atomic_load32(this.results._length);
      b1 = if (b1Ids.length <= 0) {
        0;
      } else {
        b1Ids.bytes[b1 << 2];
      };
      var b2 = if (this.ids.length <= 0) {
        0;
      } else {
        this.ids.bytes[b2 << 2];
      };
      start = 0;
      while (len > 1) {
        i = 1;
        i++;
        if (b1Ids.length <= i) {
          var ib1 = 0;
        }
        ib1 = b1Ids.bytes[i << 2];
        if (this.ids.length <= i) {
          var ib2 = 0;
        }
        ib2 = this.ids.bytes[i << 2];
        if (b1 == ib1) {
        }
        if (ib2 != b2) {
          callback(this.results, start, i - start, b1, b2);
          b1 = ib1;
          b2 = ib2;
          start = i;
        }
      }
      callback(this.results, start, reg21 - start, b1, b2);
    }
  }

  function findSlotToAddHit(_: Float): other {
    var r = null;
    switch (this.mode.constructorIndex) {
      case 0:
        // pushEmpty@11969
        r = this.results.pushEmpty();
        // push@302
      case 1:
        this.curMaxFraction = fraction;
        // atomic_load32@31213
        r = if (atomic_load32(this.results._length) == 0) {
          // pushEmpty@11969
          this.results.pushEmpty();
        } else {
          // atomic_load32@31213
          if (atomic_load32(this.results._length) == 0) {
          }
          this.results.container[atomic_load32(this.results._length) - 1];
        };
        if (this.ids.length <= 0) {
          // __expand@332
          this.ids.__expand(0);
        }
        this.ids.bytes[0 << 2] = this.curId;
      case 2:
        this.curMaxFraction = fraction;
        // pop@301
        var lastId = this.ids.pop();
        if (lastId != null) {
          if (lastId != null) {
          }
        }
        if (lastId != this.curId) {
          // pushEmpty@11969
          r = this.results.pushEmpty();
          if (lastId != null) {
            // push@302
          }
        } else {
          // atomic_load32@31213
          if (atomic_load32(this.results._length) == 0) {
          }
          r = this.results.container[atomic_load32(this.results._length) - 1];
        }
        // push@302
      case 3:
        // atomic_load32@31213
        if (atomic_load32(this.results._length) == 0) {
          // pushEmpty@11969
          r = this.results.pushEmpty();
          // push@302
        }
        this.canAddHit = false;
    }
    return r;
  }
}

class shiro.physics.collision.ShapeCastCollector extends shiro.physics.collision.Collector_shiro_physics_collision_ShapeCastResult {

  static function __constructor__(_: shiro.physics.collision.ShapeCastCollector) {
    // __constructor__@11965
    __constructor__(this, shiro.physics.collision.$ShapeCastResult);
  }

  function addHit(p2: other, axis: other, penetration: other, fraction: Float, _: Float) {
    if (fraction == 0) {
    }
    var r = null;
    switch (this.mode.constructorIndex) {
      case 0:
        // pushEmpty@11969
        r = this.results.pushEmpty();
        // push@302
      case 1:
        this.curMaxFraction = fraction;
        // atomic_load32@31213
        r = if (atomic_load32(this.results._length) == 0) {
          // pushEmpty@11969
          this.results.pushEmpty();
        } else {
          // atomic_load32@31213
          if (atomic_load32(this.results._length) == 0) {
          }
          this.results.container[atomic_load32(this.results._length) - 1];
        };
        if (this.ids.length <= 0) {
          // __expand@332
          this.ids.__expand(0);
        }
        this.ids.bytes[0 << 2] = this.curId;
      case 2:
        this.curMaxFraction = fraction;
        // pop@301
        if (this.ids.pop() != null) {
          if (this.ids.pop() != null) {
          }
        }
        if (this.ids.pop() != this.curId) {
          // pushEmpty@11969
          r = this.results.pushEmpty();
          if (this.ids.pop() != null) {
            // push@302
          }
        } else {
          // atomic_load32@31213
          if (atomic_load32(this.results._length) == 0) {
          }
          r = this.results.container[atomic_load32(this.results._length) - 1];
        }
        // push@302
      case 3:
        // atomic_load32@31213
        if (atomic_load32(this.results._length) == 0) {
          // pushEmpty@11969
          r = this.results.pushEmpty();
          // push@302
        }
        this.canAddHit = false;
    }
    if (r != null) {
      r.contactPointOn1.x = p1.x;
      r.contactPointOn1.y = p1.y;
      r.contactPointOn1.z = p1.z;
      r.contactPointOn2.x = p2.x;
      r.contactPointOn2.y = p2.y;
      r.contactPointOn2.z = p2.z;
      r.penetrationAxis.x = axis.x;
      r.penetrationAxis.y = axis.y;
      r.penetrationAxis.z = axis.z;
      r.penetration = penetration;
      r.fraction = reg6;
    }
  }
}

class shiro.physics.collision.Collector_shiro_physics_collision_HitResult {
  var results: shiro.physics.container.StaticArray_shiro_physics_collision_HitResult;
  var ids: hl.types.ArrayBytes_Int;
  var body1Infos: hl.types.ArrayObj;
  var maxFraction: Float;
  var mode: other;
  var curId: Int;
  var curMaxFraction: Float;
  var canAddHit: Bool;

  static function __constructor__(cl: shiro.physics.collision.Collector_shiro_physics_collision_HitResult, _: hl.Class) {
    this.results = new shiro.physics.container.StaticArray_shiro_physics_collision_HitResult@2020(cl, 1);
    // alloc_bytes@14396
    // allocI32@53
    this.ids = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.body1Infos = <none>(alloc_array([missing expr], 0));
  }

  function get_length(): Int {
    // atomic_load32@31213
    return atomic_load32(this.results._length);
  }

  function init(mode: Float, _: other) {
    // atomic_store32@31214
    // resize@321
    this.ids.resize(0);
    // resize@83
    this.body1Infos.resize(0);
    this.maxFraction = maxFraction;
    this.mode = mode;
    this.curId = -1;
    this.curMaxFraction = maxFraction;
    this.canAddHit = true;
  }

  function setBody1(_: Int) {
    // atomic_load32@31213
    // push@64
  }

  function onBody(_: Int) {
    this.curId = id;
    if (this.mode == [unknown enum variant]) {
      this.curMaxFraction = this.maxFraction;
    }
  }

  function onBodyEnd() {
    this.curId = -1;
    if (this.mode == [unknown enum variant]) {
      this.curMaxFraction = this.maxFraction;
    }
  }

  function getCurrentMaxFraction(): Float {
    return this.curMaxFraction;
  }

  function hasResult(): Bool {
    // atomic_load32@31213
    if (atomic_load32(this.results._length) > 0) {
    }
    return false;
  }

  function iterResult(_: Function) {
    // atomic_load32@31213
    while (atomic_load32(this.results._length) > 0) {
      var i = 0;
      i++;
      if (0 <= i) {
        // atomic_load32@31213
        if (atomic_load32(this.results._length) > i) {
        }
      }
      if (this.ids.length <= i) {
      }
      callback(this.results.container[i], this.ids.bytes[i << 2]);
    }
  }

  function iterResultsByBody(_: Function) {
    // atomic_load32@31213
    if (atomic_load32(this.results._length) > 0) {
      // atomic_load32@31213
      var len = atomic_load32(this.results._length);
      var b2 = if (this.ids.length <= 0) {
        0;
      } else {
        this.ids.bytes[b2 << 2];
      };
      var start = 0;
      while (len > 1) {
        var i = 1;
        i++;
        if (this.ids.length <= i) {
          var ib2 = 0;
        }
        ib2 = this.ids.bytes[i << 2];
        if (ib2 != b2) {
          callback(this.results, start, i - start, b2);
          b2 = ib2;
          start = i;
        }
      }
      callback(this.results, start, reg13 - start, b2);
    }
  }

  function iterResultsByPair(_: Function) {
    var b1Id = -1;
    var start = 0;
    // alloc_bytes@14396
    // allocI32@53
    var b1Ids = allocI32(alloc_bytes(0), 0);
    while (this.body1Infos.length > 0) {
      if (this.body1Infos.length <= 0) {
        var b1 = null;
      }
      b1 = this.body1Infos.array[0];
      0++;
      var i = start;
      while (b1.start > i) {
        i++;
        // push@302
      }
      b1Id = b1.id;
      start = b1.start;
    }
    i = start;
    // atomic_load32@31213
    while (atomic_load32(this.results._length) > i) {
      i++;
      // push@302
    }
    // atomic_load32@31213
    if (atomic_load32(this.results._length) > 0) {
      // atomic_load32@31213
      var len = atomic_load32(this.results._length);
      b1 = if (b1Ids.length <= 0) {
        0;
      } else {
        b1Ids.bytes[b1 << 2];
      };
      var b2 = if (this.ids.length <= 0) {
        0;
      } else {
        this.ids.bytes[b2 << 2];
      };
      start = 0;
      while (len > 1) {
        i = 1;
        i++;
        if (b1Ids.length <= i) {
          var ib1 = 0;
        }
        ib1 = b1Ids.bytes[i << 2];
        if (this.ids.length <= i) {
          var ib2 = 0;
        }
        ib2 = this.ids.bytes[i << 2];
        if (b1 == ib1) {
        }
        if (ib2 != b2) {
          callback(this.results, start, i - start, b1, b2);
          b1 = ib1;
          b2 = ib2;
          start = i;
        }
      }
      callback(this.results, start, reg21 - start, b1, b2);
    }
  }

  function findSlotToAddHit(_: Float): other {
    var r = null;
    switch (this.mode.constructorIndex) {
      case 0:
        // pushEmpty@11915
        r = this.results.pushEmpty();
        // push@302
      case 1:
        this.curMaxFraction = fraction;
        // atomic_load32@31213
        r = if (atomic_load32(this.results._length) == 0) {
          // pushEmpty@11915
          this.results.pushEmpty();
        } else {
          // atomic_load32@31213
          if (atomic_load32(this.results._length) == 0) {
          }
          this.results.container[atomic_load32(this.results._length) - 1];
        };
        if (this.ids.length <= 0) {
          // __expand@332
          this.ids.__expand(0);
        }
        this.ids.bytes[0 << 2] = this.curId;
      case 2:
        this.curMaxFraction = fraction;
        // pop@301
        var lastId = this.ids.pop();
        if (lastId != null) {
          if (lastId != null) {
          }
        }
        if (lastId != this.curId) {
          // pushEmpty@11915
          r = this.results.pushEmpty();
          if (lastId != null) {
            // push@302
          }
        } else {
          // atomic_load32@31213
          if (atomic_load32(this.results._length) == 0) {
          }
          r = this.results.container[atomic_load32(this.results._length) - 1];
        }
        // push@302
      case 3:
        // atomic_load32@31213
        if (atomic_load32(this.results._length) == 0) {
          // pushEmpty@11915
          r = this.results.pushEmpty();
          // push@302
        }
        this.canAddHit = false;
    }
    return r;
  }
}

class shiro.physics.collision.RayCastCollector extends shiro.physics.collision.Collector_shiro_physics_collision_HitResult {

  static function __constructor__(_: shiro.physics.collision.RayCastCollector) {
    // __constructor__@11911
    __constructor__(this, shiro.physics.collision.$HitResult);
  }

  function addHit(normal: other, fraction: other, _: Float) {
    var r = null;
    switch (this.mode.constructorIndex) {
      case 0:
        // pushEmpty@11915
        r = this.results.pushEmpty();
        // push@302
      case 1:
        this.curMaxFraction = fraction;
        // atomic_load32@31213
        r = if (atomic_load32(this.results._length) == 0) {
          // pushEmpty@11915
          this.results.pushEmpty();
        } else {
          // atomic_load32@31213
          if (atomic_load32(this.results._length) == 0) {
          }
          this.results.container[atomic_load32(this.results._length) - 1];
        };
        if (this.ids.length <= 0) {
          // __expand@332
          this.ids.__expand(0);
        }
        this.ids.bytes[0 << 2] = this.curId;
      case 2:
        this.curMaxFraction = fraction;
        // pop@301
        if (this.ids.pop() != null) {
          if (this.ids.pop() != null) {
          }
        }
        if (this.ids.pop() != this.curId) {
          // pushEmpty@11915
          r = this.results.pushEmpty();
          if (this.ids.pop() != null) {
            // push@302
          }
        } else {
          // atomic_load32@31213
          if (atomic_load32(this.results._length) == 0) {
          }
          r = this.results.container[atomic_load32(this.results._length) - 1];
        }
        // push@302
      case 3:
        // atomic_load32@31213
        if (atomic_load32(this.results._length) == 0) {
          // pushEmpty@11915
          r = this.results.pushEmpty();
          // push@302
        }
        this.canAddHit = false;
    }
    if (r != null) {
      r.position.x = position.x;
      r.position.y = position.y;
      r.position.z = position.z;
      r.normal.x = normal.x;
      r.normal.y = normal.y;
      r.normal.z = normal.z;
      r.fraction = fraction;
    }
  }
}

class shiro.physics.collision.$Collector extends hl.Class {

  dynamic function __constructor__(_: hl.Class) {
    this.results = new shiro.physics.container.StaticArray@35968(cl, 1);
    // alloc_bytes@14396
    // allocI32@53
    this.ids = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.body1Infos = <none>(alloc_array([missing expr], 0));
  }
}

class shiro.physics.collision.Collector {
  var results: shiro.physics.container.StaticArray;
  var ids: hl.types.ArrayBytes_Int;
  var body1Infos: hl.types.ArrayObj;
  var maxFraction: Float;
  var mode: other;
  var curId: Int;
  var curMaxFraction: Float;
  var canAddHit: Bool;

  static function __constructor__(cl: shiro.physics.collision.Collector, _: hl.Class) {
    this.results = new shiro.physics.container.StaticArray@35968(cl, 1);
    // alloc_bytes@14396
    // allocI32@53
    this.ids = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.body1Infos = <none>(alloc_array([missing expr], 0));
  }

  function get_length(): Int {
    // atomic_load32@31213
    return atomic_load32(this.results._length);
  }

  function init(mode: Float, _: other) {
    // atomic_store32@31214
    // resize@321
    this.ids.resize(0);
    // resize@83
    this.body1Infos.resize(0);
    this.maxFraction = maxFraction;
    this.mode = mode;
    this.curId = -1;
    this.curMaxFraction = maxFraction;
    this.canAddHit = true;
  }

  function setBody1(_: Int) {
    // atomic_load32@31213
    // push@64
  }

  function onBody(_: Int) {
    this.curId = id;
    if (this.mode == [unknown enum variant]) {
      this.curMaxFraction = this.maxFraction;
    }
  }

  function onBodyEnd() {
    this.curId = -1;
    if (this.mode == [unknown enum variant]) {
      this.curMaxFraction = this.maxFraction;
    }
  }

  function getCurrentMaxFraction(): Float {
    return this.curMaxFraction;
  }

  function hasResult(): Bool {
    // atomic_load32@31213
    if (atomic_load32(this.results._length) > 0) {
    }
    return false;
  }

  function iterResult(_: Function) {
    // atomic_load32@31213
    while (atomic_load32(this.results._length) > 0) {
      var i = 0;
      i++;
      if (0 <= i) {
        // atomic_load32@31213
        if (atomic_load32(this.results._length) > i) {
        }
      }
      if (this.ids.length <= i) {
      }
      callback(this.results.container[i], this.ids.bytes[i << 2]);
    }
  }

  function iterResultsByBody(_: Function) {
    // atomic_load32@31213
    if (atomic_load32(this.results._length) > 0) {
      // atomic_load32@31213
      var len = atomic_load32(this.results._length);
      var b2 = if (this.ids.length <= 0) {
        0;
      } else {
        this.ids.bytes[b2 << 2];
      };
      var start = 0;
      while (len > 1) {
        var i = 1;
        i++;
        if (this.ids.length <= i) {
          var ib2 = 0;
        }
        ib2 = this.ids.bytes[i << 2];
        if (ib2 != b2) {
          callback(this.results, start, i - start, b2);
          b2 = ib2;
          start = i;
        }
      }
      callback(this.results, start, reg13 - start, b2);
    }
  }

  function iterResultsByPair(_: Function) {
    var b1Id = -1;
    var start = 0;
    // alloc_bytes@14396
    // allocI32@53
    var b1Ids = allocI32(alloc_bytes(0), 0);
    while (this.body1Infos.length > 0) {
      if (this.body1Infos.length <= 0) {
        var b1 = null;
      }
      b1 = this.body1Infos.array[0];
      0++;
      var i = start;
      while (b1.start > i) {
        i++;
        // push@302
      }
      b1Id = b1.id;
      start = b1.start;
    }
    i = start;
    // atomic_load32@31213
    while (atomic_load32(this.results._length) > i) {
      i++;
      // push@302
    }
    // atomic_load32@31213
    if (atomic_load32(this.results._length) > 0) {
      // atomic_load32@31213
      var len = atomic_load32(this.results._length);
      b1 = if (b1Ids.length <= 0) {
        0;
      } else {
        b1Ids.bytes[b1 << 2];
      };
      var b2 = if (this.ids.length <= 0) {
        0;
      } else {
        this.ids.bytes[b2 << 2];
      };
      start = 0;
      while (len > 1) {
        i = 1;
        i++;
        if (b1Ids.length <= i) {
          var ib1 = 0;
        }
        ib1 = b1Ids.bytes[i << 2];
        if (this.ids.length <= i) {
          var ib2 = 0;
        }
        ib2 = this.ids.bytes[i << 2];
        if (b1 == ib1) {
        }
        if (ib2 != b2) {
          callback(this.results, start, i - start, b1, b2);
          b1 = ib1;
          b2 = ib2;
          start = i;
        }
      }
      callback(this.results, start, reg21 - start, b1, b2);
    }
  }

  function findSlotToAddHit(_: Float): Dynamic {
    var r = null;
    switch (this.mode.constructorIndex) {
      case 0:
        // pushEmpty@41323
        r = this.results.pushEmpty();
        // push@302
      case 1:
        this.curMaxFraction = fraction;
        // atomic_load32@31213
        r = if (atomic_load32(this.results._length) == 0) {
          // pushEmpty@41323
          this.results.pushEmpty();
        } else {
          // atomic_load32@31213
          if (atomic_load32(this.results._length) == 0) {
          }
          this.results.container[atomic_load32(this.results._length) - 1];
        };
        if (this.ids.length <= 0) {
          // __expand@332
          this.ids.__expand(0);
        }
        this.ids.bytes[0 << 2] = this.curId;
      case 2:
        this.curMaxFraction = fraction;
        // pop@301
        var lastId = this.ids.pop();
        if (lastId != null) {
          if (lastId != null) {
          }
        }
        if (lastId != this.curId) {
          // pushEmpty@41323
          r = this.results.pushEmpty();
          if (lastId != null) {
            // push@302
          }
        } else {
          // atomic_load32@31213
          if (atomic_load32(this.results._length) == 0) {
          }
          r = this.results.container[atomic_load32(this.results._length) - 1];
        }
        // push@302
      case 3:
        // atomic_load32@31213
        if (atomic_load32(this.results._length) == 0) {
          // pushEmpty@41323
          r = this.results.pushEmpty();
          // push@302
        }
        this.canAddHit = false;
    }
    return r;
  }
}

