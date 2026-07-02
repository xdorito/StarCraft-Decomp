// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fmt.bfnt.$Writer extends hl.Class {
  var VERSION: Int;

  dynamic function __constructor__(_: haxe.io.Output) {
    this.out = out;
  }
}

class hxd.fmt.bfnt.Writer {
  var out: haxe.io.Output;
  static var VERSION: Int;

  static function __constructor__(out: hxd.fmt.bfnt.Writer, _: haxe.io.Output) {
    this.out = out;
  }

  function write(_: h2d.Font) {
    // writeString@476
    this.out.writeString("BFNT", null);
    this.out.bigEndian(0);
    this.out.bigEndian(1);
    if (font.name == null) {
    }
    // ofString@368
    if (ofString("", null).length > 65535) {
      // thrown@23
      throw thrown("Invalid string: Size over 0xFFFF")
    }
    // writeUInt16@471
    this.out.writeUInt16(ofString("", null).length);
    // write@466
    this.out.write(ofString("", null));
    // writeInt16@470
    this.out.writeInt16(font.size);
    if (font.tilePath == null) {
    }
    // ofString@368
    if (ofString("", null).length > 65535) {
      // thrown@23
      throw thrown("Invalid string: Size over 0xFFFF")
    }
    // writeUInt16@471
    this.out.writeUInt16(ofString("", null).length);
    // write@466
    this.out.write(ofString("", null));
    // writeInt16@470
    this.out.writeInt16(font.lineHeight);
    // writeInt16@470
    this.out.writeInt16(font.baseLine);
    if (font.defaultChar != font.nullChar) {
      var found = false;
      // keys@2583
      var k = font.glyphs.keys();
      while (k.hasNext()) {
        k = k.next();
        // get@2580
        if (font.glyphs.get(k) == font.defaultChar) {
          // writeInt32@473
          this.out.writeInt32(k);
          found = true;
          break;
        }
      }
      if (!found) {
        // writeInt32@473
        this.out.writeInt32(0);
      }
    } else {
      // writeInt32@473
      this.out.writeInt32(0);
    }
    // keys@2583
    var id = font.glyphs.keys();
    while (id.hasNext()) {
      id = id.next();
      if (id == 0) {
        continue;
      }
      // get@2580
      var glyph = font.glyphs.get(id);
      var t = glyph.t;
      // writeInt32@473
      this.out.writeInt32(id);
      // writeUInt16@471
      this.out.writeUInt16(t.x);
      // writeUInt16@471
      this.out.writeUInt16(t.y);
      // writeUInt16@471
      this.out.writeUInt16(t.width);
      // writeUInt16@471
      this.out.writeUInt16(t.height);
      // writeInt16@470
      this.out.writeInt16(t.dx);
      // writeInt16@470
      this.out.writeInt16(t.dy);
      // writeInt16@470
      this.out.writeInt16(glyph.width);
      var kern = glyph.kerning;
      while (kern != null) {
        if (kern.prevChar != 0) {
          // writeInt32@473
          this.out.writeInt32(kern.prevChar);
          // writeInt16@470
          this.out.writeInt16(kern.offset);
        }
        kern = kern.next;
      }
      // writeInt32@473
      this.out.writeInt32(0);
    }
    // writeInt32@473
    this.out.writeInt32(0);
  }

  function writeString(_: <none>) {
    if (s == null) {
      s = "";
    }
    // ofString@368
    var bytes = ofString(s, null);
    if (bytes.length > 65535) {
      // thrown@23
      throw thrown("Invalid string: Size over 0xFFFF")
    }
    // writeUInt16@471
    this.out.writeUInt16(bytes.length);
    // write@466
    this.out.write(bytes);
  }
}

