// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class steam.helpers.$Util extends hl.Class {

  dynamic function str2Float(defaultValue: other): Float {
    defaultValue = if (defaultValue == null) {
      0;
    } else {
      defaultValue;
    };
    // parseFloat@390
    var f = parseFloat(str);
    // math_isnan@622
    if (math_isnan(f)) {
      return defaultValue;
    }
    return f;
  }

  dynamic function boolify(): Bool {
    // toLowerCase@1
    str = str.toLowerCase();
    if (str != "1") {
    }
    if (str == "true") {
      return true;
    }
    return false;
  }

  dynamic function str2Int(defaultValue: other): Int {
    defaultValue = if (defaultValue == null) {
      0;
    } else {
      defaultValue;
    };
    // parseInt@389
    var i = parseInt(str);
    if (i == null) {
      return defaultValue;
    }
    return i;
  }
}

class steam.helpers.Util {

  static function str2Float(str: <none>, defaultValue: other): Float {
    defaultValue = if (defaultValue == null) {
      0;
    } else {
      defaultValue;
    };
    // parseFloat@390
    var f = parseFloat(str);
    // math_isnan@622
    if (math_isnan(f)) {
      return defaultValue;
    }
    return f;
  }

  static function boolify(str: <none>): Bool {
    // toLowerCase@1
    str = str.toLowerCase();
    if (str != "1") {
    }
    if (str == "true") {
      return true;
    }
    return false;
  }

  static function str2Int(str: <none>, defaultValue: other): Int {
    defaultValue = if (defaultValue == null) {
      0;
    } else {
      defaultValue;
    };
    // parseInt@389
    var i = parseInt(str);
    if (i == null) {
      return defaultValue;
    }
    return i;
  }
}

