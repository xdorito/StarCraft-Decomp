// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit._CssStyle.FastBytes_Impl_ {

  static function get(this: hl.Bytes, index: Int): Int {
    return [missing expr];
  }

  static function fromBytes(bytes: haxe.io.Bytes): hl.Bytes {
    return bytes.b;
  }

  static function sub(this: hl.Bytes, index: Int, len: Int): hl.Bytes {
    // sub@345
    return sub(this, index, len);
  }

  static function set(this: hl.Bytes, index: Int, value: Int) {}
}

