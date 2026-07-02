// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hl.uv.$Stream extends hl.Class {

  dynamic function __constructor__(_: other) {
    // __constructor__@27225
    __constructor__(this, h);
  }
}

class hl.uv.Stream extends hl.uv.Handle {

  static function __constructor__(h: hl.uv.Stream, _: other) {
    // __constructor__@27225
    __constructor__(this, h);
  }

  function write(onWrite: haxe.io.Bytes, pos: Function, len: other, _: other) {
    pos = if (pos == null) {
      0;
    } else {
      pos;
    };
    len = if (len == null) {
      -1;
    } else {
      len;
    };
    if (0 > len) {
      len = bytes.length - pos;
    }
    if (0 <= pos) {
      if (0 <= len) {
      }
    }
    if (pos + len > bytes.length) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    if (this.handle != null) {
      // bytes_offset@344
      // stream_write@31306
    }
    if (!stream_write(this.handle, bytes_offset(bytes.b, pos), len, onWrite)) {
      // thrown@23
      throw thrown(new haxe.io.Eof@10537())
    }
  }

  function readStartRaw(_: Function) {
    if (this.handle != null) {
      // stream_read_start@31307
    }
    if (!stream_read_start(this.handle, onData)) {
      // thrown@23
      throw thrown(new haxe.io.Eof@10537())
    }
  }

  function listen(onConnect: Int, _: Function) {
    if (this.handle != null) {
      // stream_listen@31308
    }
    if (!stream_listen(this.handle, n, onConnect)) {
      // thrown@23
      throw thrown(new haxe.io.Eof@10537())
    }
  }
}

