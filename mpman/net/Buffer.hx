// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.net.$Buffer extends hl.Class {

  dynamic function __constructor__(_: other) {
    size = if (size == null) {
      0;
    } else {
      size;
    };
    this.reduce = 0;
    this.writePos = 0;
    this.readPos = 0;
    // alloc@350
    this.bytes = alloc(size);
  }
}

class mpman.net.Buffer {
  var bytes: haxe.io.Bytes;
  var readPos: Int;
  var writePos: Int;
  var reduce: Int;

  static function __constructor__(size: mpman.net.Buffer, _: other) {
    size = if (size == null) {
      0;
    } else {
      size;
    };
    this.reduce = 0;
    this.writePos = 0;
    this.readPos = 0;
    // alloc@350
    this.bytes = alloc(size);
  }

  function addData(pos: haxe.io.Bytes, len: Int, _: Int) {
    if (this.readPos > 0) {
      if (this.bytes.length >> 1 > this.writePos) {
      }
      if (this.bytes.length > 4096) {
        this.reduce++;
        this.reduce = this.reduce;
      } else {
        this.reduce = 0;
      }
      // blit@353
      blit(this.bytes, 0, this.bytes, this.readPos, this.writePos - this.readPos);
      this.writePos = this.writePos - this.readPos;
      this.readPos = 0;
      if (this.reduce > 2048) {
        // alloc@350
        var nbytes = alloc(this.bytes.length >> 1);
        // blit@353
        blit(nbytes, 0, this.bytes, 0, this.writePos);
        this.bytes = nbytes;
        this.reduce = 0;
      }
    }
    if (this.writePos + len > this.bytes.length) {
      var grow = this.bytes.length;
      if (grow == 0) {
        grow = 256;
      }
      while (this.writePos + len > grow) {
        grow = grow * 3 >> 1;
      }
      // alloc@350
      nbytes = alloc(grow);
      // blit@353
      blit(nbytes, 0, this.bytes, 0, this.writePos);
      this.bytes = nbytes;
    }
    // blit@353
    blit(this.bytes, this.writePos, data, pos, len);
    this.writePos = this.writePos + len;
  }

  function get_length(): Int {
    return this.writePos - this.readPos;
  }

  function consume(_: Int) {
    this.readPos = this.readPos + len;
  }
}

