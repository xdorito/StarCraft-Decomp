// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Loot_primaryItemTypes_Impl_ {
  static var Tool: Int;
  static var Module: Int;
  static var Patch: Int;
  static var Blueprint: Int;
  static var ShipDecorative: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function toInt(this: Int): Int {
    return this;
  }

  static function ofInt(v: Int): Int {
    return v;
  }

  static function getName(this: Int): <none> {
    if (_Data.$Loot_primaryItemTypes_Impl_.NAMES.length <= this) {
    }
    return _Data.$Loot_primaryItemTypes_Impl_.NAMES.array[this];
  }

  static function toString(this: Int): <none> {
    if (_Data.$Loot_primaryItemTypes_Impl_.NAMES.length <= this) {
    }
    return _Data.$Loot_primaryItemTypes_Impl_.NAMES.array[this];
  }
}

