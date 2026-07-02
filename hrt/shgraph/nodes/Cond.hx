// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.nodes.$Cond extends hl.Class {
  var getInputs_inputs: hl.types.ArrayObj;
  var getOutputs_output: hl.types.ArrayObj;
  var availableConditions: hl.types.ArrayObj;
  var conditionStrings: hl.types.ArrayObj;

  dynamic function __constructor__() {
    this.condition = [unknown enum variant];
    // __constructor__@29104
    __constructor__(this);
  }
}

class hrt.shgraph.nodes.Cond extends hrt.shgraph.ShaderNode {
  var condition: other;
  static var getInputs_inputs: hl.types.ArrayObj;
  static var getOutputs_output: hl.types.ArrayObj;
  static var availableConditions: hl.types.ArrayObj;
  static var conditionStrings: hl.types.ArrayObj;

  static function __constructor__(_: hrt.shgraph.nodes.Cond) {
    this.condition = [unknown enum variant];
    // __constructor__@29104
    __constructor__(this);
  }

  function getOutputs(): hl.types.ArrayObj {
    return hrt.shgraph.nodes.$Cond.getOutputs_output;
  }

  function getInputs(): hl.types.ArrayObj {
    return hrt.shgraph.nodes.$Cond.getInputs_inputs;
  }

  function generate(_: hrt.shgraph.NodeGenContext) {
    // getInput@29120
    var a = ctx.getInput(0, Const(0));
    // getInput@29120
    var b = ctx.getInput(1, Const(0));
    if (null != null) {
    }
    // setOutput@29117
    ctx.setOutput(0, new hxsl.TExpr@506(TBinop(this.condition, a, b), [unknown enum variant], hrt.shgraph.$AstTools.defPos));
    // addPreview@29114
    ctx.addPreview(new hxsl.TExpr@506(TBinop(this.condition, a, b), [unknown enum variant], hrt.shgraph.$AstTools.defPos));
  }

  function loadProperties(_: Dynamic) {
    // hasField@15988
    if (hasField(props, "condition")) {
      // field@15987
      // createEnum@16345
      this.condition = createEnum(haxe.macro.$Binop, field(props, "condition"), null);
    } else {
      this.condition = [unknown enum variant];
    }
  }

  function saveProperties(): Dynamic {
    if (this.condition == null) {
      if (hrt.shgraph.nodes.$Cond.availableConditions.length <= 0) {
      }
      this.condition = hrt.shgraph.nodes.$Cond.availableConditions.array[0];
    }
    // enumConstructor@16378
    var properties = {condition: enumConstructor(this.condition)};
    return properties;
  }
}

