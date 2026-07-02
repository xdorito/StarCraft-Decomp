// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd._FloatBuffer.$InnerIterator extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayBytes_hl_F32) {
    this.b = b;
    this.len = this.b.length;
    this.pos = 0;
  }
}

class hxd._FloatBuffer.$FloatBuffer_Impl_ extends hl.Class {

  dynamic function arrayRead(key: Int): other {
    if (this.length <= key) {
    }
    return this.bytes[key << 2];
  }

  dynamic function resize(v: Int) {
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

  dynamic function grow(v: Int) {
    if (v > this.length) {
      if (this.length <= v - 1) {
        // __expand@230
        this.__expand(v - 1);
      }
      this.bytes[v - 1 << 2] = 0;
    }
  }

  dynamic function get_length(): Int {
    return this.length;
  }

  dynamic function arrayWrite(key: Int, value: other): other {
    if (this.length <= key) {
      // __expand@230
      this.__expand(key);
    }
    this.bytes[key << 2] = value;
    return value;
  }

  dynamic function _hx_new(): hl.types.ArrayBytes_hl_F32 {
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

  dynamic function getNative(): hl.types.ArrayBytes_hl_F32 {
    return this;
  }

  dynamic function iterator(): hxd._FloatBuffer.InnerIterator {
    return new hxd._FloatBuffer.InnerIterator@9450(this);
  }

  dynamic function push(v: other) {
    // push@200
  }
}

class hxd._FloatBuffer.InnerIterator {
  var b: hl.types.ArrayBytes_hl_F32;
  var len: Int;
  var pos: Int;

  static function __constructor__(b: hxd._FloatBuffer.InnerIterator, _: hl.types.ArrayBytes_hl_F32) {
    this.b = b;
    this.len = this.b.length;
    this.pos = 0;
  }

  function hasNext(): Bool {
    if (this.len > this.pos) {
    }
    return false;
  }

  function next(): other {
    reg3++;
    this.pos = reg3;
    if (this.b.length <= this.pos) {
    }
    return this.b.bytes[this.pos << 2];
  }
}

