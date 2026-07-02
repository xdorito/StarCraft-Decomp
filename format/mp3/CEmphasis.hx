// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class format.mp3.CEmphasis {
  static var ENone: Int;
  static var EMs50_15: Int;
  static var EReserved: Int;
  static var ECCIT_J17: Int;

  static function enum2Num(c: other): Int {
    switch (c.constructorIndex) {
      case 0:
        return 0;
        return 1;
        return 3;
        return 2;
    }
    return 0;
  }

  static function num2Enum(c: Int): other {
    switch (c) {
      default:
        // thrown@23
        throw thrown("assert")
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }
}

