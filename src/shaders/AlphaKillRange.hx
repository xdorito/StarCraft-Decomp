// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shaders.$AlphaKillRange extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.range__ = 20;
    this.rangeStart__ = 10;
    this.farThreshold__ = 0.1;
    this.closeThreshold__ = 0.5;
    // __constructor__@3459
    __constructor__(this);
  }
}

