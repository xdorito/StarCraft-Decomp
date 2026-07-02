// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Farm_requires_temperature_Impl_ {
  static var Cold: Int;
  static var Temperate: Int;
  static var Warm: Int;
  static var Hot: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toString(this: Int): <none> {
    if (_Data.$Farm_requires_temperature_Impl_.NAMES.length <= this) {
    }
    return _Data.$Farm_requires_temperature_Impl_.NAMES.array[this];
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function getName(this: Int): <none> {
    if (_Data.$Farm_requires_temperature_Impl_.NAMES.length <= this) {
    }
    return _Data.$Farm_requires_temperature_Impl_.NAMES.array[this];
  }
}

