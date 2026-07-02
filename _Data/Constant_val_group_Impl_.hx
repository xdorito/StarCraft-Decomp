// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Constant_val_group_Impl_ {

  static function get_id(this: other): <none> {
    return this.id;
  }

  static function get_val(this: other): other {
    // get@636
    return get(this.val);
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function toDef(this: other): other {
    return this;
  }
}

