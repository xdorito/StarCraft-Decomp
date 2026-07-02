// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Resource_props_loot_Impl_ {

  static function fromDef(v: other): other {
    return v;
  }

  static function get_items(this: other): hl.types.ArrayObj {
    return this.items;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_proba(this: other): Float {
    return this.proba;
  }
}

