// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Item_props_mustNotHave_Impl_ {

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

  static function fromDef(v: other): other {
    return v;
  }

  static function get_attributeId(this: other): <none> {
    return this.attribute;
  }
}

