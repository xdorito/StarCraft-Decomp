// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Sound_params_props_Impl_ {

  static function get_triggerOnId(this: other): <none> {
    return this.triggerOn;
  }

  static function get_dynValue(this: other): other {
    return this.dynValue;
  }

  static function get_bool(this: other): <none> {
    return this.bool;
  }

  static function get_maxValue(this: other): other {
    return this.maxValue;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_minValue(this: other): other {
    return this.minValue;
  }

  static function get_triggerOn(this: other): other {
    // resolve@551
    return $Data.sound.resolve(this.triggerOn, null, null);
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_triggerOffId(this: other): <none> {
    return this.triggerOff;
  }

  static function get_triggerOff(this: other): other {
    // resolve@551
    return $Data.sound.resolve(this.triggerOff, null, null);
  }
}

