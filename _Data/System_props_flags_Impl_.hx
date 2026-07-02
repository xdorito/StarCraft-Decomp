// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.System_props_flags_Impl_ {
  static var PreventBaseBuilding: Int;
  static var NoDepositGen: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function toString(this: Int): <none> {
    if (_Data.$System_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$System_props_flags_Impl_.NAMES.array[this];
  }

  static function getName(this: Int): <none> {
    if (_Data.$System_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$System_props_flags_Impl_.NAMES.array[this];
  }

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toInt(this: Int): Int {
    return this;
  }
}

