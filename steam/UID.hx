// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class steam._UID.$UID_Impl_ extends hl.Class {

  dynamic function getInt64(): other {
    return this[4] << 32 || this[0] && haxe._Int64.$Int64_Impl_.MASK;
  }

  dynamic function getBytes(): haxe.io.Bytes {
    return new haxe.io.Bytes@51(this, 8);
  }

  dynamic function fromBytes(): hl.Bytes {
    if (bytes.length != 8) {
      // thrown@23
      throw thrown("Invalid UID")
    }
    // _hx_new@19496
    return _hx_new(bytes.b);
  }

  dynamic function toString(): <none> {
    if (this == null) {
      return "NULL";
    }
    // getBytes@16245
    // toHex@366
    return getBytes(this).toHex();
  }

  dynamic function _hx_new(): hl.Bytes {
    return uid;
  }

  dynamic function __compare(b: hl.Bytes): Bool {
    // bytes_compare@32
    if (bytes_compare(a, 0, b, 0, 8) == 0) {
    }
    return false;
  }
}

