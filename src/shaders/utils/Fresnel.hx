// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shaders.utils.$Fresnel extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.power__ = 1;
    this.scale__ = 1;
    this.bias__ = 0.2;
    this.color__ = new h3d.VectorImpl@664(0, 0, 0);
    this.REPLACE__ = false;
    this.USE_MASK__ = false;
    this.REVERSE__ = false;
    this.ALPHA__ = false;
    this.RGB__ = false;
    // __constructor__@3459
    __constructor__(this);
  }
}

