// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Planet_Impl_ {

  static function fromDef(v: other): other {
    return v;
  }

  static function get_attributes(this: other): hl.types.ArrayObj {
    return this.attributes;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_name(this: other): <none> {
    return this.name;
  }

  static function get_resources(this: other): hl.types.ArrayObj {
    return this.resources;
  }

  static function get_id(this: other): <none> {
    return this.id;
  }

  static function get_props(this: other): other {
    return this.props;
  }
}

