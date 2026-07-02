// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.res.ImageInfo {
  var width: Int;
  var height: Int;
  var mipLevels: Int;
  var mipOffset: Int;
  var layerCount: Int;
  var flags: Int;
  var dataFormat: Int;
  var pixelFormat: other;

  static function __constructor__(_: hxd.res.ImageInfo) {
    this.layerCount = 1;
    this.mipOffset = 0;
    this.mipLevels = 1;
    this.height = 0;
    this.width = 0;
    this.flags = 0;
  }
}

