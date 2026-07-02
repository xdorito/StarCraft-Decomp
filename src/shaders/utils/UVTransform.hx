// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shaders.utils.$UVTransform extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.USE_SOURCE_UV__ = true;
    this.scaleY__ = 1;
    this.scaleX__ = 1;
    this.shiftSpeedY__ = 0;
    this.shiftSpeedX__ = 0;
    this.shiftY__ = 0;
    this.shiftX__ = 0;
    // __constructor__@3459
    __constructor__(this);
  }
}

