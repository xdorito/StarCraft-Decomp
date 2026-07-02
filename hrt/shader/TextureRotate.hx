// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shader.$TextureRotate extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.rotateCenter__ = new h3d.VectorImpl@664(0.5, 0.5, 0);
    this.rotate__ = 0;
    // __constructor__@3459
    __constructor__(this);
  }
}

