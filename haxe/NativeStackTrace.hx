// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.$NativeStackTrace extends hl.Class {

  dynamic function exceptionStack(): other {
    // exception_stack_raw@16281
    var count = exception_stack_raw(null);
    // alloc_array@333
    var arr = alloc_array([missing expr], count);
    // exception_stack_raw@16281
    return arr;
  }

  dynamic function saveStack() {}

  dynamic function toHaxe(skip: other): hl.types.ArrayObj {
    skip = if (skip == null) {
      0;
    } else {
      skip;
    };
    // alloc_array@333
    // <none>@334
    var stack = <none>(alloc_array([missing expr], 0));
    var r = new EReg@256("^([A-Za-z0-9.$_]+)\.([~A-Za-z0-9_]+(\.[0-9]+)?)\((.+):([0-9]+)\)$", "");
    var r_fun = new EReg@256("^fun\$([0-9]+)\((.+):([0-9]+)\)$", "");
    var maxLen = 1024;
    // alloc_bytes@25
    var tmpBuf = alloc_bytes(maxLen);
    while (native.length - 1 > 0) {
      var i = 0;
      i++;
      if (skip > i) {
        continue;
      }
      var len = maxLen;
      // resolve_symbol@16282
      var bytes = resolve_symbol(native[i], tmpBuf, len);
      if (bytes == null) {
        continue;
      }
      if ([missing expr]) {
      }
      if ([missing expr]) {
      }
    }
    return stack;
  }
}

class haxe.NativeStackTrace {

  static function exceptionStack(): other {
    // exception_stack_raw@16281
    var count = exception_stack_raw(null);
    // alloc_array@333
    var arr = alloc_array([missing expr], count);
    // exception_stack_raw@16281
    return arr;
  }

  static function saveStack(exception: Dynamic) {}

  static function toHaxe(native: other, skip: other): hl.types.ArrayObj {
    skip = if (skip == null) {
      0;
    } else {
      skip;
    };
    // alloc_array@333
    // <none>@334
    var stack = <none>(alloc_array([missing expr], 0));
    var r = new EReg@256("^([A-Za-z0-9.$_]+)\.([~A-Za-z0-9_]+(\.[0-9]+)?)\((.+):([0-9]+)\)$", "");
    var r_fun = new EReg@256("^fun\$([0-9]+)\((.+):([0-9]+)\)$", "");
    var maxLen = 1024;
    // alloc_bytes@25
    var tmpBuf = alloc_bytes(maxLen);
    while (native.length - 1 > 0) {
      var i = 0;
      i++;
      if (skip > i) {
        continue;
      }
      var len = maxLen;
      // resolve_symbol@16282
      var bytes = resolve_symbol(native[i], tmpBuf, len);
      if (bytes == null) {
        continue;
      }
      if ([missing expr]) {
      }
      if ([missing expr]) {
      }
    }
    return stack;
  }
}

