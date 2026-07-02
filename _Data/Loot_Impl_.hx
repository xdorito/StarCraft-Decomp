// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Loot_Impl_ {

  static function get_size(this: other): Float {
    return this.size;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_id(this: other): <none> {
    return this.id;
  }

  static function get_level(this: other): Int {
    return this.level;
  }

  static function get_secondaryItemTypes(this: other): Int {
    return this.secondaryItemTypes;
  }

  static function get_primaryItemTypes(this: other): Int {
    return this.primaryItemTypes;
  }

  static function get_props(this: other): other {
    return this.props;
  }

  static function get_blueprints(this: other): hl.types.ArrayObj {
    return this.blueprints;
  }

  static function get_items(this: other): hl.types.ArrayObj {
    return this.items;
  }
}

