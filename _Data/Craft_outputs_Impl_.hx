// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Craft_outputs_Impl_ {

  static function get_max(this: other): other {
    return this.max;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_item(this: other): other {
    if (this.item == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  static function get_itemId(this: other): <none> {
    return this.item;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_qty(this: other): other {
    return this.qty;
  }
}

