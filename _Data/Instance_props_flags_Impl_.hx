// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Instance_props_flags_Impl_ {
  static var IsDock: Int;
  static var BigShip: Int;
  static var IsShipYard: Int;
  static var IsIntro: Int;
  static var ResetOnRespawn: Int;
  static var ExcludeMiningBureau: Int;
  static var HasCorpoStorage: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function getName(this: Int): <none> {
    if (_Data.$Instance_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Instance_props_flags_Impl_.NAMES.array[this];
  }

  static function toString(this: Int): <none> {
    if (_Data.$Instance_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Instance_props_flags_Impl_.NAMES.array[this];
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function ofInt(v: Int): Int {
    return v;
  }
}

