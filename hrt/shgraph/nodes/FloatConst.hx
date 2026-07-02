// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.nodes.$FloatConst extends hl.Class {
  var getOutputs_output: hl.types.ArrayObj;

  dynamic function __constructor__() {
    this.value = 0;
    // __constructor__@35743
    __constructor__(this);
  }
}

class hrt.shgraph.nodes.FloatConst extends hrt.shgraph.ShaderConst {
  var value: Float;
  static var getOutputs_output: hl.types.ArrayObj;

  static function __constructor__(_: hrt.shgraph.nodes.FloatConst) {
    this.value = 0;
    // __constructor__@35743
    __constructor__(this);
  }

  function getOutputs(): hl.types.ArrayObj {
    return hrt.shgraph.nodes.$FloatConst.getOutputs_output;
  }

  function generate(_: hrt.shgraph.NodeGenContext) {
    if (null != null) {
    }
    // setOutput@29117
    ctx.setOutput(0, new hxsl.TExpr@506(TConst(CFloat(this.value)), [unknown enum variant], hrt.shgraph.$AstTools.defPos));
    // addPreview@29114
    ctx.addPreview(new hxsl.TExpr@506(TConst(CFloat(this.value)), [unknown enum variant], hrt.shgraph.$AstTools.defPos));
  }
}

