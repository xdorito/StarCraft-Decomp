// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Resource_generation_Impl_ {

  static function get_secondaryMax(this: other): other {
    return this.secondaryMax;
  }

  static function get_amounts(this: other): hl.types.ArrayObj {
    return this.amounts;
  }

  static function get_flatTerrain(this: other): other {
    return this.flatTerrain;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_size(this: other): other {
    return this.size;
  }

  static function get_secondaryProba(this: other): other {
    return this.secondaryProba;
  }

  static function toDef(this: other): other {
    return this;
  }
}

