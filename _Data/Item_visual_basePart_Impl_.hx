// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Item_visual_basePart_Impl_ {

  static function fromDef(v: other): other {
    return v;
  }

  static function get_partRef(this: other): other {
    if (this.partRef == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.partRef, null, null);
  }

  static function get_multiplier(this: other): Int {
    return this.multiplier;
  }

  static function get_partRefId(this: other): <none> {
    return this.partRef;
  }

  static function toDef(this: other): other {
    return this;
  }
}

