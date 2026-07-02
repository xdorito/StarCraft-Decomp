// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.macro.Error extends haxe.Exception {

  static function __constructor__(message: haxe.macro.Error, pos: <none>, previous: other, _: haxe.Exception) {
    // __constructor__@2494
    __constructor__(this, message, previous, null);
    this["pos"] = pos;
    this.__skipStack++;
    this.__skipStack = this.__skipStack;
  }
}

