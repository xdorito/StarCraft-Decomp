// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Instance_type_Impl_ {
  static var Hub: Int;
  static var Gameplay: Int;
  static var Solo: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function toString(this: Int): <none> {
    if (_Data.$Instance_type_Impl_.NAMES.length <= this) {
    }
    return _Data.$Instance_type_Impl_.NAMES.array[this];
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function getName(this: Int): <none> {
    if (_Data.$Instance_type_Impl_.NAMES.length <= this) {
    }
    return _Data.$Instance_type_Impl_.NAMES.array[this];
  }

  static function ofInt(v: Int): Int {
    return v;
  }
}

