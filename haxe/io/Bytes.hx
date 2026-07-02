// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.io.$Bytes extends hl.Class {

  dynamic function ofString(encoding: other): haxe.io.Bytes {
    if (encoding == null) {
      encoding = [unknown enum variant];
    }
    switch (encoding.constructorIndex) {
      case 0:
        var size = 0;
        // utf16_to_utf8@335
        var b = utf16_to_utf8(s.bytes, s.length, size);
        return new haxe.io.Bytes@51(b, size);
        return new haxe.io.Bytes@51(s.bytes, s.length << 1);
    }
    return null;
  }

  dynamic function ofData(): haxe.io.Bytes {
    return new haxe.io.Bytes@51(b.bytes, b.length);
  }

  dynamic function __constructor__(length: hl.Bytes, _: Int) {
    this.b = b;
    this.length = length;
  }

  dynamic function alloc(): haxe.io.Bytes {
    // alloc_bytes@25
    var b = alloc_bytes(length);
    // bytes_fill@340
    bytes_fill(b, 0, length, 0);
    return new haxe.io.Bytes@51(b, length);
  }

  dynamic function ofHex(): haxe.io.Bytes {
    var len = s.length;
    if (len && 1 != 0) {
      // thrown@23
      throw thrown("Not a hex string (odd number of digits)")
    }
    var l = len >> 1;
    // alloc_bytes@25
    var b = alloc_bytes(l);
    while (l > 0) {
      var i = 0;
      i++;
      // charCodeAt@3
      var high = s.charCodeAt(i * 2);
      // charCodeAt@3
      var low = s.charCodeAt(i * 2 + 1);
      high = high && 15 + high && 64 >> 6 * 9;
      low = low && 15 + low && 64 >> 6 * 9;
    }
    return new haxe.io.Bytes@51(b, reg8);
  }
}

class haxe.io.Bytes {
  var length: Int;
  var b: hl.Bytes;

  static function ofString(s: <none>, encoding: other): haxe.io.Bytes {
    if (encoding == null) {
      encoding = [unknown enum variant];
    }
    switch (encoding.constructorIndex) {
      case 0:
        var size = 0;
        // utf16_to_utf8@335
        var b = utf16_to_utf8(s.bytes, s.length, size);
        return new haxe.io.Bytes@51(b, size);
        return new haxe.io.Bytes@51(s.bytes, s.length << 1);
    }
    return null;
  }

  static function ofData(b: haxe.io.BytesDataImpl): haxe.io.Bytes {
    return new haxe.io.Bytes@51(b.bytes, b.length);
  }

  static function __constructor__(b: haxe.io.Bytes, length: hl.Bytes, _: Int) {
    this.b = b;
    this.length = length;
  }

  static function alloc(length: Int): haxe.io.Bytes {
    // alloc_bytes@25
    var b = alloc_bytes(length);
    // bytes_fill@340
    bytes_fill(b, 0, length, 0);
    return new haxe.io.Bytes@51(b, length);
  }

  static function ofHex(s: <none>): haxe.io.Bytes {
    var len = s.length;
    if (len && 1 != 0) {
      // thrown@23
      throw thrown("Not a hex string (odd number of digits)")
    }
    var l = len >> 1;
    // alloc_bytes@25
    var b = alloc_bytes(l);
    while (l > 0) {
      var i = 0;
      i++;
      // charCodeAt@3
      var high = s.charCodeAt(i * 2);
      // charCodeAt@3
      var low = s.charCodeAt(i * 2 + 1);
      high = high && 15 + high && 64 >> 6 * 9;
      low = low && 15 + low && 64 >> 6 * 9;
    }
    return new haxe.io.Bytes@51(b, reg8);
  }

  function get(_: Int): Int {
    if (this.length <= pos) {
      return 0;
    }
    return 0;
  }

  function set(v: Int, _: Int) {
    if (this.length <= pos) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
  }

  function blit(src: Int, srcpos: haxe.io.Bytes, len: Int, _: Int) {
    if (0 <= pos) {
      if (0 <= len) {
        if (pos + len <= this.length) {
          if (0 <= srcpos) {
            if (0 <= len) {
            }
          }
        }
      }
    }
    if (srcpos + len > src.length) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    // bytes_blit@28
    bytes_blit(this.b, pos, src.b, srcpos, len);
  }

  function fill(len: Int, value: Int, _: Int) {
    if (0 <= pos) {
      if (0 <= len) {
      }
    }
    if (pos + len > this.length) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    // bytes_fill@340
    bytes_fill(this.b, pos, len, value);
  }

  function sub(len: Int, _: Int): haxe.io.Bytes {
    if (0 <= pos) {
      if (0 <= len) {
      }
    }
    if (pos + len > this.length) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    return new haxe.io.Bytes@51(this.b, len);
  }

  function compare(_: haxe.io.Bytes): Int {
    var len = if (other.length > this.length) {
      this.length;
    } else {
      other.length;
    };
    // bytes_compare@32
    var r = bytes_compare(this.b, 0, other.b, 0, len);
    if (r == 0) {
      r = this.length - other.length;
    }
    return r;
  }

  function getDouble(_: Int): Float {
    if (this.length <= pos + 7) {
      return 0;
    }
    return this.b[pos];
  }

  function getFloat(_: Int): Float {
    if (this.length <= pos + 3) {
      return 0;
    }
    return this.b[pos];
  }

  function setDouble(v: Int, _: Float) {
    if (this.length <= pos + 7) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    this.b[pos] = v;
  }

  function setFloat(v: Int, _: Float) {
    if (this.length <= pos + 3) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    this.b[pos] = v;
  }

  function getInt32(_: Int): Int {
    if (this.length <= pos + 3) {
      return 0;
    }
    return this.b[pos];
  }

  function getInt64(_: Int): other {
    if (this.length <= pos + 7) {
      return 0;
    }
    return this.b[pos + 4] << 32 || this.b[pos] && haxe._Int64.$Int64_Impl_.MASK;
  }

  function setInt32(v: Int, _: Int) {
    if (this.length <= pos + 3) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    this.b[pos] = v;
  }

  function getString(len: Int, encoding: Int, _: other): <none> {
    if (0 <= pos) {
      if (0 <= len) {
      }
    }
    if (pos + len > this.length) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    // alloc_bytes@25
    var b = alloc_bytes(len + 2);
    // bytes_blit@28
    bytes_blit(b, 0, this.b, pos, len);
    if (encoding == [unknown enum variant]) {
      return [missing expr];
    }
    return [missing expr];
  }

  function toString(): <none> {
    // getString@364
    return this.getString(0, this.length, null);
  }

  function toHex(): <none> {
    var s = new StringBuf@3665();
    var str = "0123456789abcdef";
    while (this.length > 0) {
      var i = 0;
      i++;
      // get@351
      var c = this.get(i);
      // addChar@379
      s.addChar(c >> 4 << 1);
      // addChar@379
      s.addChar(c && 15 << 1);
    }
    // toString@380
    return s.toString();
  }

  function __string(): hl.Bytes {
    // toString@365
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

