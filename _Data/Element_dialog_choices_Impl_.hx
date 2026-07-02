// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Element_dialog_choices_Impl_ {

  static function fromDef(v: other): other {
    return v;
  }

  static function get_targetId(this: other): <none> {
    return this.target;
  }

  static function get_verb(this: other): other {
    if (this.verb == null) {
      return null;
    }
    // resolve@551
    return $Data.icon.resolve(this.verb, null, null);
  }

  static function get_verbId(this: other): <none> {
    return this.verb;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_props(this: other): other {
    return this.props;
  }
}

