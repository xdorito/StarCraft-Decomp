// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.nodes.$VarRead extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@35760
    __constructor__(this);
  }
}

class hrt.shgraph.nodes.VarRead extends hrt.shgraph.nodes.ShaderVar {
  var outputs: hl.types.ArrayObj;

  static function __constructor__(_: hrt.shgraph.nodes.VarRead) {
    // __constructor__@35760
    __constructor__(this);
  }

  function getOutputs(): hl.types.ArrayObj {
    if (this.outputs == null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = {name: "error", type: [unknown enum variant]};
      // <none>@334
      this.outputs = <none>(alloc_array([missing expr], 1));
    }
    if (this.graph.parent.variables.length <= this.varId) {
    }
    if (this.graph.parent.variables.array[this.varId] != null) {
    }
    if (this.outputs.length <= 0) {
    }
    if (null != null) {
    }
    this.outputs.array[0].name = "error";
    if (this.graph.parent.variables.length <= this.varId) {
    }
    if (this.graph.parent.variables.array[this.varId] != null) {
    }
    if (this.outputs.length <= 0) {
    }
    if (null != null) {
    }
    this.outputs.array[0].type = [unknown enum variant];
    return this.outputs;
  }

  function generate(_: hrt.shgraph.NodeGenContext) {
    // getShaderVariable@29110
    if (null != null) {
    }
    // setOutput@29117
    ctx.setOutput(0, new hxsl.TExpr@506(TVar(ctx.getShaderVariable(this.varId, null)), ctx.getShaderVariable(this.varId, null).type, hrt.shgraph.$AstTools.defPos));
  }
}

