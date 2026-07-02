// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib._Decimal.$Decimal_Impl_ extends hl.Class {

  dynamic function toFloat(): Float {
    var m.quotient = this / 100;
    var m.modulus = this % 100;
    return m.quotient + m.modulus / 100;
  }

  dynamic function fromInt(): other {
    return v * 100;
  }

  dynamic function _hx_new(): other {
    return v * 100;
  }

  dynamic function compare(b: other): Bool {
    if (this > b) {
    }
    return false;
  }

  dynamic function add(v: Float): other {
    return this + v * 100;
  }

  dynamic function fromFloat(): other {
    return v * 100;
  }

  dynamic function sub(v: Float): other {
    return this - v * 100;
  }
}

