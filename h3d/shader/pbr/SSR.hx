// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.pbr.$SSRResolve extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    // __constructor__@6575
    __constructor__(this);
  }
}

class h3d.shader.pbr.$SSRFilter extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.invSize__ = new h3d.VectorImpl@664(0, 0, 0);
    this.mipLevel__ = 0;
    // __constructor__@6575
    __constructor__(this);
  }
}

