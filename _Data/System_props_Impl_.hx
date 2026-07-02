// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.System_props_Impl_ {

  static function toDef(this: other): other {
    return this;
  }

  static function get_star(this: other): other {
    // resolve@551
    return $Data.planetGen.resolve(this.star, null, null);
  }

  static function get_layout(this: other): <none> {
    return this.layout;
  }

  static function get_starId(this: other): <none> {
    return this.star;
  }

  static function get_attributes(this: other): hl.types.ArrayObj {
    return this.attributes;
  }

  static function get_starSize(this: other): other {
    return this.starSize;
  }

  static function get_flags(this: other): other {
    return this.flags;
  }

  static function fromDef(v: other): other {
    return v;
  }
}

