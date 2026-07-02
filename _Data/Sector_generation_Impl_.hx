// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Sector_generation_Impl_ {

  static function get_asteroidResGen(this: other): hl.types.ArrayObj {
    return this.asteroidResGen;
  }

  static function get_planetAttributes(this: other): hl.types.ArrayObj {
    return this.planetAttributes;
  }

  static function get_minSystem(this: other): other {
    return this.minSystem;
  }

  static function get_graviteResGen(this: other): hl.types.ArrayObj {
    return this.graviteResGen;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_ftlLinkAttributes(this: other): hl.types.ArrayObj {
    return this.ftlLinkAttributes;
  }

  static function get_resGenExplorationProba(this: other): other {
    return this.resGenExplorationProba;
  }

  static function get_wreckResGen(this: other): hl.types.ArrayObj {
    return this.wreckResGen;
  }

  static function get_maxSystem(this: other): other {
    return this.maxSystem;
  }

  static function get_systemAttributes(this: other): hl.types.ArrayObj {
    return this.systemAttributes;
  }

  static function get_constants(this: other): hl.types.ArrayObj {
    return this.constants;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_asteroidDensities(this: other): hl.types.ArrayObj {
    return this.asteroidDensities;
  }

  static function get_regularResGen(this: other): hl.types.ArrayObj {
    return this.regularResGen;
  }
}

