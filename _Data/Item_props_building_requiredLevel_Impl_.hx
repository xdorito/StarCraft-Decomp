// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Item_props_building_requiredLevel_Impl_ {

  static function toDef(this: other): other {
    return this;
  }

  static function get_value(this: other): Int {
    return this.value;
  }

  static function get_attrId(this: other): <none> {
    return this.attr;
  }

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
}

