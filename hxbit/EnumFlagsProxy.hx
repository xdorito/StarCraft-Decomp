// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit.$EnumFlagsData extends hl.Class {

  dynamic function __constructor__(_: other) {
    i = if (i == null) {
      0;
    } else {
      i;
    };
    this.value = i;
  }
}

class hxbit._EnumFlagsProxy.$EnumFlagsProxy_Impl_ extends hl.Class {

  dynamic function has(e: Dynamic): Bool {
    // enumIndex@16379
    if (this.value && 1 << enumIndex(e) != 0) {
    }
    return false;
  }

  dynamic function bindHost(o: other, bit: Int) {
    // bindHost@6884
    this.bindHost(o, bit);
  }

  dynamic function fromFlags(): hxbit.EnumFlagsData {
    return new hxbit.EnumFlagsData@3487(f);
  }

  dynamic function get___value(): Int {
    return this.value;
  }

  dynamic function _hx_new(): hxbit.EnumFlagsData {
    i = if (i == null) {
      0;
    } else {
      i;
    };
    return new hxbit.EnumFlagsData@3487(i);
  }

  dynamic function set(e: Dynamic) {
    // enumIndex@16379
    if (this.value && 1 << enumIndex(e) == 0) {
      if (this.obj != null) {
      }
      // enumIndex@16379
      this.value = this.value || 1 << enumIndex(e);
    }
  }

  dynamic function toInt(): Int {
    return this.value;
  }

  dynamic function unset(e: Dynamic) {
    // enumIndex@16379
    if (this.value && 1 << enumIndex(e) != 0) {
      if (this.obj != null) {
      }
      // enumIndex@16379
      this.value = this.value && -1 - 1 << enumIndex(e);
    }
  }

  dynamic function copy(): hxbit.EnumFlagsData {
    return new hxbit.EnumFlagsData@3487(this.value);
  }

  dynamic function unbindHost() {
    // unbindHost@6885
    this.unbindHost();
  }

  dynamic function toString(): <none> {
    // itos@24
    // __alloc__@16
    // __add__@21
    return "" + this.value;
  }
}

