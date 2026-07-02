// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shaders.utils.$AlphaColorMap3 extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.pointC__ = 0;
    this.colorC__ = new h3d.VectorImpl@664(0, 0, 0);
    this.pointB__ = 0;
    this.colorB__ = new h3d.VectorImpl@664(0, 0, 0);
    this.pointA__ = 0;
    this.colorA__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@3459
    __constructor__(this);
  }
}

