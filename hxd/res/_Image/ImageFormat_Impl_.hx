// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.res._Image.ImageFormat_Impl_ {
  static var Jpg: Int;
  static var Png: Int;
  static var Gif: Int;
  static var Tga: Int;
  static var Dds: Int;
  static var Raw: Int;
  static var Hdr: Int;

  static function get_useLoadBitmap(this: Int): Bool {
    return false;
  }

  static function toInt(this: Int): Int {
    return this;
  }

  static function getName(this: Int): <none> {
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

