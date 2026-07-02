// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Loot_blueprints_Impl_ {

  static function get_craft(this: other): other {
    if (this.craft == null) {
      return null;
    }
    // resolve@551
    return $Data.craft.resolve(this.craft, null, null);
  }

  static function toDef(this: other): other {
    return this;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_craftId(this: other): <none> {
    return this.craft;
  }
}

