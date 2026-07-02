// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Farm_requires_Impl_ {

  static function get_noSupplements(this: other): hl.types.ArrayObj {
    return this.noSupplements;
  }

  static function get_temperature(this: other): other {
    return this.temperature;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_light(this: other): other {
    return this.light;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_supplements(this: other): hl.types.ArrayObj {
    return this.supplements;
  }

  static function get_noNeighborBioTag(this: other): other {
    return this.noNeighborBioTag;
  }

  static function get_liquid(this: other): hl.types.ArrayObj {
    return this.liquid;
  }
}

