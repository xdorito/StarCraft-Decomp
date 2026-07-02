// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.$DepthAwareUpsampling extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.depthThreshold__ = 1;
    this.inverseProj__ = new h3d.MatrixImpl@649();
    // __constructor__@6575
    __constructor__(this);
  }
}

