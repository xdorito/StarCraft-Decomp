// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shaders.utils.$DepthColor extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.color__ = new h3d.VectorImpl@664(0, 0, 0);
    this.power__ = 1;
    this.range__ = 1;
    this.ADD_ALPHA__ = false;
    this.REVERSE__ = false;
    // __constructor__@3459
    __constructor__(this);
  }
}

