// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.$BaseMesh extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.specularColor__ = new h3d.VectorImpl@664(0, 0, 0);
    this.specularAmount__ = 0;
    this.specularPower__ = 0;
    this.color__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.specularPower__ = 50;
    this.specularAmount__ = 1;
  }
}

