// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.io.Input {
  var bigEndian: Bool;

  function readByte(): Int {
    new dynobj@10325()["fileName"] = "haxe/io/Input.hx";
    new dynobj@10325()["lineNumber"] = 51;
    new dynobj@10325()["className"] = "haxe.io.Input";
    new dynobj@10325()["methodName"] = "readByte";
    throw new haxe.exceptions.NotImplementedException@10324(null, null, new dynobj@10325())
  }

  function readBytes(pos: haxe.io.Bytes, len: Int, _: Int): Int {
    var k = len;
    var b = s.b;
    if (0 <= pos) {
      if (0 <= k) {
      }
    }
    if (pos + k > s.length) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    try {
      while (k > 0) {
        pos++;
        k--;
      }
    }
    // caught@2493
    // isOfType@387
    if (!isOfType(caught(thrown([unknown enum variant])).__exceptionMessage(), haxe.io.$Eof)) {
      throw thrown([unknown enum variant])
    }
    return k - k;
  }

  function close() {}

  function set_bigEndian(_: Bool): Bool {
    this.bigEndian = b;
    return b;
  }

  function readAll(_: other): haxe.io.Bytes {
    if (bufsize == null) {
      bufsize = 16384;
    }
    // alloc@350
    var buf = alloc(bufsize);
    var total = new haxe.io.BytesBuffer@814();
    try {
      while (true) {
        var len = this.readBytes(buf, 0, bufsize);
        if (len == 0) {
          // thrown@23
          throw thrown([unknown enum variant])
        }
        if (0 <= len) {
        }
        if (len > buf.length) {
          // thrown@23
          throw thrown([unknown enum variant])
        }
        // __add@5200
        total.__add(buf.b, 0, len);
      }
    }
    // caught@2493
    // isOfType@387
    if (!isOfType(caught(thrown([unknown enum variant])).__exceptionMessage(), haxe.io.$Eof)) {
      throw thrown([unknown enum variant])
    }
    // getBytes@5201
    return total.getBytes();
  }

  function readFullBytes(pos: haxe.io.Bytes, len: Int, _: Int) {
    while (len > 0) {
      var k = this.readBytes(s, pos, len);
      if (k == 0) {
        // thrown@23
        throw thrown([unknown enum variant])
      }
      pos = pos + k;
      len = len - k;
    }
  }

  function read(_: Int): haxe.io.Bytes {
    // alloc@350
    var s = alloc(nbytes);
    var p = 0;
    while (nbytes > 0) {
      var k = this.readBytes(s, p, nbytes);
      if (k == 0) {
        // thrown@23
        throw thrown([unknown enum variant])
      }
      p = p + k;
      nbytes = nbytes - k;
    }
    return s;
  }

  function readUntil(_: Int): <none> {
    var buf = new haxe.io.BytesBuffer@814();
    while (true) {
      var last = this.readByte();
      if (last == end) {
        break;
      }
      if (buf.pos == buf.size) {
        // __expand@5199
        buf.__expand(0);
      }
      reg7++;
      buf.pos = reg7;
    }
    // getBytes@5201
    // toString@365
    return buf.getBytes().toString();
  }

  function readLine(): <none> {
    var buf = new haxe.io.BytesBuffer@814();
    try {
      while (true) {
        var last = this.readByte();
        if (last == 10) {
          break;
        }
        if (buf.pos == buf.size) {
          // __expand@5199
          buf.__expand(0);
        }
        reg7++;
        buf.pos = reg7;
      }
      // getBytes@5201
      // toString@365
      var s = buf.getBytes().toString();
      // charCodeAt@3
      if (s.charCodeAt(s.length - 1) != null) {
        if (s.charCodeAt(s.length - 1) == 13) {
          // substr@8
          s = s.substr(0, -1);
        }
      }
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught([missing expr]).__exceptionMessage(), haxe.io.$Eof)) {
      var e = caught([missing expr]).__exceptionMessage();
      // getBytes@5201
      // toString@365
      s = buf.getBytes().toString();
      if (s.length == 0) {
        // thrown@23
        throw thrown(e)
      }
    } else {
      throw [missing expr]
    }
    return s;
  }

  function readFloat(): Float {
    // readInt32@14348
    // i32ToFloat@22700
    return i32ToFloat(this.readInt32());
  }

  function readDouble(): Float {
    // readInt32@14348
    var i1 = this.readInt32();
    // readInt32@14348
    var i2 = this.readInt32();
    if (this.bigEndian) {
      // i64ToDouble@30872
      return i64ToDouble(i2, i1);
    }
    // i64ToDouble@30872
    return i64ToDouble(i1, i2);
  }

  function readInt16(): Int {
    var ch1 = this.readByte();
    var ch2 = this.readByte();
    var n = if (this.bigEndian) {
      ch2 || ch1 << 8;
    } else {
      ch1 || ch2 << 8;
    };
    if (n && 32768 != 0) {
      return n - 65536;
    }
    return n;
  }

  function readUInt16(): Int {
    var ch1 = this.readByte();
    var ch2 = this.readByte();
    if (this.bigEndian) {
      return ch2 || ch1 << 8;
    }
    return ch1 || ch2 << 8;
  }

  function readUInt24(): Int {
    var ch1 = this.readByte();
    var ch2 = this.readByte();
    var ch3 = this.readByte();
    if (this.bigEndian) {
      return ch3 || ch2 << 8 || ch1 << 16;
    }
    return ch1 || ch2 << 8 || ch3 << 16;
  }

  function readInt32(): Int {
    var ch1 = this.readByte();
    var ch2 = this.readByte();
    var ch3 = this.readByte();
    var ch4 = this.readByte();
    if (this.bigEndian) {
      return ch4 || ch3 << 8 || ch2 << 16 || ch1 << 24;
    }
    return ch1 || ch2 << 8 || ch3 << 16 || ch4 << 24;
  }

  function readString(encoding: Int, _: other): <none> {
    // alloc@350
    var b = alloc(len);
    // readFullBytes@14339
    this.readFullBytes(b, 0, len);
    // getString@364
    return b.getString(0, len, encoding);
  }
}

