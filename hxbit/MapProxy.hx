// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.MapData extends hxbit.BaseProxy {
  var map: other;

  static function __constructor__(map: hxbit.MapData, _: other) {
    this.map = map;
  }

  function iterator(): other {
    return this.map.iterator();
  }
}

class hxbit.$MapData extends hl.Class {

  dynamic function __constructor__(_: other) {
    this.map = map;
  }
}

class hxbit._MapProxy.$MapProxy_Impl_ extends hl.Class {

  dynamic function toString(): <none> {
    return this.map.toString();
  }

  dynamic function exists(key: Dynamic): Bool {
    return this.map.exists(key);
  }

  dynamic function unbindHost() {
    // unbindHost@6885
    this.unbindHost();
  }

  dynamic function set(key: Dynamic, value: Dynamic) {
    if (this.obj != null) {
    }
  }

  dynamic function arrayWrite(k: Dynamic, v: Dynamic): Dynamic {
    if (this.obj != null) {
    }
    return v;
  }

  dynamic function copy(): hxbit.MapData {
    if (this == null) {
    }
    return new hxbit.MapData@937(this.map.copy());
  }

  dynamic function keyValueIterator(): other {
    return this.map.keyValueIterator();
  }

  dynamic function get___value(): other {
    if (this == null) {
      return null;
    }
    return this.map;
  }

  dynamic function remove(key: Dynamic): Bool {
    var b = this.map.remove(key);
    if (b) {
      if (this.obj != null) {
      }
    }
    return b;
  }

  dynamic function iterator(): other {
    return this.map.iterator();
  }

  dynamic function bindHost(o: other, bit: Int) {
    // bindHost@6884
    this.bindHost(o, bit);
  }

  dynamic function getMap(): other {
    if (this == null) {
      return null;
    }
    return this.map;
  }

  dynamic function get(key: Dynamic): Dynamic {
    return this.map.get(key);
  }

  dynamic function fromMap(): hxbit.MapData {
    if (map == null) {
      return null;
    }
    return new hxbit.MapData@937(map);
  }

  dynamic function keys(): other {
    return this.map.keys();
  }
}

class hxbit._MapProxy.$MapProxy2_Impl_ extends hl.Class {

  dynamic function get___value(): other {
    if (this == null) {
      return null;
    }
    return this.map;
  }

  dynamic function exists(key: Dynamic): Bool {
    return this.map.exists(key);
  }

  dynamic function keys(): other {
    return this.map.keys();
  }

  dynamic function unbindHost() {
    // unbindHost@6885
    this.unbindHost();
  }

  dynamic function set(key: Dynamic, value: Dynamic) {
    var prev = this.map.get(key);
    if (prev != null) {
      if (prev != null) {
        prev["unbindHost"]();
      }
    }
    if (value != null) {
      if (value != null) {
        if (this == null) {
        } else {
          if (this. == null) {
            this. = this;
          }
        }
        value["bindHost"](this, 0);
      }
    }
    if (this.obj != null) {
    }
  }

  dynamic function unbind(v: Dynamic) {
    if (v != null) {
      v["unbindHost"]();
    }
  }

  dynamic function bind(v: Dynamic) {
    if (v != null) {
      if (this == null) {
      } else {
        if (this. == null) {
          this. = this;
        }
      }
      v["bindHost"](this, 0);
    }
  }

  dynamic function remove(key: Dynamic): Bool {
    var v = this.map.get(key);
    var b = this.map.remove(key);
    if (b) {
      if (this.obj != null) {
      }
      if (v != null) {
        v["unbindHost"]();
      }
    }
    return b;
  }

  dynamic function toString(): <none> {
    return this.map.toString();
  }

  dynamic function getMap(): other {
    if (this == null) {
      return null;
    }
    return this.map;
  }

  dynamic function keyValueIterator(): other {
    return this.map.keyValueIterator();
  }

  dynamic function arrayWrite(k: Dynamic, v: Dynamic): Dynamic {
    if (this.map.get(k) != null) {
      if (this.map.get(k) != null) {
        this.map.get(k)["unbindHost"]();
      }
    }
    if (v != null) {
      if (v != null) {
        if (this == null) {
        } else {
          if (this. == null) {
            this. = this;
          }
        }
        v["bindHost"](this, 0);
      }
    }
    if (this.obj != null) {
    }
    return v;
  }

  dynamic function bindHost(o: other, bit: Int) {
    // bindHost@6884
    this.bindHost(o, bit);
  }

  dynamic function iterator(): other {
    return this.map.iterator();
  }

  dynamic function fromMap(): hxbit.MapData {
    if (map == null) {
      return null;
    }
    var m = new hxbit.MapData@937(map);
    // iterator@9445
    var x = m.iterator();
    while (x.hasNext()) {
      x = x.next();
      if (m == null) {
      }
      if (m. == null) {
        m. = m;
      }
      x["bindHost"](m, 0);
    }
    return m;
  }

  dynamic function copy(): hxbit.MapData {
    if (this == null) {
    }
    return new hxbit.MapData@937(this.map.copy());
  }

  dynamic function get(key: Dynamic): Dynamic {
    return this.map.get(key);
  }
}

