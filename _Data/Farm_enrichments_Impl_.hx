// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Farm_enrichments_Impl_ {

  static function toDef(this: other): other {
    return this;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_effects(this: other): hl.types.ArrayObj {
    return this.effects;
  }

  static function get_cond(this: other): other {
    // get@2318
    return get(this.cond);
  }
}

