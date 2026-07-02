// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.StatCategory_Impl_ {

  static function toDef(this: other): other {
    return this;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_content(this: other): hl.types.ArrayObj {
    return this.content;
  }

  static function get_name(this: other): <none> {
    return this.name;
  }

  static function get_icon(this: other): other {
    if (this.icon == null) {
      return null;
    }
    // resolve@551
    return $Data.icon.resolve(this.icon, null, null);
  }

  static function get_props(this: other): other {
    return this.props;
  }

  static function get_id(this: other): <none> {
    return this.id;
  }

  static function get_iconId(this: other): <none> {
    return this.icon;
  }
}

