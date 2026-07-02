// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class format.mp3.CLayer {
  static var LReserved: Int;
  static var LLayer3: Int;
  static var LLayer2: Int;
  static var LLayer1: Int;

  static function enum2Num(l: other): Int {
    switch (l.constructorIndex) {
      case 0:
        return format.mp3.$CLayer.LReserved;
        return format.mp3.$CLayer.LLayer3;
        return format.mp3.$CLayer.LLayer2;
        return format.mp3.$CLayer.LLayer1;
    }
    return 0;
  }

  static function num2Enum(l: Int): other {
    switch (l) {
      default:
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }
}

