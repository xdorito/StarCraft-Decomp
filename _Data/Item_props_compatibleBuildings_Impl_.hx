// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Item_props_compatibleBuildings_Impl_ {

  static function fromDef(v: other): other {
    return v;
  }

  static function get_building(this: other): other {
    if (this.building == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.building, null, null);
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_attributes(this: other): hl.types.ArrayObj {
    return this.attributes;
  }

  static function get_buildingId(this: other): <none> {
    return this.building;
  }
}

