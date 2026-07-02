// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Sector_generation_planetAttributes_props_Impl_ {

  static function get_forcedRegularResGen(this: other): hl.types.ArrayObj {
    return this.forcedRegularResGen;
  }

  static function get_forcedIfId(this: other): <none> {
    return this.forcedIf;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_forcedIf(this: other): other {
    // resolve@551
    return $Data.attribute.resolve(this.forcedIf, null, null);
  }

  static function toDef(this: other): other {
    return this;
  }
}

