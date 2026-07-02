// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.nodes.$WorldToObject extends hl.Class {
  var SRC: <none>;
  var _variablesInfos: haxe.ds.IntMap;

  dynamic function __constructor__() {
    this.translate = false;
    // __constructor__@29126
    __constructor__(this);
  }
}

class hrt.shgraph.nodes.WorldToObject extends hrt.shgraph.ShaderNodeHxsl {
  var translate: Bool;
  static var SRC: <none>;
  static var _variablesInfos: haxe.ds.IntMap;

  static function __constructor__(_: hrt.shgraph.nodes.WorldToObject) {
    this.translate = false;
    // __constructor__@29126
    __constructor__(this);
  }

  function getConstValue(_: <none>): other {
    if (name == "translate") {
      if (this.translate) {
        return 1;
      }
      return 0;
    }
    return null;
  }
}

