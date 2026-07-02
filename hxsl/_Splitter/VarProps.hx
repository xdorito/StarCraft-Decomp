// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl._Splitter.VarProps {
  var origin: hxsl.TVar;
  var v: hxsl.TVar;
  var read: Int;
  var write: Int;
  var local: Bool;
  var requireInit: Bool;

  static function __constructor__(v: hxsl._Splitter.VarProps, _: hxsl.TVar) {
    this.v = v;
    this.read = 0;
    this.write = 0;
  }
}

