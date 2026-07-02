// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.$SignedDistanceField extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.smoothing__ = 0.041666666666666664;
    this.alphaCutoff__ = 0.5;
    this.autoSmoothing__ = false;
    this.channel__ = 0;
    // __constructor__@3459
    __constructor__(this);
  }
}

