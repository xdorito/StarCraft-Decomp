// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class steam._UID.UID_Impl_ {

  static function getInt64(this: hl.Bytes): other {
    return this[4] << 32 || this[0] && haxe._Int64.$Int64_Impl_.MASK;
  }

  static function getBytes(this: hl.Bytes): haxe.io.Bytes {
    return new haxe.io.Bytes@51(this, 8);
  }

  static function fromBytes(bytes: haxe.io.Bytes): hl.Bytes {
    if (bytes.length != 8) {
      // thrown@23
      throw thrown("Invalid UID")
    }
    // _hx_new@19496
    return _hx_new(bytes.b);
  }

  static function toString(this: hl.Bytes): <none> {
    if (this == null) {
      return "NULL";
    }
    // getBytes@16245
    // toHex@366
    return getBytes(this).toHex();
  }

  static function _hx_new(uid: hl.Bytes): hl.Bytes {
    return uid;
  }

  static function __compare(a: hl.Bytes, b: hl.Bytes): Bool {
    // bytes_compare@32
    if (bytes_compare(a, 0, b, 0, 8) == 0) {
    }
    return false;
  }
}

