// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class $StringBuf extends hl.Class {

  dynamic function __constructor__() {
    this.pos = 0;
    this.size = 8;
    // alloc_bytes@25
    this.b = alloc_bytes(this.size);
  }
}

class StringBuf {
  var b: hl.Bytes;
  var size: Int;
  var pos: Int;

  static function __constructor__(_: StringBuf) {
    this.pos = 0;
    this.size = 8;
    // alloc_bytes@25
    this.b = alloc_bytes(this.size);
  }

  function add(_: Dynamic) {
    var slen = 0;
    // check@14
    var str = if ($String.check(x)) {
      x;
    } else {
      null;
    };
    if (str != null) {
      if (this.pos + str.length << 1 > this.size) {
        if (this.pos + str.length << 1 > this.size * 3 >> 1) {
        }
        // alloc_bytes@25
        // bytes_blit@28
        bytes_blit(alloc_bytes(this.pos + str.length << 1), 0, this.b, 0, this.pos);
        this.b = alloc_bytes(this.pos + str.length << 1);
        this.size = this.pos + str.length << 1;
      }
      // bytes_blit@28
      bytes_blit(this.b, this.pos, str.bytes, 0, str.length << 1);
      this.pos = this.pos + str.length << 1;
      return;
    }
    // value_to_string@349
    var sbytes = value_to_string(x, slen);
    if (this.pos + slen << 1 > this.size) {
      if (this.pos + slen << 1 > this.size * 3 >> 1) {
      }
      // alloc_bytes@25
      // bytes_blit@28
      bytes_blit(alloc_bytes(this.pos + slen << 1), 0, this.b, 0, this.pos);
      this.b = alloc_bytes(this.pos + slen << 1);
      this.size = this.pos + slen << 1;
    }
    // bytes_blit@28
    bytes_blit(this.b, this.pos, sbytes, 0, slen << 1);
    this.pos = this.pos + slen << 1;
  }

  function addSub(pos: <none>, len: Int, _: other) {
    if (0 > pos) {
      pos = 0;
    }
    if (s.length <= pos) {
      return;
    }
    if (len == null) {
      var slen = s.length - pos;
    } else {
      slen = len;
      if (pos + slen > s.length) {
        slen = s.length - pos;
      }
      if (slen <= 0) {
        return;
      }
    }
    if (this.pos + slen << 1 > this.size) {
      if (this.pos + slen << 1 > this.size * 3 >> 1) {
      }
      // alloc_bytes@25
      // bytes_blit@28
      bytes_blit(alloc_bytes(this.pos + slen << 1), 0, this.b, 0, this.pos);
      this.b = alloc_bytes(this.pos + slen << 1);
      this.size = this.pos + slen << 1;
    }
    // bytes_blit@28
    bytes_blit(this.b, this.pos, s.bytes, pos << 1, slen << 1);
    this.pos = this.pos + slen << 1;
  }

  function addChar(_: Int) {
    if (0 <= c) {
    }
    if (65536 > c) {
      if (55296 <= c) {
        if (c <= 57343) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Invalid unicode char " + c)
        }
      }
      if (this.pos + 2 > this.size) {
        if (0 > this.size * 3 >> 1) {
        }
        // alloc_bytes@25
        // bytes_blit@28
        bytes_blit(alloc_bytes(0), 0, this.b, 0, this.pos);
        this.b = alloc_bytes(0);
        this.size = 0;
      }
      this.pos = this.pos + 2;
    } else {
      if (1114112 > reg3) {
        if (this.pos + 4 > this.size) {
          if (0 > this.size * 3 >> 1) {
          }
          // alloc_bytes@25
          // bytes_blit@28
          bytes_blit(alloc_bytes(0), 0, this.b, 0, this.pos);
          this.b = alloc_bytes(0);
          this.size = 0;
        }
        c = reg3 - 65536;
        this.pos = this.pos + 4;
      } else {
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid unicode char " + c)
      }
    }
  }

  function toString(): <none> {
    if (this.pos + 2 > this.size) {
      if (0 > this.size * 3 >> 1) {
      }
      // alloc_bytes@25
      // bytes_blit@28
      bytes_blit(alloc_bytes(0), 0, this.b, 0, this.pos);
      this.b = alloc_bytes(0);
      this.size = 0;
    }
    return [missing expr];
  }

  function __string(): hl.Bytes {
    // toString@380
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

