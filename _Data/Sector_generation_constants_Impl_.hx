// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Sector_generation_constants_Impl_ {

  static function get_constant(this: other): other {
    if (this.constant == null) {
      return null;
    }
    // resolve@551
    return $Data.constant.resolve(this.constant, null, null);
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_value(this: other): Float {
    return this.value;
  }

  static function get_constantId(this: other): <none> {
    return this.constant;
  }

  static function fromDef(v: other): other {
    return v;
  }
}

