// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.$PointLight extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.isAmbient__ = false;
    this.lightPosition__ = new h3d.VectorImpl@664(0, 0, 0);
    this.params__ = new h3d.VectorImpl@664(0, 0, 0);
    this.color__ = new h3d.VectorImpl@664(0, 0, 0);
    this.enableSpecular__ = false;
    // __constructor__@3459
    __constructor__(this);
    this.color__.x = 1;
    this.color__.y = 1;
    this.color__.z = 1;
    this.params__.x = 0;
    this.params__.y = 0;
    this.params__.z = 1;
  }
}

