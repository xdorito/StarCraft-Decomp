// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.SpaceObject_props_Impl_ {

  static function get_ftlPriceFactor(this: other): other {
    return this.ftlPriceFactor;
  }

  static function get_floors(this: other): hl.types.ArrayObj {
    return this.floors;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_repairPriceFactor(this: other): other {
    return this.repairPriceFactor;
  }

  static function get_buyout(this: other): hl.types.ArrayObj {
    return this.buyout;
  }

  static function toDef(this: other): other {
    return this;
  }
}

