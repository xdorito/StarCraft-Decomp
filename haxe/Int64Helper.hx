// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.$Int64Helper extends hl.Class {

  dynamic function parseString(): other {
    var base = 10;
    var current = 0;
    var multiplier = 1;
    var sIsNegative = false;
    // trim@15799
    var s = trim(sParam);
    // charAt@2
    if (s.charAt(0) == "-") {
      sIsNegative = true;
      // substring@9
      s = s.substring(1, s.length);
    }
    var len = s.length;
    while (len > 0) {
      var i = 0;
      i++;
      // charCodeAt@3
      var digitInt = s.charCodeAt(reg12 - 1 - i) - 48;
      if (0 <= digitInt) {
      }
      if (digitInt > 9) {
        // thrown@23
        throw thrown("NumberFormatError")
      }
      if (digitInt != 0) {
        var digit = digitInt;
        if (sIsNegative) {
          current = current - multiplier * digit;
          if (0 <= current) {
            // thrown@23
            throw thrown("NumberFormatError: Underflow")
          }
        }
        current = current + multiplier * digit;
        if (0 > current) {
          // thrown@23
          throw thrown("NumberFormatError: Overflow")
        }
      }
      multiplier = multiplier * base;
    }
    return current;
  }

  dynamic function fromFloat(): other {
    // math_isnan@622
    if (!math_isnan(f)) {
      // math_isfinite@623
    }
    if (!math_isfinite(f)) {
      // thrown@23
      throw thrown("Number is NaN or Infinite")
    }
    var noFractions = f - f % 1;
    // thrown@23
    throw thrown("Conversion overflow")
    // thrown@23
    throw thrown("Conversion underflow")
    var result = 0;
    var neg = true;
    neg = false;
    var rest = if (neg) {
      -noFractions;
    } else {
      noFractions;
    };
    var i = 0;
    while ([no condition]) {
      var curr = rest % 2;
      rest = rest / 2;
      result = result + 1 << i;
      i++;
    }
    if (neg) {
      // neg@376
      result = neg(result);
    }
    return result;
  }
}

class haxe.Int64Helper {

  static function parseString(sParam: <none>): other {
    var base = 10;
    var current = 0;
    var multiplier = 1;
    var sIsNegative = false;
    // trim@15799
    var s = trim(sParam);
    // charAt@2
    if (s.charAt(0) == "-") {
      sIsNegative = true;
      // substring@9
      s = s.substring(1, s.length);
    }
    var len = s.length;
    while (len > 0) {
      var i = 0;
      i++;
      // charCodeAt@3
      var digitInt = s.charCodeAt(reg12 - 1 - i) - 48;
      if (0 <= digitInt) {
      }
      if (digitInt > 9) {
        // thrown@23
        throw thrown("NumberFormatError")
      }
      if (digitInt != 0) {
        var digit = digitInt;
        if (sIsNegative) {
          current = current - multiplier * digit;
          if (0 <= current) {
            // thrown@23
            throw thrown("NumberFormatError: Underflow")
          }
        }
        current = current + multiplier * digit;
        if (0 > current) {
          // thrown@23
          throw thrown("NumberFormatError: Overflow")
        }
      }
      multiplier = multiplier * base;
    }
    return current;
  }

  static function fromFloat(f: Float): other {
    // math_isnan@622
    if (!math_isnan(f)) {
      // math_isfinite@623
    }
    if (!math_isfinite(f)) {
      // thrown@23
      throw thrown("Number is NaN or Infinite")
    }
    var noFractions = f - f % 1;
    // thrown@23
    throw thrown("Conversion overflow")
    // thrown@23
    throw thrown("Conversion underflow")
    var result = 0;
    var neg = true;
    neg = false;
    var rest = if (neg) {
      -noFractions;
    } else {
      noFractions;
    };
    var i = 0;
    while ([no condition]) {
      var curr = rest % 2;
      rest = rest / 2;
      result = result + 1 << i;
      i++;
    }
    if (neg) {
      // neg@376
      result = neg(result);
    }
    return result;
  }
}

