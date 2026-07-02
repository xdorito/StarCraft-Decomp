// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Resource_Impl_ {

  static function get_desc(this: other): <none> {
    return this.desc;
  }

  static function get_items(this: other): hl.types.ArrayObj {
    return this.items;
  }

  static function get_id(this: other): <none> {
    return this.id;
  }

  static function get_timeFactor(this: other): other {
    return this.timeFactor;
  }

  static function get_color(this: other): other {
    return this.color;
  }

  static function get_type(this: other): Int {
    return this.type;
  }

  static function get_generation(this: other): other {
    return this.generation;
  }

  static function get_tier(this: other): other {
    return this.tier;
  }

  static function get_icon(this: other): other {
    return this.icon;
  }

  static function get_props(this: other): other {
    return this.props;
  }

  static function get_guid(this: other): <none> {
    return this.guid;
  }

  static function get_visuals(this: other): other {
    return this.visuals;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_bgIcon(this: other): other {
    return this.bgIcon;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_name(this: other): <none> {
    return this.name;
  }
}

