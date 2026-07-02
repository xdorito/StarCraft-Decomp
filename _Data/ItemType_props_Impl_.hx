// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.ItemType_props_Impl_ {

  static function get_categoryIndex(this: other): other {
    return this.categoryIndex;
  }

  static function get_actionId(this: other): <none> {
    return this.action;
  }

  static function get_flags(this: other): other {
    return this.flags;
  }

  static function get_action(this: other): other {
    // resolve@551
    return $Data.icon.resolve(this.action, null, null);
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_craftTimeFactor(this: other): other {
    return this.craftTimeFactor;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_viewerMinPitch(this: other): other {
    return this.viewerMinPitch;
  }

  static function get_actionName(this: other): <none> {
    return this.actionName;
  }
}

