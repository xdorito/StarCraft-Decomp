// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Sector_generation_planetAttributes_Impl_ {

  static function get_props(this: other): other {
    return this.props;
  }

  static function get_weight(this: other): Float {
    return this.weight;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_attributeId(this: other): <none> {
    return this.attribute;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_attribute(this: other): other {
    if (this.attribute == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attribute, null, null);
  }
}

