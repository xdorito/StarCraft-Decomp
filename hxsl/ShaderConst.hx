// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl.ShaderConst {
  var v: hxsl.TVar;
  var pos: Int;
  var bits: Int;
  var globalId: Int;
  var next: hxsl.ShaderConst;

  static function __constructor__(v: hxsl.ShaderConst, pos: hxsl.TVar, bits: Int, _: Int) {
    this.v = v;
    this.pos = pos;
    this.bits = bits;
  }
}

