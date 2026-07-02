// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.earcut.EarNode {
  var next: hxd.earcut.EarNode;
  var prev: hxd.earcut.EarNode;
  var nextZ: hxd.earcut.EarNode;
  var prevZ: hxd.earcut.EarNode;
  var allocNext: hxd.earcut.EarNode;
  var x: Float;
  var y: Float;
  var i: Int;
  var z: Int;
  var steiner: Bool;

  static function __constructor__(_: hxd.earcut.EarNode) {}
}

