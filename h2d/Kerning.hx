// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.Kerning {
  var prevChar: Int;
  var offset: Float;
  var next: h2d.Kerning;

  static function __constructor__(c: h2d.Kerning, o: Int, _: Float) {
    this.prevChar = c;
    this.offset = o;
  }
}

