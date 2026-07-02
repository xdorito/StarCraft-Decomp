// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.zip.$Compress extends hl.Class {

  dynamic function run(level: Int): haxe.io.Bytes {
    var c = new haxe.zip.Compress@11991(level);
    // setFlushMode@19357
    c.setFlushMode([unknown enum variant]);
    // deflate_bound@19360
    // alloc@350
    var out = alloc(deflate_bound(c.s, s.length));
    // execute@19356
    var r = execute(c, s, 0, out, 0);
    // close@19358
    c.close();
    if (r.done) {
    }
    if (r.read != s.length) {
      // thrown@23
      throw thrown("Compression failed")
    }
    // sub@355
    return out.sub(0, r.write);
    out.length = r.write;
    return out;
  }

  dynamic function __constructor__(_: Int) {
    // deflate_init@19361
    this.s = deflate_init(level);
  }
}

class haxe.zip.Compress {
  var s: other;

  static function run(s: haxe.io.Bytes, level: Int): haxe.io.Bytes {
    var c = new haxe.zip.Compress@11991(level);
    // setFlushMode@19357
    c.setFlushMode([unknown enum variant]);
    // deflate_bound@19360
    // alloc@350
    var out = alloc(deflate_bound(c.s, s.length));
    // execute@19356
    var r = execute(c, s, 0, out, 0);
    // close@19358
    c.close();
    if (r.done) {
    }
    if (r.read != s.length) {
      // thrown@23
      throw thrown("Compression failed")
    }
    // sub@355
    return out.sub(0, r.write);
    out.length = r.write;
    return out;
  }

  static function __constructor__(level: haxe.zip.Compress, _: Int) {
    // deflate_init@19361
    this.s = deflate_init(level);
  }

  function execute(srcPos: haxe.io.Bytes, dst: Int, dstPos: haxe.io.Bytes, _: Int): other {
    var read = 0;
    var write = 0;
    if (new haxe.io.BytesDataImpl@54(src.b, src.length) == null) {
    }
    if (new haxe.io.BytesDataImpl@54(dst.b, dst.length) == null) {
    }
    // deflate_buffer@19362
    var done = deflate_buffer(this.s, new haxe.io.BytesDataImpl@54(src.b, src.length).bytes, srcPos, src.length, new haxe.io.BytesDataImpl@54(dst.b, dst.length).bytes, dstPos, dst.length, read, write);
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

