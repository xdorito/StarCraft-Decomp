// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.nodes.$VarWrite extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@35760
    __constructor__(this);
  }
}

class hrt.shgraph.nodes.VarWrite extends hrt.shgraph.nodes.ShaderVar {
  var inputs: hl.types.ArrayObj;

  static function __constructor__(_: hrt.shgraph.nodes.VarWrite) {
    // __constructor__@35760
    __constructor__(this);
  }

  function getInputs(): hl.types.ArrayObj {
    if (this.inputs == null) {
      // alloc_array@333
      new dynobj@10325()["name"] = "error";
      new dynobj@10325()["type"] = [unknown enum variant];
      alloc_array([missing expr], 1)[0] = new dynobj@10325();
      // <none>@334
      this.inputs = <none>(alloc_array([missing expr], 1));
    }
    if (this.graph.parent.variables.length <= this.varId) {
    }
    if (this.graph.parent.variables.array[this.varId] != null) {
    }
    if (this.inputs.length <= 0) {
    }
    if (null != null) {
    }
    this.inputs.array[0].name = "error";
    if (this.graph.parent.variables.length <= this.varId) {
    }
    if (this.graph.parent.variables.array[this.varId] != null) {
    }
    if (this.inputs.length <= 0) {
    }
    if (null != null) {
    }
    this.inputs.array[0].type = [unknown enum variant];
    return this.inputs;
  }

  function generate(_: hrt.shgraph.NodeGenContext) {
    // getInput@29120
    var input = ctx.getInput(0, null);
    // getShaderVariable@29110
    var tVar = ctx.getShaderVariable(this.varId, input);
    if (null != null) {
    }
    // addPreview@29114
    ctx.addPreview(new hxsl.TExpr@506(TVar(tVar), tVar.type, hrt.shgraph.$AstTools.defPos));
  }
}

