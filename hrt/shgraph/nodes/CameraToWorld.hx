// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.nodes.$CameraToWorld extends hl.Class {
  var SRC: <none>;
  var _variablesInfos: haxe.ds.IntMap;

  dynamic function __constructor__() {
    this.translate = false;
    // __constructor__@29126
    __constructor__(this);
  }
}

class hrt.shgraph.nodes.CameraToWorld extends hrt.shgraph.ShaderNodeHxsl {
  var translate: Bool;
  static var SRC: <none>;
  static var _variablesInfos: haxe.ds.IntMap;

  static function __constructor__(_: hrt.shgraph.nodes.CameraToWorld) {
    this.translate = false;
    // __constructor__@29126
    __constructor__(this);
  }
}

