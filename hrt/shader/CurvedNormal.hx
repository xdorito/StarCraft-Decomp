// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shader.$CurvedNormal extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__(_: other) {
    curvature = if (curvature == null) {
      1;
    } else {
      curvature;
    };
    this.curvature__ = 0;
    this.VERTEX__ = true;
    // __constructor__@3459
    __constructor__(this);
    this.curvature__ = curvature;
  }
}

