// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.io.Output {
  var bigEndian: Bool;

  function writeByte(_: Int) {
    new dynobj@10325()["fileName"] = "haxe/io/Output.hx";
    new dynobj@10325()["lineNumber"] = 47;
    new dynobj@10325()["className"] = "haxe.io.Output";
    new dynobj@10325()["methodName"] = "writeByte";
    throw new haxe.exceptions.NotImplementedException@10324(null, null, new dynobj@10325())
  }

  function writeBytes(pos: haxe.io.Bytes, len: Int, _: Int): Int {
    if (0 <= pos) {
      if (0 <= len) {
      }
    }
    if (pos + len > s.length) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    var b = new haxe.io.BytesDataImpl@54(s.b, s.length);
    var k = len;
    while (k > 0) {
      this.writeByte(s.length);
      pos++;
      k--;
    }
    return k;
  }

  function flush() {}

  function close() {}

  function set_bigEndian(_: Bool): Bool {
    this.bigEndian = b;
    return b;
  }

  function write(_: haxe.io.Bytes) {
    var l = s.length;
    var p = 0;
    while (l > 0) {
      var k = this.writeBytes(s, p, l);
      if (k == 0) {
        // thrown@23
        throw thrown([unknown enum variant])
      }
      p = p + k;
      l = l - k;
    }
  }

  function writeFullBytes(pos: haxe.io.Bytes, len: Int, _: Int) {
    while (len > 0) {
      var k = this.writeBytes(s, pos, len);
      pos = pos + k;
      len = len - k;
    }
  }

  function writeFloat(_: Float) {
    // floatToI32@16012
    // writeInt32@473
    this.writeInt32(floatToI32(x));
  }

  function writeDouble(_: Float) {
    // doubleToI64@16013
    var i64 = doubleToI64(x);
    if (this.bigEndian) {
      // writeInt32@473
      this.writeInt32(i64 >> 32);
      // writeInt32@473
      this.writeInt32(i64);
    } else {
      // writeInt32@473
      this.writeInt32(i64);
      // writeInt32@473
      this.writeInt32(i64 >> 32);
    }
  }

  function writeInt16(_: Int) {
    if (-32768 <= x) {
    }
    if (32768 <= x) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    // writeUInt16@471
    this.writeUInt16(x && 65535);
  }

  function writeUInt16(_: Int) {
    if (0 <= x) {
    }
    if (65536 <= x) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    if (this.bigEndian) {
      this.writeByte(x >> 8);
      this.writeByte(x && 255);
    } else {
      this.writeByte(x && 255);
      this.writeByte(x >> 8);
    }
  }

  function writeUInt24(_: Int) {
    if (0 <= x) {
    }
    if (16777216 <= x) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    if (this.bigEndian) {
      this.writeByte(x >> 16);
      this.writeByte(x >> 8 && 255);
      this.writeByte(x && 255);
    } else {
      this.writeByte(x && 255);
      this.writeByte(x >> 8 && 255);
      this.writeByte(x >> 16);
    }
  }

  function writeInt32(_: Int) {
    if (this.bigEndian) {
      this.writeByte(x >> 24);
      this.writeByte(x >> 16 && 255);
      this.writeByte(x >> 8 && 255);
      this.writeByte(x && 255);
    } else {
      this.writeByte(x && 255);
      this.writeByte(x >> 8 && 255);
      this.writeByte(x >> 16 && 255);
      this.writeByte(x >> 24);
    }
  }

  function prepare(_: Int) {}

  function writeInput(bufsize: haxe.io.Input, _: other) {
    if (bufsize == null) {
      bufsize = 4096;
    }
    // alloc@350
    var buf = alloc(bufsize);
    try {
      while (true) {
        var len = i.<field1>(buf, 0, bufsize);
        if (len == 0) {
          // thrown@23
          throw thrown([unknown enum variant])
        }
        var p = 0;
        while (len > 0) {
          var k = this.writeBytes(buf, p, len);
          if (k == 0) {
            // thrown@23
            throw thrown([unknown enum variant])
          }
          p = p + k;
          len = len - k;
        }
      }
    }
    // caught@2493
    // isOfType@387
    if (!isOfType(caught(thrown([unknown enum variant])).__exceptionMessage(), haxe.io.$Eof)) {
      throw thrown([unknown enum variant])
    }
  }

  function writeString(encoding: <none>, _: other) {
    // ofString@368
    var b = ofString(s, encoding);
    // writeFullBytes@467
    this.writeFullBytes(b, 0, b.length);
  }
}

