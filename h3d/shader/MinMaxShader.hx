// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.$CubeMinMaxShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.mat__ = new h3d.MatrixImpl@649();
    this.isMax__ = false;
    // __constructor__@6575
    __constructor__(this);
  }
}

class h3d.shader.$MinMaxShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.isMax__ = false;
    // __constructor__@6575
    __constructor__(this);
  }
}

