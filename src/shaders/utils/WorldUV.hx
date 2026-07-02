// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shaders.utils.$WorldUV extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.rotation__ = 0;
    this.scale__ = 0;
    // __constructor__@3459
    __constructor__(this);
    this.scale__ = 1;
    this.rotation__ = 1;
  }
}

