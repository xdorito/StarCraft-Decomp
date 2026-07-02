// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shaders.$AlphaDistanceBlend extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.partial__ = false;
    this.blendRange__ = 2;
    this.maxDistance__ = 20;
    this.minDistance__ = 10;
    // __constructor__@3459
    __constructor__(this);
  }
}

