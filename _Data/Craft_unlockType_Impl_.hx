// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Craft_unlockType_Impl_ {
  static var Permit: Int;
  static var Unique_Blueprint: Int;
  static var Random_Blueprint: Int;
  static var Cannot_Unlock: Int;
  static var Study: Int;
  static var Dismantle: Int;
  static var Custo: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function getName(this: Int): <none> {
    if (_Data.$Craft_unlockType_Impl_.NAMES.length <= this) {
    }
    return _Data.$Craft_unlockType_Impl_.NAMES.array[this];
  }

  static function toString(this: Int): <none> {
    if (_Data.$Craft_unlockType_Impl_.NAMES.length <= this) {
    }
    return _Data.$Craft_unlockType_Impl_.NAMES.array[this];
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function ofInt(v: Int): Int {
    return v;
  }
}

