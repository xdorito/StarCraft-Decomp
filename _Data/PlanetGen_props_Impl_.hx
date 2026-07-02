// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.PlanetGen_props_Impl_ {

  static function get_poiIndicatorId(this: other): <none> {
    return this.poiIndicator;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_maxScale(this: other): other {
    return this.maxScale;
  }

  static function get_blendShaderParams(this: other): other {
    return this.blendShaderParams;
  }

  static function get_notIf(this: other): hl.types.ArrayObj {
    return this.notIf;
  }

  static function get_onlyIf(this: other): hl.types.ArrayObj {
    return this.onlyIf;
  }

  static function get_flags(this: other): other {
    return this.flags;
  }

  static function get_attributes(this: other): hl.types.ArrayObj {
    return this.attributes;
  }

  static function get_minSize(this: other): other {
    return this.minSize;
  }

  static function get_applyToAll(this: other): other {
    return this.applyToAll;
  }

  static function get_maxSize(this: other): other {
    return this.maxSize;
  }

  static function get_proba(this: other): other {
    return this.proba;
  }

  static function get_minScale(this: other): other {
    return this.minScale;
  }

  static function get_offset(this: other): other {
    return this.offset;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_poiIndicator(this: other): other {
    // resolve@551
    return $Data.resource.resolve(this.poiIndicator, null, null);
  }
}

