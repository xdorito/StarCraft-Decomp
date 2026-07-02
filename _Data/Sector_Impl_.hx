// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Sector_Impl_ {

  static function get_generation(this: other): other {
    return this.generation;
  }

  static function get_id(this: other): <none> {
    return this.id;
  }

  static function get_content(this: other): hl.types.ArrayObj {
    return this.content;
  }

  static function get_resLevel(this: other): Int {
    return this.resLevel;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_guid(this: other): <none> {
    return this.guid;
  }

  static function get_props(this: other): other {
    return this.props;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_name(this: other): <none> {
    return this.name;
  }
}

