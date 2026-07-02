// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Element_dialog_choices_props_gain_Impl_ {

  static function fromDef(v: other): other {
    return v;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_itemId(this: other): <none> {
    return this.item;
  }

  static function get_item(this: other): other {
    if (this.item == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  static function get_count(this: other): other {
    return this.count;
  }
}

