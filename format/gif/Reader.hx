// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class format.gif.$Reader extends hl.Class {

  dynamic function __constructor__(_: haxe.io.Input) {
    this.i = i;
    // set_bigEndian@14337
  }
}

class format.gif.Reader {
  var i: haxe.io.Input;

  static function __constructor__(i: format.gif.Reader, _: haxe.io.Input) {
    this.i = i;
    // set_bigEndian@14337
  }

  function read(): other {
    var b = 71;
    if (this.i.bigEndian() != b) {
      // thrown@23
      throw thrown("Invalid header")
    }
    b = 73;
    if (this.i.bigEndian() != b) {
      // thrown@23
      throw thrown("Invalid header")
    }
    b = 70;
    if (this.i.bigEndian() != b) {
      // thrown@23
      throw thrown("Invalid header")
    }
    // readString@14349
    var gifVer = this.i.readString(3, null);
    var version = [unknown enum variant];
    if (gifVer != null) {
      if (gifVer.length == 3) {
        // string_compare@2484
      }
    }
    if (string_compare(gifVer.bytes, "87a", gifVer.length) != 0) {
      if (gifVer != null) {
        if (gifVer.length == 3) {
          // string_compare@2484
        }
      }
    }
    version = if (string_compare(gifVer.bytes, "89a", gifVer.length) != 0) {
      Unknown(gifVer);
    } else {
      version = [unknown enum variant];
      [unknown enum variant];
    };
    // readUInt16@14346
    var width = this.i.readUInt16();
    // readUInt16@14346
    var height = this.i.readUInt16();
    var packedField = this.i.bigEndian();
    var bgIndex = this.i.bigEndian();
    var pixelAspectRatio = this.i.bigEndian();
    pixelAspectRatio = if (pixelAspectRatio != 0) {
      pixelAspectRatio + 15 / 64;
    } else {
      1;
    };
    if (packedField && 128 == 128) {
    }
    if (packedField && 8 == 8) {
    }
    var gct = null;
    if ({backgroundColorIndex: bgIndex, colorResolution: packedField && 112 >> 4, globalColorTableSize: 2 << packedField && 7, hasGlobalColorTable: false, height: height, pixelAspectRatio: pixelAspectRatio, sorted: false, width: width}.hasGlobalColorTable) {
      // readColorTable@19867
      gct = this.readColorTable({backgroundColorIndex: bgIndex, colorResolution: packedField && 112 >> 4, globalColorTableSize: 2 << packedField && 7, hasGlobalColorTable: false, height: height, pixelAspectRatio: pixelAspectRatio, sorted: false, width: width}.globalColorTableSize);
    }
    var blocks = new haxe.ds.List@325();
    while (true) {
      // readBlock@19860
      b = this.readBlock();
      // add@3043
      blocks.add(b);
      if (b == [unknown enum variant]) {
        break;
      }
    }
    return {blocks: blocks, globalColorTable: gct, logicalScreenDescriptor: {backgroundColorIndex: bgIndex, colorResolution: packedField && 112 >> 4, globalColorTableSize: 2 << packedField && 7, hasGlobalColorTable: false, height: height, pixelAspectRatio: pixelAspectRatio, sorted: false, width: width}, version: version};
  }

  function readBlock(): other {
    var blockID = this.i.bigEndian();
    switch (blockID) {
      case 33:
        // readExtension@19864
        return this.readExtension();
        // readImage@19861
        return this.readImage();
        return [unknown enum variant];
    }
    return [unknown enum variant];
  }

  function readImage(): other {
    // readUInt16@14346
    var x = this.i.readUInt16();
    // readUInt16@14346
    var y = this.i.readUInt16();
    // readUInt16@14346
    var width = this.i.readUInt16();
    // readUInt16@14346
    var height = this.i.readUInt16();
    var packed = this.i.bigEndian();
    var localColorTable = if (packed && 128 == 128) {
      true;
    } else {
      false;
    };
    var interlaced = if (packed && 64 == 64) {
      true;
    } else {
      false;
    };
    var sorted = if (packed && 32 == 32) {
      true;
    } else {
      false;
    };
    var localColorTableSize = 2 << packed && 7;
    var lct = null;
    if (localColorTable) {
      // readColorTable@19867
      lct = this.readColorTable(localColorTableSize);
    }
    // readPixels@19862
    return BFrame({colorTable: lct, height: height, interlaced: interlaced, localColorTable: localColorTable, localColorTableSize: localColorTableSize, pixels: this.readPixels(width, height, interlaced), sorted: sorted, width: width, x: x, y: y});
  }

  function readPixels(height: Int, interlaced: Int, _: Bool): haxe.io.Bytes {
    var input = this.i;
    var pixelsCount = width * height;
    // alloc@350
    var pixels = alloc(pixelsCount);
    var minCodeSize = input.bigEndian();
    var blockSize = input.bigEndian() - 1;
    var bits = input.bigEndian();
    var bitsCount = 8;
    var clearCode = 1 << minCodeSize;
    var eoiCode = clearCode + 1;
    var codeSize = minCodeSize + 1;
    var codeSizeLimit = 1 << codeSize;
    var codeMask = codeSizeLimit - 1;
    var baseDict = new hl.types.ArrayObj@45();
    while (clearCode > 0) {
      var i = 0;
      i++;
      // alloc_bytes@14396
      alloc_bytes(4)[0 << 2] = i;
      0++;
      // allocI32@53
      if (baseDict.length <= i) {
        // __expand@84
        baseDict.__expand(i);
      }
      baseDict.array[i] = allocI32(alloc_bytes(4), 1);
    }
    var dict = new hl.types.ArrayObj@45();
    var dictLen = reg19 + 2;
    i = 0;
    var code = 0;
    while (pixelsCount > i) {
      var last = code;
      while (codeSize > bitsCount) {
        if (blockSize == 0) {
          break;
        }
        bits = bits || input.bigEndian() << bitsCount;
        bitsCount = bitsCount + 8;
        blockSize--;
        if (blockSize == 0) {
          blockSize = input.bigEndian();
        }
      }
      code = bits && codeMask;
      bits = bits >> codeSize;
      bitsCount = bitsCount - codeSize;
      if (code == reg19) {
        // copy@78
        dict = baseDict.copy();
        dictLen = reg19 + 2;
        codeSize = minCodeSize + 1;
        codeSizeLimit = 1 << codeSize;
        codeMask = codeSizeLimit - 1;
        continue;
      }
      if (code == eoiCode) {
        break;
      }
      if (dictLen > code) {
        if (last != reg19) {
          if (dict.length <= last) {
          }
          // copy@316
          var newRecord = dict.array[last].copy();
          if (dict.length <= code) {
          }
          if (dict.array[code].length <= 0) {
          }
          // push@302
          reg25++;
          if (dict.length <= dictLen) {
            // __expand@84
            dict.__expand(dictLen);
          }
          dict.array[dictLen] = newRecord;
        }
      }
      if (code != reg25) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid LZW code. Excepted: " + reg25 + ", got: " + code)
      }
      if (dict.length <= last) {
      }
      // copy@316
      newRecord = dict.array[last].copy();
      if (newRecord.length <= 0) {
      }
      // push@302
      reg25++;
      if (dict.length <= reg25) {
        // __expand@84
        dict.__expand(reg25);
      }
      dict.array[reg25] = newRecord;
      if (dict.length <= reg25) {
      }
      newRecord = dict.array[reg25];
      while (newRecord.length > 0) {
        if (newRecord.length <= 0) {
          var item = 0;
        }
        item = newRecord.bytes[0 << 2];
        0++;
        reg27++;
        // set@352
        pixels.set(i, item);
      }
      if (reg25 == codeSizeLimit) {
        if (12 > codeSize) {
          codeSize++;
          codeSizeLimit = 1 << codeSize;
          codeMask = codeSizeLimit - 1;
        }
      }
    }
    while (blockSize > 0) {
      blockSize--;
      if (blockSize == 0) {
        blockSize = input.bigEndian();
      }
    }
    while (pixelsCount > reg27) {
      reg25++;
      // set@352
      pixels.set(reg27, 0);
    }
    if (interlaced) {
      // alloc@350
      var buffer = alloc(pixelsCount);
      // deinterlace@19863
      var offset = deinterlace(this, pixels, buffer, 8, 0, 0, width, height);
      // deinterlace@19863
      offset = deinterlace(this, pixels, buffer, 8, 4, offset, width, height);
      // deinterlace@19863
      offset = deinterlace(this, pixels, buffer, 4, 2, offset, width, height);
      // deinterlace@19863
      pixels = buffer;
    }
    return pixels;
  }

  function deinterlace(output: haxe.io.Bytes, step: haxe.io.Bytes, y: Int, offset: Int, width: Int, height: Int, _: Int): Int {
    while (height > y) {
      // blit@353
      blit(output, y * width, input, offset, width);
      offset = offset + width;
      y = y + step;
    }
    return offset;
  }

  function readExtension(): other {
    var subId = this.i.bigEndian();
    switch (subId) {
      default:
        // alloc@350
        while (this.i.bigEndian() != 0) {
          // writeBytes@16675
        }
        // flush@463
        new haxe.io.BytesOutput@6880().flush();
        // getBytes@16676
        // close@464
        new haxe.io.BytesOutput@6880().close();
        return BExtension(EUnknown(subId, new haxe.io.BytesOutput@6880().getBytes()));
        if (this.i.bigEndian() != 12) {
          // thrown@23
          throw thrown("Incorrect size of Plain Text Extension introducer block.")
        }
        // readUInt16@14346
        // readUInt16@14346
        // readUInt16@14346
        // readUInt16@14346
        // alloc@350
        while (this.i.bigEndian() != 0) {
          // writeBytes@16675
        }
        // flush@463
        new haxe.io.BytesOutput@6880().flush();
        // getBytes@16676
        // close@464
        new haxe.io.BytesOutput@6880().close();
        // toString@365
        return BExtension(EText({charCellHeight: this.i.bigEndian(), charCellWidth: this.i.bigEndian(), text: new haxe.io.BytesOutput@6880().getBytes().toString(), textBackgroundColorIndex: this.i.bigEndian(), textForegroundColorIndex: this.i.bigEndian(), textGridHeight: this.i.readUInt16(), textGridWidth: this.i.readUInt16(), textGridX: this.i.readUInt16(), textGridY: this.i.readUInt16()}));
        if (this.i.bigEndian() != 4) {
          // thrown@23
          throw thrown("Incorrect Graphic Control Extension block size!")
        }
        var packed = this.i.bigEndian();
        switch (packed && 28 >> 2) {
          default:
            var disposalMethod = UNDEFINED(packed && 28 >> 2);
          case 0:
            disposalMethod = [unknown enum variant];
          case 1:
            disposalMethod = [unknown enum variant];
          case 2:
            disposalMethod = [unknown enum variant];
          case 3:
            disposalMethod = [unknown enum variant];
        }
        if (packed && 2 == 2) {
        }
        if (packed && 1 == 1) {
        }
        // readUInt16@14346
        var b = BExtension(EGraphicControl({delay: this.i.readUInt16(), disposalMethod: disposalMethod, hasTransparentColor: false, transparentIndex: this.i.bigEndian(), userInput: false}));
        return b;
        // alloc@350
        while (this.i.bigEndian() != 0) {
          // writeBytes@16675
        }
        // flush@463
        new haxe.io.BytesOutput@6880().flush();
        // getBytes@16676
        // close@464
        new haxe.io.BytesOutput@6880().close();
        // toString@365
        return BExtension(EComment(new haxe.io.BytesOutput@6880().getBytes().toString()));
        // readApplicationExtension@19865
        return this.readApplicationExtension();
    }
  }

  function readApplicationExtension(): other {
    if (this.i.bigEndian() != 11) {
      // thrown@23
      throw thrown("Incorrect size of Application Extension introducer block.")
    }
    // readString@14349
    var name = this.i.readString(8, null);
    // readString@14349
    var version = this.i.readString(3, null);
    // alloc@350
    while (this.i.bigEndian() != 0) {
      // writeBytes@16675
    }
    // flush@463
    new haxe.io.BytesOutput@6880().flush();
    // getBytes@16676
    var data = new haxe.io.BytesOutput@6880().getBytes();
    // close@464
    new haxe.io.BytesOutput@6880().close();
    if (name == "NETSCAPE") {
      if (version == "2.0") {
        // get@351
        if (data.get(0) == 1) {
          // get@351
          // get@351
          return BExtension(EApplicationExtension(AENetscapeLooping(data.get(1) || data.get(2) << 8)));
        }
      }
    }
    return BExtension(EApplicationExtension(AEUnknown(name, version, data)));
  }

  function readBlocks(): haxe.io.Bytes {
    var buffer = new haxe.io.BytesOutput@6880();
    // alloc@350
    var bytes = alloc(255);
    var len = this.i.bigEndian();
    while (len != 0) {
      // writeBytes@16675
      len = this.i.bigEndian();
    }
    // flush@463
    buffer.flush();
    // getBytes@16676
    bytes = buffer.getBytes();
    // close@464
    buffer.close();
    return bytes;
  }

  function readColorTable(_: Int): haxe.io.Bytes {
    size = size * 3;
    // alloc@350
    var output = alloc(size);
    var c = 0;
    while (size > c) {
      // set@352
      output.set(c, this.i.bigEndian());
      // set@352
      output.set(c + 1, this.i.bigEndian());
      // set@352
      output.set(c + 2, this.i.bigEndian());
      c = c + 3;
    }
    return output;
  }
}

