// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class cdb._Types.ArrayRead_Impl_ {

  static function _hx_new(a: hl.types.ArrayDyn): hl.types.ArrayDyn {
    return a;
  }

  static function iterator(this: hl.types.ArrayDyn): cdb._Types.ArrayIterator {
    return new cdb._Types.ArrayIterator@8745(this);
  }

  static function castArray(this: hl.types.ArrayDyn): hl.types.ArrayDyn {
    return this;
  }

  static function toIterable(this: hl.types.ArrayDyn): other {
    return this;
  }

  static function getIndex(this: hl.types.ArrayDyn, v: Int): Dynamic {
    return this.array(v);
  }

  static function get_length(this: hl.types.ArrayDyn): Int {
    // get_length@552
    return this.get_length();
  }

  static function toArrayCopy(this: hl.types.ArrayDyn): hl.types.ArrayDyn {
    // copy@573
    return this.copy();
  }
}

