// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Sound_group_Impl_ {
  static var None: Int;
  static var Global: Int;
  static var UI: Int;
  static var Ship: Int;
  static var Player: Int;
  static var Buildings: Int;
  static var Elements: Int;
  static var Cine: Int;
  static var Music: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toString(this: Int): <none> {
    if (_Data.$Sound_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$Sound_group_Impl_.NAMES.array[this];
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function getName(this: Int): <none> {
    if (_Data.$Sound_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$Sound_group_Impl_.NAMES.array[this];
  }
}

