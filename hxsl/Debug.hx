// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl.$Debug extends hl.Class {
  var VAR_IDS: Bool;
  var TRACE: Bool;

  dynamic function swizStr(): <none> {
    var str = ".";
    if (bits && 1 != 0) {
      // __add__@21
      str = str + "x";
    }
    if (bits && 2 != 0) {
      // __add__@21
      str = str + "y";
    }
    if (bits && 4 != 0) {
      // __add__@21
      str = str + "z";
    }
    if (bits && 8 != 0) {
      // __add__@21
      str = str + "w";
    }
    return str;
  }

  dynamic function varName(swizBits: other): <none> {
    swizBits = if (swizBits == null) {
      15;
    } else {
      swizBits;
    };
    var name = v.name;
    if (swizBits != 15) {
      // swizStr@36923
      // __add__@21
      name = name + swizStr(swizBits);
    }
    if (hxsl.$Debug.VAR_IDS) {
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      return name + "@" + v.id;
    }
    return name;
  }
}

class hxsl.Debug {
  static var VAR_IDS: Bool;
  static var TRACE: Bool;

  static function swizStr(bits: Int): <none> {
    var str = ".";
    if (bits && 1 != 0) {
      // __add__@21
      str = str + "x";
    }
    if (bits && 2 != 0) {
      // __add__@21
      str = str + "y";
    }
    if (bits && 4 != 0) {
      // __add__@21
      str = str + "z";
    }
    if (bits && 8 != 0) {
      // __add__@21
      str = str + "w";
    }
    return str;
  }

  static function varName(v: hxsl.TVar, swizBits: other): <none> {
    swizBits = if (swizBits == null) {
      15;
    } else {
      swizBits;
    };
    var name = v.name;
    if (swizBits != 15) {
      // swizStr@36923
      // __add__@21
      name = name + swizStr(swizBits);
    }
    if (hxsl.$Debug.VAR_IDS) {
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      return name + "@" + v.id;
    }
    return name;
  }
}

