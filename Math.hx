// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class $Math extends hl.Class {
  var PI: Float;
  var NaN: Float;
  var POSITIVE_INFINITY: Float;
  var NEGATIVE_INFINITY: Float;

  dynamic function min(b: Float): Float {
    if (b <= a) {
      // math_isnan@622
    }
    if (math_isnan(a)) {
      return a;
    }
    return b;
  }

  dynamic function random(): Float {
    // rnd_float@385
    return rnd_float($Std.rnd);
  }

  dynamic function max(b: Float): Float {
    if (b <= a) {
      // math_isnan@622
    }
    if (math_isnan(b)) {
      return b;
    }
    return a;
  }
}

class Math {
  static var PI: Float;
  static var NaN: Float;
  static var POSITIVE_INFINITY: Float;
  static var NEGATIVE_INFINITY: Float;

  static function min(a: Float, b: Float): Float {
    if (b <= a) {
      // math_isnan@622
    }
    if (math_isnan(a)) {
      return a;
    }
    return b;
  }

  static function random(): Float {
    // rnd_float@385
    return rnd_float($Std.rnd);
  }

  static function max(a: Float, b: Float): Float {
    if (b <= a) {
      // math_isnan@622
    }
    if (math_isnan(b)) {
      return b;
    }
    return a;
  }
}

