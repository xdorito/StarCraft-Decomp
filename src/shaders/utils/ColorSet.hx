// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shaders.utils.$ColorSet extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__(_: other) {
    color = if (color == null) {
      0;
    } else {
      color;
    };
    this.amount__ = 1;
    this.color__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@3459
    __constructor__(this);
    this.color__.x = color >> 16 && 255 / 255;
    this.color__.y = color >> 8 && 255 / 255;
    this.color__.z = color && 255 / 255;
  }
}

