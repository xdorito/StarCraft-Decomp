// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Mission_Impl_ {

  static function get_steps(this: other): hl.types.ArrayObj {
    return this.steps;
  }

  static function get_title(this: other): <none> {
    return this.title;
  }

  static function get_script(this: other): <none> {
    return this.script;
  }

  static function get_intercom(this: other): hl.types.ArrayObj {
    return this.intercom;
  }

  static function get_goal(this: other): <none> {
    return this.goal;
  }

  static function get_values(this: other): other {
    return this.values;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_guid(this: other): <none> {
    return this.guid;
  }

  static function get_event(this: other): hl.types.ArrayObj {
    return this.event;
  }

  static function get_props(this: other): other {
    return this.props;
  }

  static function get_requires(this: other): hl.types.ArrayObj {
    return this.requires;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_categoryId(this: other): <none> {
    return this.category;
  }

  static function get_category(this: other): other {
    // resolve@551
    return $Data.itemTag.resolve(this.category, null, null);
  }

  static function get_id(this: other): <none> {
    return this.id;
  }
}

