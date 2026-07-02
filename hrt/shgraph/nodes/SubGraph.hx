// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.nodes.$SubGraph extends hl.Class {

  dynamic function __constructor__(_: <none>) {
    // __constructor__@29104
    __constructor__(this);
    this.pathShaderGraph = path;
  }
}

class hrt.shgraph.nodes.SubGraph extends hrt.shgraph.ShaderNode {
  var pathShaderGraph: <none>;

  static function __constructor__(path: hrt.shgraph.nodes.SubGraph, _: <none>) {
    // __constructor__@29104
    __constructor__(this);
    this.pathShaderGraph = path;
  }

  function generate(_: hrt.shgraph.NodeGenContext) {
    // load@11797
    // toPrefab@11790
    var shader = hxd.res.$Loader.currentInstance.load(this.pathShaderGraph).toPrefab().reloadedVersion();
    var graph = shader.getGraph(ctx.domain);
    var genCtx = new hrt.shgraph.ShaderGraphGenContext@29653(graph, false);
    // generate@35758
  }

  function getInputs(): hl.types.ArrayObj {
    // load@11797
    // toPrefab@11790
    var shader = hxd.res.$Loader.currentInstance.load(this.pathShaderGraph).toPrefab().reloadedVersion();
    var graph = shader.getGraph([unknown enum variant]);
    var genCtx = new hrt.shgraph.ShaderGraphGenContext@29653(graph, false);
    var nodeGenCtx = new hrt.shgraph.NodeGenContextSubGraph@29619(graph, null);
    // generate@35758
    // alloc_array@333
    // <none>@334
    var inputs = <none>(alloc_array([missing expr], 0));
    if (nodeGenCtx.globalInVars == null) {
    } else {
      if (nodeGenCtx.globalInVars. == null) {
        nodeGenCtx.globalInVars. = nodeGenCtx.globalInVars;
      }
    }
    while (reg25.keys().hasNext()) {
      var name = reg25.keys().next();
      var info = nodeGenCtx.globalInVars.get(name);
      // get@532
      var global = nodeGenCtx.globalVars.get(name);
      // typeToSgType@29160
      var t = typeToSgType(global.v.type);
      new dynobj@10325()["name"] = name;
      // typeToSgType@29160
      new dynobj@10325()["type"] = typeToSgType(info.type);
      if (inputs.length <= info.id) {
        // __expand@84
        inputs.__expand(info.id);
      }
      inputs.array[info.id] = new dynobj@10325();
    }
    return inputs;
  }

  function getOutputs(): hl.types.ArrayObj {
    // load@11797
    // toPrefab@11790
    var shader = hxd.res.$Loader.currentInstance.load(this.pathShaderGraph).toPrefab().reloadedVersion();
    var graph = shader.getGraph([unknown enum variant]);
    var genCtx = new hrt.shgraph.ShaderGraphGenContext@29653(graph, false);
    var nodeGenCtx = new hrt.shgraph.NodeGenContextSubGraph@29619(graph, null);
    // generate@35758
    // alloc_array@333
    // <none>@334
    var outputs = <none>(alloc_array([missing expr], 0));
    if (nodeGenCtx.globalOutVars == null) {
    } else {
      if (nodeGenCtx.globalOutVars. == null) {
        nodeGenCtx.globalOutVars. = nodeGenCtx.globalOutVars;
      }
    }
    while (reg25.keys().hasNext()) {
      var name = reg25.keys().next();
      var info = nodeGenCtx.globalOutVars.get(name);
      new dynobj@10325()["name"] = name;
      // typeToSgType@29160
      new dynobj@10325()["type"] = typeToSgType(info.type);
      if (outputs.length <= info.id) {
        // __expand@84
        outputs.__expand(info.id);
      }
      outputs.array[info.id] = new dynobj@10325();
    }
    return outputs;
  }
}

