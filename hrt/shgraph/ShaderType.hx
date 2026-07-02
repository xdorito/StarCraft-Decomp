// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.$ShaderType extends hl.Class {

  dynamic function getSType(): other {
    switch (type.constructorIndex) {
      case 2:
        return [unknown enum variant];
        return [unknown enum variant];
        switch (type.0) {
          case 2:
            switch (type.1.constructorIndex) {
              case 1:
                return [unknown enum variant];
                return [unknown enum variant];
            }
          case 3:
            switch (type.1.constructorIndex) {
              case 1:
                return [unknown enum variant];
                return [unknown enum variant];
            }
          case 4:
            switch (type.1.constructorIndex) {
              case 1:
                return [unknown enum variant];
                return [unknown enum variant];
            }
        }
      case 10:
        return [unknown enum variant];
    }
    return [unknown enum variant];
  }

  dynamic function checkConversion(to: other): Bool {
    switch (to.constructorIndex) {
      case 0:
        if (from == [unknown enum variant]) {
        }
        return false;
        if (from != [unknown enum variant]) {
        }
        if (from != [unknown enum variant]) {
        }
        return true;
        if (from != [unknown enum variant]) {
        }
        if (from != [unknown enum variant]) {
        }
        return true;
        if (from != [unknown enum variant]) {
        }
        if (from != [unknown enum variant]) {
        }
        return true;
        if (from == [unknown enum variant]) {
        }
        return false;
        if (from != [unknown enum variant]) {
        }
        if (from != [unknown enum variant]) {
        }
        return true;
        if (from != [unknown enum variant]) {
          if (from != [unknown enum variant]) {
          }
        }
        if (from != [unknown enum variant]) {
        }
        return true;
        if (from != [unknown enum variant]) {
          if (from != [unknown enum variant]) {
            if (from != [unknown enum variant]) {
            }
          }
        }
        if (from != [unknown enum variant]) {
        }
        return true;
        if (from != [unknown enum variant]) {
          if (from != [unknown enum variant]) {
            if (from != [unknown enum variant]) {
            }
          }
        }
        if (from != [unknown enum variant]) {
        }
        return true;
        if (from == [unknown enum variant]) {
        }
        return false;
        return true;
    }
    return false;
  }

  dynamic function getType(): other {
    switch (type.constructorIndex) {
      case 0:
        return [unknown enum variant];
        return TVec(2, [unknown enum variant]);
        return TVec(3, [unknown enum variant]);
        return TVec(4, [unknown enum variant]);
        return [unknown enum variant];
        return TVec(2, [unknown enum variant]);
        return TVec(3, [unknown enum variant]);
        return TVec(4, [unknown enum variant]);
        return TSampler([unknown enum variant], false);
    }
    return null;
  }

  dynamic function checkCompatibilities(b: other): Bool {
    // checkConversion@35812
    if (!checkConversion(a, b)) {
      // checkConversion@35812
    }
    if (!checkConversion(b, a)) {
    }
    return true;
  }
}

class hrt.shgraph.ShaderType {

  static function getSType(type: other): other {
    switch (type.constructorIndex) {
      case 2:
        return [unknown enum variant];
        return [unknown enum variant];
        switch (type.0) {
          case 2:
            switch (type.1.constructorIndex) {
              case 1:
                return [unknown enum variant];
                return [unknown enum variant];
            }
          case 3:
            switch (type.1.constructorIndex) {
              case 1:
                return [unknown enum variant];
                return [unknown enum variant];
            }
          case 4:
            switch (type.1.constructorIndex) {
              case 1:
                return [unknown enum variant];
                return [unknown enum variant];
            }
        }
      case 10:
        return [unknown enum variant];
    }
    return [unknown enum variant];
  }

  static function checkConversion(from: other, to: other): Bool {
    switch (to.constructorIndex) {
      case 0:
        if (from == [unknown enum variant]) {
        }
        return false;
        if (from != [unknown enum variant]) {
        }
        if (from != [unknown enum variant]) {
        }
        return true;
        if (from != [unknown enum variant]) {
        }
        if (from != [unknown enum variant]) {
        }
        return true;
        if (from != [unknown enum variant]) {
        }
        if (from != [unknown enum variant]) {
        }
        return true;
        if (from == [unknown enum variant]) {
        }
        return false;
        if (from != [unknown enum variant]) {
        }
        if (from != [unknown enum variant]) {
        }
        return true;
        if (from != [unknown enum variant]) {
          if (from != [unknown enum variant]) {
          }
        }
        if (from != [unknown enum variant]) {
        }
        return true;
        if (from != [unknown enum variant]) {
          if (from != [unknown enum variant]) {
            if (from != [unknown enum variant]) {
            }
          }
        }
        if (from != [unknown enum variant]) {
        }
        return true;
        if (from != [unknown enum variant]) {
          if (from != [unknown enum variant]) {
            if (from != [unknown enum variant]) {
            }
          }
        }
        if (from != [unknown enum variant]) {
        }
        return true;
        if (from == [unknown enum variant]) {
        }
        return false;
        return true;
    }
    return false;
  }

  static function getType(type: other): other {
    switch (type.constructorIndex) {
      case 0:
        return [unknown enum variant];
        return TVec(2, [unknown enum variant]);
        return TVec(3, [unknown enum variant]);
        return TVec(4, [unknown enum variant]);
        return [unknown enum variant];
        return TVec(2, [unknown enum variant]);
        return TVec(3, [unknown enum variant]);
        return TVec(4, [unknown enum variant]);
        return TSampler([unknown enum variant], false);
    }
    return null;
  }

  static function checkCompatibilities(a: other, b: other): Bool {
    // checkConversion@35812
    if (!checkConversion(a, b)) {
      // checkConversion@35812
    }
    if (!checkConversion(b, a)) {
    }
    return true;
  }
}

