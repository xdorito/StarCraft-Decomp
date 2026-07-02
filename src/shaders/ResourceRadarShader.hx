// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shaders.$ResourceRadarShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.alpha__ = 0;
    this.sourcePos__ = new h3d.VectorImpl@664(0, 0, 0);
    this.tint__ = new h3d.VectorImpl@664(0, 0, 0);
    this.thickness__ = 0;
    this.maxDepth__ = 0;
    this.minDepth__ = 0;
    this.maxRange__ = 0;
    this.range__ = 0;
    // __constructor__@28951
    __constructor__(this);
  }
}

