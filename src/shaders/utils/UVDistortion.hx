// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shaders.utils.$UVDistortion extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.scale__ = new h3d.VectorImpl@664(0, 0, 0);
    this.scrollSpeed__ = new h3d.VectorImpl@664(0, 0, 0);
    this.intensity__ = 0;
    this.directionalNoise__ = false;
    // __constructor__@3459
    __constructor__(this);
  }
}

