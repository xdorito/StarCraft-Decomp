// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.container.$StaticArray_shiro_physics_collision_HitResult extends hl.Class {

  dynamic function __constructor__(capacity: hl.Class, _: Int) {
    // alloc_carray@25691
    this.container = alloc_carray(cl.__type__, capacity);
    // alloc_array@333
    alloc_array(cl.__type__, 1)[0] = 0;
    this._length = alloc_array(cl.__type__, 1);
    this.capacity = capacity;
    this.cl = cl;
  }
}

class shiro.physics.container.$StaticArray_shiro_physics_collision_ShapeCastResult extends hl.Class {

  dynamic function __constructor__(capacity: hl.Class, _: Int) {
    // alloc_carray@25691
    this.container = alloc_carray(cl.__type__, capacity);
    // alloc_array@333
    alloc_array(cl.__type__, 1)[0] = 0;
    this._length = alloc_array(cl.__type__, 1);
    this.capacity = capacity;
    this.cl = cl;
  }
}

class shiro.physics.container.$StaticArray_shiro_physics_collision_ContactPoint extends hl.Class {

  dynamic function __constructor__(capacity: hl.Class, _: Int) {
    // alloc_carray@25691
    this.container = alloc_carray(cl.__type__, capacity);
    // alloc_array@333
    alloc_array(cl.__type__, 1)[0] = 0;
    this._length = alloc_array(cl.__type__, 1);
    this.capacity = capacity;
    this.cl = cl;
  }
}

class shiro.physics.container.$StaticArray_shiro_physics_collision_shapes_TriangleShape extends hl.Class {

  dynamic function __constructor__(capacity: hl.Class, _: Int) {
    // alloc_carray@25691
    this.container = alloc_carray(cl.__type__, capacity);
    // alloc_array@333
    alloc_array(cl.__type__, 1)[0] = 0;
    this._length = alloc_array(cl.__type__, 1);
    this.capacity = capacity;
    this.cl = cl;
  }
}

class shiro.physics.container.$StaticArray_shiro_physics_collision_broadphase_TreeNode extends hl.Class {

  dynamic function __constructor__(capacity: hl.Class, _: Int) {
    // alloc_carray@25691
    this.container = alloc_carray(cl.__type__, capacity);
    // alloc_array@333
    alloc_array(cl.__type__, 1)[0] = 0;
    this._length = alloc_array(cl.__type__, 1);
    this.capacity = capacity;
    this.cl = cl;
  }
}

class shiro.physics.container.StaticArray_shiro_physics_collision_broadphase_TreeNode {
  var container: other;
  var _length: other;
  var capacity: Int;
  var cl: hl.Class;

  static function __constructor__(cl: shiro.physics.container.StaticArray_shiro_physics_collision_broadphase_TreeNode, capacity: hl.Class, _: Int) {
    // alloc_carray@25691
    this.container = alloc_carray(cl.__type__, capacity);
    // alloc_array@333
    alloc_array(cl.__type__, 1)[0] = 0;
    this._length = alloc_array(cl.__type__, 1);
    this.capacity = capacity;
    this.cl = cl;
  }

  function get_length(): Int {
    // atomic_load32@31213
    return atomic_load32(this._length);
  }

  function resize(_: Int) {
    var oldContainer = this.container;
    this.capacity = newCapacity;
    // alloc_carray@25691
    this.container = alloc_carray(this.cl.__type__, newCapacity);
    // atomic_load32@31213
    // carray_blit@31219
    carray_blit(this.container, this.cl.__type__, 0, oldContainer, 0, atomic_load32(this._length));
  }

  function pushEmpty(): other {
    // atomic_load32@31213
    if (atomic_load32(this._length) == this.capacity) {
      // resize@12080
      this.resize(this.capacity << 1);
    }
    // atomic_add32@31206
    var idx = atomic_add32(this._length, 1);
    return this.container[idx];
  }

  function push(_: other) {
    // atomic_load32@31213
    if (atomic_load32(this._length) == this.capacity) {
      // resize@12080
      this.resize(this.capacity << 1);
    }
    // atomic_add32@31206
    if (0 <= atomic_add32(this._length, 1)) {
      // atomic_load32@31213
      if (atomic_load32(this._length) > atomic_add32(this._length, 1)) {
      }
    }
    this.container[atomic_add32(this._length, 1)] = value;
  }

  function pop(): other {
    // atomic_load32@31213
    if (atomic_load32(this._length) == 0) {
      return null;
    }
    // atomic_sub32@31207
    return this.container[atomic_sub32(this._length, 1) - 1];
  }

  function empty() {
    // atomic_store32@31214
  }

  function isFull(): Bool {
    // atomic_load32@31213
    if (atomic_load32(this._length) == this.capacity) {
    }
    return false;
  }

  function get(_: Int): other {
    if (0 <= pos) {
      // atomic_load32@31213
      if (atomic_load32(this._length) > pos) {
      }
    }
    return this.container[pos];
  }

  function getLast(): other {
    // atomic_load32@31213
    var len = atomic_load32(this._length);
    if (len == 0) {
      return null;
    }
    return this.container[len - 1];
  }

  function set(value: Int, _: other): other {
    if (0 <= pos) {
      // atomic_load32@31213
      if (atomic_load32(this._length) > pos) {
      }
    }
    this.container[pos] = value;
    return value;
  }

  function iterator(): shiro.physics.container.StaticArrayIterator_shiro_physics_collision_broadphase_TreeNode {
    return new shiro.physics.container.StaticArrayIterator_shiro_physics_collision_broadphase_TreeNode@36347(this, 0);
  }
}

class shiro.physics.container.StaticArray_shiro_physics_collision_shapes_TriangleShape {
  var container: other;
  var _length: other;
  var capacity: Int;
  var cl: hl.Class;

  static function __constructor__(cl: shiro.physics.container.StaticArray_shiro_physics_collision_shapes_TriangleShape, capacity: hl.Class, _: Int) {
    // alloc_carray@25691
    this.container = alloc_carray(cl.__type__, capacity);
    // alloc_array@333
    alloc_array(cl.__type__, 1)[0] = 0;
    this._length = alloc_array(cl.__type__, 1);
    this.capacity = capacity;
    this.cl = cl;
  }

  function get_length(): Int {
    // atomic_load32@31213
    return atomic_load32(this._length);
  }

  function resize(_: Int) {
    var oldContainer = this.container;
    this.capacity = newCapacity;
    // alloc_carray@25691
    this.container = alloc_carray(this.cl.__type__, newCapacity);
    // atomic_load32@31213
    // carray_blit@31219
    carray_blit(this.container, this.cl.__type__, 0, oldContainer, 0, atomic_load32(this._length));
  }

  function pushEmpty(): shiro.physics.collision.shapes.TriangleShape {
    // atomic_load32@31213
    if (atomic_load32(this._length) == this.capacity) {
      // resize@12042
      this.resize(this.capacity << 1);
    }
    // atomic_add32@31206
    var idx = atomic_add32(this._length, 1);
    return this.container[idx];
  }

  function push(_: shiro.physics.collision.shapes.TriangleShape) {
    // atomic_load32@31213
    if (atomic_load32(this._length) == this.capacity) {
      // resize@12042
      this.resize(this.capacity << 1);
    }
    // atomic_add32@31206
    if (0 <= atomic_add32(this._length, 1)) {
      // atomic_load32@31213
      if (atomic_load32(this._length) > atomic_add32(this._length, 1)) {
      }
    }
    this.container[atomic_add32(this._length, 1)] = value;
  }

  function pop(): shiro.physics.collision.shapes.TriangleShape {
    // atomic_load32@31213
    if (atomic_load32(this._length) == 0) {
      return null;
    }
    // atomic_sub32@31207
    return this.container[atomic_sub32(this._length, 1) - 1];
  }

  function empty() {
    // atomic_store32@31214
  }

  function isFull(): Bool {
    // atomic_load32@31213
    if (atomic_load32(this._length) == this.capacity) {
    }
    return false;
  }

  function get(_: Int): shiro.physics.collision.shapes.TriangleShape {
    if (0 <= pos) {
      // atomic_load32@31213
      if (atomic_load32(this._length) > pos) {
      }
    }
    return this.container[pos];
  }

  function getLast(): shiro.physics.collision.shapes.TriangleShape {
    // atomic_load32@31213
    var len = atomic_load32(this._length);
    if (len == 0) {
      return null;
    }
    return this.container[len - 1];
  }

  function set(value: Int, _: shiro.physics.collision.shapes.TriangleShape): shiro.physics.collision.shapes.TriangleShape {
    if (0 <= pos) {
      // atomic_load32@31213
      if (atomic_load32(this._length) > pos) {
      }
    }
    this.container[pos] = value;
    return value;
  }

  function iterator(): shiro.physics.container.StaticArrayIterator_shiro_physics_collision_shapes_TriangleShape {
    return new shiro.physics.container.StaticArrayIterator_shiro_physics_collision_shapes_TriangleShape@36351(this, 0);
  }
}

class shiro.physics.container.StaticArray_shiro_physics_collision_ContactPoint {
  var container: other;
  var _length: other;
  var capacity: Int;
  var cl: hl.Class;

  static function __constructor__(cl: shiro.physics.container.StaticArray_shiro_physics_collision_ContactPoint, capacity: hl.Class, _: Int) {
    // alloc_carray@25691
    this.container = alloc_carray(cl.__type__, capacity);
    // alloc_array@333
    alloc_array(cl.__type__, 1)[0] = 0;
    this._length = alloc_array(cl.__type__, 1);
    this.capacity = capacity;
    this.cl = cl;
  }

  function get_length(): Int {
    // atomic_load32@31213
    return atomic_load32(this._length);
  }

  function resize(_: Int) {
    var oldContainer = this.container;
    this.capacity = newCapacity;
    // alloc_carray@25691
    this.container = alloc_carray(this.cl.__type__, newCapacity);
    // atomic_load32@31213
    // carray_blit@31219
    carray_blit(this.container, this.cl.__type__, 0, oldContainer, 0, atomic_load32(this._length));
  }

  function pushEmpty(): shiro.physics.collision.ContactPoint {
    // atomic_load32@31213
    if (atomic_load32(this._length) == this.capacity) {
      // resize@11994
      this.resize(this.capacity << 1);
    }
    // atomic_add32@31206
    var idx = atomic_add32(this._length, 1);
    return this.container[idx];
  }

  function push(_: shiro.physics.collision.ContactPoint) {
    // atomic_load32@31213
    if (atomic_load32(this._length) == this.capacity) {
      // resize@11994
      this.resize(this.capacity << 1);
    }
    // atomic_add32@31206
    if (0 <= atomic_add32(this._length, 1)) {
      // atomic_load32@31213
      if (atomic_load32(this._length) > atomic_add32(this._length, 1)) {
      }
    }
    this.container[atomic_add32(this._length, 1)] = value;
  }

  function pop(): shiro.physics.collision.ContactPoint {
    // atomic_load32@31213
    if (atomic_load32(this._length) == 0) {
      return null;
    }
    // atomic_sub32@31207
    return this.container[atomic_sub32(this._length, 1) - 1];
  }

  function empty() {
    // atomic_store32@31214
  }

  function isFull(): Bool {
    // atomic_load32@31213
    if (atomic_load32(this._length) == this.capacity) {
    }
    return false;
  }

  function get(_: Int): shiro.physics.collision.ContactPoint {
    if (0 <= pos) {
      // atomic_load32@31213
      if (atomic_load32(this._length) > pos) {
      }
    }
    return this.container[pos];
  }

  function getLast(): shiro.physics.collision.ContactPoint {
    // atomic_load32@31213
    var len = atomic_load32(this._length);
    if (len == 0) {
      return null;
    }
    return this.container[len - 1];
  }

  function set(value: Int, _: shiro.physics.collision.ContactPoint): shiro.physics.collision.ContactPoint {
    if (0 <= pos) {
      // atomic_load32@31213
      if (atomic_load32(this._length) > pos) {
      }
    }
    this.container[pos] = value;
    return value;
  }

  function iterator(): shiro.physics.container.StaticArrayIterator_shiro_physics_collision_ContactPoint {
    return new shiro.physics.container.StaticArrayIterator_shiro_physics_collision_ContactPoint@36335(this, 0);
  }
}

class shiro.physics.container.StaticArray_shiro_physics_collision_ShapeCastResult {
  var container: other;
  var _length: other;
  var capacity: Int;
  var cl: hl.Class;

  static function __constructor__(cl: shiro.physics.container.StaticArray_shiro_physics_collision_ShapeCastResult, capacity: hl.Class, _: Int) {
    // alloc_carray@25691
    this.container = alloc_carray(cl.__type__, capacity);
    // alloc_array@333
    alloc_array(cl.__type__, 1)[0] = 0;
    this._length = alloc_array(cl.__type__, 1);
    this.capacity = capacity;
    this.cl = cl;
  }

  function get_length(): Int {
    // atomic_load32@31213
    return atomic_load32(this._length);
  }

  function resize(_: Int) {
    var oldContainer = this.container;
    this.capacity = newCapacity;
    // alloc_carray@25691
    this.container = alloc_carray(this.cl.__type__, newCapacity);
    // atomic_load32@31213
    // carray_blit@31219
    carray_blit(this.container, this.cl.__type__, 0, oldContainer, 0, atomic_load32(this._length));
  }

  function pushEmpty(): other {
    // atomic_load32@31213
    if (atomic_load32(this._length) == this.capacity) {
      // resize@11968
      this.resize(this.capacity << 1);
    }
    // atomic_add32@31206
    var idx = atomic_add32(this._length, 1);
    return this.container[idx];
  }

  function push(_: other) {
    // atomic_load32@31213
    if (atomic_load32(this._length) == this.capacity) {
      // resize@11968
      this.resize(this.capacity << 1);
    }
    // atomic_add32@31206
    if (0 <= atomic_add32(this._length, 1)) {
      // atomic_load32@31213
      if (atomic_load32(this._length) > atomic_add32(this._length, 1)) {
      }
    }
    this.container[atomic_add32(this._length, 1)] = value;
  }

  function pop(): other {
    // atomic_load32@31213
    if (atomic_load32(this._length) == 0) {
      return null;
    }
    // atomic_sub32@31207
    return this.container[atomic_sub32(this._length, 1) - 1];
  }

  function empty() {
    // atomic_store32@31214
  }

  function isFull(): Bool {
    // atomic_load32@31213
    if (atomic_load32(this._length) == this.capacity) {
    }
    return false;
  }

  function get(_: Int): other {
    if (0 <= pos) {
      // atomic_load32@31213
      if (atomic_load32(this._length) > pos) {
      }
    }
    return this.container[pos];
  }

  function getLast(): other {
    // atomic_load32@31213
    var len = atomic_load32(this._length);
    if (len == 0) {
      return null;
    }
    return this.container[len - 1];
  }

  function set(value: Int, _: other): other {
    if (0 <= pos) {
      // atomic_load32@31213
      if (atomic_load32(this._length) > pos) {
      }
    }
    this.container[pos] = value;
    return value;
  }

  function iterator(): shiro.physics.container.StaticArrayIterator_shiro_physics_collision_ShapeCastResult {
    return new shiro.physics.container.StaticArrayIterator_shiro_physics_collision_ShapeCastResult@36343(this, 0);
  }
}

class shiro.physics.container.StaticArray_shiro_physics_collision_HitResult {
  var container: other;
  var _length: other;
  var capacity: Int;
  var cl: hl.Class;

  static function __constructor__(cl: shiro.physics.container.StaticArray_shiro_physics_collision_HitResult, capacity: hl.Class, _: Int) {
    // alloc_carray@25691
    this.container = alloc_carray(cl.__type__, capacity);
    // alloc_array@333
    alloc_array(cl.__type__, 1)[0] = 0;
    this._length = alloc_array(cl.__type__, 1);
    this.capacity = capacity;
    this.cl = cl;
  }

  function get_length(): Int {
    // atomic_load32@31213
    return atomic_load32(this._length);
  }

  function resize(_: Int) {
    var oldContainer = this.container;
    this.capacity = newCapacity;
    // alloc_carray@25691
    this.container = alloc_carray(this.cl.__type__, newCapacity);
    // atomic_load32@31213
    // carray_blit@31219
    carray_blit(this.container, this.cl.__type__, 0, oldContainer, 0, atomic_load32(this._length));
  }

  function pushEmpty(): other {
    // atomic_load32@31213
    if (atomic_load32(this._length) == this.capacity) {
      // resize@11914
      this.resize(this.capacity << 1);
    }
    // atomic_add32@31206
    var idx = atomic_add32(this._length, 1);
    return this.container[idx];
  }

  function push(_: other) {
    // atomic_load32@31213
    if (atomic_load32(this._length) == this.capacity) {
      // resize@11914
      this.resize(this.capacity << 1);
    }
    // atomic_add32@31206
    if (0 <= atomic_add32(this._length, 1)) {
      // atomic_load32@31213
      if (atomic_load32(this._length) > atomic_add32(this._length, 1)) {
      }
    }
    this.container[atomic_add32(this._length, 1)] = value;
  }

  function pop(): other {
    // atomic_load32@31213
    if (atomic_load32(this._length) == 0) {
      return null;
    }
    // atomic_sub32@31207
    return this.container[atomic_sub32(this._length, 1) - 1];
  }

  function empty() {
    // atomic_store32@31214
  }

  function isFull(): Bool {
    // atomic_load32@31213
    if (atomic_load32(this._length) == this.capacity) {
    }
    return false;
  }

  function get(_: Int): other {
    if (0 <= pos) {
      // atomic_load32@31213
      if (atomic_load32(this._length) > pos) {
      }
    }
    return this.container[pos];
  }

  function getLast(): other {
    // atomic_load32@31213
    var len = atomic_load32(this._length);
    if (len == 0) {
      return null;
    }
    return this.container[len - 1];
  }

  function set(value: Int, _: other): other {
    if (0 <= pos) {
      // atomic_load32@31213
      if (atomic_load32(this._length) > pos) {
      }
    }
    this.container[pos] = value;
    return value;
  }

  function iterator(): shiro.physics.container.StaticArrayIterator_shiro_physics_collision_HitResult {
    return new shiro.physics.container.StaticArrayIterator_shiro_physics_collision_HitResult@36339(this, 0);
  }
}

class shiro.physics.container.$StaticArray extends hl.Class {

  dynamic function __constructor__(capacity: hl.Class, _: Int) {
    // alloc_carray@25691
    this.container = alloc_carray(cl.__type__, capacity);
    // alloc_array@333
    alloc_array(cl.__type__, 1)[0] = 0;
    this._length = alloc_array(cl.__type__, 1);
    this.capacity = capacity;
    this.cl = cl;
  }
}

class shiro.physics.container.$StaticArrayIterator extends hl.Class {

  dynamic function __constructor__(i: shiro.physics.container.StaticArray, _: Int) {
    this.i = i;
    this.a = a;
    // atomic_load32@31213
    this.l = atomic_load32(this.a._length);
  }
}

class shiro.physics.container.$StaticArrayIterator_shiro_physics_collision_ContactPoint extends hl.Class {

  dynamic function __constructor__(i: shiro.physics.container.StaticArray_shiro_physics_collision_ContactPoint, _: Int) {
    this.i = i;
    this.a = a;
    // atomic_load32@31213
    this.l = atomic_load32(this.a._length);
  }
}

class shiro.physics.container.$StaticArrayIterator_shiro_physics_collision_HitResult extends hl.Class {

  dynamic function __constructor__(i: shiro.physics.container.StaticArray_shiro_physics_collision_HitResult, _: Int) {
    this.i = i;
    this.a = a;
    // atomic_load32@31213
    this.l = atomic_load32(this.a._length);
  }
}

class shiro.physics.container.$StaticArrayIterator_shiro_physics_collision_ShapeCastResult extends hl.Class {

  dynamic function __constructor__(i: shiro.physics.container.StaticArray_shiro_physics_collision_ShapeCastResult, _: Int) {
    this.i = i;
    this.a = a;
    // atomic_load32@31213
    this.l = atomic_load32(this.a._length);
  }
}

class shiro.physics.container.$StaticArrayIterator_shiro_physics_collision_broadphase_TreeNode extends hl.Class {

  dynamic function __constructor__(i: shiro.physics.container.StaticArray_shiro_physics_collision_broadphase_TreeNode, _: Int) {
    this.i = i;
    this.a = a;
    // atomic_load32@31213
    this.l = atomic_load32(this.a._length);
  }
}

class shiro.physics.container.$StaticArrayIterator_shiro_physics_collision_shapes_TriangleShape extends hl.Class {

  dynamic function __constructor__(i: shiro.physics.container.StaticArray_shiro_physics_collision_shapes_TriangleShape, _: Int) {
    this.i = i;
    this.a = a;
    // atomic_load32@31213
    this.l = atomic_load32(this.a._length);
  }
}

class shiro.physics.container.StaticArray {
  var container: other;
  var _length: other;
  var capacity: Int;
  var cl: hl.Class;

  static function __constructor__(cl: shiro.physics.container.StaticArray, capacity: hl.Class, _: Int) {
    // alloc_carray@25691
    this.container = alloc_carray(cl.__type__, capacity);
    // alloc_array@333
    alloc_array(cl.__type__, 1)[0] = 0;
    this._length = alloc_array(cl.__type__, 1);
    this.capacity = capacity;
    this.cl = cl;
  }

  function get_length(): Int {
    // atomic_load32@31213
    return atomic_load32(this._length);
  }

  function resize(_: Int) {
    var oldContainer = this.container;
    this.capacity = newCapacity;
    // alloc_carray@25691
    this.container = alloc_carray(this.cl.__type__, newCapacity);
    // atomic_load32@31213
    // carray_blit@31219
    carray_blit(this.container, this.cl.__type__, 0, oldContainer, 0, atomic_load32(this._length));
  }

  function pushEmpty(): Dynamic {
    // atomic_load32@31213
    if (atomic_load32(this._length) == this.capacity) {
      // resize@41322
      this.resize(this.capacity << 1);
    }
    // atomic_add32@31206
    var idx = atomic_add32(this._length, 1);
    return this.container[idx];
  }

  function push(_: Dynamic) {
    // atomic_load32@31213
    if (atomic_load32(this._length) == this.capacity) {
      // resize@41322
      this.resize(this.capacity << 1);
    }
    // atomic_add32@31206
    if (0 <= atomic_add32(this._length, 1)) {
      // atomic_load32@31213
      if (atomic_load32(this._length) > atomic_add32(this._length, 1)) {
      }
    }
    this.container[atomic_add32(this._length, 1)] = value;
  }

  function pop(): Dynamic {
    // atomic_load32@31213
    if (atomic_load32(this._length) == 0) {
      return null;
    }
    // atomic_sub32@31207
    return this.container[atomic_sub32(this._length, 1) - 1];
  }

  function empty() {
    // atomic_store32@31214
  }

  function isFull(): Bool {
    // atomic_load32@31213
    if (atomic_load32(this._length) == this.capacity) {
    }
    return false;
  }

  function get(_: Int): Dynamic {
    if (0 <= pos) {
      // atomic_load32@31213
      if (atomic_load32(this._length) > pos) {
      }
    }
    return this.container[pos];
  }

  function getLast(): Dynamic {
    // atomic_load32@31213
    var len = atomic_load32(this._length);
    if (len == 0) {
      return null;
    }
    return this.container[len - 1];
  }

  function set(value: Int, _: Dynamic): Dynamic {
    if (0 <= pos) {
      // atomic_load32@31213
      if (atomic_load32(this._length) > pos) {
      }
    }
    this.container[pos] = value;
    return value;
  }

  function iterator(): shiro.physics.container.StaticArrayIterator {
    return new shiro.physics.container.StaticArrayIterator@36321(this, 0);
  }
}

class shiro.physics.container.StaticArrayIterator {
  var i: Int;
  var l: Int;
  var a: shiro.physics.container.StaticArray;

  static function __constructor__(a: shiro.physics.container.StaticArrayIterator, i: shiro.physics.container.StaticArray, _: Int) {
    this.i = i;
    this.a = a;
    // atomic_load32@31213
    this.l = atomic_load32(this.a._length);
  }

  function hasNext(): Bool {
    if (this.l > this.i) {
    }
    return false;
  }

  function next(): Dynamic {
    reg3++;
    this.i = reg3;
    if (0 <= this.i) {
      // atomic_load32@31213
      if (atomic_load32(this.a._length) > this.i) {
      }
    }
    return this.a.container[this.i];
  }
}

class shiro.physics.container.StaticArrayIterator_shiro_physics_collision_ContactPoint {
  var i: Int;
  var l: Int;
  var a: shiro.physics.container.StaticArray_shiro_physics_collision_ContactPoint;

  static function __constructor__(a: shiro.physics.container.StaticArrayIterator_shiro_physics_collision_ContactPoint, i: shiro.physics.container.StaticArray_shiro_physics_collision_ContactPoint, _: Int) {
    this.i = i;
    this.a = a;
    // atomic_load32@31213
    this.l = atomic_load32(this.a._length);
  }

  function hasNext(): Bool {
    if (this.l > this.i) {
    }
    return false;
  }

  function next(): shiro.physics.collision.ContactPoint {
    reg3++;
    this.i = reg3;
    if (0 <= this.i) {
      // atomic_load32@31213
      if (atomic_load32(this.a._length) > this.i) {
      }
    }
    return this.a.container[this.i];
  }
}

class shiro.physics.container.StaticArrayIterator_shiro_physics_collision_HitResult {
  var i: Int;
  var l: Int;
  var a: shiro.physics.container.StaticArray_shiro_physics_collision_HitResult;

  static function __constructor__(a: shiro.physics.container.StaticArrayIterator_shiro_physics_collision_HitResult, i: shiro.physics.container.StaticArray_shiro_physics_collision_HitResult, _: Int) {
    this.i = i;
    this.a = a;
    // atomic_load32@31213
    this.l = atomic_load32(this.a._length);
  }

  function hasNext(): Bool {
    if (this.l > this.i) {
    }
    return false;
  }

  function next(): other {
    reg3++;
    this.i = reg3;
    if (0 <= this.i) {
      // atomic_load32@31213
      if (atomic_load32(this.a._length) > this.i) {
      }
    }
    return this.a.container[this.i];
  }
}

class shiro.physics.container.StaticArrayIterator_shiro_physics_collision_ShapeCastResult {
  var i: Int;
  var l: Int;
  var a: shiro.physics.container.StaticArray_shiro_physics_collision_ShapeCastResult;

  static function __constructor__(a: shiro.physics.container.StaticArrayIterator_shiro_physics_collision_ShapeCastResult, i: shiro.physics.container.StaticArray_shiro_physics_collision_ShapeCastResult, _: Int) {
    this.i = i;
    this.a = a;
    // atomic_load32@31213
    this.l = atomic_load32(this.a._length);
  }

  function hasNext(): Bool {
    if (this.l > this.i) {
    }
    return false;
  }

  function next(): other {
    reg3++;
    this.i = reg3;
    if (0 <= this.i) {
      // atomic_load32@31213
      if (atomic_load32(this.a._length) > this.i) {
      }
    }
    return this.a.container[this.i];
  }
}

class shiro.physics.container.StaticArrayIterator_shiro_physics_collision_broadphase_TreeNode {
  var i: Int;
  var l: Int;
  var a: shiro.physics.container.StaticArray_shiro_physics_collision_broadphase_TreeNode;

  static function __constructor__(a: shiro.physics.container.StaticArrayIterator_shiro_physics_collision_broadphase_TreeNode, i: shiro.physics.container.StaticArray_shiro_physics_collision_broadphase_TreeNode, _: Int) {
    this.i = i;
    this.a = a;
    // atomic_load32@31213
    this.l = atomic_load32(this.a._length);
  }

  function hasNext(): Bool {
    if (this.l > this.i) {
    }
    return false;
  }

  function next(): other {
    reg3++;
    this.i = reg3;
    if (0 <= this.i) {
      // atomic_load32@31213
      if (atomic_load32(this.a._length) > this.i) {
      }
    }
    return this.a.container[this.i];
  }
}

class shiro.physics.container.StaticArrayIterator_shiro_physics_collision_shapes_TriangleShape {
  var i: Int;
  var l: Int;
  var a: shiro.physics.container.StaticArray_shiro_physics_collision_shapes_TriangleShape;

  static function __constructor__(a: shiro.physics.container.StaticArrayIterator_shiro_physics_collision_shapes_TriangleShape, i: shiro.physics.container.StaticArray_shiro_physics_collision_shapes_TriangleShape, _: Int) {
    this.i = i;
    this.a = a;
    // atomic_load32@31213
    this.l = atomic_load32(this.a._length);
  }

  function hasNext(): Bool {
    if (this.l > this.i) {
    }
    return false;
  }

  function next(): shiro.physics.collision.shapes.TriangleShape {
    reg3++;
    this.i = reg3;
    if (0 <= this.i) {
      // atomic_load32@31213
      if (atomic_load32(this.a._length) > this.i) {
      }
    }
    return this.a.container[this.i];
  }
}

