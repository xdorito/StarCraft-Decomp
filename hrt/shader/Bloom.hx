// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shader.$Bloom extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.colorMatrix__ = new h3d.MatrixImpl@649();
    this.intensity__ = 0;
    this.threshold__ = 0;
    // __constructor__@6575
    __constructor__(this);
  }
}

