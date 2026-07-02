// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit.$Macros extends hl.Class {

  dynamic function camelToSpaceCase(): <none> {
    var wasCap = false;
    var finalString = "";
    while (str.length > 0) {
      var charIndex = 0;
      charIndex++;
      // charAt@2
      var char = str.charAt(charIndex);
      if (charIndex == 0) {
        // toUpperCase@0
        // __add__@21
        finalString = finalString + char.toUpperCase();
        wasCap = true;
        continue;
      }
      // toUpperCase@0
      if (char.toUpperCase() == char) {
        var isCap = true;
      }
      isCap = false;
      if (isCap) {
        if (!wasCap) {
          // __add__@21
          finalString = finalString + " ";
        }
      }
      if (isCap) {
        if (wasCap) {
          // toUpperCase@0
          // __add__@21
          finalString = finalString + char.toUpperCase();
          continue;
        }
      }
      // __add__@21
      finalString = finalString + char;
      wasCap = isCap;
    }
    return finalString;
  }

  dynamic function toInternalIdentifier(): <none> {
    var finalString = "";
    while (str.length > 0) {
      var charIndex = 0;
      charIndex++;
      // charAt@2
      // toLowerCase@1
      var char = str.charAt(charIndex).toLowerCase();
      // charCodeAt@3
      var charCode = char.charCodeAt(0);
      if (charCode != null) {
        if (97 <= charCode) {
          if (charCode != null) {
          }
        }
      }
      if (charCode > 122) {
        if (charCode != null) {
          if (48 <= charCode) {
            if (charCode != null) {
            }
          }
        }
        if (charCode > 57) {
          if (charCode != null) {
          }
          if (charCode != 45) {
          }
        }
      }
      if (charCode != null) {
        if (charCode == 95) {
          // __add__@21
          finalString = finalString + char;
        }
      }
      // __add__@21
      finalString = finalString + "_";
    }
    return finalString;
  }

  dynamic function error(pmin: Int, pmax: other): Dynamic {
    pmax = if (pmax == null) {
      -1;
    } else {
      pmax;
    };
    // thrown@23
    throw thrown(new domkit.Error@11104(msg, pmin, pmax))
  }

  dynamic function makeTypePath(): hl.types.ArrayObj {
    // split@7
    var path = t.module.split(".");
    if (path.length <= path.length - 1) {
    }
    if (t.name != path.array[path.length - 1]) {
      // push@64
    }
    return path;
  }
}

class hide.kit.Macros {

  static function camelToSpaceCase(str: <none>): <none> {
    var wasCap = false;
    var finalString = "";
    while (str.length > 0) {
      var charIndex = 0;
      charIndex++;
      // charAt@2
      var char = str.charAt(charIndex);
      if (charIndex == 0) {
        // toUpperCase@0
        // __add__@21
        finalString = finalString + char.toUpperCase();
        wasCap = true;
        continue;
      }
      // toUpperCase@0
      if (char.toUpperCase() == char) {
        var isCap = true;
      }
      isCap = false;
      if (isCap) {
        if (!wasCap) {
          // __add__@21
          finalString = finalString + " ";
        }
      }
      if (isCap) {
        if (wasCap) {
          // toUpperCase@0
          // __add__@21
          finalString = finalString + char.toUpperCase();
          continue;
        }
      }
      // __add__@21
      finalString = finalString + char;
      wasCap = isCap;
    }
    return finalString;
  }

  static function toInternalIdentifier(str: <none>): <none> {
    var finalString = "";
    while (str.length > 0) {
      var charIndex = 0;
      charIndex++;
      // charAt@2
      // toLowerCase@1
      var char = str.charAt(charIndex).toLowerCase();
      // charCodeAt@3
      var charCode = char.charCodeAt(0);
      if (charCode != null) {
        if (97 <= charCode) {
          if (charCode != null) {
          }
        }
      }
      if (charCode > 122) {
        if (charCode != null) {
          if (48 <= charCode) {
            if (charCode != null) {
            }
          }
        }
        if (charCode > 57) {
          if (charCode != null) {
          }
          if (charCode != 45) {
          }
        }
      }
      if (charCode != null) {
        if (charCode == 95) {
          // __add__@21
          finalString = finalString + char;
        }
      }
      // __add__@21
      finalString = finalString + "_";
    }
    return finalString;
  }

  static function error(msg: <none>, pmin: Int, pmax: other): Dynamic {
    pmax = if (pmax == null) {
      -1;
    } else {
      pmax;
    };
    // thrown@23
    throw thrown(new domkit.Error@11104(msg, pmin, pmax))
  }

  static function makeTypePath(t: other): hl.types.ArrayObj {
    // split@7
    var path = t.module.split(".");
    if (path.length <= path.length - 1) {
    }
    if (t.name != path.array[path.length - 1]) {
      // push@64
    }
    return path;
  }
}

