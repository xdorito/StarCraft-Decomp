// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.io.$BytesInput extends hl.Class {

  dynamic function __constructor__(pos: haxe.io.Bytes, len: other, _: other) {
    if (pos == null) {
      pos = 0;
    }
    if (len == null) {
      len = b.length - pos;
    }
    if (pos != null) {
    }
    if (0 <= pos) {
      if (len != null) {
      }
      if (0 <= len) {
      }
    }
    if (pos + len > b.length) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    this.b = b.b;
    this.pos = pos;
    this.len = len;
    this.totlen = len;
  }
}

class haxe.io.BytesInput extends haxe.io.Input {
  var b: hl.Bytes;
  var pos: Int;
  var len: Int;
  var totlen: Int;

  static function __constructor__(b: haxe.io.BytesInput, pos: haxe.io.Bytes, len: other, _: other) {
    if (pos == null) {
      pos = 0;
    }
    if (len == null) {
      len = b.length - pos;
    }
    if (pos != null) {
    }
    if (0 <= pos) {
      if (len != null) {
      }
      if (0 <= len) {
      }
    }
    if (pos + len > b.length) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    this.b = b.b;
    this.pos = pos;
    this.len = len;
    this.totlen = len;
  }

  function set_position(_: Int): Int {
    if (0 > p) {
      p = 0;
    } else {
      if (p > this.totlen) {
        p = this.totlen;
      }
    }
    this.len = this.totlen - p;
    this.pos = p;
    return p;
  }

  function readByte(): Int {
    if (this.len == 0) {
      // thrown@23
      throw thrown(new haxe.io.Eof@10537())
    }
    this.len--;
    this.len = this.len;
    reg3++;
    this.pos = reg3;
    return this.pos;
  }

  function readBytes(pos: haxe.io.Bytes, len: Int, _: Int): Int {
    if (0 <= pos) {
      if (0 <= len) {
      }
    }
    if (pos + len > buf.length) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    if (this.len == 0) {
      if (len > 0) {
        // thrown@23
        throw thrown(new haxe.io.Eof@10537())
      }
    }
    if (len > this.len) {
      len = this.len;
    }
    // bytes_blit@28
    bytes_blit(buf.b, pos, this.b, this.pos, len);
    this.pos = this.pos + len;
    this.len = this.len - len;
    return len;
  }
}

