// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.AStarNode {
  var obj: Dynamic;
  var gScore: Float;
  var hScore: Float;
  var parent: lib.AStarNode;

  static function __constructor__(obj: lib.AStarNode, gScore: Dynamic, hScore: Float, parent: Float, _: lib.AStarNode) {
    this.obj = obj;
    this.gScore = gScore;
    this.hScore = hScore;
    this.parent = parent;
  }
}

