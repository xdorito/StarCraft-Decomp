// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Resource_items_Impl_ {

  static function toDef(this: other): other {
    return this;
  }

  static function get_loot(this: other): other {
    // resolve@551
    return $Data.loot.resolve(this.loot, null, null);
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_qtyMin(this: other): other {
    return this.qtyMin;
  }

  static function get_lootId(this: other): <none> {
    return this.loot;
  }

  static function get_kind(this: other): Int {
    return this.kind;
  }

  static function get_itemId(this: other): <none> {
    return this.item;
  }

  static function get_item(this: other): other {
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  static function get_proba(this: other): Float {
    return this.proba;
  }

  static function get_qtyMax(this: other): other {
    return this.qtyMax;
  }
}

