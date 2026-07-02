// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.ResGroup_Impl_ {

  static function fromDef(v: other): other {
    return v;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_guid(this: other): <none> {
    return this.guid;
  }

  static function get_id(this: other): <none> {
    return this.id;
  }

  static function get_props(this: other): other {
    return this.props;
  }

  static function get_generation(this: other): other {
    // get@1213
    return get(this.generation);
  }
}

