// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.$PointShadow extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.zFar__ = 0;
    this.shadowBias__ = 0;
    this.lightPos__ = new h3d.VectorImpl@664(0, 0, 0);
    this.pcfScale__ = 0;
    this.pcfQuality__ = 0;
    this.USE_PCF__ = false;
    this.shadowPower__ = 0;
    this.USE_ESM__ = false;
    this.enable__ = false;
    // __constructor__@3459
    __constructor__(this);
  }
}

