// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shader.$MeshWave extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.randomSpeed__ = 0.12;
    this.randomScale__ = 0;
    this.fmAmplitude__ = 0.25;
    this.fmSpeed__ = 0.47;
    this.scale__ = 1;
    this.length__ = 1;
    this.speed__ = 0.5;
    this.axis__ = new h3d.VectorImpl@664(0, 1, 0);
    // __constructor__@3459
    __constructor__(this);
  }
}

