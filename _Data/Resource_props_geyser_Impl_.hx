// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Resource_props_geyser_Impl_ {

  static function get_activeTime(this: other): Float {
    return this.activeTime;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_delay(this: other): Float {
    return this.delay;
  }

  static function get_fluidId(this: other): <none> {
    return this.fluid;
  }

  static function get_quantity(this: other): Int {
    return this.quantity;
  }

  static function get_fluid(this: other): other {
    if (this.fluid == null) {
      return null;
    }
    // resolve@551
    return $Data.item.resolve(this.fluid, null, null);
  }

  static function toDef(this: other): other {
    return this;
  }
}

