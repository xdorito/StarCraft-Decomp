// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.$Pixels extends hl.Class {

  dynamic function toRGB565(): Int {
    var r = color >> 16 && 255;
    var g = color >> 8 && 255;
    var b = color && 255;
    return r >> 3 << 11 || g >> 2 << 5 || b >> 3;
  }

  dynamic function getChannelOffset(channel: Int): Int {
    switch (format.constructorIndex) {
      case 0:
        // alloc_bytes@14396
        alloc_bytes(16)[0 << 2] = 1;
        0++;
        alloc_bytes(16)[0 << 2] = 2;
        0++;
        alloc_bytes(16)[0 << 2] = 3;
        0++;
        alloc_bytes(16)[0 << 2] = 0;
        0++;
        // allocI32@53
        if (allocI32(alloc_bytes(16), 4).length <= channel) {
        }
        return allocI32(alloc_bytes(16), 4).bytes[channel << 2];
        // alloc_bytes@14396
        alloc_bytes(16)[0 << 2] = 2;
        0++;
        alloc_bytes(16)[0 << 2] = 1;
        0++;
        alloc_bytes(16)[0 << 2] = 0;
        0++;
        alloc_bytes(16)[0 << 2] = 3;
        0++;
        // allocI32@53
        if (allocI32(alloc_bytes(16), 4).length <= channel) {
        }
        return allocI32(alloc_bytes(16), 4).bytes[channel << 2];
        return channel * 4;
        // calcStride@2926
        var p = calcStride(1, format);
        // alloc_bytes@14396
        alloc_bytes(16)[0 << 2] = 0;
        0++;
        alloc_bytes(16)[0 << 2] = p;
        0++;
        alloc_bytes(16)[0 << 2] = -1;
        0++;
        alloc_bytes(16)[0 << 2] = -1;
        0++;
        // allocI32@53
        if (allocI32(alloc_bytes(16), 4).length <= channel) {
        }
        return allocI32(alloc_bytes(16), 4).bytes[channel << 2];
        return channel;
        // thrown@23
        throw thrown("Bit packed format")
        if (channel == 0) {
          return 0;
        }
        return -1;
        // calcStride@2926
        p = calcStride(1, format);
        // alloc_bytes@14396
        alloc_bytes(16)[0 << 2] = 0;
        0++;
        alloc_bytes(16)[0 << 2] = p;
        0++;
        alloc_bytes(16)[0 << 2] = p << 1;
        0++;
        alloc_bytes(16)[0 << 2] = -1;
        0++;
        // allocI32@53
        if (allocI32(alloc_bytes(16), 4).length <= channel) {
        }
        return allocI32(alloc_bytes(16), 4).bytes[channel << 2];
        return channel * 2;
        // thrown@23
        throw thrown("Not supported")
        // thrown@23
        throw thrown("Not supported")
    }
    return 0;
  }

  dynamic function calcDataSize(height: Int, format: other): Int {
    if (format.constructorIndex == 22) {
      // calcStride@2926
      return height + 3 >> 2 << 2 * calcStride(width, format);
    }
    // calcStride@2926
    return height * calcStride(width, format);
  }

  dynamic function switchEndian(): Int {
    return v >> 24 || v >> 8 && 65280 || v << 8 && 16711680 || v << 24;
  }

  dynamic function __constructor__(height: Int, bytes: Int, format: haxe.io.Bytes, offset: other, _: other) {
    offset = if (offset == null) {
      0;
    } else {
      offset;
    };
    this.width = width;
    this.height = height;
    this.bytes = bytes;
    // set_innerFormat@2901
    this.offset = offset;
    this.flags = 0;
  }

  dynamic function toDDSLayers(isCubeMap: other): haxe.io.Bytes {
    isCubeMap = if (isCubeMap == null) {
      false;
    } else {
      isCubeMap;
    };
    if (pixels.length == 0) {
      // thrown@23
      throw thrown("Must contain at least one image")
    }
    var ref = if (pixels.length <= 0) {
      null;
    } else {
      pixels.array[0];
    };
    var fmt = ref.innerFormat;
    // alloc_array@333
    // <none>@334
    var levels = <none>(alloc_array([missing expr], 0));
    var outSize = 0;
    while (pixels.length > 0) {
      if (pixels.length <= 0) {
        var p = null;
      }
      p = pixels.array[0];
      0++;
      // type_enum_eq@16377
      if (!type_enum_eq(p.innerFormat, fmt)) {
        // thrown@23
        throw thrown("All images must be of the same pixel format")
      }
      outSize = outSize + p.dataSize;
      var found = false;
      while (levels.length > 0) {
        if (levels.length <= 0) {
          var sz = null;
        }
        sz = levels.array[0];
        0++;
        if (sz.length <= 0) {
        }
        if (sz.array[0].width == p.width) {
          if (sz.length <= 0) {
          }
          if (sz.array[0].height == p.height) {
            // push@64
            found = true;
            break;
          }
        }
      }
      if (!found) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = p;
        // <none>@334
        // push@64
      }
    }
    // closure : <none>@19840
    if ((a1: hl.types.ArrayObj, a2: hl.types.ArrayObj) -> {
      if (a2.length <= 0) {
      }
      if (a2.length <= 0) {
      }
      if (a1.length <= 0) {
      }
      if (a1.length <= 0) {
      }
      return a2.array[0].width * a2.array[0].height - a1.array[0].width * a1.array[0].height;
    } == null) {
    } else {
      // closure : <none>@19841
    }
    // sort@68
    levels.sort((a1: hl.types.ArrayObj, a2: hl.types.ArrayObj) -> {
      if (a2.length <= 0) {
      }
      if (a2.length <= 0) {
      }
      if (a1.length <= 0) {
      }
      if (a1.length <= 0) {
      }
      return a2.array[0].width * a2.array[0].height - a1.array[0].width * a1.array[0].height;
    }.<none>);
    if (levels.length <= 0) {
    }
    var layerCount = levels.array[0].length;
    if (levels.length <= 0) {
    }
    if (levels.array[0].length <= 0) {
    }
    var width = levels.array[0].array[0].width;
    if (levels.length <= 0) {
    }
    if (levels.array[0].length <= 0) {
    }
    var height = levels.array[0].array[0].height;
    while (levels.length > 1) {
      var i = 1;
      i++;
      if (levels.length <= i) {
        var level = null;
      }
      level = levels.array[i];
      if (level.length != layerCount) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid number of mipmaps at level " + i + ": " + level.length + " should be " + layerCount)
      }
      var w = width >> reg29;
      if (w == 0) {
        w = 1;
      }
      var h = height >> reg29;
      if (h == 0) {
        h = 1;
      }
      if (level.length <= 0) {
      }
      var lw = level.array[0].width;
      if (level.length <= 0) {
      }
      var lh = level.array[0].height;
      if (lw == w) {
      }
      if (lh != h) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Invalid mip level size " + reg29 + ": " + lw + "x" + lh + " should be " + w + "x" + h)
      }
    }
    outSize = outSize + 128;
    if (reg29 > 1) {
    }
    var dx10h = if (!isCubeMap) {
      true;
    } else {
      false;
    };
    if (dx10h) {
      outSize = outSize + 20;
    }
    // alloc@350
    var ddsOut = alloc(outSize);
    var outPos = 0;
    // setInt32@363
    ddsOut.setInt32(outPos, 542327876);
    outPos = outPos + 4;
    // setInt32@363
    ddsOut.setInt32(outPos, 124);
    outPos = outPos + 4;
    // setInt32@363
    ddsOut.setInt32(outPos, 135183);
    outPos = outPos + 4;
    // setInt32@363
    ddsOut.setInt32(outPos, height);
    outPos = outPos + 4;
    // setInt32@363
    ddsOut.setInt32(outPos, width);
    outPos = outPos + 4;
    // setInt32@363
    ddsOut.setInt32(outPos, ref.stride);
    outPos = outPos + 4;
    // setInt32@363
    ddsOut.setInt32(outPos, 1);
    outPos = outPos + 4;
    // setInt32@363
    ddsOut.setInt32(outPos, levels.length);
    outPos = outPos + 4;
    // setInt32@363
    ddsOut.setInt32(outPos, 0);
    outPos = outPos + 4;
    // setInt32@363
    ddsOut.setInt32(outPos, 0);
    outPos = outPos + 4;
    // setInt32@363
    ddsOut.setInt32(outPos, 0);
    outPos = outPos + 4;
    // setInt32@363
    ddsOut.setInt32(outPos, 0);
    outPos = outPos + 4;
    // setInt32@363
    ddsOut.setInt32(outPos, 0);
    outPos = outPos + 4;
    // setInt32@363
    ddsOut.setInt32(outPos, 0);
    outPos = outPos + 4;
    // setInt32@363
    ddsOut.setInt32(outPos, 0);
    outPos = outPos + 4;
    // setInt32@363
    ddsOut.setInt32(outPos, 0);
    outPos = outPos + 4;
    // setInt32@363
    ddsOut.setInt32(outPos, 0);
    outPos = outPos + 4;
    // setInt32@363
    ddsOut.setInt32(outPos, 0);
    outPos = outPos + 4;
    // setInt32@363
    ddsOut.setInt32(outPos, 0);
    outPos = outPos + 4;
    // setInt32@363
    ddsOut.setInt32(outPos, 32);
    outPos = outPos + 4;
    if (dx10h) {
      // setInt32@363
      ddsOut.setInt32(outPos, 4);
      outPos = outPos + 4;
      // setInt32@363
      ddsOut.setInt32(outPos, 808540228);
      outPos = outPos + 4;
      // setInt32@363
      ddsOut.setInt32(outPos, 0);
      outPos = outPos + 4;
      // setInt32@363
      ddsOut.setInt32(outPos, 0);
      outPos = outPos + 4;
      // setInt32@363
      ddsOut.setInt32(outPos, 0);
      outPos = outPos + 4;
      // setInt32@363
      ddsOut.setInt32(outPos, 0);
      outPos = outPos + 4;
      // setInt32@363
      ddsOut.setInt32(outPos, 0);
      outPos = outPos + 4;
    } else {
      switch (fmt.constructorIndex) {
        default:
          // setInt32@363
          ddsOut.setInt32(outPos, 4);
          outPos = outPos + 4;
          switch (fmt.constructorIndex) {
            default:
              // string@388
              // __add__@21
              // thrown@23
              throw thrown("Unsupported format " + string(fmt))
            case 4:
            case 6:
            case 7:
            case 9:
            case 10:
            case 21:
          }
          // setInt32@363
          ddsOut.setInt32(outPos, 36);
          outPos = outPos + 4;
          // setInt32@363
          ddsOut.setInt32(outPos, 0);
          outPos = outPos + 4;
          // setInt32@363
          ddsOut.setInt32(outPos, 0);
          outPos = outPos + 4;
          // setInt32@363
          ddsOut.setInt32(outPos, 0);
          outPos = outPos + 4;
          // setInt32@363
          ddsOut.setInt32(outPos, 0);
          outPos = outPos + 4;
          // setInt32@363
          ddsOut.setInt32(outPos, 0);
          outPos = outPos + 4;
        case 0:
          // setInt32@363
          ddsOut.setInt32(outPos, 65);
          outPos = outPos + 4;
          // setInt32@363
          ddsOut.setInt32(outPos, 0);
          outPos = outPos + 4;
          // setInt32@363
          ddsOut.setInt32(outPos, 32);
          outPos = outPos + 4;
          // getChannelOffset@2928
          // setInt32@363
          ddsOut.setInt32(outPos, 255 << getChannelOffset(fmt, 0) * 8);
          outPos = outPos + 4;
          // getChannelOffset@2928
          // setInt32@363
          ddsOut.setInt32(outPos, 255 << getChannelOffset(fmt, 1) * 8);
          outPos = outPos + 4;
          // getChannelOffset@2928
          // setInt32@363
          ddsOut.setInt32(outPos, 255 << getChannelOffset(fmt, 2) * 8);
          outPos = outPos + 4;
          // getChannelOffset@2928
          // setInt32@363
          ddsOut.setInt32(outPos, 255 << getChannelOffset(fmt, 3) * 8);
          outPos = outPos + 4;
      }
    }
    if (dx10h) {
    } else {
      if (pixels.length == 1) {
      }
      if (levels.length == 1) {
      }
    }
    // setInt32@363
    ddsOut.setInt32(outPos, 8 || 4096 || 4194304);
    outPos = outPos + 4;
    if (reg29 > 1) {
    }
    if (reg29 > 2) {
    }
    if (reg29 > 3) {
    }
    if (reg29 > 4) {
    }
    if (reg29 > 5) {
    }
    var cubebits = 1536 || 0 || 0 || 0 || 0 || 0;
    if (isCubeMap) {
    }
    // setInt32@363
    ddsOut.setInt32(outPos, 0);
    outPos = outPos + 4;
    // setInt32@363
    ddsOut.setInt32(outPos, 0);
    outPos = outPos + 4;
    // setInt32@363
    ddsOut.setInt32(outPos, 0);
    outPos = outPos + 4;
    // setInt32@363
    ddsOut.setInt32(outPos, 0);
    outPos = outPos + 4;
    if (dx10h) {
      switch (fmt.constructorIndex) {
        default:
          // string@388
          // __add__@21
          // thrown@23
          throw thrown("Unsupported DXT10 format " + string(fmt))
          // setInt32@363
          ddsOut.setInt32(outPos, 28);
          outPos = outPos + 4;
        case 22:
          var n = fmt.0;
          switch (n) {
            default:
              // string@388
              // __add__@21
              // thrown@23
              throw thrown("Unnsupported format " + string(fmt))
            case 2:
            case 3:
            case 7:
          }
          // setInt32@363
          ddsOut.setInt32(outPos, 98);
          outPos = outPos + 4;
      }
      // setInt32@363
      ddsOut.setInt32(outPos, 3);
      outPos = outPos + 4;
      // setInt32@363
      ddsOut.setInt32(outPos, 0);
      outPos = outPos + 4;
      // setInt32@363
      ddsOut.setInt32(outPos, reg29);
      outPos = outPos + 4;
      // setInt32@363
      ddsOut.setInt32(outPos, 0);
      outPos = outPos + 4;
    }
    while (reg29 > 0) {
      i = 0;
      i++;
      while (levels.length > 0) {
        var l = 0;
        l++;
        if (levels.length <= l) {
        }
        if (levels.array[l].length <= i) {
          p = null;
        }
        p = levels.array[l].array[i];
        // blit@353
        blit(ddsOut, outPos, p.bytes, p.offset, p.dataSize);
        outPos = outPos + p.dataSize;
      }
    }
    return ddsOut;
  }

  dynamic function isFloatFormat(): Bool {
    switch (format.constructorIndex) {
      default:
        return false;
        return true;
        return true;
        if (format.0 == 6) {
        }
        return false;
    }
  }

  dynamic function switchBR(): Int {
    return v && -16711936 || v << 16 && 16711680 || v >> 16 && 255;
  }

  dynamic function alloc(height: Int, format: other): hxd.Pixels {
    return new hxd.Pixels@378(width, height, [missing expr], format, null);
  }

  dynamic function calcStride(format: other): Int {
    switch (format.constructorIndex) {
      case 3:
      case 4:
      case 5:
      case 6:
      case 7:
      case 8:
      case 9:
      case 10:
      case 11:
      case 12:
      case 13:
      case 0:
      case 16:
      case 17:
      case 22:
        var n = format.0;
        var blocks = width + 3 >> 2;
        if (n != 1) {
        }
        if (n == 4) {
          return blocks << 1;
        }
        return blocks << 2;
      case 24:
      case 25:
      case 27:
    }
    return width * 8;
  }
}

// <failed to decompile class hxd.Pixels>

class hxd._Pixels.$PixelsARGB_Impl_ extends hl.Class {

  dynamic function getPixel(x: Int, y: Int): Int {
    // getInt32@361
    return this.bytes.getInt32(x + y * this.width << 2 + this.offset) >> 24 || this.bytes.getInt32(x + y * this.width << 2 + this.offset) >> 8 && 65280 || this.bytes.getInt32(x + y * this.width << 2 + this.offset) << 8 && 16711680 || this.bytes.getInt32(x + y * this.width << 2 + this.offset) << 24;
  }

  dynamic function setPixel(x: Int, y: Int, v: Int) {
    // setInt32@363
    this.bytes.setInt32(x + y * this.width << 2 + this.offset, v >> 24 || v >> 8 && 65280 || v << 8 && 16711680 || v << 24);
  }

  dynamic function fromPixels(): hxd.Pixels {
    // convert@2911
    p.convert([unknown enum variant]);
    return p;
  }
}

class hxd._Pixels.$PixelsFloat_Impl_ extends hl.Class {

  dynamic function setPixelF(x: Int, y: Int, v: h3d.Vector4Impl) {
    var pix = x + y * this.width << 2 + this.offset;
    // setFloat@360
    this.bytes.setFloat(pix, v.x);
  }

  dynamic function getPixelF(x: Int, y: Int, v: h3d.Vector4Impl): h3d.Vector4Impl {
    if (v == null) {
      v = new h3d.Vector4Impl@323(0, 0, 0, 1);
    }
    var pix = x + y * this.width << 2 + this.offset;
    return v;
  }

  dynamic function fromPixels(): hxd.Pixels {
    // convert@2911
    p.convert([unknown enum variant]);
    return p;
  }
}

class hxd._Pixels.$PixelsFloatRGBA_Impl_ extends hl.Class {

  dynamic function setPixelF(x: Int, y: Int, v: h3d.Vector4Impl) {
    var pix = x + y * this.width << 4 + this.offset;
    // setFloat@360
    this.bytes.setFloat(pix, v.x);
    // setFloat@360
    this.bytes.setFloat(pix + 4, v.y);
    // setFloat@360
    this.bytes.setFloat(pix + 8, v.z);
    // setFloat@360
    this.bytes.setFloat(pix + 12, v.w);
  }

  dynamic function getPixelF(x: Int, y: Int, v: h3d.Vector4Impl): h3d.Vector4Impl {
    if (v == null) {
      v = new h3d.Vector4Impl@323(0, 0, 0, 1);
    }
    var pix = x + y * this.width << 4 + this.offset;
    return v;
  }

  dynamic function fromPixels(): hxd.Pixels {
    // convert@2911
    p.convert([unknown enum variant]);
    return p;
  }
}

class hxd._Pixels.$Channel_Impl_ extends hl.Class {
  var R: Int;
  var G: Int;
  var B: Int;
  var A: Int;

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function fromInt(): Int {
    return v;
  }
}

static function <none>(a1: hl.types.ArrayObj, a2: hl.types.ArrayObj): Int {
  if (a2.length <= 0) {
  }
  if (a2.length <= 0) {
  }
  if (a1.length <= 0) {
  }
  if (a1.length <= 0) {
  }
  return a2.array[0].width * a2.array[0].height - a1.array[0].width * a1.array[0].height;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

