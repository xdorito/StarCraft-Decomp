// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class gfx.$ZAlphaShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__(isParam: Float, _: other) {
    isParam = if (isParam == null) {
      false;
    } else {
      isParam;
    };
    this.zValue__ = 0;
    this.alphaMasked__ = 0;
    this.reverseDepth__ = false;
    this.isParam__ = false;
    // __constructor__@3459
    __constructor__(this);
    this.alphaMasked__ = alphaMasked;
    this.constModified = true;
    this.isParam__ = isParam;
  }
}

