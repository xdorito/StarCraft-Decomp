// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.$DirLight extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.enableSpecular__ = false;
    this.direction__ = new h3d.VectorImpl@664(0, 0, 0);
    this.color__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@3459
    __constructor__(this);
    this.color__.x = 1;
    this.color__.y = 1;
    this.color__.z = 1;
  }
}

