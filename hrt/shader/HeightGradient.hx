// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shader.$HeightGradient extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.useWorldPosition__ = false;
    this.alphaMult__ = 1;
    this.direction__ = new h3d.VectorImpl@664(0, 0, 1);
    this.heightRange__ = new h3d.VectorImpl@664(0, 1, 0);
    // __constructor__@3459
    __constructor__(this);
  }
}

