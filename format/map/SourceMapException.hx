// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class format.map.$SourceMapException extends hl.Class {

  dynamic function __constructor__(previous: <none>, native: haxe.Exception, _: Dynamic) {
    // __constructor__@2494
    __constructor__(this, message, previous, native);
    this.__skipStack++;
    this.__skipStack = this.__skipStack;
  }
}

class format.map.SourceMapException extends haxe.Exception {

  static function __constructor__(message: format.map.SourceMapException, previous: <none>, native: haxe.Exception, _: Dynamic) {
    // __constructor__@2494
    __constructor__(this, message, previous, native);
    this.__skipStack++;
    this.__skipStack = this.__skipStack;
  }
}

