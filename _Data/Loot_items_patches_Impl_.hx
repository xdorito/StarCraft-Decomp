// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Loot_items_patches_Impl_ {

  static function fromDef(v: other): other {
    return v;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_patchId(this: other): <none> {
    return this.patch;
  }

  static function get_patch(this: other): other {
    if (this.patch == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.patch, null, null);
  }
}

