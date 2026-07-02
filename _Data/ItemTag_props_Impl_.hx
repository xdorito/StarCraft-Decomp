// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.ItemTag_props_Impl_ {

  static function get_color(this: other): other {
    return this.color;
  }

  static function get_craftIndex(this: other): other {
    return this.craftIndex;
  }

  static function get_autoCraftTime(this: other): other {
    return this.autoCraftTime;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_flags(this: other): other {
    return this.flags;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_craftActionId(this: other): <none> {
    return this.craftAction;
  }

  static function get_craftAction(this: other): other {
    // resolve@551
    return $Data.icon.resolve(this.craftAction, null, null);
  }

  static function get_manualCraftTime(this: other): other {
    return this.manualCraftTime;
  }

  static function get_label(this: other): <none> {
    return this.label;
  }
}

