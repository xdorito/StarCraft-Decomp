// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd._BufferFormat.Precision_Impl_ {
  static var F32: Int;
  static var F16: Int;
  static var U8: Int;
  static var S8: Int;
  static var SIZES: hl.types.ArrayBytes_Int;

  static function getSize(this: Int): Int {
    if (hxd._BufferFormat.$Precision_Impl_.SIZES.length <= this) {
    }
    return hxd._BufferFormat.$Precision_Impl_.SIZES.bytes[this << 2];
  }

  static function fromInt(v: Int): Int {
    return v;
  }

  static function _hx_new(v: Int): Int {
    return v;
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function toString(this: Int): <none> {
    switch (this) {
      case 0:
        return "F32";
        return "F16";
        return "U8";
        return "S8";
    }
    return null;
  }
}

