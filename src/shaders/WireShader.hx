// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shaders.$WireShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.windStrength__ = 0;
    this.gravity__ = 0;
    this.lengthInv__ = 0;
    this.length__ = 0;
    this.end__ = new h3d.VectorImpl@664(0, 0, 0);
    this.start__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@3459
    __constructor__(this);
  }
}

