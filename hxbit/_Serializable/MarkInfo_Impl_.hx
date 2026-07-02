// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit._Serializable.MarkInfo_Impl_ {

  static function _hx_new(set: Int, mask: Int): Int {
    return set || mask << 16;
  }

  static function get_mask(this: Int): Int {
    return this >> 16;
  }

  static function get_set(this: Int): Int {
    return this && 65535;
  }

  static function get_clear(this: Int): Int {
    return -2147483648;
  }
}

