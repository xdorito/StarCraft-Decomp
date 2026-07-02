// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.exceptions.$PosException extends hl.Class {

  dynamic function __constructor__(previous: <none>, pos: haxe.Exception, _: other) {
    // __constructor__@2494
    __constructor__(this, message, previous, null);
    if (pos == null) {
      new dynobj@10325()["fileName"] = "(unknown)";
      new dynobj@10325()["lineNumber"] = 0;
      new dynobj@10325()["className"] = "(unknown)";
      new dynobj@10325()["methodName"] = "(unknown)";
      this.posInfos = new dynobj@10325();
    } else {
      this.posInfos = pos;
    }
    this.__skipStack++;
    this.__skipStack = this.__skipStack;
  }
}

class haxe.exceptions.PosException extends haxe.Exception {
  var posInfos: other;

  static function __constructor__(message: haxe.exceptions.PosException, previous: <none>, pos: haxe.Exception, _: other) {
    // __constructor__@2494
    __constructor__(this, message, previous, null);
    if (pos == null) {
      new dynobj@10325()["fileName"] = "(unknown)";
      new dynobj@10325()["lineNumber"] = 0;
      new dynobj@10325()["className"] = "(unknown)";
      new dynobj@10325()["methodName"] = "(unknown)";
      this.posInfos = new dynobj@10325();
    } else {
      this.posInfos = pos;
    }
    this.__skipStack++;
    this.__skipStack = this.__skipStack;
  }

  function toString(): <none> {
    // toString@2486
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    return "" + this.toString() + " in " + this.posInfos.className + "." + this.posInfos.methodName + " at " + this.posInfos.fileName + ":" + this.posInfos.lineNumber;
  }
}

