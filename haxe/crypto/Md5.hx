// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.crypto.$Md5 extends hl.Class {

  dynamic function make(): haxe.io.Bytes {
    // alloc@350
    var out = alloc(16);
    // digest@497
    digest(out.b, b.b, b.length, 0);
    return out;
  }

  dynamic function encode(): <none> {
    // alloc@350
    var out = alloc(16);
    // digest@497
    digest(out.b, s.bytes, s.length, 256);
    // toHex@366
    return out.toHex();
  }
}

class haxe.crypto.Md5 {

  static function make(b: haxe.io.Bytes): haxe.io.Bytes {
    // alloc@350
    var out = alloc(16);
    // digest@497
    digest(out.b, b.b, b.length, 0);
    return out;
  }

  static function encode(s: <none>): <none> {
    // alloc@350
    var out = alloc(16);
    // digest@497
    digest(out.b, s.bytes, s.length, 256);
    // toHex@366
    return out.toHex();
  }
}

