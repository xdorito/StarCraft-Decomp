// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.$ShaderConst extends hl.Class {

  dynamic function __constructor__() {
    this.name = "";
    // __constructor__@29104
    __constructor__(this);
  }
}

class hrt.shgraph.ShaderConst extends hrt.shgraph.ShaderNode {
  var name: <none>;

  static function __constructor__(_: hrt.shgraph.ShaderConst) {
    this.name = "";
    // __constructor__@29104
    __constructor__(this);
  }

  function generate(_: hrt.shgraph.NodeGenContext) {}
}

