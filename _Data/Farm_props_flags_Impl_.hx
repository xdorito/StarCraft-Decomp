// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Farm_props_flags_Impl_ {
  static var NoUpdate: Int;
  static var Dead: Int;
  static var Gatherable: Int;
  static var Seed: Int;
  static var NoEncyclopedia: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function toInt(this: Int): Int {
    return this;
  }

  static function ofInt(v: Int): Int {
    return v;
  }

  static function getName(this: Int): <none> {
    if (_Data.$Farm_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Farm_props_flags_Impl_.NAMES.array[this];
  }

  static function toString(this: Int): <none> {
    if (_Data.$Farm_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Farm_props_flags_Impl_.NAMES.array[this];
  }
}

