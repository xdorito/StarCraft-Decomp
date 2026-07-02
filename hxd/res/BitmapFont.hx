// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.res.$BitmapFont extends hl.Class {

  dynamic function __constructor__(_: hxd.fs.FileEntry) {
    // __constructor__@4618
    __constructor__(this, entry);
    this.loader = hxd.res.$Loader.currentInstance;
  }
}

class hxd.res.BitmapFont extends hxd.res.Resource {
  var loader: hxd.res.Loader;
  var font: h2d.Font;
  var sdfFonts: hl.types.ArrayObj;

  static function __constructor__(entry: hxd.res.BitmapFont, _: hxd.fs.FileEntry) {
    // __constructor__@4618
    __constructor__(this, entry);
    this.loader = hxd.res.$Loader.currentInstance;
  }

  function toFont(): h2d.Font {
    if (this.font == null) {
      // closure : resolveTile@18294
      // parse@20500
      this.font = parse(this.entry.name(), this.entry.<field10>(), this.resolveTile);
    }
    return this.font;
  }

  function toSdfFont(channel: other, alphaCutoff: other, smoothing: other, _: other): h2d.Font {
    channel = if (channel == null) {
      0;
    } else {
      channel;
    };
    alphaCutoff = if (alphaCutoff == null) {
      0.5;
    } else {
      alphaCutoff;
    };
    smoothing = if (smoothing == null) {
      -1;
    } else {
      smoothing;
    };
    if (this.sdfFonts == null) {
      this.sdfFonts = new hl.types.ArrayObj@45();
    }
    if (size == null) {
      // toFont@18292
      size = this.toFont().size;
    }
    while (this.sdfFonts.length > 0) {
      if (this.sdfFonts.length <= 0) {
        var font = null;
      }
      font = this.sdfFonts.array[0];
      0++;
      if (font.type.constructorIndex == 1) {
        var fchannel = font.type.0;
        var falphaCutoff = font.type.1;
        var fsmoothing = font.type.2;
        if (size != null) {
          if (size == font.size) {
            if (fchannel == channel) {
              if (falphaCutoff == alphaCutoff) {
                if (fsmoothing == smoothing) {
                  return font;
                }
              }
            }
          }
        }
      }
    }
    // closure : resolveSdfTile@18293
    // parse@20500
    font = parse(this.entry.name(), this.entry.<field10>(), this.resolveSdfTile);
    font.type = SignedDistanceField(channel, alphaCutoff, smoothing);
    // resizeTo@8448
    font.resizeTo(size);
    // push@64
    return font;
  }

  function resolveSdfTile(_: <none>): h2d.Tile {
    // load@11797
    // toTexture@11785
    var tex = this.loader.load(path).toTexture();
    // set_filter@2623
    // fromTexture@8488
    return fromTexture(tex);
  }

  function resolveTile(_: <none>): h2d.Tile {
    // load@11797
    // toTile@11786
    return this.loader.load(path).toTile();
  }
}

