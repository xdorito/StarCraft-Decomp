// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class dx._Dx12.Bool32_Impl_ {

  static function fromBool(b: Bool): Int {
    if (b) {
    }
    return 0;
  }

  static function toBool(this: Int): Bool {
    if (this != 1) {
    }
    return false;
  }
}

