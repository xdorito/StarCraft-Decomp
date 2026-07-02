// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit._Serializable.$MarkInfo_Impl_ extends hl.Class {

  dynamic function _hx_new(mask: Int): Int {
    return set || mask << 16;
  }

  dynamic function get_mask(): Int {
    return this >> 16;
  }

  dynamic function get_set(): Int {
    return this && 65535;
  }

  dynamic function get_clear(): Int {
    return -2147483648;
  }
}

class hxbit._Serializable.$MarkParam_Impl_ extends hl.Class {

  dynamic function get(v: other): other {
    if (this == null) {
      return -1;
    }
    // hi64get@14398
    return hi64get(this, v.__uid);
  }
}

