// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Item_visual_variants_Impl_ {

  static function toDef(this: other): other {
    return this;
  }

  static function get_icon(this: other): other {
    // resolve@551
    return $Data.icon.resolve(this.icon, null, null);
  }

  static function get_model(this: other): <none> {
    return this.model;
  }

  static function get_iconId(this: other): <none> {
    return this.icon;
  }

  static function fromDef(v: other): other {
    return v;
  }
}

