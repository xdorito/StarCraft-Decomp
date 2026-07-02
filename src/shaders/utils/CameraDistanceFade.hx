// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shaders.utils.$CameraDistanceFade extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.inverse__ = false;
    this.farFade__ = 50;
    this.nearFade__ = 20;
    // __constructor__@3459
    __constructor__(this);
  }
}

