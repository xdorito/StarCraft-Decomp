// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.ResGen_props_Impl_ {

  static function get_minPoiCount(this: other): other {
    return this.minPoiCount;
  }

  static function get_requireAttributeId(this: other): <none> {
    return this.requireAttribute;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_maxSectorLevel(this: other): other {
    return this.maxSectorLevel;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_requireAttribute(this: other): other {
    // resolve@551
    return $Data.attribute.resolve(this.requireAttribute, null, null);
  }

  static function get_minSectorLevel(this: other): other {
    return this.minSectorLevel;
  }
}

