// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class sys.io.$FileOutput extends hl.Class {

  dynamic function __constructor__(_: other) {
    this.__f = f;
  }
}

class sys.io.FileOutput extends haxe.io.Output {
  var __f: other;

  static function __constructor__(f: sys.io.FileOutput, _: other) {
    this.__f = f;
  }

  function writeByte(_: Int) {
    // file_write_char@16017
    if (!file_write_char(this.__f, c)) {
      // thrown@23
      throw thrown(new haxe.io.Eof@10537())
    }
  }

  function writeBytes(p: haxe.io.Bytes, l: Int, _: Int): Int {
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
    // file_write@16016
    var v = file_write(this.__f, new haxe.io.BytesDataImpl@54(s.b, s.length).bytes, p, l);
    if (v <= 0) {
      // thrown@23
      throw thrown(new haxe.io.Eof@10537())
    }
    return v;
  }

  function flush() {
    // file_flush@16015
    if (!file_flush(this.__f)) {
      // thrown@23
      throw thrown(Custom("flush() failure"))
    }
  }

  function close() {
    // close@464
    this.close();
    // file_close@16020
    file_close(this.__f);
    this.__f = null;
  }
}

