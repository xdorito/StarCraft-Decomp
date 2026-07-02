// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shaders.utils.$AlphaKill extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.temporalNoise__ = false;
    this.resetAlpha__ = true;
    this.useRGB__ = false;
    this.threshold__ = 1;
    // __constructor__@3459
    __constructor__(this);
  }
}

