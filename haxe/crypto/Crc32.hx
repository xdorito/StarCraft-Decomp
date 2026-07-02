// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.crypto.$Crc32 extends hl.Class {

  dynamic function make(): Int {
    var c.crc = -1;
    while (data.length > 0) {
      reg8++;
      c.crc = c.crc >> 8 ^ reg9 >> 1 ^ -reg9 >> 1 ^ -reg9 >> 1 ^ -reg9 >> 1 ^ -reg9 >> 1 ^ -reg9 >> 1 ^ -reg9 >> 1 ^ -c.crc ^ [missing expr] && 255 >> 1 ^ -c.crc ^ [missing expr] && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
    }
    return c.crc ^ -1;
  }
}

class haxe.crypto.Crc32 {

  static function make(data: haxe.io.Bytes): Int {
    var c.crc = -1;
    while (data.length > 0) {
      reg8++;
      c.crc = c.crc >> 8 ^ reg9 >> 1 ^ -reg9 >> 1 ^ -reg9 >> 1 ^ -reg9 >> 1 ^ -reg9 >> 1 ^ -reg9 >> 1 ^ -reg9 >> 1 ^ -c.crc ^ [missing expr] && 255 >> 1 ^ -c.crc ^ [missing expr] && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
    }
    return c.crc ^ -1;
  }
}

