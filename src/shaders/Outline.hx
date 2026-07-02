// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shaders.$Outline extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.color__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.distance__ = 0;
    this.size__ = 0;
  }
}

