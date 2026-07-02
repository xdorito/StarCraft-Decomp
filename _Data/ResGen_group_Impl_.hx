// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.ResGen_group_Impl_ {
  static var Exploration: Int;
  static var Wreck: Int;
  static var Regular: Int;
  static var Water: Int;
  static var Sector: Int;
  static var Attributes: Int;
  static var Planet: Int;
  static var AsteroidField: Int;
  static var Put_this_back_into_Wreck_when_it_s_working: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function toInt(this: Int): Int {
    return this;
  }

  static function toString(this: Int): <none> {
    if (_Data.$ResGen_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$ResGen_group_Impl_.NAMES.array[this];
  }

  static function ofInt(v: Int): Int {
    return v;
  }

  static function getName(this: Int): <none> {
    if (_Data.$ResGen_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$ResGen_group_Impl_.NAMES.array[this];
  }
}

