// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.physics.collision.broadphase.$TreeNode extends hl.Class {
  var NULL_TREE_NODE: Int;

  dynamic function __constructor__() {
    this.height = -1;
    this.nextID = -1;
  }
}

class shiro.physics.collision.broadphase.TreeNode {
  var nextID: Int;
  var leftChild: Int;
  var rightChild: Int;
  var bodyID: Int;
  var height: Int;
  var aabb: other;
  static var NULL_TREE_NODE: Int;

  static function __constructor__(_: other) {
    this.height = -1;
    this.nextID = -1;
  }

  function getParentID(): Int {
    return this.nextID;
  }

  function getNextNodeID(): Int {
    return this.nextID;
  }

  function isLeaf(): Bool {
    if (this.height == 0) {
    }
    return false;
  }
}

