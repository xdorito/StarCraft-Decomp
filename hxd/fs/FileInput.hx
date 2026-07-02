// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fs.$FileInput extends hl.Class {
  var PREFETCH_CACHE: haxe.io.Bytes;

  dynamic function __constructor__(_: hxd.fs.FileEntry) {
    this.nextReadPos = 0;
    this.cacheLen = 0;
    this.cachePos = 0;
    this.entry = entry;
  }
}

class hxd.fs.FileInput extends haxe.io.Input {
  var entry: hxd.fs.FileEntry;
  var cache: haxe.io.Bytes;
  var cachePos: Int;
  var cacheLen: Int;
  var nextReadPos: Int;
  static var PREFETCH_CACHE: haxe.io.Bytes;

  static function __constructor__(entry: hxd.fs.FileInput, _: hxd.fs.FileEntry) {
    this.nextReadPos = 0;
    this.cacheLen = 0;
    this.cachePos = 0;
    this.entry = entry;
  }

  function get_position(): Int {
    return this.nextReadPos - this.cacheLen;
  }

  function fetch(_: other) {
    dataSize = if (dataSize == null) {
      256;
    } else {
      dataSize;
    };
    var prev = this.cache;
    if (this.cache != null) {
    }
    if (dataSize > this.cache.length) {
      this.cache = hxd.fs.$FileInput.PREFETCH_CACHE;
      if (this.cache != null) {
      }
      if (dataSize <= this.cache.length) {
        hxd.fs.$FileInput.PREFETCH_CACHE = null;
      } else {
        // alloc@350
        this.cache = alloc(dataSize);
      }
    }
    var startPos = 0;
    if (this.cacheLen > 0) {
      startPos = this.cacheLen;
      dataSize = dataSize - this.cacheLen;
      // blit@353
      blit(this.cache, 0, prev, this.cachePos, this.cacheLen);
    }
    var read = this.entry.<field1>(this.cache, startPos, this.nextReadPos, dataSize);
    this.cachePos = 0;
    this.cacheLen = startPos + read;
    this.nextReadPos = this.nextReadPos + read;
    if (this.cacheLen == 0) {
      // thrown@23
      throw thrown(new haxe.io.Eof@10537())
    }
  }

  function skip(_: Int) {
    if (this.cacheLen > 0) {
      var k = if (this.cacheLen > nbytes) {
        nbytes;
      } else {
        this.cacheLen;
      };
      this.cachePos = this.cachePos + k;
      this.cacheLen = this.cacheLen - k;
      nbytes = k - k;
    }
    this.nextReadPos = this.nextReadPos + nbytes;
  }

  function readByte(): Int {
    if (this.cacheLen == 0) {
      // fetch@19852
      this.fetch(null);
    }
    reg3++;
    this.cachePos = reg3;
    // get@351
    var b = this.cache.get(this.cachePos);
    this.cacheLen--;
    this.cacheLen = this.cacheLen;
    return b;
  }

  function readBytes(pos: haxe.io.Bytes, len: Int, _: Int): Int {
    var tot = 0;
    if (256 > len) {
      if (len > this.cacheLen) {
        // fetch@19852
        this.fetch(null);
      }
    }
    if (this.cacheLen > 0) {
      var k = if (len > this.cacheLen) {
        this.cacheLen;
      } else {
        len;
      };
      // blit@353
      blit(b, pos, this.cache, this.cachePos, k);
      this.cachePos = this.cachePos + k;
      this.cacheLen = this.cacheLen - k;
      len = k - k;
      if (len == 0) {
        return k;
      }
      pos = pos + k;
      tot = tot + k;
    }
    if (len > 0) {
      k = this.entry.<field1>(b, pos, this.nextReadPos, len);
      this.nextReadPos = this.nextReadPos + k;
      tot = tot + k;
    }
    return tot;
  }

  function close() {
    if (this.cache != null) {
      if (hxd.fs.$FileInput.PREFETCH_CACHE != null) {
      }
      if (this.cache.length > hxd.fs.$FileInput.PREFETCH_CACHE.length) {
        hxd.fs.$FileInput.PREFETCH_CACHE = this.cache;
      }
    }
    this.cache = null;
    this.cacheLen = 0;
  }
}

