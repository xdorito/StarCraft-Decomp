// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit._EnumFlagsProxy.EnumFlagsProxy_Impl_ {

  static function has(this: hxbit.EnumFlagsData, e: Dynamic): Bool {
    // enumIndex@16379
    if (this.value && 1 << enumIndex(e) != 0) {
    }
    return false;
  }

  static function bindHost(this: hxbit.EnumFlagsData, o: other, bit: Int) {
    // bindHost@6884
    this.bindHost(o, bit);
  }

  static function fromFlags(f: Int): hxbit.EnumFlagsData {
    return new hxbit.EnumFlagsData@3487(f);
  }

  static function get___value(this: hxbit.EnumFlagsData): Int {
    return this.value;
  }

  static function _hx_new(i: other): hxbit.EnumFlagsData {
    i = if (i == null) {
      0;
    } else {
      i;
    };
    return new hxbit.EnumFlagsData@3487(i);
  }

  static function set(this: hxbit.EnumFlagsData, e: Dynamic) {
    // enumIndex@16379
    if (this.value && 1 << enumIndex(e) == 0) {
      if (this.obj != null) {
      }
      // enumIndex@16379
      this.value = this.value || 1 << enumIndex(e);
    }
  }

  static function toInt(this: hxbit.EnumFlagsData): Int {
    return this.value;
  }

  static function unset(this: hxbit.EnumFlagsData, e: Dynamic) {
    // enumIndex@16379
    if (this.value && 1 << enumIndex(e) != 0) {
      if (this.obj != null) {
      }
      // enumIndex@16379
      this.value = this.value && -1 - 1 << enumIndex(e);
    }
  }

  static function copy(this: hxbit.EnumFlagsData): hxbit.EnumFlagsData {
    return new hxbit.EnumFlagsData@3487(this.value);
  }

  static function unbindHost(this: hxbit.EnumFlagsData) {
    // unbindHost@6885
    this.unbindHost();
  }

  static function toString(this: hxbit.EnumFlagsData): <none> {
    // itos@24
    // __alloc__@16
    // __add__@21
    return "" + this.value;
  }
}

