// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit._MapProxy.MapProxy_Impl_ {

  static function toString(this: hxbit.MapData): <none> {
    return this.map.toString();
  }

  static function exists(this: hxbit.MapData, key: Dynamic): Bool {
    return this.map.exists(key);
  }

  static function unbindHost(this: hxbit.MapData) {
    // unbindHost@6885
    this.unbindHost();
  }

  static function set(this: hxbit.MapData, key: Dynamic, value: Dynamic) {
    if (this.obj != null) {
    }
  }

  static function arrayWrite(this: hxbit.MapData, k: Dynamic, v: Dynamic): Dynamic {
    if (this.obj != null) {
    }
    return v;
  }

  static function copy(this: hxbit.MapData): hxbit.MapData {
    if (this == null) {
    }
    return new hxbit.MapData@937(this.map.copy());
  }

  static function keyValueIterator(this: hxbit.MapData): other {
    return this.map.keyValueIterator();
  }

  static function get___value(this: hxbit.MapData): other {
    if (this == null) {
      return null;
    }
    return this.map;
  }

  static function remove(this: hxbit.MapData, key: Dynamic): Bool {
    var b = this.map.remove(key);
    if (b) {
      if (this.obj != null) {
      }
    }
    return b;
  }

  static function iterator(this: hxbit.MapData): other {
    return this.map.iterator();
  }

  static function bindHost(this: hxbit.MapData, o: other, bit: Int) {
    // bindHost@6884
    this.bindHost(o, bit);
  }

  static function getMap(this: hxbit.MapData): other {
    if (this == null) {
      return null;
    }
    return this.map;
  }

  static function get(this: hxbit.MapData, key: Dynamic): Dynamic {
    return this.map.get(key);
  }

  static function fromMap(map: other): hxbit.MapData {
    if (map == null) {
      return null;
    }
    return new hxbit.MapData@937(map);
  }

  static function keys(this: hxbit.MapData): other {
    return this.map.keys();
  }
}

