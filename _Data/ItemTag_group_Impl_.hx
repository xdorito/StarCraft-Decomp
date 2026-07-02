// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.ItemTag_group_Impl_ {
  static var BuildingClass: Int;
  static var BuildingTag: Int;
  static var CraftCategory: Int;
  static var Ship: Int;
  static var Skills: Int;
  static var MaterialType: Int;
  static var Farm: Int;
  static var Mission: Int;
  static var Permits: Int;
  static var EquipCategory: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function toInt(this: Int): Int {
    return this;
  }

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toString(this: Int): <none> {
    if (_Data.$ItemTag_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$ItemTag_group_Impl_.NAMES.array[this];
  }

  static function getName(this: Int): <none> {
    if (_Data.$ItemTag_group_Impl_.NAMES.length <= this) {
    }
    return _Data.$ItemTag_group_Impl_.NAMES.array[this];
  }
}

