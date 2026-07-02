// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd._FloatBuffer.FloatBuffer_Impl_ {

  static function arrayRead(this: hl.types.ArrayBytes_hl_F32, key: Int): other {
    if (this.length <= key) {
    }
    return this.bytes[key << 2];
  }

  static function resize(this: hl.types.ArrayBytes_hl_F32, v: Int) {
    if (this.length > v) {
      // splice@206
    } else {
      if (v > this.length) {
        if (this.length <= v - 1) {
          // __expand@230
          this.__expand(v - 1);
        }
        this.bytes[v - 1 << 2] = 0;
      }
    }
  }

  static function grow(this: hl.types.ArrayBytes_hl_F32, v: Int) {
    if (v > this.length) {
      if (this.length <= v - 1) {
        // __expand@230
        this.__expand(v - 1);
      }
      this.bytes[v - 1 << 2] = 0;
    }
  }

  static function get_length(this: hl.types.ArrayBytes_hl_F32): Int {
    return this.length;
  }

  static function arrayWrite(this: hl.types.ArrayBytes_hl_F32, key: Int, value: other): other {
    if (this.length <= key) {
      // __expand@230
      this.__expand(key);
    }
    this.bytes[key << 2] = value;
    return value;
  }

  static function _hx_new(length: other): hl.types.ArrayBytes_hl_F32 {
    length = if (length == null) {
      0;
    } else {
      length;
    };
    if (length > 0) {
      if (length > new hl.types.ArrayBytes_hl_F32@34().length) {
        if (new hl.types.ArrayBytes_hl_F32@34().length <= length - 1) {
          // __expand@230
          new hl.types.ArrayBytes_hl_F32@34().__expand(length - 1);
        }
        new hl.types.ArrayBytes_hl_F32@34().bytes[length - 1 << 2] = 0;
      }
    }
    return new hl.types.ArrayBytes_hl_F32@34();
  }

  static function getNative(this: hl.types.ArrayBytes_hl_F32): hl.types.ArrayBytes_hl_F32 {
    return this;
  }

  static function iterator(this: hl.types.ArrayBytes_hl_F32): hxd._FloatBuffer.InnerIterator {
    return new hxd._FloatBuffer.InnerIterator@9450(this);
  }

  static function push(this: hl.types.ArrayBytes_hl_F32, v: other) {
    // push@200
  }
}

