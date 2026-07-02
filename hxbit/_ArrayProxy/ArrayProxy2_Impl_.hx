// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit._ArrayProxy.ArrayProxy2_Impl_ {

  static function concat(this: hxbit.ArrayProxyData, a: hl.types.ArrayDyn): hl.types.ArrayDyn {
    // concat@556
    return this.array.concat(a);
  }

  static function pop(this: hxbit.ArrayProxyData): Dynamic {
    if (this.obj != null) {
    }
    // pop@558
    var e = this.array.pop();
    if (e != null) {
      e["unbindHost"]();
    }
    return e;
  }

  static function insert(this: hxbit.ArrayProxyData, pos: Int, x: Dynamic) {
    if (x != null) {
      if (this == null) {
      } else {
        if (this. == null) {
          this. = this;
        }
      }
      x["bindHost"](this, 0);
    }
    // insert@568
    this.array.insert(pos, x);
    if (this.obj != null) {
    }
  }

  static function keyValueIterator(this: hxbit.ArrayProxyData): haxe.iterators.ArrayKeyValueIterator {
    if (this == null) {
    }
    return new haxe.iterators.ArrayKeyValueIterator@8830(this.array);
  }

  static function join(this: hxbit.ArrayProxyData, s: <none>): <none> {
    // join@557
    return this.array.join(s);
  }

  static function mark(this: hxbit.ArrayProxyData) {
    if (this.obj != null) {
    }
  }

  static function toString(this: hxbit.ArrayProxyData): <none> {
    // toString@566
    return this.array.toString();
  }

  static function reverse(this: hxbit.ArrayProxyData) {
    // reverse@560
    this.array.reverse();
    if (this.obj != null) {
    }
  }

  static function unbindHost(this: hxbit.ArrayProxyData) {
    this.obj = null;
  }

  static function set(this: hxbit.ArrayProxyData, idx: Int, v: Dynamic) {
    if (this.array.array(idx) != null) {
      this.array.array(idx)["unbindHost"]();
    }
    if (v != null) {
      if (this == null) {
      } else {
        if (this. == null) {
          this. = this;
        }
      }
      v["bindHost"](this, 0);
    }
    this.array.allowReinterpret(idx, v);
    if (this.obj != null) {
    }
  }

  static function indexOf(this: hxbit.ArrayProxyData, x: Dynamic, fromIndex: other): Int {
    // indexOf@571
    return this.array.indexOf(x, fromIndex);
  }

  static function _hx_new(a: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    return a;
  }

  static function get___value(this: hxbit.ArrayProxyData): hl.types.ArrayDyn {
    if (this == null) {
      return null;
    }
    return this.array;
  }

  static function sort(this: hxbit.ArrayProxyData, cmp: Function) {
    // sort@564
    this.array.sort(cmp);
    if (this.obj != null) {
    }
  }

  static function iterator(this: hxbit.ArrayProxyData): hxbit.ArrayProxyIterator {
    if (this == null) {
    }
    return new hxbit.ArrayProxyIterator@8828(this.array);
  }

  static function lastIndexOf(this: hxbit.ArrayProxyData, x: Dynamic, fromIndex: other): Int {
    // lastIndexOf@572
    return this.array.lastIndexOf(x, fromIndex);
  }

  static function splice(this: hxbit.ArrayProxyData, pos: Int, len: Int): hl.types.ArrayDyn {
    if (this.obj != null) {
    }
    // splice@565
    var objs = this.array.splice(pos, len);
    while (objs.get_length() > 0) {
      // get_length@552
      var o = objs.array(0);
      0++;
      if (o != null) {
        o["unbindHost"]();
      }
    }
    return objs;
  }

  static function remove(this: hxbit.ArrayProxyData, x: Dynamic): Bool {
    // remove@570
    var r = this.array.remove(x);
    if (r) {
      if (x != null) {
        x["unbindHost"]();
      }
      if (this.obj != null) {
      }
    }
    return r;
  }

  static function slice(this: hxbit.ArrayProxyData, pos: Int, end: other): hl.types.ArrayDyn {
    // slice@563
    return this.array.slice(pos, end);
  }

  static function unshift(this: hxbit.ArrayProxyData, x: Dynamic) {
    if (this.obj != null) {
    }
    if (x != null) {
      if (this == null) {
      } else {
        if (this. == null) {
          this. = this;
        }
      }
      x["bindHost"](this, 0);
    }
    // unshift@567
    this.array.unshift(x);
  }

  static function bind(this: hxbit.ArrayProxyData, v: Dynamic) {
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

  static function toIterable(this: hxbit.ArrayProxyData): other {
    return this.array;
  }

  static function copy(this: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    return new hxbit.ArrayProxyData@935(this.array);
  }

  static function filter(this: hxbit.ArrayProxyData, t: Function): hl.types.ArrayDyn {
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (this.array.get_length() > 0) {
      // get_length@552
      0++;
      if (t(this.array.array(0))) {
        // push@559
      }
    }
    return alloc(<none>(alloc_array([missing expr], 0)), true);
  }

  static function map(this: hxbit.ArrayProxyData, t: Function): hl.types.ArrayDyn {
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (this.array.get_length() > 0) {
      // get_length@552
      0++;
      // push@559
    }
    return alloc(<none>(alloc_array([missing expr], 0)), true);
  }

  static function bindHost(this: hxbit.ArrayProxyData, o: other, bit: Int) {
    this.obj = o;
    this.bit = bit;
  }

  static function getArray(this: hxbit.ArrayProxyData): hl.types.ArrayDyn {
    if (this == null) {
      return null;
    }
    return this.array;
  }

  static function shift(this: hxbit.ArrayProxyData): Dynamic {
    if (this.obj != null) {
    }
    // shift@562
    var x = this.array.shift();
    if (x != null) {
      x["unbindHost"]();
    }
    return x;
  }

  static function get(this: hxbit.ArrayProxyData, idx: Int): Dynamic {
    return this.array.array(idx);
  }

  static function fromArray(a: hl.types.ArrayDyn): hxbit.ArrayProxyData {
    if (a == null) {
      return null;
    }
    var p = new hxbit.ArrayProxyData@935(a);
    while (a.get_length() > 0) {
      // get_length@552
      var x = a.array(0);
      0++;
      if (x != null) {
        if (p == null) {
        }
        if (p. == null) {
          p. = p;
        }
        x["bindHost"](p, 0);
      }
    }
    return p;
  }

  static function contains(this: hxbit.ArrayProxyData, x: Dynamic): Bool {
    // contains@569
    return this.array.contains(x);
  }

  static function push(this: hxbit.ArrayProxyData, x: Dynamic) {
    if (x != null) {
      if (this == null) {
      } else {
        if (this. == null) {
          this. = this;
        }
      }
      x["bindHost"](this, 0);
    }
    // push@559
    if (this.obj != null) {
    }
  }

  static function unbind(this: hxbit.ArrayProxyData, v: Dynamic) {
    if (v != null) {
      v["unbindHost"]();
    }
  }
}

