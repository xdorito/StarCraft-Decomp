// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Permit_requires_Impl_ {

  static function get_item(this: other): other {
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_attribute(this: other): other {
    // resolve@551
    return $Data.attribute.resolve(this.attribute, null, null);
  }

  static function get_attributeId(this: other): <none> {
    return this.attribute;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_itemId(this: other): <none> {
    return this.item;
  }

  static function get_level(this: other): other {
    return this.level;
  }

  static function get_permitId(this: other): <none> {
    return this.permit;
  }

  static function get_permit(this: other): other {
    // resolve@551
    return $Data.permit.resolve(this.permit, null, null);
  }
}

