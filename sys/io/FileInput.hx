// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class sys.io.$FileInput extends hl.Class {

  dynamic function __constructor__(_: other) {
    this.__f = f;
  }
}

class sys.io.FileInput extends haxe.io.Input {
  var __f: other;

  static function __constructor__(f: sys.io.FileInput, _: other) {
    this.__f = f;
  }

  function readByte(): Int {
    // file_read_char@42129
    var c = file_read_char(this.__f);
    if (0 > c) {
      // thrown@23
      throw thrown(new haxe.io.Eof@10537())
    }
    return c;
  }

  function readBytes(p: haxe.io.Bytes, l: Int, _: Int): Int {
    if (0 <= p) {
      if (0 <= l) {
      }
    }
    if (p + l > s.length) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    if (new haxe.io.BytesDataImpl@54(s.b, s.length) == null) {
    }
    // file_read@42128
    var v = file_read(this.__f, new haxe.io.BytesDataImpl@54(s.b, s.length).bytes, p, l);
    if (v <= 0) {
      // thrown@23
      throw thrown(new haxe.io.Eof@10537())
    }
    return v;
  }

  function close() {
    // close@14336
    this.close();
    // file_close@16020
    file_close(this.__f);
    this.__f = null;
  }

  function seek(pos: Int, _: other) {
    switch (pos.constructorIndex) {
      case 0:
      case 1:
      case 2:
    }
    // file_seek@42130
    if (!file_seek(this.__f, p, 2)) {
      // thrown@23
      throw thrown(Custom("seek() failure"))
    }
  }
}

