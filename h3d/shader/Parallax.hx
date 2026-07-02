// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.$Parallax extends hl.Class {
  var MIN_LAYERS: Int;
  var MAX_LAYERS: Int;
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.maxLayers__ = 0;
    this.minLayers__ = 0;
    this.amount__ = 0;
    // __constructor__@3459
    __constructor__(this);
    this.constModified = true;
    this.maxLayers__ = h3d.shader.$Parallax.MAX_LAYERS;
    this.constModified = true;
    this.minLayers__ = h3d.shader.$Parallax.MIN_LAYERS;
  }
}

