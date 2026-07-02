// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Icon_props_Impl_ {

  static function get_shortcut(this: other): other {
    // resolve@551
    return $Data.input.resolve(this.shortcut, null, null);
  }

  static function get_confirmText(this: other): <none> {
    return this.confirmText;
  }

  static function get_cursor(this: other): other {
    return this.cursor;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_shortcutId(this: other): <none> {
    return this.shortcut;
  }

  static function get_model(this: other): <none> {
    return this.model;
  }

  static function fromDef(v: other): other {
    return v;
  }
}

