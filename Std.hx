// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class $Std extends hl.Class {
  var rnd: other;
  var toStringDepth: Int;

  dynamic function parseInt(): other {
    if (x == null) {
      return null;
    }
    // parse_int@338
    return parse_int(x.bytes, 0, x.length << 1);
  }

  dynamic function parseFloat(): Float {
    if (x == null) {
      return $Math.NaN;
    }
    // parse_float@339
    return parse_float(x.bytes, 0, x.length << 1);
  }

  dynamic function __add__(b: Dynamic): Dynamic {
    if ([missing expr] == [missing expr]) {
      // string@388
      // __add__@21
      return a + string(b);
    }
    if ([missing expr] == [missing expr]) {
      // string@388
      // __add__@21
      return string(a) + b;
    }
    switch ([missing expr]) {
      case 0:
        switch ([missing expr]) {
          case 0:
            return 0;
            return b;
        }
      case 1:
        a = a;
        switch ([missing expr]) {
          case 0:
            return a;
            return a + b;
            return a + b;
        }
      case 5:
        a = a;
        switch (a) {
          case 0:
            return a;
            return a + b;
            return a + b;
        }
    }
    // string@388
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    // thrown@23
    throw thrown("Can't add " + string(a) + "(" + string([missing expr]) + ") and " + string(b) + "(" + string([missing expr]) + ")")
  }

  dynamic function string(): <none> {
    var len = 0;
    // value_to_string@349
    var bytes = value_to_string(s, len);
    return [missing expr];
  }

  dynamic function random(): Int {
    if (x <= 0) {
      return 0;
    }
    // rnd_int@384
    return rnd_int($Std.rnd) && 1073741823 % x;
  }

  dynamic function isOfType(t: Dynamic): Bool {
    t = t;
    if (t == null) {
      return false;
    }
    switch ([missing expr]) {
      case 3:
        switch ([missing expr]) {
          case 5:
            v = v;
            if (v == v) {
            }
            return false;
        }
      case 6:
        switch (v) {
          case 1:
            return true;
        }
      case 9:
        if (v != null) {
        }
        return false;
    }
    // check@14
    return t.check(v);
  }
}

class Std {
  static var rnd: other;
  static var toStringDepth: Int;

  static function parseInt(x: <none>): other {
    if (x == null) {
      return null;
    }
    // parse_int@338
    return parse_int(x.bytes, 0, x.length << 1);
  }

  static function parseFloat(x: <none>): Float {
    if (x == null) {
      return $Math.NaN;
    }
    // parse_float@339
    return parse_float(x.bytes, 0, x.length << 1);
  }

  static function __add__(a: Dynamic, b: Dynamic): Dynamic {
    if ([missing expr] == [missing expr]) {
      // string@388
      // __add__@21
      return a + string(b);
    }
    if ([missing expr] == [missing expr]) {
      // string@388
      // __add__@21
      return string(a) + b;
    }
    switch ([missing expr]) {
      case 0:
        switch ([missing expr]) {
          case 0:
            return 0;
            return b;
        }
      case 1:
        a = a;
        switch ([missing expr]) {
          case 0:
            return a;
            return a + b;
            return a + b;
        }
      case 5:
        a = a;
        switch (a) {
          case 0:
            return a;
            return a + b;
            return a + b;
        }
    }
    // string@388
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    // thrown@23
    throw thrown("Can't add " + string(a) + "(" + string([missing expr]) + ") and " + string(b) + "(" + string([missing expr]) + ")")
  }

  static function string(s: Dynamic): <none> {
    var len = 0;
    // value_to_string@349
    var bytes = value_to_string(s, len);
    return [missing expr];
  }

  static function random(x: Int): Int {
    if (x <= 0) {
      return 0;
    }
    // rnd_int@384
    return rnd_int($Std.rnd) && 1073741823 % x;
  }

  static function isOfType(v: Dynamic, t: Dynamic): Bool {
    t = t;
    if (t == null) {
      return false;
    }
    switch ([missing expr]) {
      case 3:
        switch ([missing expr]) {
          case 5:
            v = v;
            if (v == v) {
            }
            return false;
        }
      case 6:
        switch (v) {
          case 1:
            return true;
        }
      case 9:
        if (v != null) {
        }
        return false;
    }
    // check@14
    return t.check(v);
  }
}

