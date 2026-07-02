// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class format.mp3.CChannelMode {
  static var CStereo: Int;
  static var CJointStereo: Int;
  static var CDualChannel: Int;
  static var CMono: Int;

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

  static function enum2Num(c: other): Int {
    switch (c.constructorIndex) {
      case 0:
        return 0;
        return 1;
        return 2;
        return 3;
    }
    return 0;
  }
}

