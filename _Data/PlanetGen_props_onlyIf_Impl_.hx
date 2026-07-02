// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.PlanetGen_props_onlyIf_Impl_ {

  static function fromDef(v: other): other {
    return v;
  }

  static function get_genId(this: other): <none> {
    return this.gen;
  }

  static function get_gen(this: other): other {
    if (this.gen == null) {
      return null;
    }
    // resolve@551
    return $Data.planetGen.resolve(this.gen, null, null);
  }

  static function toDef(this: other): other {
    return this;
  }
}

