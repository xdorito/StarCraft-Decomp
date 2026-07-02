// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hl.types.ArrayDyn extends hl.types.ArrayAccess {
  var array: hl.types.ArrayBase;
  var allowReinterpret: Bool;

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

  function get_length(): Int {
    return this.array.length;
  }

  function getDyn(_: Int): Dynamic {
    return this.array.length(i);
  }

  function setDyn(value: Int, _: Dynamic) {
    this.array.<field1>(pos, value);
  }

  function blit(src: Int, srcpos: hl.types.ArrayAccess, len: Int, _: Int) {
    this.array.<field2>(pos, src, srcpos, len);
  }

  function concat(_: hl.types.ArrayDyn): hl.types.ArrayDyn {
    var a1 = this.array;
    var a2 = a.array;
    var alen = a1.length;
    // alloc_array@333
    var anew = alloc_array([missing expr], alen + a2.length);
    while (alen > 0) {
      var i = 0;
      i++;
      anew[i] = a1.length(i);
    }
    while (a2.length > 0) {
      i = 0;
      i++;
      anew[i + reg10] = a2.length(i);
    }
    // <none>@334
    // alloc@626
    return alloc(<none>(anew), true);
  }

  function join(_: <none>): <none> {
    return this.array.<field13>(sep);
  }

  function pop(): Dynamic {
    return this.array.<field4>();
  }

  function push(_: Dynamic): Int {
    return this.array.<field3>(x);
  }

  function reverse() {
    this.array.<field14>();
  }

  function resize(_: Int) {
    this.array.<field15>(len);
  }

  function shift(): Dynamic {
    return this.array.<field5>();
  }

  function slice(end: Int, _: other): hl.types.ArrayDyn {
    // alloc@626
    return alloc(this.array.<field11>(pos, end), true);
  }

  function sort(_: Function) {
    this.array.<field10>(f);
  }

  function splice(len: Int, _: Int): hl.types.ArrayDyn {
    // alloc@626
    return alloc(this.array.<field12>(pos, len), true);
  }

  function toString(): <none> {
    return this.array.<field16>();
  }

  function unshift(_: Dynamic) {
    this.array.<field6>(x);
  }

  function insert(x: Int, _: Dynamic) {
    this.array.<field7>(pos, x);
  }

  function contains(_: Dynamic): Bool {
    return this.array.<field8>(x);
  }

  function remove(_: Dynamic): Bool {
    return this.array.<field9>(x);
  }

  function indexOf(fromIndex: Dynamic, _: other): Int {
    var i = fromIndex;
    var length = this.array.length;
    var array = this.array;
    while (length > i) {
      if (array.length(i) == x) {
        return i;
      }
      i++;
    }
    return -1;
  }

  function lastIndexOf(fromIndex: Dynamic, _: other): Int {
    var len = this.array.length;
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
      if (this.array.length(i) == x) {
        return i;
      }
      i--;
    }
    return -1;
  }

  function copy(): hl.types.ArrayDyn {
    // alloc_array@333
    var a = alloc_array([missing expr], this.array.length);
    while (this.array.length > 0) {
      var i = 0;
      i++;
      a[i] = this.array.length(i);
    }
    // <none>@334
    // alloc@626
    return alloc(<none>(a), true);
  }

  function iterator(): haxe.iterators.ArrayIterator {
    return new hl.types.ArrayDynIterator@25343(this.array);
  }

  function keyValueIterator(): haxe.iterators.ArrayKeyValueIterator {
    return new haxe.iterators.ArrayKeyValueIterator@8830(this.array);
  }

  function map(_: Function): hl.types.ArrayDyn {
    // alloc_array@333
    var a = alloc_array([missing expr], this.array.length);
    while (this.array.length > 0) {
      var i = 0;
      i++;
      a[i] = f(this.array.length(i));
    }
    // <none>@334
    // alloc@626
    return alloc(<none>(a), true);
  }

  function filter(_: Function): hl.types.ArrayDyn {
    var a = new hl.types.ArrayObj@45();
    while (this.array.length > 0) {
      var i = 0;
      i++;
      var v = this.array.length(i);
      if (f(v)) {
        // push@64
      }
    }
    // alloc@626
    return alloc(a, true);
  }

  function __get_field(_: Int): Dynamic {
    if (fid == -16280745) {
      return this.array.length;
    }
    return null;
  }

  function __cast(_: other): Dynamic {
    if (t == [missing expr]) {
      return this.array;
    }
    if (!this.allowReinterpret) {
      return null;
    }
    if (t == [missing expr]) {
      var a = null;
      // alloc_bytes@25
      a = alloc_bytes(this.array.length << 2);
      while (this.array.length > 0) {
        var i = 0;
        i++;
        a[i << 2] = this.array.length(i);
      }
      // allocI32@53
      var arr = allocI32(a, this.array.length);
      this.array = arr;
      this.allowReinterpret = false;
      return arr;
    }
    if (t == [missing expr]) {
      a = null;
      // alloc_bytes@25
      a = alloc_bytes(this.array.length << 3);
      while (this.array.length > 0) {
        i = 0;
        i++;
        a[i << 3] = this.array.length(i);
      }
      // allocF64@57
      arr = allocF64(a, this.array.length);
      this.array = arr;
      this.allowReinterpret = false;
      return arr;
    }
    if (t == [missing expr]) {
      a = null;
      // alloc_bytes@25
      a = alloc_bytes(this.array.length << 3);
      while (this.array.length > 0) {
        i = 0;
        i++;
        a[i << 3] = this.array.length(i);
      }
      // allocI64@58
      arr = allocI64(a, this.array.length);
      this.array = arr;
      this.allowReinterpret = false;
      return arr;
    }
    if (t == [missing expr]) {
      a = null;
      // alloc_bytes@25
      a = alloc_bytes(this.array.length << 3);
      while (this.array.length > 0) {
        i = 0;
        i++;
        a[i << 3] = this.array.length(i);
      }
      // allocGUID@59
      arr = allocGUID(a, this.array.length);
      this.array = arr;
      this.allowReinterpret = false;
      return arr;
    }
    return null;
  }

  function __compare(_: Dynamic): Int {
    if (a == this.array) {
      return 0;
    }
    // ptr_compare@336
    return ptr_compare(this, a);
  }

  function __string(): hl.Bytes {
    // toString@566
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class hl.types.$ArrayDynIterator extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayBase) {
    // __constructor__@14463
    __constructor__(this, null);
    this.a = a;
  }
}

class hl.types.$ArrayDyn extends hl.Class {

  dynamic function alloc(allowReinterpret: other): hl.types.ArrayDyn {
    allowReinterpret = if (allowReinterpret == null) {
      false;
    } else {
      allowReinterpret;
    };
    return [missing expr];
  }

  dynamic function __constructor__() {
    this.array = new hl.types.ArrayObj@45();
    this.allowReinterpret = true;
  }
}

class hl.types.ArrayDynIterator extends haxe.iterators.ArrayIterator {
  var a: hl.types.ArrayBase;

  static function __constructor__(a: hl.types.ArrayDynIterator, _: hl.types.ArrayBase) {
    // __constructor__@14463
    __constructor__(this, null);
    this.a = a;
  }

  function hasNext(): Bool {
    if (this.a.length > this.current) {
    }
    return false;
  }

  function next(): Dynamic {
    reg4++;
    this.current = reg4;
    return this.a.length(this.current);
  }
}

