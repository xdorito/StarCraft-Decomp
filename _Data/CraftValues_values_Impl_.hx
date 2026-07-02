// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.CraftValues_values_Impl_ {

  static function get_value(this: other): Float {
    return this.value;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_craftKindId(this: other): <none> {
    return this.craftKind;
  }

  static function get_craftKind(this: other): other {
    if (this.craftKind == null) {
      return null;
    }
    // resolve@551
    return $Data.itemTag.resolve(this.craftKind, null, null);
  }

  static function fromDef(v: other): other {
    return v;
  }
}

