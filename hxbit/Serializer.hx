// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class hxbit.Serializer>

// <failed to decompile class hxbit.$Serializer>

class hxbit._Serializer.$NativeKeyValueIterator extends hl.Class {

  dynamic function __constructor__(_: other) {
    this.map = map;
    // hi64keys@30838
    this.keys = hi64keys(map);
    this.pos = 0;
    this.count = this.keys.length;
  }
}

class hxbit._Serializer.$UIDMap_Impl_ extends hl.Class {

  dynamic function get(id: other): Dynamic {
    // hi64get@14398
    return hi64get(this, id);
  }

  dynamic function remove(id: other): Bool {
    // hi64remove@16685
    return hi64remove(this, id);
  }

  dynamic function _hx_new(): other {
    return hi64alloc();
  }

  dynamic function iterator(): hl.NativeArrayIterator {
    return new hl.NativeArrayIterator@9277([missing expr]);
  }

  dynamic function set(id: other, v: Dynamic): Dynamic {
    // hi64set@16671
    hi64set(this, id, v);
    return v;
  }

  dynamic function keyValueIterator(): hxbit._Serializer.NativeKeyValueIterator {
    return new hxbit._Serializer.NativeKeyValueIterator@9279(this);
  }

  dynamic function exists(id: other): Bool {
    // hi64exists@17629
    return hi64exists(this, id);
  }
}

class hxbit._Serializer.NativeKeyValueIterator {
  var map: other;
  var keys: other;
  var pos: Int;
  var count: Int;

  static function __constructor__(map: hxbit._Serializer.NativeKeyValueIterator, _: other) {
    this.map = map;
    // hi64keys@30838
    this.keys = hi64keys(map);
    this.pos = 0;
    this.count = this.keys.length;
  }

  function hasNext(): Bool {
    if (this.count > this.pos) {
    }
    return false;
  }

  function next(): other {
    reg3++;
    this.pos = reg3;
    var k = this.keys[this.pos];
    // hi64get@14398
    return {key: k, value: hi64get(this.map, k)};
  }
}

static function <none>(v1: hl.Class, v2: hl.Class): Int {
  // getClassName@15770
  // getClassName@15770
  // dyn_compare@16406
  return dyn_compare(getClassName(v1), getClassName(v2));
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

