// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl._Linker.ShaderInfos {
  var uid: Int;
  var name: <none>;
  var priority: Int;
  var body: hxsl.TExpr;
  var usedFunctions: hl.types.ArrayObj;
  var deps: haxe.ds.ObjectMap;
  var readMap: haxe.ds.IntMap;
  var readVars: hl.types.ArrayObj;
  var writeMap: haxe.ds.IntMap;
  var writeVars: hl.types.ArrayObj;
  var processed: haxe.ds.IntMap;
  var stage: other;
  var onStack: Bool;
  var hasDiscard: Bool;
  var isCompute: Bool;
  var isBatchInit: Bool;
  var hasSyntax: Bool;
  var marked: Int;
  var added: Int;
  static var UID: Int;

  static function __constructor__(n: hxsl._Linker.ShaderInfos, s: <none>, _: other) {
    this.name = n;
    reg5++;
    hxsl._Linker.$ShaderInfos.UID = reg5;
    this.uid = hxsl._Linker.$ShaderInfos.UID;
    this.stage = s;
    this.processed = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.usedFunctions = <none>(alloc_array([missing expr], 0));
    this.readMap = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.readVars = <none>(alloc_array([missing expr], 0));
    this.writeMap = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.writeVars = <none>(alloc_array([missing expr], 0));
    this.marked = 0;
    this.added = 0;
  }
}

