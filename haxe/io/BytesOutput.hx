// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.io.$BytesOutput extends hl.Class {

  dynamic function __constructor__() {
    this.b = new haxe.io.BytesBuffer@814();
  }
}

class haxe.io.BytesOutput extends haxe.io.Output {
  var b: haxe.io.BytesBuffer;

  static function __constructor__(_: haxe.io.BytesOutput) {
    this.b = new haxe.io.BytesBuffer@814();
  }

  function writeByte(_: Int) {
    if (this.b.pos == this.b.size) {
      // __expand@5199
      this.b.__expand(0);
    }
    reg5++;
    this.b.pos = reg5;
  }

  function writeBytes(pos: haxe.io.Bytes, len: Int, _: Int): Int {
    if (0 <= pos) {
      if (0 <= len) {
      }
    }
    if (pos + len > buf.length) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    // __add@5200
    this.b.__add(buf.b, pos, len);
    return len;
  }

  function getBytes(): haxe.io.Bytes {
    // getBytes@5201
    return this.b.getBytes();
  }
}

