// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.exceptions.$NotImplementedException extends hl.Class {

  dynamic function __constructor__(previous: <none>, pos: haxe.Exception, _: other) {
    if (message == null) {
    }
    // __constructor__@2496
    __constructor__(this, "Not implemented", previous, pos);
    this.__skipStack++;
    this.__skipStack = this.__skipStack;
  }
}

class haxe.exceptions.NotImplementedException extends haxe.exceptions.PosException {

  static function __constructor__(message: haxe.exceptions.NotImplementedException, previous: <none>, pos: haxe.Exception, _: other) {
    if (message == null) {
    }
    // __constructor__@2496
    __constructor__(this, "Not implemented", previous, pos);
    this.__skipStack++;
    this.__skipStack = this.__skipStack;
  }
}

