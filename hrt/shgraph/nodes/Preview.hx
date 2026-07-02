// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.nodes.$AlphaPreview extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    // __constructor__@3459
    __constructor__(this);
  }
}

class hrt.shgraph.nodes.$Preview extends hl.Class {
  var getInputs_inputs: hl.types.ArrayObj;

  dynamic function __constructor__() {
    this.previewID = 1;
    // __constructor__@29104
    __constructor__(this);
  }
}

class hrt.shgraph.nodes.Preview extends hrt.shgraph.ShaderNode {
  var previewID: Int;
  static var getInputs_inputs: hl.types.ArrayObj;

  static function __constructor__(_: hrt.shgraph.nodes.Preview) {
    this.previewID = 1;
    // __constructor__@29104
    __constructor__(this);
  }

  function getInputs(): hl.types.ArrayObj {
    return hrt.shgraph.nodes.$Preview.getInputs_inputs;
  }

  function generate(_: hrt.shgraph.NodeGenContext) {
    // getInput@29120
    var input = ctx.getInput(0, Const(0));
    // addPreview@29114
    ctx.addPreview(input);
  }
}

