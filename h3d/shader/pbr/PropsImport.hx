// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.pbr.$PropsImport extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.FAST_SRGB__ = true;
    this.occlusionPower__ = 0;
    this.cameraInverseViewProj__ = new h3d.MatrixImpl@649();
    this.isScreen__ = true;
    // __constructor__@3459
    __constructor__(this);
  }
}

