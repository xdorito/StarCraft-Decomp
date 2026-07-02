// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.$VolumeDecal extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__(objectHeight: Float, _: Float) {
    this.isCentered__ = true;
    this.tangent__ = new h3d.VectorImpl@664(0, 0, 0);
    this.normal__ = new h3d.VectorImpl@664(0, 0, 0);
    this.scale__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@3459
    __constructor__(this);
    this.normal__.x = 0;
    this.normal__.y = 0;
    this.normal__.z = 1;
    this.tangent__.x = 1;
    this.tangent__.y = 0;
    this.tangent__.z = 0;
    this.scale__.x = 1 / objectWidth;
    this.scale__.y = 1 / objectHeight;
    this.scale__.z = 0;
  }
}

