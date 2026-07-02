// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd._IndexBuffer.IndexBuffer_Impl_ {

  static function iterator(this: hl.types.ArrayBytes_hl_UI16): hxd._IndexBuffer.InnerIterator {
    return new hxd._IndexBuffer.InnerIterator@9459(this);
  }

  static function _hx_new(length: other): hl.types.ArrayBytes_hl_UI16 {
    length = if (length == null) {
      0;
    } else {
      length;
    };
    if (length > 0) {
      if (length > new hl.types.ArrayBytes_hl_UI16@32().length) {
        if (new hl.types.ArrayBytes_hl_UI16@32().length <= length - 1) {
          // __expand@264
          new hl.types.ArrayBytes_hl_UI16@32().__expand(length - 1);
        }
      }
    }
    return new hl.types.ArrayBytes_hl_UI16@32();
  }

  static function grow(this: hl.types.ArrayBytes_hl_UI16, v: Int) {
    if (v > this.length) {
      if (this.length <= v - 1) {
        // __expand@264
        this.__expand(v - 1);
      }
    }
  }

  static function arrayWrite(this: hl.types.ArrayBytes_hl_UI16, key: Int, value: Int): Int {
    if (this.length <= key) {
      // __expand@264
      this.__expand(key);
    }
    return value;
  }

  static function get_length(this: hl.types.ArrayBytes_hl_UI16): Int {
    return this.length;
  }

  static function getNative(this: hl.types.ArrayBytes_hl_UI16): hl.types.ArrayBytes_hl_UI16 {
    return this;
  }

  static function arrayRead(this: hl.types.ArrayBytes_hl_UI16, key: Int): Int {
    if (this.length <= key) {
    }
    return 0;
  }

  static function push(this: hl.types.ArrayBytes_hl_UI16, v: Int) {
    // push@234
  }
}

