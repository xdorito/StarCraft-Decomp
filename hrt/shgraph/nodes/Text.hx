// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.nodes.$Text extends hl.Class {

  dynamic function __constructor__() {
    this.text = "";
    // __constructor__@29104
    __constructor__(this);
  }
}

class hrt.shgraph.nodes.Text extends hrt.shgraph.ShaderNode {
  var text: <none>;

  static function __constructor__(_: hrt.shgraph.nodes.Text) {
    this.text = "";
    // __constructor__@29104
    __constructor__(this);
  }

  function generate(_: hrt.shgraph.NodeGenContext) {}
}

