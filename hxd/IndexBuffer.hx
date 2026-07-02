// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd._IndexBuffer.$InnerIterator extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayBytes_hl_UI16) {
    this.b = b;
    this.len = this.b.length;
    this.pos = 0;
  }
}

class hxd._IndexBuffer.$IndexBuffer_Impl_ extends hl.Class {

  dynamic function iterator(): hxd._IndexBuffer.InnerIterator {
    return new hxd._IndexBuffer.InnerIterator@9459(this);
  }

  dynamic function _hx_new(): hl.types.ArrayBytes_hl_UI16 {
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

  dynamic function grow(v: Int) {
    if (v > this.length) {
      if (this.length <= v - 1) {
        // __expand@264
        this.__expand(v - 1);
      }
    }
  }

  dynamic function arrayWrite(key: Int, value: Int): Int {
    if (this.length <= key) {
      // __expand@264
      this.__expand(key);
    }
    return value;
  }

  dynamic function get_length(): Int {
    return this.length;
  }

  dynamic function getNative(): hl.types.ArrayBytes_hl_UI16 {
    return this;
  }

  dynamic function arrayRead(key: Int): Int {
    if (this.length <= key) {
    }
    return 0;
  }

  dynamic function push(v: Int) {
    // push@234
  }
}

class hxd._IndexBuffer.InnerIterator {
  var b: hl.types.ArrayBytes_hl_UI16;
  var len: Int;
  var pos: Int;

  static function __constructor__(b: hxd._IndexBuffer.InnerIterator, _: hl.types.ArrayBytes_hl_UI16) {
    this.b = b;
    this.len = this.b.length;
    this.pos = 0;
  }

  function hasNext(): Bool {
    if (this.len > this.pos) {
    }
    return false;
  }

  function next(): Int {
    reg3++;
    this.pos = reg3;
    if (this.b.length <= this.pos) {
    }
    return this.pos << 1;
  }
}

