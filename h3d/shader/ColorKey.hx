// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.$ColorKey extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__(_: other) {
    v = if (v == null) {
      0;
    } else {
      v;
    };
    this.colorKey__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
  }
}

