// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Loot_items_Impl_ {

  static function fromDef(v: other): other {
    return v;
  }

  static function get_count(this: other): Int {
    return this.count;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_patches(this: other): hl.types.ArrayObj {
    return this.patches;
  }

  static function get_item(this: other): other {
    if (this.item == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.item, null, null);
  }

  static function get_durabilityNorm(this: other): other {
    return this.durabilityNorm;
  }

  static function get_itemId(this: other): <none> {
    return this.item;
  }
}

