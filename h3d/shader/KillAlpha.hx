// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.shader.$KillAlpha extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__(_: other) {
    threshold = if (threshold == null) {
      0;
    } else {
      threshold;
    };
    this.threshold__ = 0;
    // __constructor__@3459
    __constructor__(this);
    this.threshold__ = threshold;
  }
}

