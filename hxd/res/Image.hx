// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class hxd.res.Image>

class hxd.res.$ImageInfo extends hl.Class {

  dynamic function __constructor__() {
    this.layerCount = 1;
    this.mipOffset = 0;
    this.mipLevels = 1;
    this.height = 0;
    this.width = 0;
    this.flags = 0;
  }
}

class hxd.res.$Image extends hl.Class {
  var DEFAULT_FILTER: other;
  var MIPMAP_MAX_SIZE: Int;
  var ENABLE_AUTO_WATCH: Bool;
  var BLACK_1x1: hxd.Pixels;
  var ASYNC_LOADER: other;
  var ASYNC_LOADER_MIPS: Int;
  var LOG_TEXTURE_LOAD: Bool;

  dynamic function __constructor__(_: hxd.fs.FileEntry) {
    this.watchRegistered = false;
    // __constructor__@4618
    __constructor__(this, entry);
  }

  dynamic function customCheckInfo() {}

  dynamic function setupTextureFlags() {}

  dynamic function getMipMapMaxSize(): Int {
    return hxd.res.$Image.MIPMAP_MAX_SIZE;
  }

  dynamic function decodeJPG(width: Int, height: Int, requestedFmt: other): hxd.Pixels {
    var outFmt = requestedFmt;
    switch (outFmt.constructorIndex) {
      default:
        outFmt = [unknown enum variant];
        var ifmt = 8;
      case 0:
        ifmt = 10;
      case 1:
        ifmt = 8;
      case 2:
        ifmt = 7;
    }
    // alloc@350
    var dst = alloc(width * height * 4);
    if (new haxe.io.BytesDataImpl@54(src.b, src.length) == null) {
    }
    if (new haxe.io.BytesDataImpl@54(dst.b, dst.length) == null) {
    }
    // jpg_decode@19849
    if (!jpg_decode(new haxe.io.BytesDataImpl@54(src.b, src.length).bytes, src.length, new haxe.io.BytesDataImpl@54(dst.b, dst.length).bytes, width, height, width * 4, ifmt, 0)) {
      return null;
    }
    var pix = new hxd.Pixels@378(width, height, dst, outFmt, null);
    return pix;
  }

  dynamic function decodePNG(width: Int, height: Int, requestedFmt: other): hxd.Pixels {
    var outFmt = requestedFmt;
    switch (outFmt.constructorIndex) {
      default:
        outFmt = [unknown enum variant];
        var ifmt = 8;
      case 0:
        ifmt = 10;
      case 1:
        ifmt = 8;
      case 2:
        ifmt = 7;
      case 18:
        ifmt = 12;
      case 19:
        ifmt = 15;
      case 20:
        ifmt = 13;
      case 21:
        ifmt = 14;
    }
    var stride = 4;
    var pxsize = 4;
    switch (outFmt.constructorIndex) {
      case 18:
        stride = 1;
        pxsize = 2;
      case 19:
        stride = 2;
        pxsize = 4;
      case 20:
        stride = 3;
        pxsize = 6;
      case 21:
        stride = 4;
        pxsize = 8;
    }
    // alloc@350
    var dst = alloc(width * height * pxsize);
    if (new haxe.io.BytesDataImpl@54(src.b, src.length) == null) {
    }
    if (new haxe.io.BytesDataImpl@54(dst.b, dst.length) == null) {
    }
    // png_decode@19850
    if (!png_decode(new haxe.io.BytesDataImpl@54(src.b, src.length).bytes, src.length, new haxe.io.BytesDataImpl@54(dst.b, dst.length).bytes, width, height, width * stride, ifmt, 0)) {
      return null;
    }
    var pix = new hxd.Pixels@378(width, height, dst, outFmt, null);
    return pix;
  }
}

class hxd.res._Image.$ImageFormat_Impl_ extends hl.Class {
  var Jpg: Int;
  var Png: Int;
  var Gif: Int;
  var Tga: Int;
  var Dds: Int;
  var Raw: Int;
  var Hdr: Int;

  dynamic function get_useLoadBitmap(): Bool {
    return false;
  }

  dynamic function toInt(): Int {
    return this;
  }

  dynamic function getName(): <none> {
    switch (this) {
      case 0:
        return "JPG";
        return "PNG";
        return "GIF";
        return "TGA";
        return "DDS";
        return "RAW";
        return "HDR";
    }
    return null;
  }
}

static function <none>(_: other) {
  // loadTexture@7801
  reg0.1.loadTexture(null);
}

static function <none>(_: other) {
  // loadTexture@7801
  reg0.1.loadTexture(null);
}

static function <none>(_: other) {
  // loadTexture@7801
  reg0.1.loadTexture(null);
}

static function <none>(_: other) {
  if (!reg0.1.enableAsyncLoading) {
  }
  if (reg0.1.tex.flags && 4096 != 0) {
    if (reg0.0 == null) {
      if (hxd.res.$Image.ASYNC_LOADER != null) {
        if (hxd.res.$Image.ASYNC_LOADER.isSupported(reg0.1)) {
          if (reg0.1.tex.height > reg0.1.tex.width) {
          }
          // get_mipLevels@2595
          var mipSize = reg0.1.tex.width >> reg0.1.tex.get_mipLevels() - 1;
          if (hxd.res.$Image.ASYNC_LOADER_MIPS > 0) {
            // get_mipLevels@2595
            if (reg0.1.tex.get_mipLevels() > 1) {
              if (reg0.1.inf.layerCount == 1) {
              }
            }
          }
          if (reg0.1.inf.dataFormat == 4) {
            var pos = 128;
            if (reg0.1.inf.flags && 2 != 0) {
              pos = pos + 20;
            }
            while (reg0.1.inf.mipOffset > 0) {
              var mip = 0;
              mip++;
              var w = reg0.1.inf.width << reg0.1.inf.mipOffset >> mip;
              var h = reg0.1.inf.height << reg0.1.inf.mipOffset >> mip;
              // calcDataSize@2925
              var size = calcDataSize(w, h, reg0.1.inf.pixelFormat);
              pos = pos + size;
            }
            var mipDataSize = 0;
            // get_mipLevels@2595
            var startMip = reg0.1.tex.get_mipLevels() - hxd.res.$Image.ASYNC_LOADER_MIPS;
            if (0 > startMip) {
              startMip = 0;
            }
            // get_mipLevels@2595
            while (reg0.1.tex.get_mipLevels() > 0) {
              mip = 0;
              mip++;
              w = reg0.1.inf.width >> mip;
              h = reg0.1.inf.height >> mip;
              if (w == 0) {
                w = 1;
              }
              if (h == 0) {
                h = 1;
              }
              // calcDataSize@2925
              size = calcDataSize(w, h, reg0.1.inf.pixelFormat);
              if (startMip <= mip) {
                mipDataSize = mipDataSize + size;
              }
              pos = pos + size;
            }
            // fetchBytes@3416
            var bytes = reg0.1.entry.fetchBytes(pos - mipDataSize, mipDataSize);
            var pix = new hxd.Pixels@378(0, 0, bytes, reg0.1.inf.pixelFormat, null);
            while (0 - startMip > 0) {
              var k = 0;
              k++;
              mip = startMip + k;
              w = reg0.1.inf.width >> mip;
              h = reg0.1.inf.height >> mip;
              if (w == 0) {
                w = 1;
              }
              if (h == 0) {
                h = 1;
              }
            }
            if (startMip == 0) {
              // closure : <none>@19888
              return;
            }
            if (reg0.1.tex.flags && 512 != 0) {
            }
          }
          // closure : <none>@19889
          return;
        }
      }
    }
  }
  var t0 = sys_time();
  if (reg0.1.inf.dataFormat == 4) {
    pos = 128;
    if (reg0.1.inf.flags && 2 != 0) {
      pos = pos + 20;
    }
    while (reg0.1.tex.t() > 0) {
      var layer = 0;
      layer++;
      while (reg0.1.inf.mipOffset > 0) {
        mip = 0;
        mip++;
        w = reg0.1.inf.width << reg0.1.inf.mipOffset >> mip;
        h = reg0.1.inf.height << reg0.1.inf.mipOffset >> mip;
        pos = pos + reg0.1.inf.mipOffset;
      }
      while (reg0.1.inf.mipLevels > 0) {
        mip = 0;
        mip++;
        w = reg0.1.inf.width >> mip;
        h = reg0.1.inf.height >> mip;
        if (w == 0) {
          w = 1;
        }
        if (h == 0) {
          h = 1;
        }
        if (reg0.0 == null) {
        }
        bytes = reg0.0;
        if (reg0.0 == null) {
        }
        pos = reg22 + h;
      }
    }
  } else {
    while (reg0.1.tex.t() > 0) {
      layer = 0;
      layer++;
      while (reg0.1.inf.mipLevels > 0) {
        mip = 0;
        mip++;
      }
    }
  }
  if (hxd.res.$Image.LOG_TEXTURE_LOAD) {
    if (reg0.0 == null) {
      var time = sys_time() - t0 * 1000;
      if (reg0.1.inf.pixelFormat.constructorIndex == 22) {
        var fmtStr = "DXT";
      }
    }
  }
  // closure : <none>@19891
  if (hxd.res.$Image.ENABLE_AUTO_WATCH) {
    if (!reg0.1.watchRegistered) {
      // closure : watchCallb@7799
    }
  }
}

static function <none>(_: hxd.res.Image) {
  // loadTexture@7801
  reg0.loadTexture(null);
}

