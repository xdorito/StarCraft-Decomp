// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.ItemType_props_flags_Impl_ {
  static var IsInventoryCategory: Int;
  static var IsInventory_SubCategory: Int;
  static var DisplayInCategoryTree: Int;
  static var IsShipEditorCategory: Int;
  static var IsShipStructuralPart: Int;
  static var CanBeStudied: Int;
  static var ShowInputInCraft: Int;
  static var NoEncyclopedia: Int;
  static var IsColorCategory: Int;
  static var DisablePriceWeightProps: Int;
  static var UniqueItem: Int;
  static var ShowBelowDrone: Int;
  static var NoFormulaPriceRounding: Int;
  static var CanSellMarketplace: Int;
  static var COUNT: Int;
  static var NAMES: hl.types.ArrayObj;

  static function toString(this: Int): <none> {
    if (_Data.$ItemType_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$ItemType_props_flags_Impl_.NAMES.array[this];
  }

  static function getName(this: Int): <none> {
    if (_Data.$ItemType_props_flags_Impl_.NAMES.length <= this) {
    }
    return _Data.$ItemType_props_flags_Impl_.NAMES.array[this];
  }

  static function ofInt(v: Int): Int {
    return v;
  }

  static function toInt(this: Int): Int {
    return this;
  }
}

