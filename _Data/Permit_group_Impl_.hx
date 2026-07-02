// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Permit_group_Impl_ {
  static var None: Int;
  static var Permit: Int;
  static var AutoUnlock: Int;
  static var Science: Int;
  static var Experience: Int;
  static var CorpoLicense: Int;
  static var CorpoPermit: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function getName(this: Int): <none> {
    if (_Data.$Permit_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$Permit_group_Impl_.NAMES.array[this];
  }

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function toString(this: Int): <none> {
    if (_Data.$Permit_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$Permit_group_Impl_.NAMES.array[this];
  }
}

