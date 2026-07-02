// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.$ShaderGlobalInput extends hl.Class {
  var globalInputs: hl.types.ArrayObj;

  dynamic function __constructor__(_: other) {
    this.variableIdx = 0;
    // __constructor__@29104
    __constructor__(this);
    if (idx != null) {
    }
    this.variableIdx = this.variableIdx;
  }
}

class hrt.shgraph.ShaderGlobalInput extends hrt.shgraph.ShaderNode {
  var variableIdx: Int;
  var outputs: hl.types.ArrayObj;
  static var globalInputs: hl.types.ArrayObj;

  static function __constructor__(idx: hrt.shgraph.ShaderGlobalInput, _: other) {
    this.variableIdx = 0;
    // __constructor__@29104
    __constructor__(this);
    if (idx != null) {
    }
    this.variableIdx = this.variableIdx;
  }

  function getOutputs(): hl.types.ArrayObj {
    if (this.outputs == null) {
      if (hrt.shgraph.$ShaderGlobalInput.globalInputs.length <= this.variableIdx) {
      }
      var global = hrt.shgraph.$ShaderGlobalInput.globalInputs.array[this.variableIdx].g;
      var info = if (hrt.shgraph.$Variables.Globals.length <= global) {
        null;
      } else {
        hrt.shgraph.$Variables.Globals.array[global];
      };
      // alloc_array@333
      // typeToSgType@29160
      alloc_array([missing expr], 1)[0] = {name: "output", type: typeToSgType(info.type)};
      // <none>@334
      this.outputs = <none>(alloc_array([missing expr], 1));
    }
    return this.outputs;
  }

  function generate(_: hrt.shgraph.NodeGenContext) {
    if (hrt.shgraph.$ShaderGlobalInput.globalInputs.length <= this.variableIdx) {
    }
    var v = ctx.domain(hrt.shgraph.$ShaderGlobalInput.globalInputs.array[this.variableIdx].g);
    // setOutput@29117
    ctx.setOutput(0, v);
    if (v.t.constructorIndex == 10) {
      var uv = ctx.domain(6);
      if (null != null) {
      }
      [missing expr][0] = v;
      [missing expr][1] = uv;
      if (null != null) {
      }
      // addPreview@29114
      ctx.addPreview(new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], hrt.shgraph.$AstTools.defPos), hrt.shgraph.$ShaderGlobalInput.globalInputs), TVec(4, [unknown enum variant]), hrt.shgraph.$AstTools.defPos));
    } else {
      // addPreview@29114
      ctx.addPreview(v);
    }
  }

  function getAliases(group: <none>, description: <none>, _: <none>): hl.types.ArrayObj {
    // getAliases@29098
    var aliases = this.getAliases(name, group, description);
    while (hrt.shgraph.$ShaderGlobalInput.globalInputs.length > 0) {
      if (hrt.shgraph.$ShaderGlobalInput.globalInputs.length <= 0) {
        var input = null;
      }
      input = hrt.shgraph.$ShaderGlobalInput.globalInputs.array[0];
      var i = 0;
      i++;
      // __add__@21
      // __add__@21
      new dynobj@10325()["nameSearch"] = name + " - " + input.display;
      new dynobj@10325()["group"] = group;
      new dynobj@10325()["description"] = description;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = i;
      // <none>@334
      // alloc@626
      new dynobj@10325()["args"] = alloc(<none>(alloc_array([missing expr], 1)), true);
      // push@64
    }
    return aliases;
  }
}

