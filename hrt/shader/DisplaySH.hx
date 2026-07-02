// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shader.$DisplaySH extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.strength__ = 0;
    this.shCoefsBlue__ = new hl.types.ArrayBytes_Float@36();
    this.shCoefsGreen__ = new hl.types.ArrayBytes_Float@36();
    this.shCoefsRed__ = new hl.types.ArrayBytes_Float@36();
    this.SIZE__ = 0;
    this.order__ = 0;
    // __constructor__@3459
    __constructor__(this);
    this.strength__ = 1;
  }
}

