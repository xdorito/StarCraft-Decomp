// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Roaming_attributes_Impl_ {

  static function fromDef(v: other): other {
    return v;
  }

  static function get_attributeId(this: other): <none> {
    return this.attribute;
  }

  static function get_value(this: other): Float {
    return this.value;
  }

  static function get_attribute(this: other): other {
    if (this.attribute == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attribute, null, null);
  }

  static function toDef(this: other): other {
    return this;
  }
}

