// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd._Pixels.PixelsFloatRGBA_Impl_ {

  static function setPixelF(this: hxd.Pixels, x: Int, y: Int, v: h3d.Vector4Impl) {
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

  static function getPixelF(this: hxd.Pixels, x: Int, y: Int, v: h3d.Vector4Impl): h3d.Vector4Impl {
    if (v == null) {
      v = new h3d.Vector4Impl@323(0, 0, 0, 1);
    }
    var pix = x + y * this.width << 4 + this.offset;
    return v;
  }

  static function fromPixels(p: hxd.Pixels): hxd.Pixels {
    // convert@2911
    p.convert([unknown enum variant]);
    return p;
  }
}

