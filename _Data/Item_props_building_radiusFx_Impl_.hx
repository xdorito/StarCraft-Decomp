// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Item_props_building_radiusFx_Impl_ {

  static function toDef(this: other): other {
    return this;
  }

  static function get_borderRatio(this: other): Float {
    return this.borderRatio;
  }

  static function get_path(this: other): <none> {
    return this.path;
  }

  static function get_radiusAttribute(this: other): other {
    if (this.radiusAttribute == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.radiusAttribute, null, null);
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_radiusAttributeId(this: other): <none> {
    return this.radiusAttribute;
  }
}

