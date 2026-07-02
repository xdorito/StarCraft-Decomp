// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.$ValueException extends hl.Class {

  dynamic function __constructor__(previous: Dynamic, native: haxe.Exception, _: Dynamic) {
    if (value == null) {
    } else {
      // string@388
    }
    // __constructor__@2494
    __constructor__(this, string(value), previous, native);
    this.value = value;
    this.__skipStack++;
    this.__skipStack = this.__skipStack;
  }
}

class haxe.ValueException extends haxe.Exception {
  var value: Dynamic;

  static function __constructor__(value: haxe.ValueException, previous: Dynamic, native: haxe.Exception, _: Dynamic) {
    if (value == null) {
    } else {
      // string@388
    }
    // __constructor__@2494
    __constructor__(this, string(value), previous, native);
    this.value = value;
    this.__skipStack++;
    this.__skipStack = this.__skipStack;
  }

  function unwrap(): Dynamic {
    return this.value;
  }
}

