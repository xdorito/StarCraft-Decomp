// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class cdb.$Lz4Reader extends hl.Class {

  dynamic function encodeBytes(compress: Bool): <none> {
    if (compress) {
    }
    if (b.length > 0) {
    }
    // encode@17828
    return encode(b, null);
  }

  dynamic function decodeString(): haxe.io.Bytes {
    if (s == "") {
      // alloc@350
      return alloc(0);
    }
    // decode@17822
    var k = decode(s, null);
    // get@351
    if (k.get(0) == 4) {
      // get@351
      if (k.get(1) == 34) {
        // get@351
        if (k.get(2) == 77) {
          // get@351
        }
      }
    }
    if (k.get(3) != 24) {
      return k;
    }
    // read@17823
    return new cdb.Lz4Reader@10947().read(k);
  }

  dynamic function __constructor__() {}

  dynamic function uncompress(srcPos: Int, srcLen: Int, out: haxe.io.Bytes, outPos: Int): hl.types.ArrayBytes_Int {
    var srcEnd = srcPos + srcLen;
    if (srcLen == 0) {
      // alloc_bytes@14396
      alloc_bytes(12)[0 << 2] = srcPos;
      0++;
      alloc_bytes(12)[0 << 2] = outPos;
      0++;
      alloc_bytes(12)[0 << 2] = 0;
      0++;
      // allocI32@53
      return allocI32(alloc_bytes(12), 3);
    }
    var outLen = out.length;
    while (true) {
      var start = srcPos;
      reg11++;
      // get@351
      var tk = src.get(start);
      var litLen = tk >> 4;
      var matchLen = tk && 15;
      if (litLen == 15) {
        while (b == 255) {
          reg17++;
          // get@351
          var b = src.get(reg11);
          litLen = litLen + b;
        }
      }
      if (outPos + litLen > outLen) {
        // alloc_bytes@14396
        alloc_bytes(12)[0 << 2] = start;
        0++;
        alloc_bytes(12)[0 << 2] = outPos;
        0++;
        alloc_bytes(12)[0 << 2] = litLen + matchLen;
        0++;
        // allocI32@53
        return allocI32(alloc_bytes(12), 3);
      }
      switch (litLen) {
        default:
          // blit@353
          blit(out, outPos, src, reg17, litLen);
          outPos = outPos + litLen;
          srcPos = reg17 + litLen;
        case 0:
        case 1:
          reg17++;
          // get@351
          // set@352
          out.set(outPos, src.get(srcPos));
          outPos++;
        case 2:
          reg17++;
          // get@351
          // set@352
          out.set(outPos, src.get(reg17));
          outPos++;
          reg17++;
          // get@351
          // set@352
          out.set(outPos, src.get(reg17));
          outPos++;
        case 3:
          reg17++;
          // get@351
          // set@352
          out.set(outPos, src.get(reg17));
          outPos++;
          reg17++;
          // get@351
          // set@352
          out.set(outPos, src.get(reg17));
          outPos++;
          reg17++;
          // get@351
          // set@352
          out.set(outPos, src.get(reg17));
          outPos++;
      }
      if (srcEnd <= reg17) {
        break;
      }
      reg16++;
      // get@351
      var offset = src.get(reg17);
      reg18++;
      // get@351
      offset = offset || src.get(reg16) << 8;
      if (matchLen == 15) {
        while (b == 255) {
          reg18++;
          // get@351
          b = src.get(reg18);
          matchLen = matchLen + b;
        }
      }
      matchLen = matchLen + 4;
      if (outPos + matchLen > outLen) {
        // alloc_bytes@14396
        alloc_bytes(12)[0 << 2] = start;
        0++;
        alloc_bytes(12)[0 << 2] = outPos - litLen;
        0++;
        alloc_bytes(12)[0 << 2] = litLen + matchLen;
        0++;
        // allocI32@53
        return allocI32(alloc_bytes(12), 3);
      }
      if (64 <= matchLen) {
        if (matchLen <= offset) {
          // blit@353
          blit(out, outPos, out, outPos - offset, matchLen);
          outPos = outPos + matchLen;
          break;
        }
      }
      var copyEnd = outPos + matchLen;
      while (copyEnd > outPos) {
        // get@351
        // set@352
        out.set(outPos, out.get(outPos - offset));
        outPos++;
      }
    }
    if (reg18 != srcEnd) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Read too much data " + reg18 - srcLen)
    }
    // alloc_bytes@14396
    alloc_bytes(12)[0 << 2] = reg18;
    0++;
    alloc_bytes(12)[0 << 2] = outPos;
    0++;
    alloc_bytes(12)[0 << 2] = 0;
    0++;
    // allocI32@53
    return allocI32(alloc_bytes(12), 3);
  }
}

class cdb.Lz4Reader {
  var bytes: haxe.io.Bytes;
  var pos: Int;

  static function encodeBytes(b: haxe.io.Bytes, compress: Bool): <none> {
    if (compress) {
    }
    if (b.length > 0) {
    }
    // encode@17828
    return encode(b, null);
  }

  static function decodeString(s: <none>): haxe.io.Bytes {
    if (s == "") {
      // alloc@350
      return alloc(0);
    }
    // decode@17822
    var k = decode(s, null);
    // get@351
    if (k.get(0) == 4) {
      // get@351
      if (k.get(1) == 34) {
        // get@351
        if (k.get(2) == 77) {
          // get@351
        }
      }
    }
    if (k.get(3) != 24) {
      return k;
    }
    // read@17823
    return new cdb.Lz4Reader@10947().read(k);
  }

  static function __constructor__(_: cdb.Lz4Reader) {}

  static function uncompress(src: haxe.io.Bytes, srcPos: Int, srcLen: Int, out: haxe.io.Bytes, outPos: Int): hl.types.ArrayBytes_Int {
    var srcEnd = srcPos + srcLen;
    if (srcLen == 0) {
      // alloc_bytes@14396
      alloc_bytes(12)[0 << 2] = srcPos;
      0++;
      alloc_bytes(12)[0 << 2] = outPos;
      0++;
      alloc_bytes(12)[0 << 2] = 0;
      0++;
      // allocI32@53
      return allocI32(alloc_bytes(12), 3);
    }
    var outLen = out.length;
    while (true) {
      var start = srcPos;
      reg11++;
      // get@351
      var tk = src.get(start);
      var litLen = tk >> 4;
      var matchLen = tk && 15;
      if (litLen == 15) {
        while (b == 255) {
          reg17++;
          // get@351
          var b = src.get(reg11);
          litLen = litLen + b;
        }
      }
      if (outPos + litLen > outLen) {
        // alloc_bytes@14396
        alloc_bytes(12)[0 << 2] = start;
        0++;
        alloc_bytes(12)[0 << 2] = outPos;
        0++;
        alloc_bytes(12)[0 << 2] = litLen + matchLen;
        0++;
        // allocI32@53
        return allocI32(alloc_bytes(12), 3);
      }
      switch (litLen) {
        default:
          // blit@353
          blit(out, outPos, src, reg17, litLen);
          outPos = outPos + litLen;
          srcPos = reg17 + litLen;
        case 0:
        case 1:
          reg17++;
          // get@351
          // set@352
          out.set(outPos, src.get(srcPos));
          outPos++;
        case 2:
          reg17++;
          // get@351
          // set@352
          out.set(outPos, src.get(reg17));
          outPos++;
          reg17++;
          // get@351
          // set@352
          out.set(outPos, src.get(reg17));
          outPos++;
        case 3:
          reg17++;
          // get@351
          // set@352
          out.set(outPos, src.get(reg17));
          outPos++;
          reg17++;
          // get@351
          // set@352
          out.set(outPos, src.get(reg17));
          outPos++;
          reg17++;
          // get@351
          // set@352
          out.set(outPos, src.get(reg17));
          outPos++;
      }
      if (srcEnd <= reg17) {
        break;
      }
      reg16++;
      // get@351
      var offset = src.get(reg17);
      reg18++;
      // get@351
      offset = offset || src.get(reg16) << 8;
      if (matchLen == 15) {
        while (b == 255) {
          reg18++;
          // get@351
          b = src.get(reg18);
          matchLen = matchLen + b;
        }
      }
      matchLen = matchLen + 4;
      if (outPos + matchLen > outLen) {
        // alloc_bytes@14396
        alloc_bytes(12)[0 << 2] = start;
        0++;
        alloc_bytes(12)[0 << 2] = outPos - litLen;
        0++;
        alloc_bytes(12)[0 << 2] = litLen + matchLen;
        0++;
        // allocI32@53
        return allocI32(alloc_bytes(12), 3);
      }
      if (64 <= matchLen) {
        if (matchLen <= offset) {
          // blit@353
          blit(out, outPos, out, outPos - offset, matchLen);
          outPos = outPos + matchLen;
          break;
        }
      }
      var copyEnd = outPos + matchLen;
      while (copyEnd > outPos) {
        // get@351
        // set@352
        out.set(outPos, out.get(outPos - offset));
        outPos++;
      }
    }
    if (reg18 != srcEnd) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Read too much data " + reg18 - srcLen)
    }
    // alloc_bytes@14396
    alloc_bytes(12)[0 << 2] = reg18;
    0++;
    alloc_bytes(12)[0 << 2] = outPos;
    0++;
    alloc_bytes(12)[0 << 2] = 0;
    0++;
    // allocI32@53
    return allocI32(alloc_bytes(12), 3);
  }

  function b(): Int {
    reg3++;
    this.pos = reg3;
    // get@351
    return this.bytes.get(this.pos);
  }

  function grow(pos: haxe.io.Bytes, len: Int, _: Int): haxe.io.Bytes {
    var size = out.length;
    while (pos + len > size) {
      size = size * 3 >> 1;
    }
    // alloc@350
    var out2 = alloc(size);
    // blit@353
    blit(out2, 0, out, 0, pos);
    return out2;
  }

  function read(_: haxe.io.Bytes): haxe.io.Bytes {
    this.bytes = bytes;
    this.pos = 0;
    reg5++;
    this.pos = reg5;
    // get@351
    if (this.bytes.get(this.pos) == 4) {
      reg5++;
      this.pos = reg5;
      // get@351
      if (this.bytes.get(this.pos) == 34) {
        reg5++;
        this.pos = reg5;
        // get@351
        if (this.bytes.get(this.pos) == 77) {
          reg5++;
          this.pos = reg5;
          // get@351
        }
      }
    }
    if (this.bytes.get(this.pos) != 24) {
      // thrown@23
      throw thrown("Invalid header")
    }
    reg5++;
    this.pos = reg5;
    // get@351
    var flags = this.bytes.get(this.pos);
    if (flags >> 6 != 1) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Invalid version " + flags >> 6)
    }
    var blockChecksum = if (flags && 16 != 0) {
      true;
    } else {
      false;
    };
    var streamSize = if (flags && 8 != 0) {
      true;
    } else {
      false;
    };
    var streamChecksum = if (flags && 4 != 0) {
      true;
    } else {
      false;
    };
    if (flags && 2 != 0) {
      // thrown@23
      throw thrown("assert")
    }
    var presetDict = if (flags && 1 != 0) {
      true;
    } else {
      false;
    };
    reg8++;
    this.pos = reg8;
    // get@351
    var bd = this.bytes.get(this.pos);
    if (bd && 128 != 0) {
      // thrown@23
      throw thrown("assert")
    }
    // alloc_bytes@14396
    alloc_bytes(32)[0 << 2] = 0;
    0++;
    alloc_bytes(32)[0 << 2] = 0;
    0++;
    alloc_bytes(32)[0 << 2] = 0;
    0++;
    alloc_bytes(32)[0 << 2] = 0;
    0++;
    alloc_bytes(32)[0 << 2] = 65536;
    0++;
    alloc_bytes(32)[0 << 2] = 262144;
    0++;
    alloc_bytes(32)[0 << 2] = 1048576;
    0++;
    alloc_bytes(32)[0 << 2] = 4194304;
    0++;
    // allocI32@53
    var maxBlockSize = if (allocI32(alloc_bytes(32), 8).length <= bd >> 4 && 7) {
      0;
    } else {
      allocI32(alloc_bytes(32), 8).bytes[maxBlockSize << 2];
    };
    if (maxBlockSize == 0) {
      // thrown@23
      throw thrown("assert")
    }
    if (bd && 15 != 0) {
      // thrown@23
      throw thrown("assert")
    }
    if (streamSize) {
      this.pos = this.pos + 8;
    }
    if (presetDict) {
      // thrown@23
      throw thrown("Preset dictionary not supported")
    }
    reg18++;
    this.pos = reg18;
    // get@351
    var headerChk = this.bytes.get(this.pos);
    // alloc@350
    var out = alloc(128);
    var outPos = 0;
    while (true) {
      reg22++;
      this.pos = reg22;
      // get@351
      reg23++;
      this.pos = reg23;
      // get@351
      reg23++;
      this.pos = reg23;
      // get@351
      reg23++;
      this.pos = reg23;
      // get@351
      var size = this.bytes.get(this.pos) || this.bytes.get(this.pos) << 8 || this.bytes.get(this.pos) << 16 || this.bytes.get(this.pos) << 24;
      if (size == 0) {
        break;
      }
      if (size && -16 == 407710288) {
        reg23++;
        this.pos = reg23;
        // get@351
        reg24++;
        this.pos = reg24;
        // get@351
        reg24++;
        this.pos = reg24;
        // get@351
        reg24++;
        this.pos = reg24;
        // get@351
        var dataSize = this.bytes.get(this.pos) || this.bytes.get(this.pos) << 8 || this.bytes.get(this.pos) << 16 || this.bytes.get(this.pos) << 24;
        this.pos = this.pos + dataSize;
        continue;
      }
      if (size && -2147483648 != 0) {
        size = size && 2147483647;
        if (size > outPos + out.length) {
          // grow@17825
          out = this.grow(out, outPos, size);
        }
        // blit@353
        blit(out, outPos, bytes, this.pos, size);
        outPos = outPos + size;
        this.pos = this.pos + size;
        break;
      }
      var srcEnd = this.pos + size;
      while (srcEnd > this.pos) {
        // uncompress@17820
        var r = uncompress(bytes, this.pos, srcEnd - this.pos, out, outPos);
        if (r.length <= 0) {
        }
        this.pos = r.bytes[0 << 2];
        if (r.length <= 1) {
        }
        outPos = r.bytes[0 << 2];
        if (r.length <= 2) {
          var req = 0;
        }
        req = r.bytes[req << 2];
        if (req > 0) {
          // grow@17825
          out = this.grow(out, outPos, req);
        }
      }
      if (blockChecksum) {
        this.pos = this.pos + 4;
      }
    }
    // sub@355
    return out.sub(0, outPos);
  }
}

