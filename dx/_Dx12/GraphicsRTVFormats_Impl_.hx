// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class dx._Dx12.GraphicsRTVFormats_Impl_ {

  static function _hx_new(g: other): other {
    return g;
  }

  static function set(this: other, index: Int, v: Int) {
    switch (index) {
      default:
        // thrown@23
        throw thrown("assert")
        this.rtvFormat0 = v;
      case 1:
        this.rtvFormat1 = v;
      case 2:
        this.rtvFormat2 = v;
      case 3:
        this.rtvFormat3 = v;
      case 4:
        this.rtvFormat4 = v;
      case 5:
        this.rtvFormat5 = v;
      case 6:
        this.rtvFormat6 = v;
      case 7:
        this.rtvFormat7 = v;
    }
  }

  static function get(this: other, index: Int): Int {
    switch (index) {
      default:
        // thrown@23
        throw thrown("assert")
        return this.rtvFormat0;
        return this.rtvFormat1;
        return this.rtvFormat2;
        return this.rtvFormat3;
        return this.rtvFormat4;
        return this.rtvFormat5;
        return this.rtvFormat6;
        return this.rtvFormat7;
    }
  }
}

