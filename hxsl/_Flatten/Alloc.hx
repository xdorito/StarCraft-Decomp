// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl._Flatten.Alloc {
  var t: other;
  var pos: Int;
  var size: Int;
  var g: hxsl.TVar;
  var v: hxsl.TVar;

  static function __constructor__(g: hxsl._Flatten.Alloc, t: hxsl.TVar, pos: other, size: Int, _: Int) {
    this.g = g;
    this.t = t;
    this.pos = pos;
    this.size = size;
  }
}

