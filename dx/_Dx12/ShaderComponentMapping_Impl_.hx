// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class dx._Dx12.ShaderComponentMapping_Impl_ {
  static var DEFAULT: Int;

  static function get_alpha(this: Int): Int {
    return this >> 9 && 7;
  }

  static function set_alpha(this: Int, v: Int): Int {
    return v;
  }

  static function set_red(this: Int, v: Int): Int {
    return v;
  }

  static function _hx_new(): Int {
    return 4096;
  }

  static function get_green(this: Int): Int {
    return this >> 3 && 7;
  }

  static function set_blue(this: Int, v: Int): Int {
    return v;
  }

  static function get_blue(this: Int): Int {
    return this >> 6 && 7;
  }

  static function get_red(this: Int): Int {
    return this && 7;
  }

  static function set_green(this: Int, v: Int): Int {
    return v;
  }
}

