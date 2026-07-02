// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Farm_extra_Impl_ {

  static function fromDef(v: other): other {
    return v;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_itemId(this: other): <none> {
    return this.item;
  }

  static function get_duration(this: other): other {
    return this.duration;
  }

  static function get_item(this: other): other {
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }
}

