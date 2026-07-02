// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.nodes.$DecalProjection extends hl.Class {
  var SRC: <none>;
  var _variablesInfos: haxe.ds.IntMap;

  dynamic function __constructor__() {
    this.isWorldUV = false;
    // __constructor__@29126
    __constructor__(this);
  }
}

class hrt.shgraph.nodes.DecalProjection extends hrt.shgraph.ShaderNodeHxsl {
  var isWorldUV: Bool;
  static var SRC: <none>;
  static var _variablesInfos: haxe.ds.IntMap;

  static function __constructor__(_: hrt.shgraph.nodes.DecalProjection) {
    this.isWorldUV = false;
    // __constructor__@29126
    __constructor__(this);
  }

  function getConstValue(_: <none>): other {
    if (name == "isWorldUV") {
      if (this.isWorldUV) {
        return 1;
      }
      return 0;
    }
    return null;
  }
}

