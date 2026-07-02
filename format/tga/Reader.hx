// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class format.tga.$Reader extends hl.Class {

  dynamic function __constructor__(_: haxe.io.Input) {
    this.i = i;
    // set_bigEndian@14337
  }
}

class format.tga.Reader {
  var i: haxe.io.Input;

  static function __constructor__(i: format.tga.Reader, _: haxe.io.Input) {
    this.i = i;
    // set_bigEndian@14337
  }

  function read(): other {
    var idLength = this.i.bigEndian();
    // readHeader@19873
    var header = this.readHeader();
    var id = if (idLength == 0) {
      "";
    } else {
      // readString@14349
      this.i.readString(idLength, null);
    };
    // readColorMapData@19874
    var colorMap = this.readColorMapData(header);
    // readImageData@19875
    return {colorMapData: colorMap, developerData: null, header: header, imageData: this.readImageData(header, colorMap), imageId: id};
  }

  function readHeader(): other {
    var colorMapType = this.i.bigEndian();
    var dataId = this.i.bigEndian();
    switch (dataId) {
      default:
        var dataType = Unknown(dataId);
      case 0:
        dataType = [unknown enum variant];
      case 1:
        dataType = [unknown enum variant];
      case 2:
        dataType = [unknown enum variant];
      case 3:
        dataType = [unknown enum variant];
      case 9:
        dataType = [unknown enum variant];
      case 10:
        dataType = [unknown enum variant];
      case 11:
        dataType = [unknown enum variant];
    }
    // readInt16@14345
    var colorMapOrigin = this.i.readInt16();
    // readInt16@14345
    var colorMapLength = this.i.readInt16();
    var colorMapDepth = this.i.bigEndian();
    // readInt16@14345
    var xOrigin = this.i.readInt16();
    // readInt16@14345
    var yOrigin = this.i.readInt16();
    // readInt16@14345
    var width = this.i.readInt16();
    // readInt16@14345
    var height = this.i.readInt16();
    var depth = this.i.bigEndian();
    var descriptor = this.i.bigEndian();
    switch (descriptor && 48) {
      default:
        var origin = [unknown enum variant];
      case 16:
        origin = [unknown enum variant];
      case 32:
        origin = [unknown enum variant];
      case 48:
        origin = [unknown enum variant];
    }
    return {alphaChannelBits: descriptor && 15, bitsPerPixel: depth, colorMapEntrySize: colorMapDepth, colorMapFirstIndex: colorMapOrigin, colorMapLength: colorMapLength, colorMapType: colorMapType, height: height, imageOrigin: origin, imageType: dataType, width: width, xOrigin: xOrigin, yOrigin: yOrigin};
  }

  function readColorMapData(_: other): hl.types.ArrayBytes_Int {
    if (header.colorMapType == 0) {
      return null;
    }
    // readPixels@19876
    return readPixels(this, header.colorMapEntrySize, header.colorMapLength, header.alphaChannelBits, false);
  }

  function readImageData(colorMap: other, _: hl.types.ArrayBytes_Int): hl.types.ArrayBytes_Int {
    switch (header.imageType.constructorIndex) {
      default:
        // thrown@23
        throw thrown("Unsupported image data type!")
        return null;
        // readIndexes@19878
        return readIndexes(this, header.bitsPerPixel, header.width * header.height, colorMap, header.colorMapFirstIndex, false);
        // readPixels@19876
        return readPixels(this, header.bitsPerPixel, header.width * header.height, header.alphaChannelBits, false);
        // readMono@19877
        return readMono(this, header.bitsPerPixel, header.width * header.height, header.alphaChannelBits, false);
        // readIndexes@19878
        return readIndexes(this, header.bitsPerPixel, header.width * header.height, colorMap, header.colorMapFirstIndex, true);
        // readPixels@19876
        return readPixels(this, header.bitsPerPixel, header.width * header.height, header.alphaChannelBits, true);
        // readMono@19877
        return readMono(this, header.bitsPerPixel, header.width * header.height, header.alphaChannelBits, true);
    }
  }

  function readPixels(amount: Int, alphaChannelBits: Int, rle: Int, _: Bool): hl.types.ArrayBytes_Int {
    // alloc_bytes@14396
    // allocI32@53
    if (amount > 0) {
      if (allocI32(alloc_bytes(0), 0).length <= amount - 1) {
        // __expand@332
        allocI32(alloc_bytes(0), 0).__expand(amount - 1);
      }
      allocI32(alloc_bytes(0), 0).bytes[amount - 1 << 2] = null;
    }
    var list = allocI32(alloc_bytes(0), 0);
    var alpha = if (alphaChannelBits != 0) {
      true;
    } else {
      false;
    };
    var bitFieldSize = bitsPerPixel / 3;
    if (bitFieldSize > 8) {
      bitFieldSize = 8;
    }
    switch (bitsPerPixel) {
      default:
        // thrown@23
        throw thrown("Unsupported bits per pixels amount!")
        var readEntry = [missing expr];
        // closure : parsePixel1@19879
        var parsePixel = this.parsePixel1;
      case 16:
        // closure : readUInt16@14346
        readEntry = this.i.readUInt16;
        // closure : parsePixel2@19881
        parsePixel = this.parsePixel2;
      case 24:
        // closure : readUInt24@14347
        readEntry = this.i.readUInt24;
        // closure : parsePixel3@19882
        parsePixel = this.parsePixel3;
      case 32:
        // closure : readInt32@14348
        readEntry = this.i.readInt32;
        // closure : parsePixel4@19883
        parsePixel = this.parsePixel4;
    }
    if (rle) {
      var i = 0;
      while (amount > i) {
        var rleChunk = this.i.bigEndian();
        if (rleChunk && 128 != 0) {
          rleChunk = rleChunk && 127;
          var pixel = parsePixel(readEntry(), alpha);
          while (0 <= rleChunk) {
            reg21++;
            if (list.length <= i) {
              // __expand@332
              list.__expand(i);
            }
            list.bytes[i << 2] = pixel;
            rleChunk--;
          }
          break;
        }
        rleChunk = rleChunk && 127;
        while (0 <= rleChunk) {
          reg20++;
          if (list.length <= reg21) {
            // __expand@332
            list.__expand(reg21);
          }
          list.bytes[reg21 << 2] = parsePixel(readEntry(), alpha);
          rleChunk--;
        }
      }
    } else {
      while (amount > 0) {
        i = 0;
        i++;
        if (list.length <= i) {
          // __expand@332
          list.__expand(i);
        }
        list.bytes[i << 2] = parsePixel(readEntry(), alpha);
      }
    }
    return list;
  }

  function readMono(amount: Int, alphaChannelBits: Int, rle: Int, _: Bool): hl.types.ArrayBytes_Int {
    // alloc_bytes@14396
    // allocI32@53
    if (amount > 0) {
      if (allocI32(alloc_bytes(0), 0).length <= amount - 1) {
        // __expand@332
        allocI32(alloc_bytes(0), 0).__expand(amount - 1);
      }
      allocI32(alloc_bytes(0), 0).bytes[amount - 1 << 2] = null;
    }
    var list = allocI32(alloc_bytes(0), 0);
    var alpha = if (alphaChannelBits != 0) {
      true;
    } else {
      false;
    };
    switch (bitsPerPixel) {
      default:
        // thrown@23
        throw thrown("Unsupported bits per pixels amount!")
        var readEntry = [missing expr];
        // closure : parsePixel1@19879
        var parsePixel = this.parsePixel1;
      case 16:
        // closure : readUInt16@14346
        readEntry = this.i.readUInt16;
        // closure : parsePixelGreyAlpha@19880
        parsePixel = this.parsePixelGreyAlpha;
    }
    if (rle) {
      var i = 0;
      while (amount > i) {
        var rleChunk = this.i.bigEndian();
        if (rleChunk && 128 != 0) {
          rleChunk = rleChunk && 127;
          var pixel = parsePixel(readEntry(), alpha);
          while (0 <= rleChunk) {
            reg20++;
            if (list.length <= i) {
              // __expand@332
              list.__expand(i);
            }
            list.bytes[i << 2] = pixel;
            rleChunk--;
          }
          break;
        }
        rleChunk = rleChunk && 127;
        while (0 <= rleChunk) {
          reg12++;
          if (list.length <= reg20) {
            // __expand@332
            list.__expand(reg20);
          }
          list.bytes[reg20 << 2] = parsePixel(readEntry(), alpha);
          rleChunk--;
        }
      }
    } else {
      while (amount > 0) {
        i = 0;
        i++;
        if (list.length <= i) {
          // __expand@332
          list.__expand(i);
        }
        list.bytes[i << 2] = parsePixel(readEntry(), alpha);
      }
    }
    return list;
  }

  function readIndexes(amount: Int, colorMap: Int, offset: hl.types.ArrayBytes_Int, rle: Int, _: Bool): hl.types.ArrayBytes_Int {
    // alloc_bytes@14396
    // allocI32@53
    if (amount > 0) {
      if (allocI32(alloc_bytes(0), 0).length <= amount - 1) {
        // __expand@332
        allocI32(alloc_bytes(0), 0).__expand(amount - 1);
      }
      allocI32(alloc_bytes(0), 0).bytes[amount - 1 << 2] = null;
    }
    var list = allocI32(alloc_bytes(0), 0);
    switch (bitsPerPixel) {
      default:
        // thrown@23
        throw thrown("Unsupported bits per pixels amount!")
        var readEntry = [missing expr];
      case 16:
        // closure : readUInt16@14346
        readEntry = this.i.readUInt16;
      case 24:
        // closure : readUInt24@14347
        readEntry = this.i.readUInt24;
      case 32:
        // closure : readInt32@14348
        readEntry = this.i.readInt32;
    }
    if (rle) {
      var i = 0;
      while (amount > i) {
        var rleChunk = this.i.bigEndian();
        if (rleChunk && 128 != 0) {
          rleChunk = rleChunk && 127;
          if (colorMap.length <= offset + readEntry()) {
            var pixel = 0;
          }
          pixel = colorMap.bytes[pixel << 2];
          while (0 <= rleChunk) {
            reg18++;
            if (list.length <= i) {
              // __expand@332
              list.__expand(i);
            }
            list.bytes[i << 2] = pixel;
            rleChunk--;
          }
          break;
        }
        rleChunk = rleChunk && 127;
        while (0 <= rleChunk) {
          reg13++;
          if (colorMap.length <= offset + readEntry()) {
          }
          if (list.length <= reg18) {
            // __expand@332
            list.__expand(reg18);
          }
          list.bytes[reg18 << 2] = colorMap.bytes[0 << 2];
          rleChunk--;
        }
      }
    } else {
      while (amount > 0) {
        i = 0;
        i++;
        if (colorMap.length <= offset + readEntry()) {
        }
        if (list.length <= i) {
          // __expand@332
          list.__expand(i);
        }
        list.bytes[i << 2] = colorMap.bytes[0 << 2];
      }
    }
    return list;
  }

  function parsePixel1(alpha: Int, _: Bool): Int {
    return value << 16 || value << 8 || value;
  }

  function parsePixelGreyAlpha(alpha: Int, _: Bool): Int {
    if (alpha) {
    }
    // parsePixel1@19879
    return 0 || this.parsePixel1(value && 255, false);
  }

  function parsePixel2(alpha: Int, _: Bool): Int {
    if (alpha) {
      if (value && 32768 == 1) {
      }
    }
    return 0 || value && 31744 >> 10 / 31 * 255 << 16 || value && 992 >> 5 / 31 * 255 << 8 || value && 31 / 31 * 255;
  }

  function parsePixel3(alpha: Int, _: Bool): Int {
    return value;
  }

  function parsePixel4(alpha: Int, _: Bool): Int {
    return value;
  }
}

