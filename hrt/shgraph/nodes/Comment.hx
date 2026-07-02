// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.nodes.$Comment extends hl.Class {

  dynamic function __constructor__() {
    this.height = 200;
    this.width = 200;
    this.comment = "Comment";
    // __constructor__@29104
    __constructor__(this);
  }
}

class hrt.shgraph.nodes.Comment extends hrt.shgraph.ShaderNode {
  var comment: <none>;
  var width: Float;
  var height: Float;

  static function __constructor__(_: hrt.shgraph.nodes.Comment) {
    this.height = 200;
    this.width = 200;
    this.comment = "Comment";
    // __constructor__@29104
    __constructor__(this);
  }

  function generate(_: hrt.shgraph.NodeGenContext) {}

  function canHavePreview(): Bool {
    return false;
  }
}

