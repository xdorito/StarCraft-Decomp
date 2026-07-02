// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shader.$DissolveBurn extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.colorBurn__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
    this.dissolveAmmount__ = 0.5;
    this.alphaThreshold__ = 0.1;
    this.dissolveWidth__ = 0.5;
    this.noiseOffset__ = new h3d.VectorImpl@664(0, 0, 0);
    this.noiseScale__ = new h3d.VectorImpl@664(1, 1, 0);
  }
}

