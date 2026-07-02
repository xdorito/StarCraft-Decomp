// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd._BufferFormat.BufferMapping_Impl_ {

  static function get_precision(this: Int): Int {
    return this && 7;
  }

  static function get_bufferIndex(this: Int): Int {
    return this >> 3 && 255;
  }

  static function _hx_new(index: Int, offset: Int, prec: Int): Int {
    return index << 3 || prec || offset << 16;
  }

  static function get_offset(this: Int): Int {
    return this >> 16;
  }
}

