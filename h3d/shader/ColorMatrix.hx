// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.$ColorMatrix extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__(_: hl.types.ArrayBytes_Float) {
    this.enabled__ = true;
    this.matrix__ = new h3d.MatrixImpl@649();
    // __constructor__@3459
    __constructor__(this);
    if (m != null) {
      // loadValues@4184
      this.matrix__.loadValues(m);
    } else {
      // identity@4147
      this.matrix__.identity();
    }
  }
}

