// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shaders.utils.$HologramShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.perlinWidth__ = 1;
    this.perlinSaturation__ = 0;
    this.perlinProgress__ = 0.39;
    this.perlinScrollSpeed__ = new h3d.VectorImpl@664(0, -0.5, 0);
    this.perlinScale__ = new h3d.VectorImpl@664(5, 5, 0);
    this.linesWidth__ = 0.8;
    this.linesSaturation__ = 0.44;
    this.linesProgress__ = 0.68;
    this.linesSpeed__ = 2;
    this.worldTiling__ = new h3d.VectorImpl@664(15, 30, 0);
    this.rotation__ = 0;
    this.emissiveObject__ = 0.1;
    this.emissiveLine__ = 0.2;
    this.linesColor__ = new h3d.Vector4Impl@323(0.69, 1, 0.86, 1);
  }
}

