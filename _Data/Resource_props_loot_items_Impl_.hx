// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Resource_props_loot_items_Impl_ {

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

  static function get_qtyMin(this: other): other {
    return this.qtyMin;
  }

  static function get_qtyMax(this: other): other {
    return this.qtyMax;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function toDef(this: other): other {
    return this;
  }
}

