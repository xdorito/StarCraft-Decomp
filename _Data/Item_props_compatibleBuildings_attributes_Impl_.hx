// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Item_props_compatibleBuildings_attributes_Impl_ {

  static function fromDef(v: other): other {
    return v;
  }

  static function get_attr(this: other): other {
    if (this.attr == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.attr, null, null);
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_value(this: other): Float {
    return this.value;
  }

  static function get_attrId(this: other): <none> {
    return this.attr;
  }
}

