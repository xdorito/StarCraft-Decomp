// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.$Exception extends hl.Class {

  dynamic function __constructor__(previous: <none>, native: haxe.Exception, _: Dynamic) {
    this.__skipStack = 0;
    this.__exceptionMessage = message;
    this.__previousException = previous;
    if (native != null) {
      this.__nativeStack = exceptionStack();
      this.__nativeException = native;
    } else {
      // call_stack_raw@16277
      // alloc_array@333
      // call_stack_raw@16277
      if (alloc_array([missing expr], call_stack_raw(null)).length == 0) {
      } else {
        // alloc_array@333
        // array_blit@16278
        array_blit(alloc_array([missing expr], reg10.length - 1), 0, reg10, 1, reg10.length - 1);
      }
      this.__nativeStack = alloc_array([missing expr], reg10.length - 1);
      this.__nativeException = this;
    }
  }

  dynamic function thrown(): Dynamic {
    // isOfType@387
    if (isOfType(value, haxe.$Exception)) {
      // get_native@2490
      return value.get_native();
    }
    var e = new haxe.ValueException@10552(value, null, null);
    e.__skipStack++;
    e.__skipStack = e.__skipStack;
    return e;
  }

  dynamic function caught(): haxe.Exception {
    // isOfType@387
    if (isOfType(value, haxe.$Exception)) {
      return value;
    }
    var e = new haxe.ValueException@10552(value, null, value);
    e.__skipStack--;
    e.__skipStack = e.__skipStack;
    return e;
  }
}

class haxe.Exception {
  var __exceptionMessage: <none>;
  var __exceptionStack: hl.types.ArrayObj;
  var __nativeStack: other;
  var __skipStack: Int;
  var __nativeException: Dynamic;
  var __previousException: haxe.Exception;

  static function __constructor__(message: haxe.Exception, previous: <none>, native: haxe.Exception, _: Dynamic) {
    this.__skipStack = 0;
    this.__exceptionMessage = message;
    this.__previousException = previous;
    if (native != null) {
      this.__nativeStack = exceptionStack();
      this.__nativeException = native;
    } else {
      // call_stack_raw@16277
      // alloc_array@333
      // call_stack_raw@16277
      if (alloc_array([missing expr], call_stack_raw(null)).length == 0) {
      } else {
        // alloc_array@333
        // array_blit@16278
        array_blit(alloc_array([missing expr], reg10.length - 1), 0, reg10, 1, reg10.length - 1);
      }
      this.__nativeStack = alloc_array([missing expr], reg10.length - 1);
      this.__nativeException = this;
    }
  }

  static function thrown(value: Dynamic): Dynamic {
    // isOfType@387
    if (isOfType(value, haxe.$Exception)) {
      // get_native@2490
      return value.get_native();
    }
    var e = new haxe.ValueException@10552(value, null, null);
    e.__skipStack++;
    e.__skipStack = e.__skipStack;
    return e;
  }

  static function caught(value: Dynamic): haxe.Exception {
    // isOfType@387
    if (isOfType(value, haxe.$Exception)) {
      return value;
    }
    var e = new haxe.ValueException@10552(value, null, value);
    e.__skipStack--;
    e.__skipStack = e.__skipStack;
    return e;
  }

  function unwrap(): Dynamic {
    return this.__nativeException;
  }

  function toString(): <none> {
    // get_message@2489
    return this.get_message();
  }

  function __shiftStack() {
    this.__skipStack++;
    this.__skipStack = this.__skipStack;
  }

  function __unshiftStack() {
    this.__skipStack--;
    this.__skipStack = this.__skipStack;
  }

  function get_message(): <none> {
    return this.__exceptionMessage;
  }

  function get_native(): Dynamic {
    return this.__nativeException;
  }

  function get_stack(): hl.types.ArrayObj {
    var s = this.__exceptionStack;
    if (s == null) {
      // toHaxe@16279
      this.__exceptionStack = toHaxe(this.__nativeStack, this.__skipStack);
      return toHaxe(this.__nativeStack, this.__skipStack);
    }
    return s;
  }

  function __string(): hl.Bytes {
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

