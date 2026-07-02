// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib._Decimal.Decimal_Impl_ {

  static function toFloat(this: other): Float {
    var m.quotient = this / 100;
    var m.modulus = this % 100;
    return m.quotient + m.modulus / 100;
  }

  static function fromInt(v: Int): other {
    return v * 100;
  }

  static function _hx_new(v: Float): other {
    return v * 100;
  }

  static function compare(this: other, b: other): Bool {
    if (this > b) {
    }
    return false;
  }

  static function add(this: other, v: Float): other {
    return this + v * 100;
  }

  static function fromFloat(v: Float): other {
    return v * 100;
  }

  static function sub(this: other, v: Float): other {
    return this - v * 100;
  }
}

