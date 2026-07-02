// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd._Pixels.PixelsARGB_Impl_ {

  static function getPixel(this: hxd.Pixels, x: Int, y: Int): Int {
    // getInt32@361
    return this.bytes.getInt32(x + y * this.width << 2 + this.offset) >> 24 || this.bytes.getInt32(x + y * this.width << 2 + this.offset) >> 8 && 65280 || this.bytes.getInt32(x + y * this.width << 2 + this.offset) << 8 && 16711680 || this.bytes.getInt32(x + y * this.width << 2 + this.offset) << 24;
  }

  static function setPixel(this: hxd.Pixels, x: Int, y: Int, v: Int) {
    // setInt32@363
    this.bytes.setInt32(x + y * this.width << 2 + this.offset, v >> 24 || v >> 8 && 65280 || v << 8 && 16711680 || v << 24);
  }

  static function fromPixels(p: hxd.Pixels): hxd.Pixels {
    // convert@2911
    p.convert([unknown enum variant]);
    return p;
  }
}

