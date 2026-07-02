// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.ResGen_resources_props_Impl_ {

  static function get_lightMax(this: other): other {
    return this.lightMax;
  }

  static function get_forceIf(this: other): other {
    // resolve@551
    return $Data.resGroup.resolve(this.forceIf, null, null);
  }

  static function get_forceIfId(this: other): <none> {
    return this.forceIf;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_poiIndex(this: other): other {
    return this.poiIndex;
  }

  static function get_flags(this: other): other {
    return this.flags;
  }

  static function get_altitudeMax(this: other): other {
    return this.altitudeMax;
  }

  static function get_lightMin(this: other): other {
    return this.lightMin;
  }

  static function get_altitudeMin(this: other): other {
    return this.altitudeMin;
  }

  static function toDef(this: other): other {
    return this;
  }
}

