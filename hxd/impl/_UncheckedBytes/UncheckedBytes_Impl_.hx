// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.impl._UncheckedBytes.UncheckedBytes_Impl_ {

  static function set(this: hl.Bytes, i: Int, v: Int): Int {
    return v;
  }

  static function fromBytes(b: haxe.io.Bytes): hl.Bytes {
    return b.b;
  }

  static function _hx_new(v: hl.Bytes): hl.Bytes {
    return v;
  }

  static function get(this: hl.Bytes, i: Int): Int {
    return [missing expr];
  }
}

