// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.container.$PhysicsContainer_shiro_physics_collision_Body extends hl.Class {

  dynamic function __constructor__(capacity: hl.Class, _: Int) {
    this.cl = cl;
    this.capacity = capacity;
    // alloc_carray@25691
    this.container = alloc_carray(cl.__type__, capacity);
    // alloc_array@333
    this.idToIndex = alloc_array(cl.__type__, capacity);
    // alloc_array@333
    this.indexToId = alloc_array(cl.__type__, capacity);
    // alloc_array@333
    this.freeIDs = alloc_array(cl.__type__, capacity);
    while (capacity > 0) {
      var i = 0;
      i++;
      this.idToIndex[i] = -1;
      this.indexToId[i] = -1;
      this.freeIDs[i] = i;
    }
    this.length = 0;
  }
}

class shiro.physics.container.PhysicsContainer_shiro_physics_collision_Body {
  var container: other;
  var idToIndex: other;
  var indexToId: other;
  var freeIDs: other;
  var length: Int;
  var capacity: Int;
  var cl: hl.Class;

  static function __constructor__(cl: shiro.physics.container.PhysicsContainer_shiro_physics_collision_Body, capacity: hl.Class, _: Int) {
    this.cl = cl;
    this.capacity = capacity;
    // alloc_carray@25691
    this.container = alloc_carray(cl.__type__, capacity);
    // alloc_array@333
    this.idToIndex = alloc_array(cl.__type__, capacity);
    // alloc_array@333
    this.indexToId = alloc_array(cl.__type__, capacity);
    // alloc_array@333
    this.freeIDs = alloc_array(cl.__type__, capacity);
    while (capacity > 0) {
      var i = 0;
      i++;
      this.idToIndex[i] = -1;
      this.indexToId[i] = -1;
      this.freeIDs[i] = i;
    }
    this.length = 0;
  }

  function resize(_: Int) {
    var oldContainer = this.container;
    var oldIdToIndex = this.idToIndex;
    var oldIndexToId = this.indexToId;
    var oldFreeIDs = this.freeIDs;
    var oldCapacity = this.capacity;
    // alloc_carray@25691
    this.container = alloc_carray(this.cl.__type__, newCapacity);
    // alloc_array@333
    this.idToIndex = alloc_array(this.cl.__type__, newCapacity);
    // alloc_array@333
    this.indexToId = alloc_array(this.cl.__type__, newCapacity);
    // alloc_array@333
    this.freeIDs = alloc_array(this.cl.__type__, newCapacity);
    // carray_blit@31219
    carray_blit(this.container, this.cl.__type__, 0, oldContainer, 0, this.length);
    // array_blit@16278
    array_blit(this.idToIndex, 0, oldIdToIndex, 0, oldCapacity);
    // array_blit@16278
    array_blit(this.indexToId, 0, oldIndexToId, 0, oldCapacity);
    // array_blit@16278
    array_blit(this.freeIDs, 0, oldFreeIDs, 0, oldCapacity);
    while (newCapacity > oldCapacity) {
      var i = oldCapacity;
      i++;
      this.idToIndex[i] = -1;
      this.indexToId[i] = -1;
      this.freeIDs[i] = i;
    }
    this.capacity = reg14;
  }

  function create(): Int {
    if (this.capacity <= this.length) {
      // resize@12230
      this.resize(this.capacity << 1);
    }
    var index = this.length;
    index++;
    this.length = index;
    var id = this.freeIDs[index];
    this.freeIDs[index] = -1;
    this.idToIndex[id] = index;
    this.indexToId[index] = id;
    return id;
  }

  function remove(_: Int) {
    var oldIndex = this.idToIndex[id];
    if (oldIndex == -1) {
      // thrown@23
      throw thrown("Element does not exist.")
    }
    if (this.length <= oldIndex) {
      // thrown@23
      throw thrown("assert")
    }
    this.idToIndex[id] = -1;
    this.length--;
    this.length = this.length;
    this.freeIDs[this.length] = id;
    if (oldIndex != this.length) {
      this.container[oldIndex] = this.container[this.length];
      var idToRefresh = this.indexToId[this.length];
      this.idToIndex[idToRefresh] = oldIndex;
      this.indexToId[oldIndex] = idToRefresh;
    }
    this.indexToId[this.length] = -1;
  }

  function get(_: Int): shiro.physics.collision.Body {
    var idx = this.idToIndex[id];
    if (0 > idx) {
      // thrown@23
      throw thrown("assert")
    }
    var v = this.container[idx];
    return v;
  }

  function at(_: Int): shiro.physics.collision.Body {
    return this.container[idx];
  }

  function iterator(): shiro.physics.container.PhysicsIterator_shiro_physics_collision_Body {
    return new shiro.physics.container.PhysicsIterator_shiro_physics_collision_Body@36303(this, 0);
  }
}

class shiro.physics.container.$PhysicsContainer extends hl.Class {

  dynamic function __constructor__(capacity: hl.Class, _: Int) {
    this.cl = cl;
    this.capacity = capacity;
    // alloc_carray@25691
    this.container = alloc_carray(cl.__type__, capacity);
    // alloc_array@333
    this.idToIndex = alloc_array(cl.__type__, capacity);
    // alloc_array@333
    this.indexToId = alloc_array(cl.__type__, capacity);
    // alloc_array@333
    this.freeIDs = alloc_array(cl.__type__, capacity);
    while (capacity > 0) {
      var i = 0;
      i++;
      this.idToIndex[i] = -1;
      this.indexToId[i] = -1;
      this.freeIDs[i] = i;
    }
    this.length = 0;
  }
}

class shiro.physics.container.$PhysicsIterator extends hl.Class {

  dynamic function __constructor__(i: shiro.physics.container.PhysicsContainer, _: Int) {
    this.i = i;
    this.a = a;
    this.l = this.a.length;
  }
}

class shiro.physics.container.$PhysicsIterator_shiro_physics_collision_Body extends hl.Class {

  dynamic function __constructor__(i: shiro.physics.container.PhysicsContainer_shiro_physics_collision_Body, _: Int) {
    this.i = i;
    this.a = a;
    this.l = this.a.length;
  }
}

class shiro.physics.container.PhysicsIterator {
  var i: Int;
  var l: Int;
  var a: shiro.physics.container.PhysicsContainer;

  static function __constructor__(a: shiro.physics.container.PhysicsIterator, i: shiro.physics.container.PhysicsContainer, _: Int) {
    this.i = i;
    this.a = a;
    this.l = this.a.length;
  }

  function hasNext(): Bool {
    if (this.l > this.i) {
    }
    return false;
  }

  function next(): Dynamic {
    reg4++;
    this.i = reg4;
    return this.a.container[this.i];
  }
}

class shiro.physics.container.PhysicsContainer {
  var container: other;
  var idToIndex: other;
  var indexToId: other;
  var freeIDs: other;
  var length: Int;
  var capacity: Int;
  var cl: hl.Class;

  static function __constructor__(cl: shiro.physics.container.PhysicsContainer, capacity: hl.Class, _: Int) {
    this.cl = cl;
    this.capacity = capacity;
    // alloc_carray@25691
    this.container = alloc_carray(cl.__type__, capacity);
    // alloc_array@333
    this.idToIndex = alloc_array(cl.__type__, capacity);
    // alloc_array@333
    this.indexToId = alloc_array(cl.__type__, capacity);
    // alloc_array@333
    this.freeIDs = alloc_array(cl.__type__, capacity);
    while (capacity > 0) {
      var i = 0;
      i++;
      this.idToIndex[i] = -1;
      this.indexToId[i] = -1;
      this.freeIDs[i] = i;
    }
    this.length = 0;
  }

  function resize(_: Int) {
    var oldContainer = this.container;
    var oldIdToIndex = this.idToIndex;
    var oldIndexToId = this.indexToId;
    var oldFreeIDs = this.freeIDs;
    var oldCapacity = this.capacity;
    // alloc_carray@25691
    this.container = alloc_carray(this.cl.__type__, newCapacity);
    // alloc_array@333
    this.idToIndex = alloc_array(this.cl.__type__, newCapacity);
    // alloc_array@333
    this.indexToId = alloc_array(this.cl.__type__, newCapacity);
    // alloc_array@333
    this.freeIDs = alloc_array(this.cl.__type__, newCapacity);
    // carray_blit@31219
    carray_blit(this.container, this.cl.__type__, 0, oldContainer, 0, this.length);
    // array_blit@16278
    array_blit(this.idToIndex, 0, oldIdToIndex, 0, oldCapacity);
    // array_blit@16278
    array_blit(this.indexToId, 0, oldIndexToId, 0, oldCapacity);
    // array_blit@16278
    array_blit(this.freeIDs, 0, oldFreeIDs, 0, oldCapacity);
    while (newCapacity > oldCapacity) {
      var i = oldCapacity;
      i++;
      this.idToIndex[i] = -1;
      this.indexToId[i] = -1;
      this.freeIDs[i] = i;
    }
    this.capacity = reg14;
  }

  function create(): Int {
    if (this.capacity <= this.length) {
      // resize@41450
      this.resize(this.capacity << 1);
    }
    var index = this.length;
    index++;
    this.length = index;
    var id = this.freeIDs[index];
    this.freeIDs[index] = -1;
    this.idToIndex[id] = index;
    this.indexToId[index] = id;
    return id;
  }

  function remove(_: Int) {
    var oldIndex = this.idToIndex[id];
    if (oldIndex == -1) {
      // thrown@23
      throw thrown("Element does not exist.")
    }
    if (this.length <= oldIndex) {
      // thrown@23
      throw thrown("assert")
    }
    this.idToIndex[id] = -1;
    this.length--;
    this.length = this.length;
    this.freeIDs[this.length] = id;
    if (oldIndex != this.length) {
      this.container[oldIndex] = this.container[this.length];
      var idToRefresh = this.indexToId[this.length];
      this.idToIndex[idToRefresh] = oldIndex;
      this.indexToId[oldIndex] = idToRefresh;
    }
    this.indexToId[this.length] = -1;
  }

  function get(_: Int): Dynamic {
    var idx = this.idToIndex[id];
    if (0 > idx) {
      // thrown@23
      throw thrown("assert")
    }
    var v = this.container[idx];
    return v;
  }

  function at(_: Int): Dynamic {
    return this.container[idx];
  }

  function iterator(): shiro.physics.container.PhysicsIterator {
    return new shiro.physics.container.PhysicsIterator@36289(this, 0);
  }
}

class shiro.physics.container.PhysicsIterator_shiro_physics_collision_Body {
  var i: Int;
  var l: Int;
  var a: shiro.physics.container.PhysicsContainer_shiro_physics_collision_Body;

  static function __constructor__(a: shiro.physics.container.PhysicsIterator_shiro_physics_collision_Body, i: shiro.physics.container.PhysicsContainer_shiro_physics_collision_Body, _: Int) {
    this.i = i;
    this.a = a;
    this.l = this.a.length;
  }

  function hasNext(): Bool {
    if (this.l > this.i) {
    }
    return false;
  }

  function next(): shiro.physics.collision.Body {
    reg4++;
    this.i = reg4;
    return this.a.container[this.i];
  }
}

