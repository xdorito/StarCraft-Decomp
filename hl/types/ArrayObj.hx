// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hl.types.ArrayObj extends hl.types.ArrayBase {
  var array: other;

  static function allocUI16(bytes: hl.Bytes, length: Int): hl.types.ArrayBytes_hl_UI16 {
    return [missing expr];
  }

  static function allocGUID(bytes: hl.Bytes, length: Int): hl.types.ArrayBytes_hl_GUID {
    return [missing expr];
  }

  static function allocF64(bytes: hl.Bytes, length: Int): hl.types.ArrayBytes_Float {
    return [missing expr];
  }

  static function allocI32(bytes: hl.Bytes, length: Int): hl.types.ArrayBytes_Int {
    return [missing expr];
  }

  static function allocUI8(bytes: hl.Bytes, length: Int): hl.types.ArrayBytes_hl_UI8 {
    return [missing expr];
  }

  static function allocI64(bytes: hl.Bytes, length: Int): hl.types.ArrayBytes_hl_I64 {
    return [missing expr];
  }

  static function allocF32(bytes: hl.Bytes, length: Int): hl.types.ArrayBytes_hl_F32 {
    return [missing expr];
  }

  function concat(_: hl.types.ArrayObj): hl.types.ArrayObj {
    // alloc_array@333
    var arr = alloc_array([missing expr], this.length + a.length);
    // array_blit@16278
    array_blit(arr, 0, this.array, 0, this.length);
    // array_blit@16278
    array_blit(arr, this.length, a.array, 0, a.length);
    // <none>@334
    return <none>(arr);
  }

  function join(_: <none>): <none> {
    var b = new StringBuf@3665();
    while (this.length > 0) {
      var i = 0;
      i++;
      if (i > 0) {
        // add@377
        b.add(sep);
      }
      // add@377
      b.add(this.array[i]);
    }
    // toString@380
    return b.toString();
  }

  function isArrayObj(): Bool {
    return true;
  }

  function pop(): Dynamic {
    if (this.length == 0) {
      return null;
    }
    this.length--;
    this.length = this.length;
    var v = this.array[this.length];
    this.array[this.length] = null;
    return v;
  }

  function push(_: Dynamic): Int {
    var len = this.length;
    if (this.array.length == len) {
      // __expand@84
      this.__expand(len);
    } else {
      this.length++;
      this.length = this.length;
    }
    this.array[len] = x;
    return this.length;
  }

  function reverse() {
    while (this.length >> 1 > 0) {
      var i = 0;
      i++;
      var k = this.length - 1 - i;
      var tmp = this.array[i];
      this.array[i] = this.array[k];
      this.array[k] = tmp;
    }
  }

  function shift(): Dynamic {
    if (this.length == 0) {
      return null;
    }
    this.length--;
    this.length = this.length;
    var v = this.array[0];
    // array_blit@16278
    array_blit(this.array, 0, this.array, 1, this.length);
    this.array[this.length] = null;
    return v;
  }

  function slice(end: Int, _: other): hl.types.ArrayBase {
    if (0 > pos) {
      pos = this.length + pos;
      if (0 > pos) {
        pos = 0;
      }
    }
    if (end == null) {
      var pend = this.length;
    } else {
      pend = end;
      if (0 > pend) {
        pend = pend + this.length;
      }
      if (pend > this.length) {
        pend = this.length;
      }
    }
    var len = pend - pos;
    if (0 > len) {
      return new hl.types.ArrayObj@45();
    }
    // alloc_array@333
    // array_blit@16278
    array_blit(alloc_array([missing expr], len), 0, this.array, pos, len);
    // <none>@334
    return <none>(alloc_array([missing expr], len));
  }

  function sort(_: Function) {
    // sort@24926
    sort(this, f);
  }

  function splice(len: Int, _: Int): hl.types.ArrayBase {
    if (0 > len) {
      return new hl.types.ArrayObj@45();
    }
    if (0 > pos) {
      pos = this.length + pos;
      if (0 > pos) {
        pos = 0;
      }
    }
    if (pos > this.length) {
      pos = 0;
      len = 0;
    } else {
      if (pos + len > this.length) {
        len = this.length - pos;
        if (0 > len) {
          len = 0;
        }
      }
    }
    var a = this.array;
    // alloc_array@333
    // array_blit@16278
    array_blit(alloc_array([missing expr], len), 0, a, pos, len);
    // <none>@334
    var ret = <none>(alloc_array([missing expr], len));
    var end = pos + len;
    // array_blit@16278
    array_blit(a, pos, a, end, this.length - end);
    this.length = this.length - len;
    while (0 <= len) {
      len--;
      a[this.length + len] = null;
    }
    return ret;
  }

  function toString(): <none> {
    if (5 <= $Std.toStringDepth) {
      return "...";
    }
    $Std.toStringDepth++;
    $Std.toStringDepth = $Std.toStringDepth;
    var b = new StringBuf@3665();
    // addChar@379
    b.addChar(91);
    try {
      while (this.length > 0) {
        var i = 0;
        i++;
        if (i > 0) {
          // addChar@379
          b.addChar(44);
        }
        // add@377
        b.add(this.array[i]);
      }
    }
    // caught@2493
    var e = caught(this.array[i]).__exceptionMessage();
    $Std.toStringDepth--;
    $Std.toStringDepth = $Std.toStringDepth;
    throw e
    // addChar@379
    b.addChar(93);
    $Std.toStringDepth--;
    $Std.toStringDepth = $Std.toStringDepth;
    // toString@380
    return b.toString();
  }

  function unshift(_: Dynamic) {
    if (this.length == this.array.length) {
      // __expand@84
      this.__expand(this.length);
    } else {
      this.length++;
      this.length = this.length;
    }
    // array_blit@16278
    array_blit(this.array, 1, this.array, 0, this.length - 1);
    this.array[0] = x;
  }

  function insert(x: Int, _: Dynamic) {
    if (0 > pos) {
      pos = this.length + pos;
      if (0 > pos) {
        pos = 0;
      }
    } else {
      if (pos > this.length) {
        pos = this.length;
      }
    }
    if (this.length == this.array.length) {
      // __expand@84
      this.__expand(this.length);
    } else {
      this.length++;
      this.length = this.length;
    }
    // array_blit@16278
    array_blit(this.array, pos + 1, this.array, pos, this.length - pos - 1);
    this.array[pos] = x;
  }

  function contains(_: Dynamic): Bool {
    // indexOf@75
    if (this.indexOf(x, null) != -1) {
    }
    return false;
  }

  function remove(_: Dynamic): Bool {
    // indexOf@75
    var i = this.indexOf(x, null);
    if (0 > i) {
      return false;
    }
    this.length--;
    this.length = this.length;
    // array_blit@16278
    array_blit(this.array, i, this.array, i + 1, this.length - i);
    this.array[this.length] = null;
    return true;
  }

  function indexOf(fromIndex: Dynamic, _: other): Int {
    var i = fromIndex;
    if (0 > i) {
      i = i + this.length;
      if (0 > i) {
        i = 0;
      }
    }
    var length = this.length;
    var array = this.array;
    while (length > i) {
      if (array[i] == x) {
        return i;
      }
      i++;
    }
    return -1;
  }

  function blit(src: Int, srcpos: hl.types.ArrayAccess, len: Int, _: Int) {
    src = src;
    if (0 <= pos) {
      if (0 <= srcpos) {
        if (0 <= len) {
          if (pos + len <= this.length) {
          }
        }
      }
    }
    if (srcpos + len > src.length) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    // array_blit@16278
    array_blit(this.array, pos, src.array, srcpos, len);
  }

  function lastIndexOf(fromIndex: Dynamic, _: other): Int {
    var len = this.length;
    var i = if (fromIndex != null) {
      fromIndex;
    } else {
      len - 1;
    };
    if (len <= i) {
      i = len - 1;
    } else {
      if (0 > i) {
        i = i + len;
      }
    }
    while (0 <= i) {
      if (this.array[i] == x) {
        return i;
      }
      i--;
    }
    return -1;
  }

  function copy(): hl.types.ArrayObj {
    // alloc_array@333
    var n = alloc_array([missing expr], this.length);
    // array_blit@16278
    array_blit(n, 0, this.array, 0, this.length);
    // <none>@334
    return <none>(n);
  }

  function iterator(): haxe.iterators.ArrayIterator {
    return new hl.types.ArrayObjIterator@25363(this);
  }

  function keyValueIterator(): haxe.iterators.ArrayKeyValueIterator {
    return new haxe.iterators.ArrayKeyValueIterator@8830(this);
  }

  function map(_: Function): hl.types.ArrayDyn {
    var a = new hl.types.ArrayObj@45();
    if (this.length > 0) {
      // __expand@84
      a.__expand(this.length - 1);
    }
    while (this.length > 0) {
      var i = 0;
      i++;
      a.array[i] = f(this.array[i]);
    }
    // alloc@626
    return alloc(a, true);
  }

  function filter(_: Function): hl.types.ArrayObj {
    var a = new hl.types.ArrayObj@45();
    while (this.length > 0) {
      var i = 0;
      i++;
      var v = this.array[i];
      if (f(v)) {
        // push@64
      }
    }
    return a;
  }

  function resize(_: Int) {
    if (len > this.length) {
      // __expand@84
      this.__expand(len - 1);
    } else {
      if (this.length > len) {
        while (this.length > len) {
          var i = len;
          i++;
          this.array[i] = null;
        }
        this.length = reg3;
      }
    }
  }

  function __expand(_: Int) {
    if (0 > index) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Invalid array index " + index)
    }
    var newlen = reg3 + 1;
    var size = this.array.length;
    if (newlen > size) {
      var next = size * 3 >> 1;
      if (newlen > next) {
        next = newlen;
      }
      // alloc_array@333
      var arr2 = alloc_array([missing expr], next);
      // array_blit@16278
      array_blit(arr2, 0, this.array, 0, this.length);
      this.array = arr2;
    }
    this.length = next;
  }

  function getDyn(_: Int): Dynamic {
    if (this.length <= pos) {
      return null;
    }
    return this.array[pos];
  }

  function setDyn(v: Int, _: Dynamic) {
    if (this.length <= pos) {
      // __expand@84
      this.__expand(pos);
    }
    // array_type@16283
    // value_cast@16390
    this.array[pos] = value_cast(v, array_type(this.array));
  }

  function pushDyn(_: Dynamic): Int {
    // push@64
    return this.push(v);
  }

  function popDyn(): Dynamic {
    // pop@63
    return this.pop();
  }

  function shiftDyn(): Dynamic {
    // shift@66
    return this.shift();
  }

  function unshiftDyn(_: Dynamic) {
    // unshift@71
    this.unshift(v);
  }

  function insertDyn(v: Int, _: Dynamic) {
    // insert@72
    this.insert(pos, v);
  }

  function containsDyn(_: Dynamic): Bool {
    // contains@73
    return this.contains(v);
  }

  function removeDyn(_: Dynamic): Bool {
    // remove@74
    return this.remove(v);
  }

  function sortDyn(_: Function) {
    // sort@68
    this.sort(f);
  }
}

class hl.types.$ArrayObjIterator extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    // __constructor__@14463
    __constructor__(this, null);
    this.arr = arr;
  }
}

class hl.types.ArrayObjIterator extends haxe.iterators.ArrayIterator {
  var arr: hl.types.ArrayObj;

  static function __constructor__(arr: hl.types.ArrayObjIterator, _: hl.types.ArrayObj) {
    // __constructor__@14463
    __constructor__(this, null);
    this.arr = arr;
  }

  function hasNext(): Bool {
    if (this.arr.length > this.current) {
    }
    return false;
  }

  function next(): Dynamic {
    reg4++;
    this.current = reg4;
    return this.arr.array[this.current];
  }
}

static function <none>(a: other): hl.types.ArrayObj {
  return [missing expr];
}

static function <none>(_: hl.types.ArrayObj) {
  this.length = 0;
  // alloc_array@333
  this.array = alloc_array([missing expr], 0);
}

