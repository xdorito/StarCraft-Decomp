// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit._MapProxy.MapProxy2_Impl_ {

  static function get___value(this: hxbit.MapData): other {
    if (this == null) {
      return null;
    }
    return this.map;
  }

  static function exists(this: hxbit.MapData, key: Dynamic): Bool {
    return this.map.exists(key);
  }

  static function keys(this: hxbit.MapData): other {
    return this.map.keys();
  }

  static function unbindHost(this: hxbit.MapData) {
    // unbindHost@6885
    this.unbindHost();
  }

  static function set(this: hxbit.MapData, key: Dynamic, value: Dynamic) {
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

  static function unbind(this: hxbit.MapData, v: Dynamic) {
    if (v != null) {
      v["unbindHost"]();
    }
  }

  static function bind(this: hxbit.MapData, v: Dynamic) {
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

  static function remove(this: hxbit.MapData, key: Dynamic): Bool {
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

  static function toString(this: hxbit.MapData): <none> {
    return this.map.toString();
  }

  static function getMap(this: hxbit.MapData): other {
    if (this == null) {
      return null;
    }
    return this.map;
  }

  static function keyValueIterator(this: hxbit.MapData): other {
    return this.map.keyValueIterator();
  }

  static function arrayWrite(this: hxbit.MapData, k: Dynamic, v: Dynamic): Dynamic {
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

  static function bindHost(this: hxbit.MapData, o: other, bit: Int) {
    // bindHost@6884
    this.bindHost(o, bit);
  }

  static function iterator(this: hxbit.MapData): other {
    return this.map.iterator();
  }

  static function fromMap(map: other): hxbit.MapData {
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

  static function copy(this: hxbit.MapData): hxbit.MapData {
    if (this == null) {
    }
    return new hxbit.MapData@937(this.map.copy());
  }

  static function get(this: hxbit.MapData, key: Dynamic): Dynamic {
    return this.map.get(key);
  }
}

