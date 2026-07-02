// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Item_props_flags_Impl_ {
  static var DiscoveredByDefault: Int;
  static var IsMoneyItem: Int;
  static var NoEncyclopedia: Int;
  static var Consumable: Int;
  static var MultiEquip: Int;
  static var Unknowable: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function toInt(this: Int): Int {
    return this;
  }

  static function toString(this: Int): <none> {
    if (_Data.$Item_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Item_props_flags_Impl_.NAMES.array[this];
  }

  static function getName(this: Int): <none> {
    if (_Data.$Item_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$Item_props_flags_Impl_.NAMES.array[this];
  }

  static function ofInt(v: Int): Int {
    return v;
  }
}

