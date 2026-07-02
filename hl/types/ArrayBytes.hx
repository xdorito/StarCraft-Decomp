// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hl.types.ArrayBytes_Int extends hl.types.ArrayBase {
  var bytes: hl.Bytes;
  var size: Int;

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

  function concat(_: hl.types.ArrayBytes_Int): hl.types.ArrayBytes_Int {
    var ac = new hl.types.ArrayBytes_Int@28();
    ac.size = this.length + a.length;
    ac.length = this.length + a.length;
    // alloc_bytes@25
    ac.bytes = alloc_bytes(ac.length << 2);
    var offset = this.length << 2;
    // bytes_blit@28
    bytes_blit(ac.bytes, 0, this.bytes, 0, offset);
    // bytes_blit@28
    bytes_blit(ac.bytes, offset, a.bytes, 0, a.length << 2);
    return ac;
  }

  function join(_: <none>): <none> {
    var s = new StringBuf@3665();
    while (this.length > 0) {
      var i = 0;
      i++;
      if (i > 0) {
        // add@377
        s.add(sep);
      }
      // add@377
      s.add(this.bytes[i << 2]);
    }
    // toString@380
    return s.toString();
  }

  function pop(): other {
    if (this.length == 0) {
      return null;
    }
    this.length--;
    this.length = this.length;
    var v = this.bytes[this.length << 2];
    this.bytes[this.length << 2] = 0;
    return v;
  }

  function push(_: Int): Int {
    var len = this.length;
    if (this.size == len) {
      // __expand@332
      this.__expand(len);
    } else {
      this.length++;
      this.length = this.length;
    }
    this.bytes[len << 2] = x;
    return this.length;
  }

  function reverse() {
    while (this.length >> 1 > 0) {
      var i = 0;
      i++;
      var k = this.length - 1 - i;
      var tmp = this.bytes[i << 2];
      this.bytes[i << 2] = this.bytes[k << 2];
      this.bytes[k << 2] = tmp;
    }
  }

  function shift(): other {
    if (this.length == 0) {
      return null;
    }
    var v = this.bytes[0 << 2];
    this.length--;
    this.length = this.length;
    // bytes_blit@28
    bytes_blit(this.bytes, 0, this.bytes, 1 << 2, this.length << 2);
    this.bytes[this.length << 2] = 0;
    return v;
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
    // bytes_blit@28
    bytes_blit(this.bytes, pos << 2, src.bytes, srcpos << 2, len << 2);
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
      return new hl.types.ArrayBytes_Int@28();
    }
    var a = new hl.types.ArrayBytes_Int@28();
    a.size = len;
    a.length = len;
    // sub@345
    a.bytes = sub(this.bytes, pos << 2, len << 2);
    return a;
  }

  function sort(_: Function) {
    if ([missing expr] == [missing expr]) {
      // bsort_i32@341
      bsort_i32(this.bytes, 0, this.length, f);
    } else {
      if ([missing expr] == [missing expr]) {
        if (f == null) {
        } else {
          // closure : <none>@31252
        }
        // bsort_i64@343
        bsort_i64(this.bytes, 0, this.length, f.<none>);
      } else {
        if ([missing expr] == [missing expr]) {
          if (f == null) {
          } else {
            // closure : <none>@31252
          }
          // bsort_i64@343
          bsort_i64(this.bytes, 0, this.length, f.<none>);
        } else {
          if (f == null) {
          } else {
            // closure : <none>@31253
          }
          // bsort_f64@342
          bsort_f64(this.bytes, 0, this.length, f.<none>);
        }
      }
    }
  }

  function splice(len: Int, _: Int): hl.types.ArrayBase {
    if (0 > len) {
      return new hl.types.ArrayBytes_Int@28();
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
    if (len == 0) {
      return new hl.types.ArrayBytes_Int@28();
    }
    var ret = new hl.types.ArrayBytes_Int@28();
    // sub@345
    ret.bytes = sub(this.bytes, pos << 2, len << 2);
    ret.length = len;
    ret.size = len;
    var end = pos + len;
    // bytes_blit@28
    bytes_blit(this.bytes, pos << 2, this.bytes, end << 2, this.length - end << 2);
    // bytes_fill@340
    bytes_fill(this.bytes, this.length - len << 2, len << 2, 0);
    this.length = this.length - len;
    return ret;
  }

  function toString(): <none> {
    var b = new StringBuf@3665();
    // addChar@379
    b.addChar(91);
    while (this.length > 0) {
      var i = 0;
      i++;
      if (i > 0) {
        // addChar@379
        b.addChar(44);
      }
      // add@377
      b.add(this.bytes[i << 2]);
    }
    // addChar@379
    b.addChar(93);
    // toString@380
    return b.toString();
  }

  function unshift(_: Int) {
    if (this.length == this.size) {
      // __expand@332
      this.__expand(this.length);
    } else {
      this.length++;
      this.length = this.length;
    }
    // bytes_blit@28
    bytes_blit(this.bytes, 1 << 2, this.bytes, 0, this.length - 1 << 2);
    this.bytes[0 << 2] = x;
  }

  function insert(x: Int, _: Int) {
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
    if (this.length == this.size) {
      // __expand@332
      this.__expand(this.length);
    } else {
      this.length++;
      this.length = this.length;
    }
    // bytes_blit@28
    bytes_blit(this.bytes, pos + 1 << 2, this.bytes, pos << 2, this.length - pos - 1 << 2);
    this.bytes[pos << 2] = x;
  }

  function contains(_: Int): Bool {
    // indexOf@314
    if (this.indexOf(x, null) != -1) {
    }
    return false;
  }

  function remove(_: Int): Bool {
    // indexOf@314
    var idx = this.indexOf(x, null);
    if (0 > idx) {
      return false;
    }
    this.length--;
    this.length = this.length;
    // bytes_blit@28
    bytes_blit(this.bytes, idx << 2, this.bytes, idx + 1 << 2, this.length - idx << 2);
    return true;
  }

  function indexOf(fromIndex: Int, _: other): Int {
    var idx = if (fromIndex == null) {
      0;
    } else {
      fromIndex;
    };
    if (0 > idx) {
      idx = idx + this.length;
      if (0 > idx) {
        idx = 0;
      }
    }
    while (this.length > idx) {
      var i = idx;
      i++;
      if (this.bytes[i << 2] == x) {
        return i;
      }
    }
    return -1;
  }

  function lastIndexOf(fromIndex: Int, _: other): Int {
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
      if (this.bytes[i << 2] == x) {
        return i;
      }
      i--;
    }
    return -1;
  }

  function copy(): hl.types.ArrayBytes_Int {
    var a = new hl.types.ArrayBytes_Int@28();
    a.size = this.length;
    a.length = this.length;
    // alloc_bytes@25
    a.bytes = alloc_bytes(this.length << 2);
    // bytes_blit@28
    bytes_blit(a.bytes, 0, this.bytes, 0, this.length << 2);
    return a;
  }

  function iterator(): haxe.iterators.ArrayIterator {
    return new hl.types.BytesIterator_Int@25159(this);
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
      a.array[i] = f(this.bytes[i << 2]);
    }
    // alloc@626
    return alloc(a, true);
  }

  function filter(_: Function): hl.types.ArrayBytes_Int {
    var a = new hl.types.ArrayBytes_Int@28();
    while (this.length > 0) {
      var i = 0;
      i++;
      var v = this.bytes[i << 2];
      if (f(v)) {
        // push@302
      }
    }
    return a;
  }

  function resize(_: Int) {
    if (len > this.length) {
      // __expand@332
      this.__expand(len - 1);
    } else {
      if (this.length > len) {
        // bytes_fill@340
        bytes_fill(this.bytes, len << 2, this.length - len << 2, 0);
        this.length = len;
      }
    }
  }

  function getDyn(_: Int): Dynamic {
    if (this.length <= pos) {
      return 0;
    }
    return this.bytes[pos << 2];
  }

  function setDyn(v: Int, _: Dynamic) {
    if (this.length <= pos) {
      // __expand@332
      this.__expand(pos);
    }
    this.bytes[pos << 2] = v;
  }

  function pushDyn(_: Dynamic): Int {
    // push@302
    return this.push(v);
  }

  function popDyn(): Dynamic {
    // pop@301
    return this.pop();
  }

  function shiftDyn(): Dynamic {
    // shift@304
    return this.shift();
  }

  function unshiftDyn(_: Dynamic) {
    // unshift@310
    this.unshift(v);
  }

  function insertDyn(v: Int, _: Dynamic) {
    // insert@311
    this.insert(pos, v);
  }

  function containsDyn(_: Dynamic): Bool {
    // contains@312
    return this.contains(v);
  }

  function removeDyn(_: Dynamic): Bool {
    // remove@313
    return this.remove(v);
  }

  function sortDyn(_: Function) {
    if (f == null) {
    } else {
      // closure : <none>@31257
    }
    // sort@307
    this.sort(f.<none>);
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
    if (newlen > this.size) {
      var next = this.size * 3 >> 1;
      if (newlen > next) {
        next = newlen;
      }
      // alloc_bytes@25
      var bytes2 = alloc_bytes(next << 2);
      var bsize = this.length << 2;
      // bytes_blit@28
      bytes_blit(bytes2, 0, this.bytes, 0, bsize);
      // bytes_fill@340
      bytes_fill(bytes2, bsize, next << 2 - bsize, 0);
      this.bytes = bytes2;
      this.size = next;
    }
    this.length = next;
  }
}

class hl.types.ArrayBytes_hl_UI8 extends hl.types.ArrayBase {
  var bytes: hl.Bytes;
  var size: Int;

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

  function concat(_: hl.types.ArrayBytes_hl_UI8): hl.types.ArrayBytes_hl_UI8 {
    var ac = new hl.types.ArrayBytes_hl_UI8@30();
    ac.size = this.length + a.length;
    ac.length = this.length + a.length;
    // alloc_bytes@25
    ac.bytes = alloc_bytes(ac.length << 0);
    var offset = this.length << 0;
    // bytes_blit@28
    bytes_blit(ac.bytes, 0, this.bytes, 0, offset);
    // bytes_blit@28
    bytes_blit(ac.bytes, offset, a.bytes, 0, a.length << 0);
    return ac;
  }

  function join(_: <none>): <none> {
    var s = new StringBuf@3665();
    while (this.length > 0) {
      var i = 0;
      i++;
      if (i > 0) {
        // add@377
        s.add(sep);
      }
      // add@377
      s.add([missing expr]);
    }
    // toString@380
    return s.toString();
  }

  function pop(): other {
    if (this.length == 0) {
      return null;
    }
    this.length--;
    this.length = this.length;
    var v = 0;
    return v;
  }

  function push(_: other): Int {
    var len = this.length;
    if (this.size == len) {
      // __expand@298
      this.__expand(len);
    } else {
      this.length++;
      this.length = this.length;
    }
    return this.length;
  }

  function reverse() {
    while (this.length >> 1 > 0) {
      var i = 0;
      i++;
      var k = this.length - 1 - i;
      var tmp = 1;
    }
  }

  function shift(): other {
    if (this.length == 0) {
      return null;
    }
    var v = 0;
    this.length--;
    this.length = this.length;
    // bytes_blit@28
    bytes_blit(this.bytes, 0, this.bytes, 1 << 0, this.length << 0);
    return v;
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
    // bytes_blit@28
    bytes_blit(this.bytes, pos << 0, src.bytes, srcpos << 0, len << 0);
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
      return new hl.types.ArrayBytes_hl_UI8@30();
    }
    var a = new hl.types.ArrayBytes_hl_UI8@30();
    a.size = len;
    a.length = len;
    // sub@345
    a.bytes = sub(this.bytes, pos << 0, len << 0);
    return a;
  }

  function sort(_: Function) {
    if ([missing expr] == [missing expr]) {
      if (f == null) {
      } else {
        // closure : <none>@31288
      }
      // bsort_i32@341
      bsort_i32(this.bytes, 0, this.length, f.<none>);
    } else {
      if ([missing expr] == [missing expr]) {
        if (f == null) {
        } else {
          // closure : <none>@31289
        }
        // bsort_i64@343
        bsort_i64(this.bytes, 0, this.length, f.<none>);
      } else {
        if ([missing expr] == [missing expr]) {
          if (f == null) {
          } else {
            // closure : <none>@31289
          }
          // bsort_i64@343
          bsort_i64(this.bytes, 0, this.length, f.<none>);
        } else {
          if (f == null) {
          } else {
            // closure : <none>@31290
          }
          // bsort_f64@342
          bsort_f64(this.bytes, 0, this.length, f.<none>);
        }
      }
    }
  }

  function splice(len: Int, _: Int): hl.types.ArrayBase {
    if (0 > len) {
      return new hl.types.ArrayBytes_hl_UI8@30();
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
    if (len == 0) {
      return new hl.types.ArrayBytes_hl_UI8@30();
    }
    var ret = new hl.types.ArrayBytes_hl_UI8@30();
    // sub@345
    ret.bytes = sub(this.bytes, pos << 0, len << 0);
    ret.length = len;
    ret.size = len;
    var end = pos + len;
    // bytes_blit@28
    bytes_blit(this.bytes, pos << 0, this.bytes, end << 0, this.length - end << 0);
    // bytes_fill@340
    bytes_fill(this.bytes, this.length - len << 0, len << 0, 0);
    this.length = this.length - len;
    return ret;
  }

  function toString(): <none> {
    var b = new StringBuf@3665();
    // addChar@379
    b.addChar(91);
    while (this.length > 0) {
      var i = 0;
      i++;
      if (i > 0) {
        // addChar@379
        b.addChar(44);
      }
      // add@377
      b.add(44);
    }
    // addChar@379
    b.addChar(93);
    // toString@380
    return b.toString();
  }

  function unshift(_: other) {
    if (this.length == this.size) {
      // __expand@298
      this.__expand(this.length);
    } else {
      this.length++;
      this.length = this.length;
    }
    // bytes_blit@28
    bytes_blit(this.bytes, 1 << 0, this.bytes, 0, this.length - 1 << 0);
  }

  function insert(x: Int, _: other) {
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
    if (this.length == this.size) {
      // __expand@298
      this.__expand(this.length);
    } else {
      this.length++;
      this.length = this.length;
    }
    // bytes_blit@28
    bytes_blit(this.bytes, pos + 1 << 0, this.bytes, pos << 0, this.length - pos - 1 << 0);
  }

  function contains(_: other): Bool {
    // indexOf@280
    if (this.indexOf(x, null) != -1) {
    }
    return false;
  }

  function remove(_: other): Bool {
    // indexOf@280
    var idx = this.indexOf(x, null);
    if (0 > idx) {
      return false;
    }
    this.length--;
    this.length = this.length;
    // bytes_blit@28
    bytes_blit(this.bytes, idx << 0, this.bytes, idx + 1 << 0, this.length - idx << 0);
    return true;
  }

  function indexOf(fromIndex: other, _: other): Int {
    var idx = if (fromIndex == null) {
      0;
    } else {
      fromIndex;
    };
    if (0 > idx) {
      idx = idx + this.length;
      if (0 > idx) {
        idx = 0;
      }
    }
    while (this.length > idx) {
      var i = idx;
      i++;
      if ([missing expr] == x) {
        return i;
      }
    }
    return -1;
  }

  function lastIndexOf(fromIndex: other, _: other): Int {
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
      if (i == x) {
        return i;
      }
      i--;
    }
    return -1;
  }

  function copy(): hl.types.ArrayBytes_hl_UI8 {
    var a = new hl.types.ArrayBytes_hl_UI8@30();
    a.size = this.length;
    a.length = this.length;
    // alloc_bytes@25
    a.bytes = alloc_bytes(this.length << 0);
    // bytes_blit@28
    bytes_blit(a.bytes, 0, this.bytes, 0, this.length << 0);
    return a;
  }

  function iterator(): haxe.iterators.ArrayIterator {
    return new hl.types.BytesIterator_hl_UI8@25327(this);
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
      a.array[i] = f([missing expr]);
    }
    // alloc@626
    return alloc(a, true);
  }

  function filter(_: Function): hl.types.ArrayBytes_hl_UI8 {
    var a = new hl.types.ArrayBytes_hl_UI8@30();
    while (this.length > 0) {
      var i = 0;
      i++;
      var v = [missing expr];
      if (f(v)) {
        // push@268
      }
    }
    return a;
  }

  function resize(_: Int) {
    if (len > this.length) {
      // __expand@298
      this.__expand(len - 1);
    } else {
      if (this.length > len) {
        // bytes_fill@340
        bytes_fill(this.bytes, len << 0, this.length - len << 0, 0);
        this.length = len;
      }
    }
  }

  function getDyn(_: Int): Dynamic {
    if (this.length <= pos) {
      return 0;
    }
    return [missing expr];
  }

  function setDyn(v: Int, _: Dynamic) {
    if (this.length <= pos) {
      // __expand@298
      this.__expand(pos);
    }
  }

  function pushDyn(_: Dynamic): Int {
    // push@268
    return this.push(v);
  }

  function popDyn(): Dynamic {
    // pop@267
    return this.pop();
  }

  function shiftDyn(): Dynamic {
    // shift@270
    return this.shift();
  }

  function unshiftDyn(_: Dynamic) {
    // unshift@276
    this.unshift(v);
  }

  function insertDyn(v: Int, _: Dynamic) {
    // insert@277
    this.insert(pos, v);
  }

  function containsDyn(_: Dynamic): Bool {
    // contains@278
    return this.contains(v);
  }

  function removeDyn(_: Dynamic): Bool {
    // remove@279
    return this.remove(v);
  }

  function sortDyn(_: Function) {
    if (f == null) {
    } else {
      // closure : <none>@31294
    }
    // sort@273
    this.sort(f.<none>);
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
    if (newlen > this.size) {
      var next = this.size * 3 >> 1;
      if (newlen > next) {
        next = newlen;
      }
      // alloc_bytes@25
      var bytes2 = alloc_bytes(next << 0);
      var bsize = this.length << 0;
      // bytes_blit@28
      bytes_blit(bytes2, 0, this.bytes, 0, bsize);
      // bytes_fill@340
      bytes_fill(bytes2, bsize, next << 0 - bsize, 0);
      this.bytes = bytes2;
      this.size = next;
    }
    this.length = next;
  }
}

class hl.types.ArrayBytes_hl_UI16 extends hl.types.ArrayBase {
  var bytes: hl.Bytes;
  var size: Int;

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

  function concat(_: hl.types.ArrayBytes_hl_UI16): hl.types.ArrayBytes_hl_UI16 {
    var ac = new hl.types.ArrayBytes_hl_UI16@32();
    ac.size = this.length + a.length;
    ac.length = this.length + a.length;
    // alloc_bytes@25
    ac.bytes = alloc_bytes(ac.length << 1);
    var offset = this.length << 1;
    // bytes_blit@28
    bytes_blit(ac.bytes, 0, this.bytes, 0, offset);
    // bytes_blit@28
    bytes_blit(ac.bytes, offset, a.bytes, 0, a.length << 1);
    return ac;
  }

  function join(_: <none>): <none> {
    var s = new StringBuf@3665();
    while (this.length > 0) {
      var i = 0;
      i++;
      if (i > 0) {
        // add@377
        s.add(sep);
      }
      // add@377
      s.add([missing expr]);
    }
    // toString@380
    return s.toString();
  }

  function pop(): other {
    if (this.length == 0) {
      return null;
    }
    this.length--;
    this.length = this.length;
    var v = 0;
    return v;
  }

  function push(_: other): Int {
    var len = this.length;
    if (this.size == len) {
      // __expand@264
      this.__expand(len);
    } else {
      this.length++;
      this.length = this.length;
    }
    return this.length;
  }

  function reverse() {
    while (this.length >> 1 > 0) {
      var i = 0;
      i++;
      var k = this.length - 1 - i;
      var tmp = 1;
    }
  }

  function shift(): other {
    if (this.length == 0) {
      return null;
    }
    var v = 0;
    this.length--;
    this.length = this.length;
    // bytes_blit@28
    bytes_blit(this.bytes, 0, this.bytes, 1 << 1, this.length << 1);
    return v;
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
    // bytes_blit@28
    bytes_blit(this.bytes, pos << 1, src.bytes, srcpos << 1, len << 1);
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
      return new hl.types.ArrayBytes_hl_UI16@32();
    }
    var a = new hl.types.ArrayBytes_hl_UI16@32();
    a.size = len;
    a.length = len;
    // sub@345
    a.bytes = sub(this.bytes, pos << 1, len << 1);
    return a;
  }

  function sort(_: Function) {
    if ([missing expr] == [missing expr]) {
      if (f == null) {
      } else {
        // closure : <none>@31280
      }
      // bsort_i32@341
      bsort_i32(this.bytes, 0, this.length, f.<none>);
    } else {
      if ([missing expr] == [missing expr]) {
        if (f == null) {
        } else {
          // closure : <none>@31281
        }
        // bsort_i64@343
        bsort_i64(this.bytes, 0, this.length, f.<none>);
      } else {
        if ([missing expr] == [missing expr]) {
          if (f == null) {
          } else {
            // closure : <none>@31281
          }
          // bsort_i64@343
          bsort_i64(this.bytes, 0, this.length, f.<none>);
        } else {
          if (f == null) {
          } else {
            // closure : <none>@31282
          }
          // bsort_f64@342
          bsort_f64(this.bytes, 0, this.length, f.<none>);
        }
      }
    }
  }

  function splice(len: Int, _: Int): hl.types.ArrayBase {
    if (0 > len) {
      return new hl.types.ArrayBytes_hl_UI16@32();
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
    if (len == 0) {
      return new hl.types.ArrayBytes_hl_UI16@32();
    }
    var ret = new hl.types.ArrayBytes_hl_UI16@32();
    // sub@345
    ret.bytes = sub(this.bytes, pos << 1, len << 1);
    ret.length = len;
    ret.size = len;
    var end = pos + len;
    // bytes_blit@28
    bytes_blit(this.bytes, pos << 1, this.bytes, end << 1, this.length - end << 1);
    // bytes_fill@340
    bytes_fill(this.bytes, this.length - len << 1, len << 1, 0);
    this.length = this.length - len;
    return ret;
  }

  function toString(): <none> {
    var b = new StringBuf@3665();
    // addChar@379
    b.addChar(91);
    while (this.length > 0) {
      var i = 0;
      i++;
      if (i > 0) {
        // addChar@379
        b.addChar(44);
      }
      // add@377
      b.add(44);
    }
    // addChar@379
    b.addChar(93);
    // toString@380
    return b.toString();
  }

  function unshift(_: other) {
    if (this.length == this.size) {
      // __expand@264
      this.__expand(this.length);
    } else {
      this.length++;
      this.length = this.length;
    }
    // bytes_blit@28
    bytes_blit(this.bytes, 1 << 1, this.bytes, 0, this.length - 1 << 1);
  }

  function insert(x: Int, _: other) {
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
    if (this.length == this.size) {
      // __expand@264
      this.__expand(this.length);
    } else {
      this.length++;
      this.length = this.length;
    }
    // bytes_blit@28
    bytes_blit(this.bytes, pos + 1 << 1, this.bytes, pos << 1, this.length - pos - 1 << 1);
  }

  function contains(_: other): Bool {
    // indexOf@246
    if (this.indexOf(x, null) != -1) {
    }
    return false;
  }

  function remove(_: other): Bool {
    // indexOf@246
    var idx = this.indexOf(x, null);
    if (0 > idx) {
      return false;
    }
    this.length--;
    this.length = this.length;
    // bytes_blit@28
    bytes_blit(this.bytes, idx << 1, this.bytes, idx + 1 << 1, this.length - idx << 1);
    return true;
  }

  function indexOf(fromIndex: other, _: other): Int {
    var idx = if (fromIndex == null) {
      0;
    } else {
      fromIndex;
    };
    if (0 > idx) {
      idx = idx + this.length;
      if (0 > idx) {
        idx = 0;
      }
    }
    while (this.length > idx) {
      var i = idx;
      i++;
      if ([missing expr] == x) {
        return i;
      }
    }
    return -1;
  }

  function lastIndexOf(fromIndex: other, _: other): Int {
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
      if (i == x) {
        return i;
      }
      i--;
    }
    return -1;
  }

  function copy(): hl.types.ArrayBytes_hl_UI16 {
    var a = new hl.types.ArrayBytes_hl_UI16@32();
    a.size = this.length;
    a.length = this.length;
    // alloc_bytes@25
    a.bytes = alloc_bytes(this.length << 1);
    // bytes_blit@28
    bytes_blit(a.bytes, 0, this.bytes, 0, this.length << 1);
    return a;
  }

  function iterator(): haxe.iterators.ArrayIterator {
    return new hl.types.BytesIterator_hl_UI16@25292(this);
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
      a.array[i] = f([missing expr]);
    }
    // alloc@626
    return alloc(a, true);
  }

  function filter(_: Function): hl.types.ArrayBytes_hl_UI16 {
    var a = new hl.types.ArrayBytes_hl_UI16@32();
    while (this.length > 0) {
      var i = 0;
      i++;
      var v = [missing expr];
      if (f(v)) {
        // push@234
      }
    }
    return a;
  }

  function resize(_: Int) {
    if (len > this.length) {
      // __expand@264
      this.__expand(len - 1);
    } else {
      if (this.length > len) {
        // bytes_fill@340
        bytes_fill(this.bytes, len << 1, this.length - len << 1, 0);
        this.length = len;
      }
    }
  }

  function getDyn(_: Int): Dynamic {
    if (this.length <= pos) {
      return 0;
    }
    return [missing expr];
  }

  function setDyn(v: Int, _: Dynamic) {
    if (this.length <= pos) {
      // __expand@264
      this.__expand(pos);
    }
  }

  function pushDyn(_: Dynamic): Int {
    // push@234
    return this.push(v);
  }

  function popDyn(): Dynamic {
    // pop@233
    return this.pop();
  }

  function shiftDyn(): Dynamic {
    // shift@236
    return this.shift();
  }

  function unshiftDyn(_: Dynamic) {
    // unshift@242
    this.unshift(v);
  }

  function insertDyn(v: Int, _: Dynamic) {
    // insert@243
    this.insert(pos, v);
  }

  function containsDyn(_: Dynamic): Bool {
    // contains@244
    return this.contains(v);
  }

  function removeDyn(_: Dynamic): Bool {
    // remove@245
    return this.remove(v);
  }

  function sortDyn(_: Function) {
    if (f == null) {
    } else {
      // closure : <none>@31286
    }
    // sort@239
    this.sort(f.<none>);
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
    if (newlen > this.size) {
      var next = this.size * 3 >> 1;
      if (newlen > next) {
        next = newlen;
      }
      // alloc_bytes@25
      var bytes2 = alloc_bytes(next << 1);
      var bsize = this.length << 1;
      // bytes_blit@28
      bytes_blit(bytes2, 0, this.bytes, 0, bsize);
      // bytes_fill@340
      bytes_fill(bytes2, bsize, next << 1 - bsize, 0);
      this.bytes = bytes2;
      this.size = next;
    }
    this.length = next;
  }
}

class hl.types.ArrayBytes_hl_F32 extends hl.types.ArrayBase {
  var bytes: hl.Bytes;
  var size: Int;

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

  function concat(_: hl.types.ArrayBytes_hl_F32): hl.types.ArrayBytes_hl_F32 {
    var ac = new hl.types.ArrayBytes_hl_F32@34();
    ac.size = this.length + a.length;
    ac.length = this.length + a.length;
    // alloc_bytes@25
    ac.bytes = alloc_bytes(ac.length << 2);
    var offset = this.length << 2;
    // bytes_blit@28
    bytes_blit(ac.bytes, 0, this.bytes, 0, offset);
    // bytes_blit@28
    bytes_blit(ac.bytes, offset, a.bytes, 0, a.length << 2);
    return ac;
  }

  function join(_: <none>): <none> {
    var s = new StringBuf@3665();
    while (this.length > 0) {
      var i = 0;
      i++;
      if (i > 0) {
        // add@377
        s.add(sep);
      }
      // add@377
      s.add(this.bytes[i << 2]);
    }
    // toString@380
    return s.toString();
  }

  function pop(): other {
    if (this.length == 0) {
      return null;
    }
    this.length--;
    this.length = this.length;
    var v = this.bytes[this.length << 2];
    this.bytes[this.length << 2] = 0;
    return v;
  }

  function push(_: other): Int {
    var len = this.length;
    if (this.size == len) {
      // __expand@230
      this.__expand(len);
    } else {
      this.length++;
      this.length = this.length;
    }
    this.bytes[len << 2] = x;
    return this.length;
  }

  function reverse() {
    while (this.length >> 1 > 0) {
      var i = 0;
      i++;
      var k = this.length - 1 - i;
      var tmp = this.bytes[i << 2];
      this.bytes[i << 2] = this.bytes[k << 2];
      this.bytes[k << 2] = tmp;
    }
  }

  function shift(): other {
    if (this.length == 0) {
      return null;
    }
    var v = this.bytes[0 << 2];
    this.length--;
    this.length = this.length;
    // bytes_blit@28
    bytes_blit(this.bytes, 0, this.bytes, 1 << 2, this.length << 2);
    this.bytes[this.length << 2] = 0;
    return v;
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
    // bytes_blit@28
    bytes_blit(this.bytes, pos << 2, src.bytes, srcpos << 2, len << 2);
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
      return new hl.types.ArrayBytes_hl_F32@34();
    }
    var a = new hl.types.ArrayBytes_hl_F32@34();
    a.size = len;
    a.length = len;
    // sub@345
    a.bytes = sub(this.bytes, pos << 2, len << 2);
    return a;
  }

  function sort(_: Function) {
    if ([missing expr] == [missing expr]) {
      if (f == null) {
      } else {
        // closure : <none>@31258
      }
      // bsort_i32@341
      bsort_i32(this.bytes, 0, this.length, f.<none>);
    } else {
      if ([missing expr] == [missing expr]) {
        if (f == null) {
        } else {
          // closure : <none>@31259
        }
        // bsort_i64@343
        bsort_i64(this.bytes, 0, this.length, f.<none>);
      } else {
        if ([missing expr] == [missing expr]) {
          if (f == null) {
          } else {
            // closure : <none>@31259
          }
          // bsort_i64@343
          bsort_i64(this.bytes, 0, this.length, f.<none>);
        } else {
          if (f == null) {
          } else {
            // closure : <none>@31260
          }
          // bsort_f64@342
          bsort_f64(this.bytes, 0, this.length, f.<none>);
        }
      }
    }
  }

  function splice(len: Int, _: Int): hl.types.ArrayBase {
    if (0 > len) {
      return new hl.types.ArrayBytes_hl_F32@34();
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
    if (len == 0) {
      return new hl.types.ArrayBytes_hl_F32@34();
    }
    var ret = new hl.types.ArrayBytes_hl_F32@34();
    // sub@345
    ret.bytes = sub(this.bytes, pos << 2, len << 2);
    ret.length = len;
    ret.size = len;
    var end = pos + len;
    // bytes_blit@28
    bytes_blit(this.bytes, pos << 2, this.bytes, end << 2, this.length - end << 2);
    // bytes_fill@340
    bytes_fill(this.bytes, this.length - len << 2, len << 2, 0);
    this.length = this.length - len;
    return ret;
  }

  function toString(): <none> {
    var b = new StringBuf@3665();
    // addChar@379
    b.addChar(91);
    while (this.length > 0) {
      var i = 0;
      i++;
      if (i > 0) {
        // addChar@379
        b.addChar(44);
      }
      // add@377
      b.add(this.bytes[i << 2]);
    }
    // addChar@379
    b.addChar(93);
    // toString@380
    return b.toString();
  }

  function unshift(_: other) {
    if (this.length == this.size) {
      // __expand@230
      this.__expand(this.length);
    } else {
      this.length++;
      this.length = this.length;
    }
    // bytes_blit@28
    bytes_blit(this.bytes, 1 << 2, this.bytes, 0, this.length - 1 << 2);
    this.bytes[0 << 2] = x;
  }

  function insert(x: Int, _: other) {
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
    if (this.length == this.size) {
      // __expand@230
      this.__expand(this.length);
    } else {
      this.length++;
      this.length = this.length;
    }
    // bytes_blit@28
    bytes_blit(this.bytes, pos + 1 << 2, this.bytes, pos << 2, this.length - pos - 1 << 2);
    this.bytes[pos << 2] = x;
  }

  function contains(_: other): Bool {
    // indexOf@212
    if (this.indexOf(x, null) != -1) {
    }
    return false;
  }

  function remove(_: other): Bool {
    // indexOf@212
    var idx = this.indexOf(x, null);
    if (0 > idx) {
      return false;
    }
    this.length--;
    this.length = this.length;
    // bytes_blit@28
    bytes_blit(this.bytes, idx << 2, this.bytes, idx + 1 << 2, this.length - idx << 2);
    return true;
  }

  function indexOf(fromIndex: other, _: other): Int {
    var idx = if (fromIndex == null) {
      0;
    } else {
      fromIndex;
    };
    if (0 > idx) {
      idx = idx + this.length;
      if (0 > idx) {
        idx = 0;
      }
    }
    while (this.length > idx) {
      var i = idx;
      i++;
      if (this.bytes[i << 2] == x) {
        return i;
      }
    }
    return -1;
  }

  function lastIndexOf(fromIndex: other, _: other): Int {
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
      if (this.bytes[i << 2] == x) {
        return i;
      }
      i--;
    }
    return -1;
  }

  function copy(): hl.types.ArrayBytes_hl_F32 {
    var a = new hl.types.ArrayBytes_hl_F32@34();
    a.size = this.length;
    a.length = this.length;
    // alloc_bytes@25
    a.bytes = alloc_bytes(this.length << 2);
    // bytes_blit@28
    bytes_blit(a.bytes, 0, this.bytes, 0, this.length << 2);
    return a;
  }

  function iterator(): haxe.iterators.ArrayIterator {
    return new hl.types.BytesIterator_hl_F32@25191(this);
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
      a.array[i] = f(this.bytes[i << 2]);
    }
    // alloc@626
    return alloc(a, true);
  }

  function filter(_: Function): hl.types.ArrayBytes_hl_F32 {
    var a = new hl.types.ArrayBytes_hl_F32@34();
    while (this.length > 0) {
      var i = 0;
      i++;
      var v = this.bytes[i << 2];
      if (f(v)) {
        // push@200
      }
    }
    return a;
  }

  function resize(_: Int) {
    if (len > this.length) {
      // __expand@230
      this.__expand(len - 1);
    } else {
      if (this.length > len) {
        // bytes_fill@340
        bytes_fill(this.bytes, len << 2, this.length - len << 2, 0);
        this.length = len;
      }
    }
  }

  function getDyn(_: Int): Dynamic {
    if (this.length <= pos) {
      return 0;
    }
    return this.bytes[pos << 2];
  }

  function setDyn(v: Int, _: Dynamic) {
    if (this.length <= pos) {
      // __expand@230
      this.__expand(pos);
    }
    this.bytes[pos << 2] = v;
  }

  function pushDyn(_: Dynamic): Int {
    // push@200
    return this.push(v);
  }

  function popDyn(): Dynamic {
    // pop@199
    return this.pop();
  }

  function shiftDyn(): Dynamic {
    // shift@202
    return this.shift();
  }

  function unshiftDyn(_: Dynamic) {
    // unshift@208
    this.unshift(v);
  }

  function insertDyn(v: Int, _: Dynamic) {
    // insert@209
    this.insert(pos, v);
  }

  function containsDyn(_: Dynamic): Bool {
    // contains@210
    return this.contains(v);
  }

  function removeDyn(_: Dynamic): Bool {
    // remove@211
    return this.remove(v);
  }

  function sortDyn(_: Function) {
    if (f == null) {
    } else {
      // closure : <none>@31264
    }
    // sort@205
    this.sort(f.<none>);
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
    if (newlen > this.size) {
      var next = this.size * 3 >> 1;
      if (newlen > next) {
        next = newlen;
      }
      // alloc_bytes@25
      var bytes2 = alloc_bytes(next << 2);
      var bsize = this.length << 2;
      // bytes_blit@28
      bytes_blit(bytes2, 0, this.bytes, 0, bsize);
      // bytes_fill@340
      bytes_fill(bytes2, bsize, next << 2 - bsize, 0);
      this.bytes = bytes2;
      this.size = next;
    }
    this.length = next;
  }
}

class hl.types.ArrayBytes_Float extends hl.types.ArrayBase {
  var bytes: hl.Bytes;
  var size: Int;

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

  function concat(_: hl.types.ArrayBytes_Float): hl.types.ArrayBytes_Float {
    var ac = new hl.types.ArrayBytes_Float@36();
    ac.size = this.length + a.length;
    ac.length = this.length + a.length;
    // alloc_bytes@25
    ac.bytes = alloc_bytes(ac.length << 3);
    var offset = this.length << 3;
    // bytes_blit@28
    bytes_blit(ac.bytes, 0, this.bytes, 0, offset);
    // bytes_blit@28
    bytes_blit(ac.bytes, offset, a.bytes, 0, a.length << 3);
    return ac;
  }

  function join(_: <none>): <none> {
    var s = new StringBuf@3665();
    while (this.length > 0) {
      var i = 0;
      i++;
      if (i > 0) {
        // add@377
        s.add(sep);
      }
      // add@377
      s.add(this.bytes[i << 3]);
    }
    // toString@380
    return s.toString();
  }

  function pop(): other {
    if (this.length == 0) {
      return null;
    }
    this.length--;
    this.length = this.length;
    var v = this.bytes[this.length << 3];
    this.bytes[this.length << 3] = 0;
    return v;
  }

  function push(_: Float): Int {
    var len = this.length;
    if (this.size == len) {
      // __expand@196
      this.__expand(len);
    } else {
      this.length++;
      this.length = this.length;
    }
    this.bytes[len << 3] = x;
    return this.length;
  }

  function reverse() {
    while (this.length >> 1 > 0) {
      var i = 0;
      i++;
      var k = this.length - 1 - i;
      var tmp = this.bytes[i << 3];
      this.bytes[i << 3] = this.bytes[k << 3];
      this.bytes[k << 3] = tmp;
    }
  }

  function shift(): other {
    if (this.length == 0) {
      return null;
    }
    var v = this.bytes[0 << 3];
    this.length--;
    this.length = this.length;
    // bytes_blit@28
    bytes_blit(this.bytes, 0, this.bytes, 1 << 3, this.length << 3);
    this.bytes[this.length << 3] = 0;
    return v;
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
    // bytes_blit@28
    bytes_blit(this.bytes, pos << 3, src.bytes, srcpos << 3, len << 3);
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
      return new hl.types.ArrayBytes_Float@36();
    }
    var a = new hl.types.ArrayBytes_Float@36();
    a.size = len;
    a.length = len;
    // sub@345
    a.bytes = sub(this.bytes, pos << 3, len << 3);
    return a;
  }

  function sort(_: Function) {
    if ([missing expr] == [missing expr]) {
      if (f == null) {
      } else {
        // closure : <none>@31246
      }
      // bsort_i32@341
      bsort_i32(this.bytes, 0, this.length, f.<none>);
    } else {
      if ([missing expr] == [missing expr]) {
        if (f == null) {
        } else {
          // closure : <none>@31247
        }
        // bsort_i64@343
        bsort_i64(this.bytes, 0, this.length, f.<none>);
      } else {
        if ([missing expr] == [missing expr]) {
          if (f == null) {
          } else {
            // closure : <none>@31247
          }
          // bsort_i64@343
          bsort_i64(this.bytes, 0, this.length, f.<none>);
        } else {
          // bsort_f64@342
          bsort_f64(this.bytes, 0, this.length, f);
        }
      }
    }
  }

  function splice(len: Int, _: Int): hl.types.ArrayBase {
    if (0 > len) {
      return new hl.types.ArrayBytes_Float@36();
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
    if (len == 0) {
      return new hl.types.ArrayBytes_Float@36();
    }
    var ret = new hl.types.ArrayBytes_Float@36();
    // sub@345
    ret.bytes = sub(this.bytes, pos << 3, len << 3);
    ret.length = len;
    ret.size = len;
    var end = pos + len;
    // bytes_blit@28
    bytes_blit(this.bytes, pos << 3, this.bytes, end << 3, this.length - end << 3);
    // bytes_fill@340
    bytes_fill(this.bytes, this.length - len << 3, len << 3, 0);
    this.length = this.length - len;
    return ret;
  }

  function toString(): <none> {
    var b = new StringBuf@3665();
    // addChar@379
    b.addChar(91);
    while (this.length > 0) {
      var i = 0;
      i++;
      if (i > 0) {
        // addChar@379
        b.addChar(44);
      }
      // add@377
      b.add(this.bytes[i << 3]);
    }
    // addChar@379
    b.addChar(93);
    // toString@380
    return b.toString();
  }

  function unshift(_: Float) {
    if (this.length == this.size) {
      // __expand@196
      this.__expand(this.length);
    } else {
      this.length++;
      this.length = this.length;
    }
    // bytes_blit@28
    bytes_blit(this.bytes, 1 << 3, this.bytes, 0, this.length - 1 << 3);
    this.bytes[0 << 3] = x;
  }

  function insert(x: Int, _: Float) {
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
    if (this.length == this.size) {
      // __expand@196
      this.__expand(this.length);
    } else {
      this.length++;
      this.length = this.length;
    }
    // bytes_blit@28
    bytes_blit(this.bytes, pos + 1 << 3, this.bytes, pos << 3, this.length - pos - 1 << 3);
    this.bytes[pos << 3] = x;
  }

  function contains(_: Float): Bool {
    // indexOf@178
    if (this.indexOf(x, null) != -1) {
    }
    return false;
  }

  function remove(_: Float): Bool {
    // indexOf@178
    var idx = this.indexOf(x, null);
    if (0 > idx) {
      return false;
    }
    this.length--;
    this.length = this.length;
    // bytes_blit@28
    bytes_blit(this.bytes, idx << 3, this.bytes, idx + 1 << 3, this.length - idx << 3);
    return true;
  }

  function indexOf(fromIndex: Float, _: other): Int {
    var idx = if (fromIndex == null) {
      0;
    } else {
      fromIndex;
    };
    if (0 > idx) {
      idx = idx + this.length;
      if (0 > idx) {
        idx = 0;
      }
    }
    while (this.length > idx) {
      var i = idx;
      i++;
      if (this.bytes[i << 3] == x) {
        return i;
      }
    }
    return -1;
  }

  function lastIndexOf(fromIndex: Float, _: other): Int {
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
      if (this.bytes[i << 3] == x) {
        return i;
      }
      i--;
    }
    return -1;
  }

  function copy(): hl.types.ArrayBytes_Float {
    var a = new hl.types.ArrayBytes_Float@36();
    a.size = this.length;
    a.length = this.length;
    // alloc_bytes@25
    a.bytes = alloc_bytes(this.length << 3);
    // bytes_blit@28
    bytes_blit(a.bytes, 0, this.bytes, 0, this.length << 3);
    return a;
  }

  function iterator(): haxe.iterators.ArrayIterator {
    return new hl.types.BytesIterator_Float@25131(this);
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
      a.array[i] = f(this.bytes[i << 3]);
    }
    // alloc@626
    return alloc(a, true);
  }

  function filter(_: Function): hl.types.ArrayBytes_Float {
    var a = new hl.types.ArrayBytes_Float@36();
    while (this.length > 0) {
      var i = 0;
      i++;
      var v = this.bytes[i << 3];
      if (f(v)) {
        // push@166
      }
    }
    return a;
  }

  function resize(_: Int) {
    if (len > this.length) {
      // __expand@196
      this.__expand(len - 1);
    } else {
      if (this.length > len) {
        // bytes_fill@340
        bytes_fill(this.bytes, len << 3, this.length - len << 3, 0);
        this.length = len;
      }
    }
  }

  function getDyn(_: Int): Dynamic {
    if (this.length <= pos) {
      return 0;
    }
    return this.bytes[pos << 3];
  }

  function setDyn(v: Int, _: Dynamic) {
    if (this.length <= pos) {
      // __expand@196
      this.__expand(pos);
    }
    this.bytes[pos << 3] = v;
  }

  function pushDyn(_: Dynamic): Int {
    // push@166
    return this.push(v);
  }

  function popDyn(): Dynamic {
    // pop@165
    return this.pop();
  }

  function shiftDyn(): Dynamic {
    // shift@168
    return this.shift();
  }

  function unshiftDyn(_: Dynamic) {
    // unshift@174
    this.unshift(v);
  }

  function insertDyn(v: Int, _: Dynamic) {
    // insert@175
    this.insert(pos, v);
  }

  function containsDyn(_: Dynamic): Bool {
    // contains@176
    return this.contains(v);
  }

  function removeDyn(_: Dynamic): Bool {
    // remove@177
    return this.remove(v);
  }

  function sortDyn(_: Function) {
    if (f == null) {
    } else {
      // closure : <none>@31251
    }
    // sort@171
    this.sort(f.<none>);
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
    if (newlen > this.size) {
      var next = this.size * 3 >> 1;
      if (newlen > next) {
        next = newlen;
      }
      // alloc_bytes@25
      var bytes2 = alloc_bytes(next << 3);
      var bsize = this.length << 3;
      // bytes_blit@28
      bytes_blit(bytes2, 0, this.bytes, 0, bsize);
      // bytes_fill@340
      bytes_fill(bytes2, bsize, next << 3 - bsize, 0);
      this.bytes = bytes2;
      this.size = next;
    }
    this.length = next;
  }
}

class hl.types.ArrayBytes_hl_I64 extends hl.types.ArrayBase {
  var bytes: hl.Bytes;
  var size: Int;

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

  function concat(_: hl.types.ArrayBytes_hl_I64): hl.types.ArrayBytes_hl_I64 {
    var ac = new hl.types.ArrayBytes_hl_I64@38();
    ac.size = this.length + a.length;
    ac.length = this.length + a.length;
    // alloc_bytes@25
    ac.bytes = alloc_bytes(ac.length << 3);
    var offset = this.length << 3;
    // bytes_blit@28
    bytes_blit(ac.bytes, 0, this.bytes, 0, offset);
    // bytes_blit@28
    bytes_blit(ac.bytes, offset, a.bytes, 0, a.length << 3);
    return ac;
  }

  function join(_: <none>): <none> {
    var s = new StringBuf@3665();
    while (this.length > 0) {
      var i = 0;
      i++;
      if (i > 0) {
        // add@377
        s.add(sep);
      }
      // add@377
      s.add(this.bytes[i << 3]);
    }
    // toString@380
    return s.toString();
  }

  function pop(): other {
    if (this.length == 0) {
      return null;
    }
    this.length--;
    this.length = this.length;
    var v = this.bytes[this.length << 3];
    this.bytes[this.length << 3] = 0;
    return v;
  }

  function push(_: other): Int {
    var len = this.length;
    if (this.size == len) {
      // __expand@162
      this.__expand(len);
    } else {
      this.length++;
      this.length = this.length;
    }
    this.bytes[len << 3] = x;
    return this.length;
  }

  function reverse() {
    while (this.length >> 1 > 0) {
      var i = 0;
      i++;
      var k = this.length - 1 - i;
      var tmp = this.bytes[i << 3];
      this.bytes[i << 3] = this.bytes[k << 3];
      this.bytes[k << 3] = tmp;
    }
  }

  function shift(): other {
    if (this.length == 0) {
      return null;
    }
    var v = this.bytes[0 << 3];
    this.length--;
    this.length = this.length;
    // bytes_blit@28
    bytes_blit(this.bytes, 0, this.bytes, 1 << 3, this.length << 3);
    this.bytes[this.length << 3] = 0;
    return v;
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
    // bytes_blit@28
    bytes_blit(this.bytes, pos << 3, src.bytes, srcpos << 3, len << 3);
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
      return new hl.types.ArrayBytes_hl_I64@38();
    }
    var a = new hl.types.ArrayBytes_hl_I64@38();
    a.size = len;
    a.length = len;
    // sub@345
    a.bytes = sub(this.bytes, pos << 3, len << 3);
    return a;
  }

  function sort(_: Function) {
    if ([missing expr] == [missing expr]) {
      if (f == null) {
      } else {
        // closure : <none>@31274
      }
      // bsort_i32@341
      bsort_i32(this.bytes, 0, this.length, f.<none>);
    } else {
      if ([missing expr] == [missing expr]) {
        // bsort_i64@343
        bsort_i64(this.bytes, 0, this.length, f);
      } else {
        if ([missing expr] == [missing expr]) {
          // bsort_i64@343
          bsort_i64(this.bytes, 0, this.length, f);
        } else {
          if (f == null) {
          } else {
            // closure : <none>@31275
          }
          // bsort_f64@342
          bsort_f64(this.bytes, 0, this.length, f.<none>);
        }
      }
    }
  }

  function splice(len: Int, _: Int): hl.types.ArrayBase {
    if (0 > len) {
      return new hl.types.ArrayBytes_hl_I64@38();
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
    if (len == 0) {
      return new hl.types.ArrayBytes_hl_I64@38();
    }
    var ret = new hl.types.ArrayBytes_hl_I64@38();
    // sub@345
    ret.bytes = sub(this.bytes, pos << 3, len << 3);
    ret.length = len;
    ret.size = len;
    var end = pos + len;
    // bytes_blit@28
    bytes_blit(this.bytes, pos << 3, this.bytes, end << 3, this.length - end << 3);
    // bytes_fill@340
    bytes_fill(this.bytes, this.length - len << 3, len << 3, 0);
    this.length = this.length - len;
    return ret;
  }

  function toString(): <none> {
    var b = new StringBuf@3665();
    // addChar@379
    b.addChar(91);
    while (this.length > 0) {
      var i = 0;
      i++;
      if (i > 0) {
        // addChar@379
        b.addChar(44);
      }
      // add@377
      b.add(this.bytes[i << 3]);
    }
    // addChar@379
    b.addChar(93);
    // toString@380
    return b.toString();
  }

  function unshift(_: other) {
    if (this.length == this.size) {
      // __expand@162
      this.__expand(this.length);
    } else {
      this.length++;
      this.length = this.length;
    }
    // bytes_blit@28
    bytes_blit(this.bytes, 1 << 3, this.bytes, 0, this.length - 1 << 3);
    this.bytes[0 << 3] = x;
  }

  function insert(x: Int, _: other) {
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
    if (this.length == this.size) {
      // __expand@162
      this.__expand(this.length);
    } else {
      this.length++;
      this.length = this.length;
    }
    // bytes_blit@28
    bytes_blit(this.bytes, pos + 1 << 3, this.bytes, pos << 3, this.length - pos - 1 << 3);
    this.bytes[pos << 3] = x;
  }

  function contains(_: other): Bool {
    // indexOf@144
    if (this.indexOf(x, null) != -1) {
    }
    return false;
  }

  function remove(_: other): Bool {
    // indexOf@144
    var idx = this.indexOf(x, null);
    if (0 > idx) {
      return false;
    }
    this.length--;
    this.length = this.length;
    // bytes_blit@28
    bytes_blit(this.bytes, idx << 3, this.bytes, idx + 1 << 3, this.length - idx << 3);
    return true;
  }

  function indexOf(fromIndex: other, _: other): Int {
    var idx = if (fromIndex == null) {
      0;
    } else {
      fromIndex;
    };
    if (0 > idx) {
      idx = idx + this.length;
      if (0 > idx) {
        idx = 0;
      }
    }
    while (this.length > idx) {
      var i = idx;
      i++;
      if (this.bytes[i << 3] == x) {
        return i;
      }
    }
    return -1;
  }

  function lastIndexOf(fromIndex: other, _: other): Int {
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
      if (this.bytes[i << 3] == x) {
        return i;
      }
      i--;
    }
    return -1;
  }

  function copy(): hl.types.ArrayBytes_hl_I64 {
    var a = new hl.types.ArrayBytes_hl_I64@38();
    a.size = this.length;
    a.length = this.length;
    // alloc_bytes@25
    a.bytes = alloc_bytes(this.length << 3);
    // bytes_blit@28
    bytes_blit(a.bytes, 0, this.bytes, 0, this.length << 3);
    return a;
  }

  function iterator(): haxe.iterators.ArrayIterator {
    return new hl.types.BytesIterator_hl_I64@25258(this);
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
      a.array[i] = f(this.bytes[i << 3]);
    }
    // alloc@626
    return alloc(a, true);
  }

  function filter(_: Function): hl.types.ArrayBytes_hl_I64 {
    var a = new hl.types.ArrayBytes_hl_I64@38();
    while (this.length > 0) {
      var i = 0;
      i++;
      var v = this.bytes[i << 3];
      if (f(v)) {
        // push@132
      }
    }
    return a;
  }

  function resize(_: Int) {
    if (len > this.length) {
      // __expand@162
      this.__expand(len - 1);
    } else {
      if (this.length > len) {
        // bytes_fill@340
        bytes_fill(this.bytes, len << 3, this.length - len << 3, 0);
        this.length = len;
      }
    }
  }

  function getDyn(_: Int): Dynamic {
    if (this.length <= pos) {
      return 0;
    }
    return this.bytes[pos << 3];
  }

  function setDyn(v: Int, _: Dynamic) {
    if (this.length <= pos) {
      // __expand@162
      this.__expand(pos);
    }
    this.bytes[pos << 3] = v;
  }

  function pushDyn(_: Dynamic): Int {
    // push@132
    return this.push(v);
  }

  function popDyn(): Dynamic {
    // pop@131
    return this.pop();
  }

  function shiftDyn(): Dynamic {
    // shift@134
    return this.shift();
  }

  function unshiftDyn(_: Dynamic) {
    // unshift@140
    this.unshift(v);
  }

  function insertDyn(v: Int, _: Dynamic) {
    // insert@141
    this.insert(pos, v);
  }

  function containsDyn(_: Dynamic): Bool {
    // contains@142
    return this.contains(v);
  }

  function removeDyn(_: Dynamic): Bool {
    // remove@143
    return this.remove(v);
  }

  function sortDyn(_: Function) {
    if (f == null) {
    } else {
      // closure : <none>@31279
    }
    // sort@137
    this.sort(f.<none>);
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
    if (newlen > this.size) {
      var next = this.size * 3 >> 1;
      if (newlen > next) {
        next = newlen;
      }
      // alloc_bytes@25
      var bytes2 = alloc_bytes(next << 3);
      var bsize = this.length << 3;
      // bytes_blit@28
      bytes_blit(bytes2, 0, this.bytes, 0, bsize);
      // bytes_fill@340
      bytes_fill(bytes2, bsize, next << 3 - bsize, 0);
      this.bytes = bytes2;
      this.size = next;
    }
    this.length = next;
  }
}

class hl.types.ArrayBytes_hl_GUID extends hl.types.ArrayBase {
  var bytes: hl.Bytes;
  var size: Int;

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

  function concat(_: hl.types.ArrayBytes_hl_GUID): hl.types.ArrayBytes_hl_GUID {
    var ac = new hl.types.ArrayBytes_hl_GUID@40();
    ac.size = this.length + a.length;
    ac.length = this.length + a.length;
    // alloc_bytes@25
    ac.bytes = alloc_bytes(ac.length << 3);
    var offset = this.length << 3;
    // bytes_blit@28
    bytes_blit(ac.bytes, 0, this.bytes, 0, offset);
    // bytes_blit@28
    bytes_blit(ac.bytes, offset, a.bytes, 0, a.length << 3);
    return ac;
  }

  function join(_: <none>): <none> {
    var s = new StringBuf@3665();
    while (this.length > 0) {
      var i = 0;
      i++;
      if (i > 0) {
        // add@377
        s.add(sep);
      }
      // add@377
      s.add(this.bytes[i << 3]);
    }
    // toString@380
    return s.toString();
  }

  function pop(): other {
    if (this.length == 0) {
      return null;
    }
    this.length--;
    this.length = this.length;
    var v = this.bytes[this.length << 3];
    this.bytes[this.length << 3] = 0;
    return v;
  }

  function push(_: other): Int {
    var len = this.length;
    if (this.size == len) {
      // __expand@128
      this.__expand(len);
    } else {
      this.length++;
      this.length = this.length;
    }
    this.bytes[len << 3] = x;
    return this.length;
  }

  function reverse() {
    while (this.length >> 1 > 0) {
      var i = 0;
      i++;
      var k = this.length - 1 - i;
      var tmp = this.bytes[i << 3];
      this.bytes[i << 3] = this.bytes[k << 3];
      this.bytes[k << 3] = tmp;
    }
  }

  function shift(): other {
    if (this.length == 0) {
      return null;
    }
    var v = this.bytes[0 << 3];
    this.length--;
    this.length = this.length;
    // bytes_blit@28
    bytes_blit(this.bytes, 0, this.bytes, 1 << 3, this.length << 3);
    this.bytes[this.length << 3] = 0;
    return v;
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
    // bytes_blit@28
    bytes_blit(this.bytes, pos << 3, src.bytes, srcpos << 3, len << 3);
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
      return new hl.types.ArrayBytes_hl_GUID@40();
    }
    var a = new hl.types.ArrayBytes_hl_GUID@40();
    a.size = len;
    a.length = len;
    // sub@345
    a.bytes = sub(this.bytes, pos << 3, len << 3);
    return a;
  }

  function sort(_: Function) {
    if ([missing expr] == [missing expr]) {
      if (f == null) {
      } else {
        // closure : <none>@31266
      }
      // bsort_i32@341
      bsort_i32(this.bytes, 0, this.length, f.<none>);
    } else {
      if ([missing expr] == [missing expr]) {
        if (f == null) {
        } else {
          // closure : <none>@31267
        }
        // bsort_i64@343
        bsort_i64(this.bytes, 0, this.length, f.<none>);
      } else {
        if ([missing expr] == [missing expr]) {
          if (f == null) {
          } else {
            // closure : <none>@31267
          }
          // bsort_i64@343
          bsort_i64(this.bytes, 0, this.length, f.<none>);
        } else {
          if (f == null) {
          } else {
            // closure : <none>@31268
          }
          // bsort_f64@342
          bsort_f64(this.bytes, 0, this.length, f.<none>);
        }
      }
    }
  }

  function splice(len: Int, _: Int): hl.types.ArrayBase {
    if (0 > len) {
      return new hl.types.ArrayBytes_hl_GUID@40();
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
    if (len == 0) {
      return new hl.types.ArrayBytes_hl_GUID@40();
    }
    var ret = new hl.types.ArrayBytes_hl_GUID@40();
    // sub@345
    ret.bytes = sub(this.bytes, pos << 3, len << 3);
    ret.length = len;
    ret.size = len;
    var end = pos + len;
    // bytes_blit@28
    bytes_blit(this.bytes, pos << 3, this.bytes, end << 3, this.length - end << 3);
    // bytes_fill@340
    bytes_fill(this.bytes, this.length - len << 3, len << 3, 0);
    this.length = this.length - len;
    return ret;
  }

  function toString(): <none> {
    var b = new StringBuf@3665();
    // addChar@379
    b.addChar(91);
    while (this.length > 0) {
      var i = 0;
      i++;
      if (i > 0) {
        // addChar@379
        b.addChar(44);
      }
      // add@377
      b.add(this.bytes[i << 3]);
    }
    // addChar@379
    b.addChar(93);
    // toString@380
    return b.toString();
  }

  function unshift(_: other) {
    if (this.length == this.size) {
      // __expand@128
      this.__expand(this.length);
    } else {
      this.length++;
      this.length = this.length;
    }
    // bytes_blit@28
    bytes_blit(this.bytes, 1 << 3, this.bytes, 0, this.length - 1 << 3);
    this.bytes[0 << 3] = x;
  }

  function insert(x: Int, _: other) {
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
    if (this.length == this.size) {
      // __expand@128
      this.__expand(this.length);
    } else {
      this.length++;
      this.length = this.length;
    }
    // bytes_blit@28
    bytes_blit(this.bytes, pos + 1 << 3, this.bytes, pos << 3, this.length - pos - 1 << 3);
    this.bytes[pos << 3] = x;
  }

  function contains(_: other): Bool {
    // indexOf@110
    if (this.indexOf(x, null) != -1) {
    }
    return false;
  }

  function remove(_: other): Bool {
    // indexOf@110
    var idx = this.indexOf(x, null);
    if (0 > idx) {
      return false;
    }
    this.length--;
    this.length = this.length;
    // bytes_blit@28
    bytes_blit(this.bytes, idx << 3, this.bytes, idx + 1 << 3, this.length - idx << 3);
    return true;
  }

  function indexOf(fromIndex: other, _: other): Int {
    var idx = if (fromIndex == null) {
      0;
    } else {
      fromIndex;
    };
    if (0 > idx) {
      idx = idx + this.length;
      if (0 > idx) {
        idx = 0;
      }
    }
    while (this.length > idx) {
      var i = idx;
      i++;
      if (this.bytes[i << 3] == x) {
        return i;
      }
    }
    return -1;
  }

  function lastIndexOf(fromIndex: other, _: other): Int {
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
      if (this.bytes[i << 3] == x) {
        return i;
      }
      i--;
    }
    return -1;
  }

  function copy(): hl.types.ArrayBytes_hl_GUID {
    var a = new hl.types.ArrayBytes_hl_GUID@40();
    a.size = this.length;
    a.length = this.length;
    // alloc_bytes@25
    a.bytes = alloc_bytes(this.length << 3);
    // bytes_blit@28
    bytes_blit(a.bytes, 0, this.bytes, 0, this.length << 3);
    return a;
  }

  function iterator(): haxe.iterators.ArrayIterator {
    return new hl.types.BytesIterator_hl_GUID@25225(this);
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
      a.array[i] = f(this.bytes[i << 3]);
    }
    // alloc@626
    return alloc(a, true);
  }

  function filter(_: Function): hl.types.ArrayBytes_hl_GUID {
    var a = new hl.types.ArrayBytes_hl_GUID@40();
    while (this.length > 0) {
      var i = 0;
      i++;
      var v = this.bytes[i << 3];
      if (f(v)) {
        // push@98
      }
    }
    return a;
  }

  function resize(_: Int) {
    if (len > this.length) {
      // __expand@128
      this.__expand(len - 1);
    } else {
      if (this.length > len) {
        // bytes_fill@340
        bytes_fill(this.bytes, len << 3, this.length - len << 3, 0);
        this.length = len;
      }
    }
  }

  function getDyn(_: Int): Dynamic {
    if (this.length <= pos) {
      return 0;
    }
    return this.bytes[pos << 3];
  }

  function setDyn(v: Int, _: Dynamic) {
    if (this.length <= pos) {
      // __expand@128
      this.__expand(pos);
    }
    this.bytes[pos << 3] = v;
  }

  function pushDyn(_: Dynamic): Int {
    // push@98
    return this.push(v);
  }

  function popDyn(): Dynamic {
    // pop@97
    return this.pop();
  }

  function shiftDyn(): Dynamic {
    // shift@100
    return this.shift();
  }

  function unshiftDyn(_: Dynamic) {
    // unshift@106
    this.unshift(v);
  }

  function insertDyn(v: Int, _: Dynamic) {
    // insert@107
    this.insert(pos, v);
  }

  function containsDyn(_: Dynamic): Bool {
    // contains@108
    return this.contains(v);
  }

  function removeDyn(_: Dynamic): Bool {
    // remove@109
    return this.remove(v);
  }

  function sortDyn(_: Function) {
    if (f == null) {
    } else {
      // closure : <none>@31272
    }
    // sort@103
    this.sort(f.<none>);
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
    if (newlen > this.size) {
      var next = this.size * 3 >> 1;
      if (newlen > next) {
        next = newlen;
      }
      // alloc_bytes@25
      var bytes2 = alloc_bytes(next << 3);
      var bsize = this.length << 3;
      // bytes_blit@28
      bytes_blit(bytes2, 0, this.bytes, 0, bsize);
      // bytes_fill@340
      bytes_fill(bytes2, bsize, next << 3 - bsize, 0);
      this.bytes = bytes2;
      this.size = next;
    }
    this.length = next;
  }
}

class hl.types.$BytesIterator_Float extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayBytes_Float) {
    // __constructor__@14463
    __constructor__(this, null);
    this.a = a;
  }
}

class hl.types.$BytesIterator_Int extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayBytes_Int) {
    // __constructor__@14463
    __constructor__(this, null);
    this.a = a;
  }
}

class hl.types.$BytesIterator_hl_F32 extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayBytes_hl_F32) {
    // __constructor__@14463
    __constructor__(this, null);
    this.a = a;
  }
}

class hl.types.$BytesIterator_hl_GUID extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayBytes_hl_GUID) {
    // __constructor__@14463
    __constructor__(this, null);
    this.a = a;
  }
}

class hl.types.$BytesIterator_hl_I64 extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayBytes_hl_I64) {
    // __constructor__@14463
    __constructor__(this, null);
    this.a = a;
  }
}

class hl.types.$BytesIterator_hl_UI16 extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayBytes_hl_UI16) {
    // __constructor__@14463
    __constructor__(this, null);
    this.a = a;
  }
}

class hl.types.$BytesIterator_hl_UI8 extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayBytes_hl_UI8) {
    // __constructor__@14463
    __constructor__(this, null);
    this.a = a;
  }
}

class hl.types.BytesIterator_Float extends haxe.iterators.ArrayIterator {
  var a: hl.types.ArrayBytes_Float;

  static function __constructor__(a: hl.types.BytesIterator_Float, _: hl.types.ArrayBytes_Float) {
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
    return this.a.bytes[this.current << 3];
  }
}

class hl.types.BytesIterator_Int extends haxe.iterators.ArrayIterator {
  var a: hl.types.ArrayBytes_Int;

  static function __constructor__(a: hl.types.BytesIterator_Int, _: hl.types.ArrayBytes_Int) {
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
    return this.a.bytes[this.current << 2];
  }
}

class hl.types.BytesIterator_hl_F32 extends haxe.iterators.ArrayIterator {
  var a: hl.types.ArrayBytes_hl_F32;

  static function __constructor__(a: hl.types.BytesIterator_hl_F32, _: hl.types.ArrayBytes_hl_F32) {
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
    return this.a.bytes[this.current << 2];
  }
}

class hl.types.BytesIterator_hl_GUID extends haxe.iterators.ArrayIterator {
  var a: hl.types.ArrayBytes_hl_GUID;

  static function __constructor__(a: hl.types.BytesIterator_hl_GUID, _: hl.types.ArrayBytes_hl_GUID) {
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
    return this.a.bytes[this.current << 3];
  }
}

class hl.types.BytesIterator_hl_I64 extends haxe.iterators.ArrayIterator {
  var a: hl.types.ArrayBytes_hl_I64;

  static function __constructor__(a: hl.types.BytesIterator_hl_I64, _: hl.types.ArrayBytes_hl_I64) {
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
    return this.a.bytes[this.current << 3];
  }
}

class hl.types.BytesIterator_hl_UI16 extends haxe.iterators.ArrayIterator {
  var a: hl.types.ArrayBytes_hl_UI16;

  static function __constructor__(a: hl.types.BytesIterator_hl_UI16, _: hl.types.ArrayBytes_hl_UI16) {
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
    return this.current;
  }
}

class hl.types.BytesIterator_hl_UI8 extends haxe.iterators.ArrayIterator {
  var a: hl.types.ArrayBytes_hl_UI8;

  static function __constructor__(a: hl.types.BytesIterator_hl_UI8, _: hl.types.ArrayBytes_hl_UI8) {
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
    return this.current;
  }
}

static function <none>(_: hl.types.ArrayBytes_Float) {
  this.length = 0;
  this.size = 0;
  this.bytes = null;
}

static function <none>(_: Function, _: Int, _: Int): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: other, _: other): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: Float, _: Float): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: hl.types.ArrayBytes_Int) {
  this.length = 0;
  this.size = 0;
  this.bytes = null;
}

static function <none>(_: Function, _: other, _: other): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: Float, _: Float): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: Int, _: Int): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: hl.types.ArrayBytes_hl_F32) {
  this.length = 0;
  this.size = 0;
  this.bytes = null;
}

static function <none>(_: Function, _: Int, _: Int): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: other, _: other): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: Float, _: Float): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: other, _: other): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: hl.types.ArrayBytes_hl_GUID) {
  this.length = 0;
  this.size = 0;
  this.bytes = null;
}

static function <none>(_: Function, _: Int, _: Int): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: other, _: other): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: Float, _: Float): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: other, _: other): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: hl.types.ArrayBytes_hl_I64) {
  this.length = 0;
  this.size = 0;
  this.bytes = null;
}

static function <none>(_: Function, _: Int, _: Int): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: Float, _: Float): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: other, _: other): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: hl.types.ArrayBytes_hl_UI16) {
  this.length = 0;
  this.size = 0;
  this.bytes = null;
}

static function <none>(_: Function, _: Int, _: Int): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: other, _: other): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: Float, _: Float): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: other, _: other): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: hl.types.ArrayBytes_hl_UI8) {
  this.length = 0;
  this.size = 0;
  this.bytes = null;
}

static function <none>(_: Function, _: Int, _: Int): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: other, _: other): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: Float, _: Float): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: other, _: other): Int {
  return reg0(reg1, reg2);
}

