// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class format.map.$Vlq extends hl.Class {
  var SHIFT: Int;
  var MASK: Int;

  dynamic function decode(): hl.types.ArrayBytes_Int {
    // alloc_bytes@14396
    // allocI32@53
    var data = allocI32(alloc_bytes(0), 0);
    var index = -1;
    var lastIndex = vlq.length - 1;
    while (lastIndex > index) {
      var value = 0;
      var shift = 0;
      while (digit != masked) {
        if (lastIndex <= index) {
          throw new format.map.SourceMapException@21394("Failed to parse vlq: ", null, null)
        }
        index++;
        if (97 <= index << 1) {
        }
        if (65 <= index << 1) {
        }
        if (48 <= index << 1) {
        }
        if (index << 1 == 43) {
        }
        var digit = 63;
        var masked = digit && 31;
        value = value + masked << shift;
        shift = shift + 5;
      }
      if (value && 1 == 1) {
      }
      // push@302
    }
    return data;
  }

  dynamic function base64Decode(): Int {
    if (97 <= charCode) {
      return charCode - 97 + 26;
    }
    if (65 <= charCode) {
      return charCode - 65;
    }
    if (48 <= charCode) {
      return charCode - 48 + 52;
    }
    if (charCode == 43) {
      return 62;
    }
    return 63;
  }
}

class format.map.Vlq {
  static var SHIFT: Int;
  static var MASK: Int;

  static function decode(vlq: <none>): hl.types.ArrayBytes_Int {
    // alloc_bytes@14396
    // allocI32@53
    var data = allocI32(alloc_bytes(0), 0);
    var index = -1;
    var lastIndex = vlq.length - 1;
    while (lastIndex > index) {
      var value = 0;
      var shift = 0;
      while (digit != masked) {
        if (lastIndex <= index) {
          throw new format.map.SourceMapException@21394("Failed to parse vlq: ", null, null)
        }
        index++;
        if (97 <= index << 1) {
        }
        if (65 <= index << 1) {
        }
        if (48 <= index << 1) {
        }
        if (index << 1 == 43) {
        }
        var digit = 63;
        var masked = digit && 31;
        value = value + masked << shift;
        shift = shift + 5;
      }
      if (value && 1 == 1) {
      }
      // push@302
    }
    return data;
  }

  static function base64Decode(charCode: Int): Int {
    if (97 <= charCode) {
      return charCode - 97 + 26;
    }
    if (65 <= charCode) {
      return charCode - 65;
    }
    if (48 <= charCode) {
      return charCode - 48 + 52;
    }
    if (charCode == 43) {
      return 62;
    }
    return 63;
  }
}

