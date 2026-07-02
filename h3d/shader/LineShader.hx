// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.$LineShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__(lengthScale: other, _: other) {
    width = if (width == null) {
      1.5;
    } else {
      width;
    };
    lengthScale = if (lengthScale == null) {
      1;
    } else {
      lengthScale;
    };
    this.width__ = 0;
    this.lengthScale__ = 0;
    // __constructor__@3459
    __constructor__(this);
    this.width__ = width;
    this.lengthScale__ = lengthScale;
  }
}

