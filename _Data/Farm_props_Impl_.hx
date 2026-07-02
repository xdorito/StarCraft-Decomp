// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Farm_props_Impl_ {

  static function get_refDescId(this: other): <none> {
    return this.refDesc;
  }

  static function get_itemType(this: other): other {
    // resolve@551
    return $Data.itemType.resolve(this.itemType, null, null);
  }

  static function get_deadVariantId(this: other): <none> {
    return this.deadVariant;
  }

  static function get_deadVariant(this: other): other {
    // resolve@551
    return $Data.farm.resolve(this.deadVariant, null, null);
  }

  static function get_seed(this: other): other {
    // resolve@551
    return $Data.item.resolve(this.seed, null, null);
  }

  static function get_refDescItem(this: other): other {
    // resolve@551
    return $Data.item.resolve(this.refDescItem, null, null);
  }

  static function get_refDescItemId(this: other): <none> {
    return this.refDescItem;
  }

  static function get_seedId(this: other): <none> {
    return this.seed;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_refDesc(this: other): other {
    // resolve@551
    return $Data.farm.resolve(this.refDesc, null, null);
  }

  static function get_model(this: other): <none> {
    return this.model;
  }

  static function get_flags(this: other): other {
    return this.flags;
  }

  static function get_encyclopediaModel(this: other): <none> {
    return this.encyclopediaModel;
  }

  static function get_grownVariants(this: other): hl.types.ArrayObj {
    return this.grownVariants;
  }

  static function get_itemTypeId(this: other): <none> {
    return this.itemType;
  }

  static function get_bioTag(this: other): other {
    return this.bioTag;
  }
}

