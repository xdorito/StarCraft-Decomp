// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.ResGroup_generation_groups_Impl_ {

  static function fromDef(v: other): other {
    return v;
  }

  static function get_gen(this: other): other {
    // get@1221
    return get(this.gen);
  }

  static function get_min(this: other): Int {
    return this.min;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_max(this: other): Int {
    return this.max;
  }
}

