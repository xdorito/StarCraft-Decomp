// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.zip.$Uncompress extends hl.Class {

  dynamic function run(bufsize: other): haxe.io.Bytes {
    var u = new haxe.zip.Uncompress@24820(null);
    if (bufsize == null) {
      bufsize = 65536;
    }
    // alloc@350
    var tmp = alloc(bufsize);
    var b = new haxe.io.BytesBuffer@814();
    var pos = 0;
    // setFlushMode@31034
    u.setFlushMode([unknown enum variant]);
    while (true) {
      // execute@31033
      var r = execute(u, src, pos, tmp, 0);
      if (0 <= r.write) {
      }
      if (r.write > tmp.length) {
        // thrown@23
        throw thrown([unknown enum variant])
      }
      // __add@5200
      b.__add(tmp.b, 0, r.write);
      pos = pos + r.read;
      if (r.done) {
        break;
      }
    }
    // close@31035
    u.close();
    // getBytes@5201
    return b.getBytes();
  }

  dynamic function __constructor__(_: other) {
    // inflate_init@31037
    this.s = inflate_init(windowBits);
  }
}

class haxe.zip.Uncompress {
  var s: other;

  static function run(src: haxe.io.Bytes, bufsize: other): haxe.io.Bytes {
    var u = new haxe.zip.Uncompress@24820(null);
    if (bufsize == null) {
      bufsize = 65536;
    }
    // alloc@350
    var tmp = alloc(bufsize);
    var b = new haxe.io.BytesBuffer@814();
    var pos = 0;
    // setFlushMode@31034
    u.setFlushMode([unknown enum variant]);
    while (true) {
      // execute@31033
      var r = execute(u, src, pos, tmp, 0);
      if (0 <= r.write) {
      }
      if (r.write > tmp.length) {
        // thrown@23
        throw thrown([unknown enum variant])
      }
      // __add@5200
      b.__add(tmp.b, 0, r.write);
      pos = pos + r.read;
      if (r.done) {
        break;
      }
    }
    // close@31035
    u.close();
    // getBytes@5201
    return b.getBytes();
  }

  static function __constructor__(windowBits: haxe.zip.Uncompress, _: other) {
    // inflate_init@31037
    this.s = inflate_init(windowBits);
  }

  function execute(srcPos: haxe.io.Bytes, dst: Int, dstPos: haxe.io.Bytes, _: Int): other {
    var read = 0;
    var write = 0;
    if (new haxe.io.BytesDataImpl@54(src.b, src.length) == null) {
    }
    if (new haxe.io.BytesDataImpl@54(dst.b, dst.length) == null) {
    }
    // inflate_buffer@31038
    var done = inflate_buffer(this.s, new haxe.io.BytesDataImpl@54(src.b, src.length).bytes, srcPos, src.length, new haxe.io.BytesDataImpl@54(dst.b, dst.length).bytes, dstPos, dst.length, read, write);
    return {done: done, read: read, write: write};
  }

  function setFlushMode(_: other) {
    // zip_flush_mode@19363
    zip_flush_mode(this.s, f.constructorIndex);
  }

  function close() {
    // zip_end@19364
    zip_end(this.s);
  }
}

