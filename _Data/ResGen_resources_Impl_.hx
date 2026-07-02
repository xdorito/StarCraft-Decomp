// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.ResGen_resources_Impl_ {

  static function get_resId(this: other): <none> {
    return this.res;
  }

  static function get_res(this: other): other {
    if (this.res == null) {
      return null;
    }
    // resolve@551
    return $Data.resGroup.resolve(this.res, null, null);
  }

  static function toDef(this: other): other {
    return this;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_props(this: other): other {
    return this.props;
  }

  static function get_weight(this: other): Float {
    return this.weight;
  }

  static function get_density(this: other): other {
    return this.density;
  }
}

