// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.ItemType_Impl_ {

  static function get_name(this: other): <none> {
    return this.name;
  }

  static function get_defaultAttributes(this: other): hl.types.ArrayObj {
    return this.defaultAttributes;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_parentId(this: other): <none> {
    return this.parent;
  }

  static function get_id(this: other): <none> {
    return this.id;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_props(this: other): other {
    return this.props;
  }

  static function get_parent(this: other): other {
    // resolve@551
    return $Data.itemType.resolve(this.parent, null, null);
  }

  static function get_icon(this: other): other {
    return this.icon;
  }
}

