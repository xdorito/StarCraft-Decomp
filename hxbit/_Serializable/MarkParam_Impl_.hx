// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit._Serializable.MarkParam_Impl_ {

  static function get(this: other, v: other): other {
    if (this == null) {
      return -1;
    }
    // hi64get@14398
    return hi64get(this, v.__uid);
  }
}

