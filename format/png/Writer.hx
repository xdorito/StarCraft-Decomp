// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class format.png.$Writer extends hl.Class {

  dynamic function __constructor__(_: haxe.io.Output) {
    this.o = o;
    // set_bigEndian@465
  }
}

class format.png.Writer {
  var o: haxe.io.Output;

  static function __constructor__(o: format.png.Writer, _: haxe.io.Output) {
    this.o = o;
    // set_bigEndian@465
  }

  function write(_: haxe.ds.List) {
    var b = 137;
    this.o.bigEndian(b);
    b = 80;
    this.o.bigEndian(b);
    b = 78;
    this.o.bigEndian(b);
    b = 71;
    this.o.bigEndian(b);
    b = 13;
    this.o.bigEndian(b);
    b = 10;
    this.o.bigEndian(b);
    b = 26;
    this.o.bigEndian(b);
    b = 10;
    this.o.bigEndian(b);
    while (png.h != null) {
      var c = png.h.item;
      switch (c.constructorIndex) {
        case 0:
          // alloc@350
          // writeChunk@19847
          this.writeChunk("IEND", alloc(0));
        case 1:
          var h = c.0;
          b = new haxe.io.BytesOutput@6880();
          // set_bigEndian@465
          // writeInt32@473
          b.writeInt32(h.width);
          // writeInt32@473
          b.writeInt32(h.height);
          // writeByte@16674
          b.writeByte(h.colbits);
          switch (h.color.constructorIndex) {
            case 0:
              var alpha = h.color.0;
              if (alpha) {
              }
            case 1:
              alpha = h.color.0;
              if (alpha) {
              }
            case 2:
          }
          // writeByte@16674
          b.writeByte(3);
          // writeByte@16674
          b.writeByte(0);
          // writeByte@16674
          b.writeByte(0);
          if (h.interlaced) {
          }
          // writeByte@16674
          b.writeByte(0);
          // getBytes@16676
          // writeChunk@19847
          this.writeChunk("IHDR", b.getBytes());
        case 2:
          var d = c.0;
          // writeChunk@19847
          this.writeChunk("IDAT", d);
        case 3:
          b = c.0;
          // writeChunk@19847
          this.writeChunk("PLTE", b);
        case 4:
          var id = c.0;
          var data = c.1;
          // writeChunk@19847
          this.writeChunk(id, data);
      }
    }
  }

  function writeChunk(data: <none>, _: haxe.io.Bytes) {
    // writeInt32@473
    this.o.writeInt32(data.length);
    // writeString@476
    this.o.writeString(id, null);
    // write@466
    this.o.write(data);
    var crc.crc = -1;
    // charCodeAt@3
    crc.crc = crc.crc >> 8 ^ reg7 >> 1 ^ -reg7 >> 1 ^ -reg7 >> 1 ^ -reg7 >> 1 ^ -reg7 >> 1 ^ -reg7 >> 1 ^ -reg7 >> 1 ^ -crc.crc ^ id.charCodeAt(0) && 255 >> 1 ^ -crc.crc ^ id.charCodeAt(0) && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
    // charCodeAt@3
    crc.crc = crc.crc >> 8 ^ reg7 >> 1 ^ -reg7 >> 1 ^ -reg7 >> 1 ^ -reg7 >> 1 ^ -reg7 >> 1 ^ -reg7 >> 1 ^ -reg7 >> 1 ^ -crc.crc ^ id.charCodeAt(1) && 255 >> 1 ^ -crc.crc ^ id.charCodeAt(1) && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
    // charCodeAt@3
    crc.crc = crc.crc >> 8 ^ reg7 >> 1 ^ -reg7 >> 1 ^ -reg7 >> 1 ^ -reg7 >> 1 ^ -reg7 >> 1 ^ -reg7 >> 1 ^ -reg7 >> 1 ^ -crc.crc ^ id.charCodeAt(2) && 255 >> 1 ^ -crc.crc ^ id.charCodeAt(2) && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
    // charCodeAt@3
    crc.crc = crc.crc >> 8 ^ reg7 >> 1 ^ -reg7 >> 1 ^ -reg7 >> 1 ^ -reg7 >> 1 ^ -reg7 >> 1 ^ -reg7 >> 1 ^ -reg7 >> 1 ^ -crc.crc ^ id.charCodeAt(3) && 255 >> 1 ^ -crc.crc ^ id.charCodeAt(3) && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
    while (data.length > 0) {
      reg11++;
      crc.crc = crc.crc >> 8 ^ reg14 >> 1 ^ -reg14 >> 1 ^ -reg14 >> 1 ^ -reg14 >> 1 ^ -reg14 >> 1 ^ -reg14 >> 1 ^ -reg14 >> 1 ^ -crc.crc ^ [missing expr] && 255 >> 1 ^ -crc.crc ^ [missing expr] && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
    }
    // writeInt32@473
    this.o.writeInt32(crc.crc ^ -1);
  }
}

