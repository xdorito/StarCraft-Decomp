// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit._ArrayProxy.ArrayProxy_Impl_ {

  static function contains(this: hxbit.ArrayProxyData, x: Dynamic): Bool {
    // contains@569
    return this.array.contains(x);
  }

  static function bindHost(this: hxbit.ArrayProxyData, o: other, bit: Int) {
    // bindHost@6884
    this.bindHost(o, bit);
  }

  static function toString(this: hxbit.ArrayProxyData): <none> {
    // toString@566
    return this.array.toString();
  }

  static function insert(this: hxbit.ArrayProxyData, pos: Int, x: Dynamic) {
    // insert@568
    this.array.insert(pos, x);
    if (this.obj != null) {
    }
  }

  static function pop(this: hxbit.ArrayProxyData): Dynamic {
    if (this.obj != null) {
    }
    // pop@558
    return this.array.pop();
  }

  static function toIterable(this: hxbit.ArrayProxyData): other {
    return this.array;
  }

  static function iterator(this: hxbit.ArrayProxyData): hxbit.ArrayProxyIterator {
    if (this == null) {
    }
    return new hxbit.ArrayProxyIterator@8828(this.array);
  }

  static function get(this: hxbit.ArrayProxyData, idx: Int): Dynamic {
    return this.array.array(idx);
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

  static function splice(this: hxbit.ArrayProxyData, pos: Int, len: Int): hl.types.ArrayDyn {
    if (this.obj != null) {
    }
    // splice@565
    return this.array.splice(pos, len);
  }

  static function resize(this: hxbit.ArrayProxyData, len: Int) {
    if (this.obj != null) {
    }
    // resize@561
    this.array.resize(len);
  }

  static function copy(this: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    return new hxbit.ArrayProxyData@935(this.array);
  }

  static function unbindHost(this: hxbit.ArrayProxyData) {
    // unbindHost@6885
    this.unbindHost();
  }

  static function fromArray(a: hl.types.ArrayDyn): hxbit.ArrayProxyData {
    if (a == null) {
      return null;
    }
    return new hxbit.ArrayProxyData@935(a);
  }

  static function set(this: hxbit.ArrayProxyData, idx: Int, v: Dynamic) {
    this.array.allowReinterpret(idx, v);
    if (this.obj != null) {
    }
  }

  static function join(this: hxbit.ArrayProxyData, s: <none>): <none> {
    // join@557
    return this.array.join(s);
  }

  static function indexOf(this: hxbit.ArrayProxyData, x: Dynamic, fromIndex: other): Int {
    // indexOf@571
    return this.array.indexOf(x, fromIndex);
  }

  static function keyValueIterator(this: hxbit.ArrayProxyData): haxe.iterators.ArrayKeyValueIterator {
    if (this == null) {
    }
    return new haxe.iterators.ArrayKeyValueIterator@8830(this.array);
  }

  static function unshift(this: hxbit.ArrayProxyData, x: Dynamic) {
    if (this.obj != null) {
    }
    // unshift@567
    this.array.unshift(x);
  }

  static function lastIndexOf(this: hxbit.ArrayProxyData, x: Dynamic, fromIndex: other): Int {
    // lastIndexOf@572
    return this.array.lastIndexOf(x, fromIndex);
  }

  static function mark(this: hxbit.ArrayProxyData) {
    if (this.obj != null) {
    }
  }

  static function concat(this: hxbit.ArrayProxyData, a: hl.types.ArrayDyn): hl.types.ArrayDyn {
    // concat@556
    return this.array.concat(a);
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

  static function sort(this: hxbit.ArrayProxyData, cmp: Function) {
    // sort@564
    this.array.sort(cmp);
    if (this.obj != null) {
    }
  }

  static function get___value(this: hxbit.ArrayProxyData): hl.types.ArrayDyn {
    if (this == null) {
      return null;
    }
    return this.array;
  }

  static function remove(this: hxbit.ArrayProxyData, x: Dynamic): Bool {
    // remove@570
    var r = this.array.remove(x);
    if (r) {
      if (this.obj != null) {
      }
    }
    return r;
  }

  static function shift(this: hxbit.ArrayProxyData): Dynamic {
    if (this.obj != null) {
    }
    // shift@562
    return this.array.shift();
  }

  static function slice(this: hxbit.ArrayProxyData, pos: Int, end: other): hl.types.ArrayDyn {
    // slice@563
    return this.array.slice(pos, end);
  }

  static function reverse(this: hxbit.ArrayProxyData) {
    // reverse@560
    this.array.reverse();
    if (this.obj != null) {
    }
  }

  static function getArray(this: hxbit.ArrayProxyData): hl.types.ArrayDyn {
    if (this == null) {
      return null;
    }
    return this.array;
  }

  static function push(this: hxbit.ArrayProxyData, x: Dynamic) {
    // push@559
    if (this.obj != null) {
    }
  }

  static function _hx_new(a: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    return a;
  }
}

