// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Custo_props_Impl_ {

  static function get_refBuilding(this: other): other {
    // resolve@551
    return $Data.item.resolve(this.refBuilding, null, null);
  }

  static function get_shipColor(this: other): other {
    return this.shipColor;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_materialName(this: other): <none> {
    return this.materialName;
  }

  static function get_refBuildingId(this: other): <none> {
    return this.refBuilding;
  }

  static function get_banner(this: other): <none> {
    return this.banner;
  }

  static function get_illustration(this: other): <none> {
    return this.illustration;
  }

  static function get_trailData(this: other): hl.types.ArrayObj {
    return this.trailData;
  }

  static function get_disabled(this: other): other {
    return this.disabled;
  }

  static function get_isDefault(this: other): other {
    return this.isDefault;
  }

  static function fromDef(v: other): other {
    return v;
  }
}

