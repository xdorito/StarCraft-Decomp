// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Permit_Impl_ {

  static function get_cost(this: other): Int {
    return this.cost;
  }

  static function get_requires(this: other): hl.types.ArrayObj {
    return this.requires;
  }

  static function get_id(this: other): <none> {
    return this.id;
  }

  static function get_guid(this: other): <none> {
    return this.guid;
  }

  static function get_name(this: other): <none> {
    return this.name;
  }

  static function get_group(this: other): Int {
    return this.group;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_props(this: other): other {
    return this.props;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_pos_x(this: other): other {
    return this.pos_x;
  }

  static function get_pos_y(this: other): other {
    return this.pos_y;
  }

  static function get_unlocks(this: other): other {
    return this.unlocks;
  }
}

