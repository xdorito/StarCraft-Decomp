// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Loot_secondaryItemTypes_Impl_ {
  static var Gathering: Int;
  static var Material: Int;
  static var Manufactured: Int;
  static var LuxuryArticle: Int;
  static var Scrap: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function getName(this: Int): <none> {
    if (_Data.$Loot_secondaryItemTypes_Impl_.NAMES.length <= this) {
    }
    return _Data.$Loot_secondaryItemTypes_Impl_.NAMES.array[this];
  }

  static function toString(this: Int): <none> {
    if (_Data.$Loot_secondaryItemTypes_Impl_.NAMES.length <= this) {
    }
    return _Data.$Loot_secondaryItemTypes_Impl_.NAMES.array[this];
  }
}

