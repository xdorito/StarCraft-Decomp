// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Farm_props_grownVariants_Impl_ {

  static function get_plantId(this: other): <none> {
    return this.plant;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_plant(this: other): other {
    if (this.plant == null) {
      return null;
    }
    // resolve@551
    return $Data.farm.resolve(this.plant, null, null);
  }
}

