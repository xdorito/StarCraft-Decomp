// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fmt.bfnt.$Reader extends hl.Class {

  dynamic function parse(resolveTile: Function): h2d.Font {
    // read@36403
    return new hxd.fmt.bfnt.Reader@30647(new haxe.io.BytesInput@10629(bytes, null, null)).read(resolveTile);
  }

  dynamic function __constructor__(_: haxe.io.Input) {
    this.i = i;
  }
}

class hxd.fmt.bfnt.Reader {
  var i: haxe.io.Input;

  static function parse(bytes: haxe.io.Bytes, resolveTile: Function): h2d.Font {
    // read@36403
    return new hxd.fmt.bfnt.Reader@30647(new haxe.io.BytesInput@10629(bytes, null, null)).read(resolveTile);
  }

  static function __constructor__(i: hxd.fmt.bfnt.Reader, _: haxe.io.Input) {
    this.i = i;
  }

  function read(_: Function): h2d.Font {
    // readString@14349
    if (this.i.readString(4, null) == "BFNT") {
    }
    if (this.i.bigEndian() != 0) {
      // thrown@23
      throw thrown("Not a BFNT file!")
    }
    var font = null;
    var ver = this.i.bigEndian();
    if (ver == 1) {
      font = new h2d.Font@1109("Not a BFNT file!", 0, null);
      // readUInt16@14346
      // readString@14349
      font.tilePath = this.i.readString(this.i.readUInt16(), null);
      var tile = resolveTile(font.tilePath);
      font.tile = tile;
      // readInt16@14345
      font.lineHeight = this.i.readInt16();
      // readInt16@14345
      font.baseLine = this.i.readInt16();
      // readInt32@14348
      var defaultChar = this.i.readInt32();
      while (true) {
        // readInt32@14348
        var id = this.i.readInt32();
        if (id == 0) {
          break;
        }
        // readUInt16@14346
        // readUInt16@14346
        // readUInt16@14346
        // readUInt16@14346
        // readInt16@14345
        // readInt16@14345
        // sub@8464
        var t = sub(tile, this.i.readUInt16(), this.i.readUInt16(), this.i.readUInt16(), this.i.readUInt16(), this.i.readInt16(), this.i.readInt16());
        var glyph = new h2d.FontChar@1112(t, this.i.readInt16());
        // set@2579
        font.glyphs.set(id, glyph);
        if (id == defaultChar) {
          font.defaultChar = glyph;
        }
        while (true) {
          // readInt32@14348
          var prevChar = this.i.readInt32();
          if (prevChar == 0) {
            break;
          }
          // readInt16@14345
          // addKerning@8452
          glyph.addKerning(prevChar, this.i.readInt16());
        }
      }
    } else {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Unknown BFNT version: " + ver)
    }
    return font;
  }
}

