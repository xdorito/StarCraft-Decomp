// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.PlanetGen_Impl_ {

  static function fromDef(v: other): other {
    return v;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_group(this: other): Int {
    return this.group;
  }

  static function get_props(this: other): other {
    return this.props;
  }

  static function get_id(this: other): <none> {
    return this.id;
  }

  static function get_files(this: other): hl.types.ArrayObj {
    return this.files;
  }
}

