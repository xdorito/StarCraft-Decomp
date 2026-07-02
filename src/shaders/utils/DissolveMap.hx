// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shaders.utils.$DissolveMap extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.uvScaleY__ = 1;
    this.uvScaleX__ = 1;
    this.uvScaleSpeed__ = new h3d.VectorImpl@664(0, 0, 0);
    this.uvShiftSpeed__ = new h3d.VectorImpl@664(0, 0, 0);
    this.uvShift__ = new h3d.VectorImpl@664(0, 0, 0);
    this.width__ = 1;
    this.saturation__ = 0;
    this.progress__ = 1;
    this.wrap__ = true;
    this.useScale__ = false;
    this.useSourceUVs__ = true;
    // __constructor__@3459
    __constructor__(this);
    this.uvShift__ = new h3d.VectorImpl@664(0, 0, 0);
  }
}

