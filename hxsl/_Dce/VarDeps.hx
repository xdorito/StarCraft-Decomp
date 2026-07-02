// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl._Dce.VarDeps {
  var v: hxsl.TVar;
  var keep: Int;
  var used: Int;
  var deps: haxe.ds.IntMap;
  var adeps: hl.types.ArrayObj;

  static function __constructor__(v: hxsl._Dce.VarDeps, _: hxsl.TVar) {
    this.used = 0;
    this.keep = 0;
    this.v = v;
    this.deps = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.adeps = <none>(alloc_array([missing expr], 0));
  }
}

