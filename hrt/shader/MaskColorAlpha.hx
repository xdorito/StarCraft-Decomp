// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shader.$MaskColorAlpha extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.alpha__ = 1;
    this.UVScale__ = new h3d.VectorImpl@664(1, 1, 0);
    this.UVOffset__ = new h3d.VectorImpl@664(0, 0, 0);
    this.color__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.MULTIPLY__ = false;
  }
}

