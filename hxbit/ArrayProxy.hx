// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.ArrayProxyData extends hxbit.BaseProxy {
  var array: hl.types.ArrayDyn;

  static function __constructor__(v: hxbit.ArrayProxyData, _: hl.types.ArrayDyn) {
    this.array = v;
  }

  function get_length(): Int {
    // get_length@552
    return this.array.get_length();
  }

  function iterator(): haxe.iterators.ArrayIterator {
    return new haxe.iterators.ArrayIterator@8845(this.array);
  }
}

class hxbit.$ArrayProxyData extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayDyn) {
    this.array = v;
  }
}

class hxbit.$ArrayProxyIterator extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayDyn) {
    this.a = a;
    this.index = 0;
  }
}

class hxbit._ArrayProxy.$ArrayProxy2_Impl_ extends hl.Class {

  dynamic function concat(a: hl.types.ArrayDyn): hl.types.ArrayDyn {
    // concat@556
    return this.array.concat(a);
  }

  dynamic function pop(): Dynamic {
    if (this.obj != null) {
    }
    // pop@558
    var e = this.array.pop();
    if (e != null) {
      e["unbindHost"]();
    }
    return e;
  }

  dynamic function insert(pos: Int, x: Dynamic) {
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

  dynamic function keyValueIterator(): haxe.iterators.ArrayKeyValueIterator {
    if (this == null) {
    }
    return new haxe.iterators.ArrayKeyValueIterator@8830(this.array);
  }

  dynamic function join(s: <none>): <none> {
    // join@557
    return this.array.join(s);
  }

  dynamic function mark() {
    if (this.obj != null) {
    }
  }

  dynamic function toString(): <none> {
    // toString@566
    return this.array.toString();
  }

  dynamic function reverse() {
    // reverse@560
    this.array.reverse();
    if (this.obj != null) {
    }
  }

  dynamic function unbindHost() {
    this.obj = null;
  }

  dynamic function set(idx: Int, v: Dynamic) {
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

  dynamic function indexOf(x: Dynamic, fromIndex: other): Int {
    // indexOf@571
    return this.array.indexOf(x, fromIndex);
  }

  dynamic function _hx_new(): hxbit.ArrayProxyData {
    return a;
  }

  dynamic function get___value(): hl.types.ArrayDyn {
    if (this == null) {
      return null;
    }
    return this.array;
  }

  dynamic function sort(cmp: Function) {
    // sort@564
    this.array.sort(cmp);
    if (this.obj != null) {
    }
  }

  dynamic function iterator(): hxbit.ArrayProxyIterator {
    if (this == null) {
    }
    return new hxbit.ArrayProxyIterator@8828(this.array);
  }

  dynamic function lastIndexOf(x: Dynamic, fromIndex: other): Int {
    // lastIndexOf@572
    return this.array.lastIndexOf(x, fromIndex);
  }

  dynamic function splice(pos: Int, len: Int): hl.types.ArrayDyn {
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

  dynamic function remove(x: Dynamic): Bool {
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

  dynamic function slice(pos: Int, end: other): hl.types.ArrayDyn {
    // slice@563
    return this.array.slice(pos, end);
  }

  dynamic function unshift(x: Dynamic) {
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

  dynamic function toIterable(): other {
    return this.array;
  }

  dynamic function copy(): hxbit.ArrayProxyData {
    return new hxbit.ArrayProxyData@935(this.array);
  }

  dynamic function filter(t: Function): hl.types.ArrayDyn {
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

  dynamic function map(t: Function): hl.types.ArrayDyn {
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

  dynamic function bindHost(o: other, bit: Int) {
    this.obj = o;
    this.bit = bit;
  }

  dynamic function getArray(): hl.types.ArrayDyn {
    if (this == null) {
      return null;
    }
    return this.array;
  }

  dynamic function shift(): Dynamic {
    if (this.obj != null) {
    }
    // shift@562
    var x = this.array.shift();
    if (x != null) {
      x["unbindHost"]();
    }
    return x;
  }

  dynamic function get(idx: Int): Dynamic {
    return this.array.array(idx);
  }

  dynamic function fromArray(): hxbit.ArrayProxyData {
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

  dynamic function contains(x: Dynamic): Bool {
    // contains@569
    return this.array.contains(x);
  }

  dynamic function push(x: Dynamic) {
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

  dynamic function unbind(v: Dynamic) {
    if (v != null) {
      v["unbindHost"]();
    }
  }
}

class hxbit.ArrayProxyIterator {
  var a: hl.types.ArrayDyn;
  var index: Int;

  static function __constructor__(a: hxbit.ArrayProxyIterator, _: hl.types.ArrayDyn) {
    this.a = a;
    this.index = 0;
  }

  function hasNext(): Bool {
    // get_length@552
    if (this.a.get_length() > this.index) {
    }
    return false;
  }

  function next(): Dynamic {
    reg3++;
    this.index = reg3;
    return this.a.array(this.index);
  }
}

class hxbit._ArrayProxy.$ArrayProxy_Impl_ extends hl.Class {

  dynamic function contains(x: Dynamic): Bool {
    // contains@569
    return this.array.contains(x);
  }

  dynamic function bindHost(o: other, bit: Int) {
    // bindHost@6884
    this.bindHost(o, bit);
  }

  dynamic function toString(): <none> {
    // toString@566
    return this.array.toString();
  }

  dynamic function insert(pos: Int, x: Dynamic) {
    // insert@568
    this.array.insert(pos, x);
    if (this.obj != null) {
    }
  }

  dynamic function pop(): Dynamic {
    if (this.obj != null) {
    }
    // pop@558
    return this.array.pop();
  }

  dynamic function toIterable(): other {
    return this.array;
  }

  dynamic function iterator(): hxbit.ArrayProxyIterator {
    if (this == null) {
    }
    return new hxbit.ArrayProxyIterator@8828(this.array);
  }

  dynamic function get(idx: Int): Dynamic {
    return this.array.array(idx);
  }

  dynamic function filter(t: Function): hl.types.ArrayDyn {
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

  dynamic function splice(pos: Int, len: Int): hl.types.ArrayDyn {
    if (this.obj != null) {
    }
    // splice@565
    return this.array.splice(pos, len);
  }

  dynamic function resize(len: Int) {
    if (this.obj != null) {
    }
    // resize@561
    this.array.resize(len);
  }

  dynamic function copy(): hxbit.ArrayProxyData {
    return new hxbit.ArrayProxyData@935(this.array);
  }

  dynamic function unbindHost() {
    // unbindHost@6885
    this.unbindHost();
  }

  dynamic function fromArray(): hxbit.ArrayProxyData {
    if (a == null) {
      return null;
    }
    return new hxbit.ArrayProxyData@935(a);
  }

  dynamic function set(idx: Int, v: Dynamic) {
    this.array.allowReinterpret(idx, v);
    if (this.obj != null) {
    }
  }

  dynamic function join(s: <none>): <none> {
    // join@557
    return this.array.join(s);
  }

  dynamic function indexOf(x: Dynamic, fromIndex: other): Int {
    // indexOf@571
    return this.array.indexOf(x, fromIndex);
  }

  dynamic function keyValueIterator(): haxe.iterators.ArrayKeyValueIterator {
    if (this == null) {
    }
    return new haxe.iterators.ArrayKeyValueIterator@8830(this.array);
  }

  dynamic function unshift(x: Dynamic) {
    if (this.obj != null) {
    }
    // unshift@567
    this.array.unshift(x);
  }

  dynamic function lastIndexOf(x: Dynamic, fromIndex: other): Int {
    // lastIndexOf@572
    return this.array.lastIndexOf(x, fromIndex);
  }

  dynamic function mark() {
    if (this.obj != null) {
    }
  }

  dynamic function concat(a: hl.types.ArrayDyn): hl.types.ArrayDyn {
    // concat@556
    return this.array.concat(a);
  }

  dynamic function map(t: Function): hl.types.ArrayDyn {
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

  dynamic function sort(cmp: Function) {
    // sort@564
    this.array.sort(cmp);
    if (this.obj != null) {
    }
  }

  dynamic function get___value(): hl.types.ArrayDyn {
    if (this == null) {
      return null;
    }
    return this.array;
  }

  dynamic function remove(x: Dynamic): Bool {
    // remove@570
    var r = this.array.remove(x);
    if (r) {
      if (this.obj != null) {
      }
    }
    return r;
  }

  dynamic function shift(): Dynamic {
    if (this.obj != null) {
    }
    // shift@562
    return this.array.shift();
  }

  dynamic function slice(pos: Int, end: other): hl.types.ArrayDyn {
    // slice@563
    return this.array.slice(pos, end);
  }

  dynamic function reverse() {
    // reverse@560
    this.array.reverse();
    if (this.obj != null) {
    }
  }

  dynamic function getArray(): hl.types.ArrayDyn {
    if (this == null) {
      return null;
    }
    return this.array;
  }

  dynamic function push(x: Dynamic) {
    // push@559
    if (this.obj != null) {
    }
  }

  dynamic function _hx_new(): hxbit.ArrayProxyData {
    return a;
  }
}

