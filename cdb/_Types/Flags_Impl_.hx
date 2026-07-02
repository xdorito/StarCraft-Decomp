// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class cdb._Types.Flags_Impl_ {

  static function set(this: Int, t: Dynamic) {}

  static function has(this: Int, t: Dynamic): Bool {
    if (this && 1 << t != 0) {
    }
    return false;
  }

  static function iterator(this: Int): cdb._Types.FlagsIterator {
    return new cdb._Types.FlagsIterator@8750(this);
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function unset(this: Int, t: Dynamic) {}

  static function _hx_new(x: Int): Int {
    return x;
  }
}

