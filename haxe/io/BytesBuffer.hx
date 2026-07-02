// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.io.BytesBuffer {
  var b: hl.Bytes;
  var pos: Int;
  var size: Int;

  static function __constructor__(_: haxe.io.BytesBuffer) {
    this.pos = 0;
    this.size = 16;
    // alloc_bytes@25
    this.b = alloc_bytes(this.size);
  }

  function __expand(_: Int) {
    var nsize = this.size * 3 >> 1;
    if (req > nsize) {
      nsize = req;
    }
    if (this.pos > nsize) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Can't expand " + this.size >> 10 + "K")
    }
    // alloc_bytes@25
    var b2 = alloc_bytes(nsize);
    // bytes_blit@28
    bytes_blit(b2, 0, this.b, 0, this.pos);
    this.b = b2;
    this.size = nsize;
  }

  function __add(bpos: hl.Bytes, blen: Int, _: Int) {
    if (this.pos + blen > this.size) {
      // __expand@5199
      this.__expand(this.pos + blen);
    }
    // bytes_blit@28
    bytes_blit(this.b, this.pos, b, bpos, blen);
    this.pos = this.pos + blen;
  }

  function getBytes(): haxe.io.Bytes {
    return new haxe.io.Bytes@51(this.b, this.pos);
  }
}

class haxe.io.$BytesBuffer extends hl.Class {

  dynamic function __constructor__() {
    this.pos = 0;
    this.size = 16;
    // alloc_bytes@25
    this.b = alloc_bytes(this.size);
  }
}

