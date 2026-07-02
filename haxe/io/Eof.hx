// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.io.$Eof extends hl.Class {

  dynamic function __constructor__() {}
}

class haxe.io.Eof {

  static function __constructor__(_: haxe.io.Eof) {}

  function toString(): <none> {
    return "Eof";
  }

  function __string(): hl.Bytes {
    // toString@16018
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

