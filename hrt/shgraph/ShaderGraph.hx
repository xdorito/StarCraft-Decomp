// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.$SgType extends hl.Enum {
  var SgBool: other;
  var SgInt: other;
  var SgSampler: other;

  dynamic function SgFloat(): other {
    return SgFloat(reg0);
  }

  dynamic function SgGeneric(_: Function): other {
    return SgGeneric(reg0, reg1);
  }
}

class hrt.shgraph.$ShaderGraphVariable extends hl.Class {

  dynamic function __constructor__(type: <none>, defValue: other, isColor: Dynamic, isGlobal: other, _: other) {
    this.isGlobal = false;
    this.isColor = false;
    this.name = name;
    this.type = type;
    this.defValue = defValue;
    if (isColor != null) {
      this.isColor = isColor;
    }
    if (isGlobal != null) {
      this.isGlobal = isGlobal;
    }
  }
}

class hrt.shgraph.$Graph extends hl.Class {

  dynamic function __constructor__(domain: hrt.shgraph.ShaderGraph, _: other) {
    this.domain = [unknown enum variant];
    this.parent = null;
    this.nodes = new haxe.ds.IntMap@344();
    this.current_node_id = 0;
    // alloc_array@333
    // <none>@334
    // alloc@626
    this.allParamDefaultValue = alloc(<none>(alloc_array([missing expr], 0)), true);
    this.cachedGen = null;
    this.parent = parent;
    this.domain = domain;
  }

  dynamic function areTypesCompatible(output: other): Bool {
    switch (input.constructorIndex) {
      default:
        // type_enum_eq@16377
        return type_enum_eq(input, output);
        switch (output.constructorIndex) {
          default:
            return false;
            return true;
            return true;
        }
        var fn = input.1;
        switch (output.constructorIndex) {
          default:
            return false;
            return true;
            return true;
        }
    }
  }
}

class hrt.shgraph.Graph {
  var cachedGen: other;
  var allParamDefaultValue: hl.types.ArrayDyn;
  var current_node_id: Int;
  var nodes: haxe.ds.IntMap;
  var parent: hrt.shgraph.ShaderGraph;
  var domain: other;

  static function __constructor__(parent: hrt.shgraph.Graph, domain: hrt.shgraph.ShaderGraph, _: other) {
    this.domain = [unknown enum variant];
    this.parent = null;
    this.nodes = new haxe.ds.IntMap@344();
    this.current_node_id = 0;
    // alloc_array@333
    // <none>@334
    // alloc@626
    this.allParamDefaultValue = alloc(<none>(alloc_array([missing expr], 0)), true);
    this.cachedGen = null;
    this.parent = parent;
    this.domain = domain;
  }

  static function areTypesCompatible(input: other, output: other): Bool {
    switch (input.constructorIndex) {
      default:
        // type_enum_eq@16377
        return type_enum_eq(input, output);
        switch (output.constructorIndex) {
          default:
            return false;
            return true;
            return true;
        }
        var fn = input.1;
        switch (output.constructorIndex) {
          default:
            return false;
            return true;
            return true;
        }
    }
  }

  function load(_: Dynamic) {
    this.nodes = new haxe.ds.IntMap@344();
    // getProperty@16404
    // getProperty@16404
    // generate@25460
    this.generate(getProperty(json, "nodes"), getProperty(json, "edges"));
  }

  function generate(edges: hl.types.ArrayDyn, _: hl.types.ArrayObj) {
    this.current_node_id = 0;
    while (nodes.get_length() > 0) {
      // get_length@552
      var n = nodes.array(0);
      0++;
      // createFromDynamic@29092
      var node = createFromDynamic(n, this);
      // set@2579
      this.nodes.set(node.id, node);
      if (node.id + 1 > this.current_node_id) {
      }
      this.current_node_id = this.current_node_id;
    }
    while (edges.length > 0) {
      if (edges.length <= 0) {
        var e = null;
      }
      e = edges.array[0];
      0++;
      if (e.inputNodeId == null) {
        e.inputNodeId = e["idInput"];
      }
      if (e.outputNodeId == null) {
        e.outputNodeId = e["idOutput"];
      }
    }
    while (edges.length > 0) {
      if (edges.length <= 0) {
        e = null;
      }
      e = edges.array[0];
      0++;
      // addEdge@25463
    }
  }

  function canAddEdge(_: other): Bool {
    // get@2580
    var node = this.nodes.get(edge.inputNodeId);
    // get@2580
    var output = this.nodes.get(edge.outputNodeId);
    var inputs = node.id();
    var outputs = output.x();
    if (edge.inputId != null) {
      if (inputs.length <= edge.inputId) {
        return false;
      }
    }
    if (edge.outputId != null) {
      if (outputs.length <= edge.outputId) {
        return false;
      }
    }
    if (inputs.length <= edge.inputId) {
    }
    var inputType = inputs.array[edge.inputId].type;
    if (outputs.length <= edge.outputId) {
    }
    var outputType = outputs.array[edge.outputId].type;
    // areTypesCompatible@25477
    if (!areTypesCompatible(inputType, outputType)) {
      return false;
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var hasCycle = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = hasCycle;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@35774
    if (hasCycle.length <= 0) {
      // __expand@84
      hasCycle.__expand(0);
    }
    hasCycle.array[0] = (node: other, visited: hrt.shgraph.ShaderNode, _: haxe.ds.ObjectMap) -> {
      if (reg2 != null) {
        // copy@2574
      }
      visited = if (null != null) {
        null;
      } else {
        new haxe.ds.ObjectMap@347();
      };
      // get@2568
      if (visited.get(visited) != null) {
        return true;
      }
      // set@2567
      visited.set(visited, true);
      while (visited.connections.length > 0) {
        if (visited.connections.length <= 0) {
          var conn = null;
        }
        conn = visited.connections.array[0];
        var id = 0;
        id++;
        if (conn != null) {
          if (node.0.length <= 0) {
          }
          if (node.0.array[0](conn.from, visited)) {
            return true;
          }
        }
      }
      // check@14
      var asShaderVar = if (hrt.shgraph.nodes.$ShaderVar.check(visited)) {
        visited;
      } else {
        null;
      };
      if (asShaderVar != null) {
        var variable = if (node.1.parent.variables.length <= asShaderVar.varId) {
          null;
        } else {
          node.1.parent.variables.array[asShaderVar.varId];
        };
        if (variable.isGlobal) {
          // check@14
          var write = if (hrt.shgraph.nodes.$VarWrite.check(asShaderVar)) {
            asShaderVar;
          } else {
            null;
          };
          if (write != null) {
            // iterator@2584
            node = node.1.nodes.iterator();
            while (node.hasNext()) {
              node = node.next();
              // check@14
              if (hrt.shgraph.nodes.$VarRead.check(node)) {
                var asRead = node;
              }
              asRead = null;
              if (asRead != null) {
              }
              if (asRead.varId != write.varId) {
                continue;
              }
              if (node.0.length <= 0) {
              }
              if (node.0.array[0](asRead, visited)) {
                return true;
              }
            }
          }
        } else {
          // check@14
          if (hrt.shgraph.nodes.$VarRead.check(visited)) {
          }
          // findLocalVarWrite@25462
          write = node.1.findLocalVarWrite(null);
          if (write != null) {
            if (node.0.length <= 0) {
            }
            if (node.0.array[0](write, visited)) {
              return true;
            }
          }
        }
      }
      return false;
    };
    var prev = if (node.connections.length <= edge.inputId) {
      null;
    } else {
      node.connections.array[edge.inputId];
    };
    if (node.connections.length <= edge.inputId) {
      // __expand@84
      node.connections.__expand(edge.inputId);
    }
    node.connections.array[edge.inputId] = {from: output, outputId: edge.outputId};
    if (hasCycle.length <= 0) {
    }
    var res = hasCycle.array[0](node, null);
    if (node.connections.length <= edge.inputId) {
      // __expand@84
      node.connections.__expand(edge.inputId);
    }
    node.connections.array[edge.inputId] = prev;
    if (res) {
      return false;
    }
    return true;
  }

  function findLocalVarWrite(_: hrt.shgraph.nodes.VarRead): hrt.shgraph.nodes.VarWrite {
    if (read == null) {
      return null;
    }
    // closure : <none>@35775
    if (read.<none> == null) {
    } else {
      // closure : <none>@35776
    }
    // find@15959
    return find(this.nodes, read.<none>.<none>);
  }

  function addEdge(checkCycles: other, _: other): Bool {
    checkCycles = if (checkCycles == null) {
      true;
    } else {
      checkCycles;
    };
    // get@2580
    var node = this.nodes.get(edge.inputNodeId);
    // get@2580
    var output = this.nodes.get(edge.outputNodeId);
    var inputs = node.id();
    var outputs = output.x();
    var outputId = edge.outputId;
    var inputId = edge.inputId;
    output = if (outputs.length <= outputId) {
      null;
    } else {
      outputs.array[outputId];
    };
    if (output != null) {
    }
    if (output.name != edge.nameOutput) {
      while (outputs.length > 0) {
        if (outputs.length <= 0) {
          var o = null;
        }
        o = outputs.array[0];
        var id = 0;
        id++;
        if (o.name == edge.nameOutput) {
          outputId = id;
          break;
        }
      }
    }
    var input = if (inputs.length <= inputId) {
      null;
    } else {
      inputs.array[inputId];
    };
    if (input != null) {
    }
    if (input.name != edge.nameInput) {
      while (inputs.length > 0) {
        if (inputs.length <= 0) {
          var i = null;
        }
        i = inputs.array[0];
        id = 0;
        id++;
        if (i.name == edge.nameInput) {
          inputId = id;
          break;
        }
      }
    }
    if (node.connections.length <= inputId) {
      // __expand@84
      node.connections.__expand(inputId);
    }
    node.connections.array[inputId] = {from: output, outputId: outputId};
    return true;
  }

  function addNode(_: hrt.shgraph.ShaderNode) {
    // set@2579
    this.nodes.set(shNode.id, shNode);
  }

  function removeEdge(inputId: Int, update: Int, _: other) {
    update = if (update == null) {
      true;
    } else {
      update;
    };
    // get@2580
    var node = this.nodes.get(idNode);
    if (node.connections.length <= inputId) {
    }
    if (node.connections.array[inputId] == null) {
      return;
    }
    if (node.connections.length <= inputId) {
      // __expand@84
      node.connections.__expand(inputId);
    }
    node.connections.array[inputId] = null;
  }

  function setPosition(x: Int, y: Float, _: Float) {
    // get@2580
    var node = this.nodes.get(idNode);
    node.x = x;
    node.y = y;
  }

  function getNodes(): haxe.ds.IntMap {
    return this.nodes;
  }

  function getNode(_: Int): hrt.shgraph.ShaderNode {
    // get@2580
    return this.nodes.get(id);
  }

  function getParameter(_: Int): other {
    // getParameter@25444
    return this.parent.getParameter(id);
  }

  function hasCycle(): Bool {
    var ctx = new hrt.shgraph.ShaderGraphGenContext@29653(this, false);
    // initNodes@35757
    ctx.initNodes();
    // sortGraph@35759
    var res = ctx.sortGraph();
    if (res == null) {
    }
    return false;
  }

  function removeNode(_: Int) {
    // remove@2582
  }

  function saveToDynamic(): Dynamic {
    // alloc_array@333
    // <none>@334
    var edgesJson = <none>(alloc_array([missing expr], 0));
    // iterator@2584
    var n = this.nodes.iterator();
    while (n.hasNext()) {
      n = n.next();
      while (n.connections.length > 0) {
        if (n.connections.length <= 0) {
          var connection = null;
        }
        connection = n.connections.array[0];
        var inputId = 0;
        inputId++;
        if (connection == null) {
          continue;
        }
        var outputId = connection.outputId;
        if (connection.from.x().length <= outputId) {
        }
        if (n.id().length <= inputId) {
        }
        // push@64
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // iterator@2584
    n = this.nodes.iterator();
    while (n.hasNext()) {
      n = n.next();
      // serializeToDynamic@29093
      // push@559
    }
    var json = {edges: edgesJson, nodes: alloc(<none>(alloc_array([missing expr], 0)), true)};
    return json;
  }

  function mapShaderVar(_: Function): Bool {
    // iterator@2584
    var node = this.nodes.iterator();
    while (node.hasNext()) {
      node = node.next();
      // check@14
      if (hrt.shgraph.nodes.$ShaderVar.check(node)) {
        var asVar = node;
      }
      asVar = null;
      if (asVar != null) {
        if (cb(asVar) == false) {
          return false;
        }
      }
    }
    return true;
  }
}

class hrt.shgraph.ShaderGraph extends hrt.prefab.Prefab {
  var graphs: hl.types.ArrayObj;
  var variables: hl.types.ArrayObj;
  var cachedDef: other;
  var allParameters: hl.types.ArrayDyn;
  var current_param_id: Int;
  var parametersAvailable: haxe.ds.IntMap;
  static var shaderGraphCache: haxe.ds.StringMap;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.shgraph.$ShaderGraph.serializablePropsFields == null) {
      // alloc_array@333
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 7)[0] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 7)[1] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 7)[2] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 7)[3] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 7)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 7)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 7)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.shgraph.$ShaderGraph.serializablePropsFields = <none>(alloc_array([missing expr], 7));
    }
    return hrt.shgraph.$ShaderGraph.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.shgraph.ShaderGraph, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.parametersAvailable = new haxe.ds.IntMap@344();
    this.current_param_id = 0;
    // alloc_array@333
    // <none>@334
    // alloc@626
    this.allParameters = alloc(<none>(alloc_array([missing expr], 0)), true);
    this.cachedDef = null;
    // alloc_array@333
    // <none>@334
    this.variables = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.graphs = <none>(alloc_array([missing expr], 0));
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }

  static function setParamValue(shader: hxsl.DynamicShader, variable: hxsl.TVar, value: Dynamic) {
    try {
      switch (variable.type.constructorIndex) {
        default:
          // setParamValue@21655
          shader.setParamValue(variable, value);
        case 5:
          var size = variable.type.0;
          if (size == 4) {
            if (value.length > 0) {
              if (value.length <= 0) {
              }
            }
            if (value.length > 1) {
              if (value.length <= 1) {
              }
            }
            if (value.length > 2) {
              if (value.length <= 2) {
              }
            }
            if (value.length > 3) {
              if (value.length <= 3) {
              }
            }
          } else {
            if (value.length > 0) {
              if (value.length <= 0) {
              }
            }
            if (value.length > 1) {
              if (value.length <= 1) {
              }
            }
            if (value.length > 2) {
              if (value.length <= 2) {
              }
            }
          }
        case 10:
      }
    }
  }

  static function resolveDynamicType(inputTypes: hl.types.ArrayObj, inVars: hl.types.ArrayObj): other {
    var dynamicType = [unknown enum variant];
    while (inputTypes.length > 0) {
      if (inputTypes.length <= 0) {
        var t = null;
      }
      t = inputTypes.array[0];
      var i = 0;
      i++;
      if (inVars.length <= i) {
        var targetInput = null;
      }
      targetInput = inVars.array[i];
      if (targetInput == null) {
        // thrown@23
        throw thrown("More input types than inputs")
      }
      if (!targetInput.isDynamic) {
        continue;
      }
      if (t != null) {
        switch (t.constructorIndex) {
          default:
            // string@388
            // __add__@21
            // __add__@21
            // thrown@23
            throw thrown("Type " + string(t) + " is incompatible with Dynamic")
            if (dynamicType == null) {
              dynamicType = [unknown enum variant];
            }
          case 5:
            var size = t.0;
            var t1 = t.1;
            if (dynamicType == null) {
              dynamicType = t;
            }
            switch (dynamicType.constructorIndex) {
              case 3:
                dynamicType = dynamicType;
              case 5:
                var size2 = dynamicType.0;
                var t2 = dynamicType.1;
                if (t1 != t2) {
                  // thrown@23
                  throw thrown("Incompatible vectors types")
                }
                if (size2 > size) {
                }
                dynamicType = TVec(size2, t1);
            }
        }
      }
    }
    return dynamicType;
  }

  function load(_: Dynamic) {
    // load@4809
    this.load(json);
    // alloc_array@333
    // <none>@334
    this.graphs = <none>(alloc_array([missing expr], 0));
    this.parametersAvailable = new haxe.ds.IntMap@344();
    if (this.cachedDef == null) {
      var path = this.shared.prefabSource;
      // get@532
      var cache = hrt.shgraph.$ShaderGraph.shaderGraphCache.get(path);
      if (cache != null) {
        this.cachedDef = cache.def;
      }
    }
    if (json["variables"] != null) {
    } else {
      // alloc_array@333
      // <none>@334
      // alloc@626
    }
    while (alloc(<none>(alloc_array([missing expr], 0)), true).get_length() > 0) {
      // get_length@552
      var variable = alloc(<none>(alloc_array([missing expr], 0)), true).array(0);
      0++;
    }
    if (json["parameters"] != null) {
    }
    while (this.variables.length > 0) {
      if (this.variables.length <= 0) {
        var domain = null;
      }
      domain = this.variables.array[0];
      0++;
      var graph = new hrt.shgraph.Graph@5826(this, this.variables.array[0]);
      if (this.variables.array[0] != null) {
      }
    }
  }

  function copy(_: hrt.prefab.Prefab) {
    // thrown@23
    throw thrown("Shadergraph is not meant to be put in a prefab tree. Use a dynamic shader that references this shadergraph instead")
  }

  function save(): Dynamic {
    // save@4811
    var json = this.save();
    // alloc_array@333
    // <none>@334
    // iterator@2584
    var p = this.parametersAvailable.iterator();
    while (p.hasNext()) {
      p = p.next();
      // alloc_array@333
      // enumConstructor@16378
      alloc_array([missing expr], 2)[0] = enumConstructor(p.type);
      // enumParameters@16381
      // toString@566
      alloc_array([missing expr], 2)[1] = enumParameters(p.type).toString();
      // <none>@334
      // push@64
    }
    json.parameters = <none>(alloc_array([missing expr], 0));
    // closure : <none>@35769
    if ((a: other, b: other) -> {
      // dyn_compare@16406
      return dyn_compare(a.index, b.index);
    } == null) {
    } else {
      // closure : <none>@35770
    }
    // sort@68
    json.parameters.sort((a: other, b: other) -> {
      // dyn_compare@16406
      return dyn_compare(a.index, b.index);
    }.<none>);
    while (json.parameters.get_length() > 0) {
      // get_length@552
      p = json.parameters.array(0);
      var i = 0;
      i++;
      p["index"] = i;
    }
    // alloc_array@333
    // <none>@334
    while (this.variables.length > 0) {
      if (this.variables.length <= 0) {
        var variable = null;
      }
      variable = this.variables.array[0];
      0++;
      // serializeSgType@35771
      // push@64
    }
    json.variables = <none>(alloc_array([missing expr], 0));
    while (this.graphs.length > 0) {
      if (this.graphs.length <= 0) {
        var graph = null;
      }
      graph = this.graphs.array[0];
      0++;
      // enumConstructor@16378
      var serName = enumConstructor(graph.domain);
      // saveToDynamic@25472
      // setField@15989
      setField(json, serName, graph.saveToDynamic());
    }
    return json;
  }

  function saveToText(): <none> {
    // save@25439
    // print@16673
    return print(this.save(), null, "	");
  }

  function compile(_: other): other {
    var previewDomain = options.previewDomain;
    if (this.cachedDef != null) {
      return this.cachedDef;
    }
    // alloc_array@333
    // <none>@334
    var inits = <none>(alloc_array([missing expr], 0));
    if (this.shared.currentPath != null) {
    }
    // alloc_array@333
    // <none>@334
    // alloc_array@333
    // <none>@334
    var nodeGen = new hrt.shgraph.NodeGenContext@6675(null, [unknown enum variant]);
    if (options.explicitVarNames != null) {
    }
    if (options.explicitVarNames) {
    }
    nodeGen.explicitVarNames = false;
    nodeGen.previewDomain = previewDomain;
    while (this.graphs.length > 0) {
      if (this.graphs.length <= 0) {
        var graph = null;
      }
      graph = this.graphs.array[0];
      var i = 0;
      i++;
      if (previewDomain != null) {
        if (previewDomain != graph.domain) {
          continue;
        }
      }
      nodeGen.domain = graph.domain;
      nodeGen.graph = graph;
      var ctx = new hrt.shgraph.ShaderGraphGenContext@29653(graph, null);
      // generate@35758
      var gen = ctx.generate(nodeGen);
      if (previewDomain != null) {
      }
      switch (graph.domain.constructorIndex) {
        case 0:
          var fnKind = [unknown enum variant];
        case 1:
          fnKind = [unknown enum variant];
      }
      // enumConstructor@16378
      // toLowerCase@1
      var functionName = enumConstructor(fnKind).toLowerCase();
      // alloc_array@333
      // <none>@334
      alloc_array([missing expr], 0)[0] = {args: <none>(alloc_array([missing expr], 0)), ret: [unknown enum variant]};
      var funcVar = new hxsl.TVar@438(allocVarId(), functionName, TFun(<none>(alloc_array([missing expr], 0))), [unknown enum variant], null, null);
      // alloc_array@333
      // <none>@334
      var fn = {args: <none>(alloc_array([missing expr], 0)), expr: gen, kind: fnKind, ref: funcVar, ret: [unknown enum variant]};
    }
    var v = [missing expr];
    while (v.hasNext()) {
      v = v.next();
    }
    var externs = this.graphs;
    // closure : <none>@35772
    if ((a: hrt.shgraph.ExternVarDef, b: hrt.shgraph.ExternVarDef) -> {
      if (a.paramIndex != null) {
      }
      if (b.paramIndex != null) {
      }
      // dyn_compare@16406
      return dyn_compare(-1, -1);
    } == null) {
    } else {
      // closure : <none>@35773
    }
    while (externs.length > 0) {
      if (externs.length <= 0) {
        v = null;
      }
      v = externs.array[0];
      0++;
      if (v.v.name == "emissiveMask") {
        new dynobj@10325()["fileName"] = "hrt/shgraph/ShaderGraph.hx";
        new dynobj@10325()["lineNumber"] = 598;
        new dynobj@10325()["className"] = "hrt.shgraph.ShaderGraph";
        new dynobj@10325()["methodName"] = "compile";
        trace("break");
      }
      if (previewDomain != null) {
        if (v.paramIndex == null) {
          funcVar = new hxsl.TVar@438();
          // get@532
          if (getGlobalNameMap().get("break") == null) {
            var c = v.v;
            var isInput = false;
            while (c != null) {
              if (c.kind == [unknown enum variant]) {
                isInput = true;
                break;
              }
              c = c.parent;
            }
            if (isInput) {
              // removeFromParent@29180
              removeFromParent(v.v);
              // replace@490
              // __add__@21
              v.v.name = replace("break", ".", "_") + "_SG";
              v.v.kind = [unknown enum variant];
              switch (v.v.type.constructorIndex) {
                default:
                  // __add__@21
                  // __add__@21
                  // string@388
                  // __add__@21
                  // __add__@21
                  // thrown@23
                  throw thrown("Can not default initialize global vaiable " + "break" + " in preview shader (type " + string(v.v.type) + ")")
                  if (null != null) {
                  }
                  var expr = new hxsl.TExpr@506(TConst(CInt(0)), [unknown enum variant], hrt.shgraph.$AstTools.defPos);
                case 3:
                  if (null != null) {
                  }
                  expr = new hxsl.TExpr@506(TConst(CFloat(0)), [unknown enum variant], hrt.shgraph.$AstTools.defPos);
                case 5:
                  if (v.v.type.1.constructorIndex == 1) {
                    var size = v.v.type.0;
                    // alloc_bytes@14396
                    // allocF64@57
                    i = 0;
                    while (size > i) {
                      i++;
                      // push@166
                    }
                    switch (reg75.length) {
                      default:
                        // itos@24
                        // __alloc__@16
                        // __add__@21
                        // thrown@23
                        throw thrown("Can't create a vector of size " + reg75.length)
                      case 3:
                      case 4:
                    }
                    // alloc_array@333
                    // <none>@334
                    while (allocF64(alloc_bytes(0), 0).length > 0) {
                      if (allocF64(alloc_bytes(0), 0).length <= 0) {
                      }
                      0++;
                      if (null != null) {
                      }
                      // push@64
                    }
                    if (null != null) {
                    }
                    if (null != null) {
                    }
                    expr = new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], hrt.shgraph.$AstTools.defPos), <none>(alloc_array([missing expr], 0))), TVec(allocF64(alloc_bytes(0), 0).length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos);
                  }
                  // __add__@21
                  // __add__@21
                  // string@388
                  // __add__@21
                  // __add__@21
                  // thrown@23
                  throw thrown("Can not default initialize global vaiable " + "break" + " in preview shader (type " + string(v.v.type) + ")")
                case 6:
                  // alloc_bytes@14396
                  alloc_bytes(24)[0 << 3] = 1;
                  0++;
                  alloc_bytes(24)[0 << 3] = 0;
                  0++;
                  alloc_bytes(24)[0 << 3] = 0;
                  0++;
                  // allocF64@57
                  switch (allocF64(alloc_bytes(24), 3).length) {
                    default:
                      // itos@24
                      // __alloc__@16
                      // __add__@21
                      // thrown@23
                      throw thrown("Can't create a vector of size " + allocF64(alloc_bytes(24), 3).length)
                    case 3:
                    case 4:
                  }
                  // alloc_array@333
                  // <none>@334
                  while (allocF64(alloc_bytes(24), 3).length > 0) {
                    if (allocF64(alloc_bytes(24), 3).length <= 0) {
                    }
                    0++;
                    if (null != null) {
                    }
                    // push@64
                  }
                  if (null != null) {
                  }
                  if (null != null) {
                  }
                  // alloc_bytes@14396
                  alloc_bytes(24)[0 << 3] = 0;
                  0++;
                  alloc_bytes(24)[0 << 3] = 1;
                  0++;
                  alloc_bytes(24)[0 << 3] = 0;
                  0++;
                  // allocF64@57
                  switch (allocF64(alloc_bytes(24), 3).length) {
                    default:
                      // itos@24
                      // __alloc__@16
                      // __add__@21
                      // thrown@23
                      throw thrown("Can't create a vector of size " + allocF64(alloc_bytes(24), 3).length)
                    case 3:
                    case 4:
                  }
                  // alloc_array@333
                  // <none>@334
                  while (allocF64(alloc_bytes(24), 3).length > 0) {
                    if (allocF64(alloc_bytes(24), 3).length <= 0) {
                    }
                    0++;
                    if (null != null) {
                    }
                    // push@64
                  }
                  if (null != null) {
                  }
                  if (null != null) {
                  }
                  // alloc_bytes@14396
                  alloc_bytes(24)[0 << 3] = 0;
                  0++;
                  alloc_bytes(24)[0 << 3] = 0;
                  0++;
                  alloc_bytes(24)[0 << 3] = 1;
                  0++;
                  // allocF64@57
                  switch (allocF64(alloc_bytes(24), 3).length) {
                    default:
                      // itos@24
                      // __alloc__@16
                      // __add__@21
                      // thrown@23
                      throw thrown("Can't create a vector of size " + allocF64(alloc_bytes(24), 3).length)
                    case 3:
                    case 4:
                  }
                  // alloc_array@333
                  // <none>@334
                  while (allocF64(alloc_bytes(24), 3).length > 0) {
                    if (allocF64(alloc_bytes(24), 3).length <= 0) {
                    }
                    0++;
                    if (null != null) {
                    }
                    // push@64
                  }
                  // alloc_array@333
                  alloc_array([missing expr], 3)[0] = new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], hrt.shgraph.$AstTools.defPos), <none>(alloc_array([missing expr], 0))), TVec(allocF64(alloc_bytes(24), 3).length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos);
                  alloc_array([missing expr], 3)[1] = new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], hrt.shgraph.$AstTools.defPos), <none>(alloc_array([missing expr], 0))), TVec(allocF64(alloc_bytes(24), 3).length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos);
                  if (null != null) {
                  }
                  if (null != null) {
                  }
                  alloc_array([missing expr], 3)[2] = new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], hrt.shgraph.$AstTools.defPos), <none>(alloc_array([missing expr], 0))), TVec(allocF64(alloc_bytes(24), 3).length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos);
                  // <none>@334
                  if (null != null) {
                  }
                  if (null != null) {
                  }
                  expr = new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], hrt.shgraph.$AstTools.defPos), <none>(alloc_array([missing expr], 3))), [unknown enum variant], hrt.shgraph.$AstTools.defPos);
                case 7:
                  // alloc_bytes@14396
                  alloc_bytes(32)[0 << 3] = 1;
                  0++;
                  alloc_bytes(32)[0 << 3] = 0;
                  0++;
                  alloc_bytes(32)[0 << 3] = 0;
                  0++;
                  alloc_bytes(32)[0 << 3] = 0;
                  0++;
                  // allocF64@57
                  switch (allocF64(alloc_bytes(32), 4).length) {
                    default:
                      // itos@24
                      // __alloc__@16
                      // __add__@21
                      // thrown@23
                      throw thrown("Can't create a vector of size " + allocF64(alloc_bytes(32), 4).length)
                    case 3:
                    case 4:
                  }
                  // alloc_array@333
                  // <none>@334
                  while (allocF64(alloc_bytes(32), 4).length > 0) {
                    if (allocF64(alloc_bytes(32), 4).length <= 0) {
                    }
                    0++;
                    if (null != null) {
                    }
                    // push@64
                  }
                  if (null != null) {
                  }
                  if (null != null) {
                  }
                  // alloc_bytes@14396
                  alloc_bytes(32)[0 << 3] = 0;
                  0++;
                  alloc_bytes(32)[0 << 3] = 1;
                  0++;
                  alloc_bytes(32)[0 << 3] = 0;
                  0++;
                  alloc_bytes(32)[0 << 3] = 0;
                  0++;
                  // allocF64@57
                  switch (allocF64(alloc_bytes(32), 4).length) {
                    default:
                      // itos@24
                      // __alloc__@16
                      // __add__@21
                      // thrown@23
                      throw thrown("Can't create a vector of size " + allocF64(alloc_bytes(32), 4).length)
                    case 3:
                    case 4:
                  }
                  // alloc_array@333
                  // <none>@334
                  while (allocF64(alloc_bytes(32), 4).length > 0) {
                    if (allocF64(alloc_bytes(32), 4).length <= 0) {
                    }
                    0++;
                    if (null != null) {
                    }
                    // push@64
                  }
                  if (null != null) {
                  }
                  if (null != null) {
                  }
                  // alloc_bytes@14396
                  alloc_bytes(32)[0 << 3] = 0;
                  0++;
                  alloc_bytes(32)[0 << 3] = 0;
                  0++;
                  alloc_bytes(32)[0 << 3] = 1;
                  0++;
                  alloc_bytes(32)[0 << 3] = 0;
                  0++;
                  // allocF64@57
                  switch (allocF64(alloc_bytes(32), 4).length) {
                    default:
                      // itos@24
                      // __alloc__@16
                      // __add__@21
                      // thrown@23
                      throw thrown("Can't create a vector of size " + allocF64(alloc_bytes(32), 4).length)
                    case 3:
                    case 4:
                  }
                  // alloc_array@333
                  // <none>@334
                  while (allocF64(alloc_bytes(32), 4).length > 0) {
                    if (allocF64(alloc_bytes(32), 4).length <= 0) {
                    }
                    0++;
                    if (null != null) {
                    }
                    // push@64
                  }
                  if (null != null) {
                  }
                  if (null != null) {
                  }
                  // alloc_bytes@14396
                  alloc_bytes(32)[0 << 3] = 0;
                  0++;
                  alloc_bytes(32)[0 << 3] = 0;
                  0++;
                  alloc_bytes(32)[0 << 3] = 0;
                  0++;
                  alloc_bytes(32)[0 << 3] = 1;
                  0++;
                  // allocF64@57
                  switch (allocF64(alloc_bytes(32), 4).length) {
                    default:
                      // itos@24
                      // __alloc__@16
                      // __add__@21
                      // thrown@23
                      throw thrown("Can't create a vector of size " + allocF64(alloc_bytes(32), 4).length)
                    case 3:
                    case 4:
                  }
                  // alloc_array@333
                  // <none>@334
                  while (allocF64(alloc_bytes(32), 4).length > 0) {
                    if (allocF64(alloc_bytes(32), 4).length <= 0) {
                    }
                    0++;
                    if (null != null) {
                    }
                    // push@64
                  }
                  // alloc_array@333
                  alloc_array([missing expr], 4)[0] = new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], hrt.shgraph.$AstTools.defPos), <none>(alloc_array([missing expr], 0))), TVec(allocF64(alloc_bytes(32), 4).length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos);
                  alloc_array([missing expr], 4)[1] = new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], hrt.shgraph.$AstTools.defPos), <none>(alloc_array([missing expr], 0))), TVec(allocF64(alloc_bytes(32), 4).length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos);
                  alloc_array([missing expr], 4)[2] = new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], hrt.shgraph.$AstTools.defPos), <none>(alloc_array([missing expr], 0))), TVec(allocF64(alloc_bytes(32), 4).length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos);
                  if (null != null) {
                  }
                  if (null != null) {
                  }
                  alloc_array([missing expr], 4)[3] = new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], hrt.shgraph.$AstTools.defPos), <none>(alloc_array([missing expr], 0))), TVec(allocF64(alloc_bytes(32), 4).length, [unknown enum variant]), hrt.shgraph.$AstTools.defPos);
                  // <none>@334
                  if (null != null) {
                  }
                  if (null != null) {
                  }
                  expr = new hxsl.TExpr@506(TCall(new hxsl.TExpr@506(TGlobal([unknown enum variant]), [unknown enum variant], hrt.shgraph.$AstTools.defPos), <none>(alloc_array([missing expr], 4))), [unknown enum variant], hrt.shgraph.$AstTools.defPos);
                case 10:
                  if (v.v.type.0.constructorIndex == 1) {
                    if (v.v.type.1 == false) {
                      v.v.name = "blackChannel";
                      v.v.kind = [unknown enum variant];
                      expr = null;
                    }
                    // __add__@21
                    // __add__@21
                    // string@388
                    // __add__@21
                    // __add__@21
                    // thrown@23
                    throw thrown("Can not default initialize global vaiable " + "break" + " in preview shader (type " + string(v.v.type) + ")")
                  }
                  // __add__@21
                  // __add__@21
                  // string@388
                  // __add__@21
                  // __add__@21
                  // thrown@23
                  throw thrown("Can not default initialize global vaiable " + "break" + " in preview shader (type " + string(v.v.type) + ")")
                case 17:
                  v.v.name = "blackChannel";
                  v.v.kind = [unknown enum variant];
                  expr = null;
              }
              if (expr != null) {
                if (null != null) {
                }
                if (null != null) {
                }
                v.__init__ = new hxsl.TExpr@506(TBinop([unknown enum variant], new hxsl.TExpr@506(TVar(v.v), v.v.type, hrt.shgraph.$AstTools.defPos), expr), new hxsl.TExpr@506(TVar(v.v), v.v.type, hrt.shgraph.$AstTools.defPos).t, hrt.shgraph.$AstTools.defPos);
              }
            }
          }
        }
      }
      if (v.v.parent == null) {
        // push@64
      }
      if (v.defValue != null) {
        if (v.v.kind.constructorIndex == 2) {
          // push@64
        }
        // thrown@23
        throw thrown("unsupported default value for variable kind")
      }
      if (v.__init__ != null) {
        // push@64
      }
    }
    if (nodeGen.shaderVariables == null) {
    } else {
      if (nodeGen.shaderVariables. == null) {
        nodeGen.shaderVariables. = nodeGen.shaderVariables;
      }
    }
    while (reg111.keys().hasNext()) {
      var id = reg111.keys().next();
      var variable = nodeGen.shaderVariables.get(id);
      if (null != null) {
      }
      if (this.variables.length <= id) {
      }
      if (null != null) {
      }
      // push@64
      // push@64
    }
    if ([missing expr].length != 0) {
      // alloc_array@333
      // <none>@334
      alloc_array([missing expr], 4)[0] = {args: <none>(alloc_array([missing expr], 0)), ret: [unknown enum variant]};
      funcVar = new hxsl.TVar@438(allocVarId(), "__init__", TFun(<none>(alloc_array([missing expr], 0))), [unknown enum variant], null, null);
      if (null != null) {
      }
      // alloc_array@333
      // <none>@334
    }
    var func = reg111.keys();
    while (func.hasNext()) {
      func = func.next();
    }
    var shared = new hxsl.SharedShader@435("", null);
    this.cachedDef = {inits: inits, shader: shared};
    var lastTime = 0;
    return this.cachedDef;
  }

  function makeShaderInstance(): hxsl.DynamicShader {
    // compile@25441
    var def = this.compile(new dynobj@10325());
    var s = new hxsl.DynamicShader@5213(def.shader, null);
    while (def.inits.length > 0) {
      if (def.inits.length <= 0) {
        var init = null;
      }
      init = def.inits.array[0];
      0++;
      // setParamValue@25480
      setParamValue(s, init.variable, init.value);
    }
    return s;
  }

  function generateParameter(type: <none>, _: other): hxsl.TVar {
    return new hxsl.TVar@438(0, name, type, [unknown enum variant], null, null);
  }

  function getParameter(_: Int): other {
    // get@2580
    return this.parametersAvailable.get(id);
  }

  function loadParameters(_: hl.types.ArrayDyn) {
    while (parameters.get_length() > 0) {
      // get_length@552
      var p = parameters.array(0);
      var i = 0;
      i++;
      // field@15987
      var typeString = field(p, "type");
      // isOfType@387
      if (isOfType(typeString, hl.types.$ArrayBase)) {
        if (typeString.array(1) != null) {
        }
        typeString.allowReinterpret(1, "");
        var enumParamsString = typeString.array(1)["split"](",");
        if ("TFloat" != typeString.array(0)) {
        }
        if ("TSampler" != typeString.array(0)) {
        }
        if ("TSampler2D" != typeString.array(0)) {
        }
        if ("TVec" != typeString.array(0)) {
          // string@388
          // __add__@21
          // thrown@23
          throw thrown("Couldn't unserialize type " + string(typeString.array(0)))
          p["type"] = [unknown enum variant];
          if (enumParamsString.length <= 0) {
          }
          // alloc_array@333
          if (enumParamsString.array[0] != null) {
          }
          // createEnum@16345
          alloc_array([missing expr], 2)[0] = createEnum(hxsl.$TexDimension, "T2D", null);
          if (enumParamsString.length <= 1) {
          }
          if (enumParamsString.array[1] == "true") {
          }
          alloc_array([missing expr], 2)[1] = false;
          // <none>@334
          // alloc@626
          var params = alloc(<none>(alloc_array([missing expr], 2)), true);
          // createEnum@16345
          p["type"] = createEnum(hxsl.$Type, typeString.array(0), params);
          p["type"] = TSampler([unknown enum variant], false);
        }
        // alloc_array@333
        if (enumParamsString.length <= 0) {
        }
        // parseInt@389
        alloc_array([missing expr], 2)[0] = parseInt(enumParamsString.array[0]);
        if (enumParamsString.length <= 1) {
        }
        // createEnum@16345
        alloc_array([missing expr], 2)[1] = createEnum(hxsl.$VecType, enumParamsString.array[1], null);
        // <none>@334
        // alloc@626
        params = alloc(<none>(alloc_array([missing expr], 2)), true);
        // createEnum@16345
        p["type"] = createEnum(hxsl.$Type, typeString.array(0), params);
      }
      // generateParameter@25443
      p["variable"] = this.generateParameter(p["name"], p["type"]);
      // set@2579
      this.parametersAvailable.set(p["id"], p);
      // __add__@391
      if (p["id"] + 1 > this.current_param_id) {
      }
      this.current_param_id = this.current_param_id;
    }
  }

  function setParameterTitle(newName: Int, _: <none>): Bool {
    // get@2580
    var p = this.parametersAvailable.get(id);
    if (p != null) {
      if (newName != null) {
        // iterator@2584
        p = this.parametersAvailable.iterator();
        while (p.hasNext()) {
          p = p.next();
          if (p.name == newName) {
            return false;
          }
        }
        p.name = newName;
        // generateParameter@25443
        p.variable = this.generateParameter(newName, p.type);
        return true;
      }
    }
    return false;
  }

  function setParameterDefaultValue(newDefaultValue: Int, _: Dynamic): Bool {
    // get@2580
    var p = this.parametersAvailable.get(id);
    if (p != null) {
      p.defaultValue = newDefaultValue;
      return true;
    }
    return false;
  }

  function removeParameter(_: Int) {
    // remove@2582
  }

  function mapShaderVar(_: Function) {
    while (this.graphs.length > 0) {
      if (this.graphs.length <= 0) {
        var graph = null;
      }
      graph = this.graphs.array[0];
      0++;
      // mapShaderVar@25473
      if (!graph.mapShaderVar(cb)) {
        return;
      }
    }
  }

  function getGraph(_: other): hrt.shgraph.Graph {
    if (this.graphs.length <= domain.constructorIndex) {
    }
    return this.graphs.array[domain.constructorIndex];
  }

  function make(_: hrt.prefab.ContextShared): hrt.prefab.Prefab {
    if (this.shared == sh) {
      sh = null;
    }
    if (sh == null) {
    }
    if (!this.shared.isInstance) {
      // makeClone@4768
      return this.makeClone(sh);
    }
    // shouldBeInstanciated@4808
    if (!this.shouldBeInstanciated()) {
      return this;
    }
    // __makeInternal@4767
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@4816
    this.copyFromDynamic(obj);
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4817
    this.copyFromOther(obj);
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4818
    obj = this.copyToDynamic(obj);
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4819
    this.postCloneInit();
    // alloc_array@333
    // <none>@334
    this.graphs = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.variables = <none>(alloc_array([missing expr], 0));
    this.cachedDef = null;
    // alloc_array@333
    // <none>@334
    // alloc@626
    this.allParameters = alloc(<none>(alloc_array([missing expr], 0)), true);
    this.current_param_id = 0;
    this.parametersAvailable = new haxe.ds.IntMap@344();
  }
}

class hrt.shgraph.$ExternVarDef extends hl.Class {

  dynamic function __constructor__(defValue: hxsl.TVar, __init__: Dynamic, paramIndex: hxsl.TExpr, _: other) {
    this.paramIndex = null;
    this.v = v;
    this.defValue = defValue;
    this.__init__ = __init__;
    if (paramIndex != null) {
      this.paramIndex = paramIndex;
    }
  }
}

class hrt.shgraph.$ShaderGraphGenContext extends hl.Class {

  dynamic function __constructor__(includePreviews: hrt.shgraph.Graph, _: other) {
    includePreviews = if (includePreviews == null) {
      false;
    } else {
      includePreviews;
    };
    // alloc_bytes@14396
    // allocI32@53
    this.inputNodes = allocI32(alloc_bytes(0), 0);
    this.graph = graph;
    this.includePreviews = includePreviews;
  }
}

class hrt.shgraph.$ShaderGraphCacheEntry extends hl.Class {

  dynamic function __constructor__(def: Float, _: other) {
    this.lastTime = lastTime;
    this.def = def;
  }
}

class hrt.shgraph._ShaderGraph.$ShaderGraph_Fields_ extends hl.Class {
  var angleUnits: hl.types.ArrayObj;

  dynamic function sgTypeToType(): other {
    switch (t.constructorIndex) {
      case 0:
        var n = t.0;
        if (n == 1) {
          return [unknown enum variant];
        }
        return TVec(n, [unknown enum variant]);
        return TSampler([unknown enum variant], false);
        return [unknown enum variant];
        return [unknown enum variant];
        var id = t.0;
        var consDtraint = t.1;
        // thrown@23
        throw thrown("Can't resolve generic without context")
    }
    return null;
  }

  dynamic function serializeSgType(): <none> {
    switch (t.constructorIndex) {
      case 0:
        var dimmension = t.0;
        // itos@24
        // __alloc__@16
        // __add__@21
        return "SgFloat," + dimmension;
        // enumConstructor@16378
        return enumConstructor(t);
        // thrown@23
        throw thrown("Can't serialize generic variables")
    }
    return null;
  }

  dynamic function ConstraintFloat(previousType: other): other {
    // closure : <none>@35778
    var getN = (type: other) -> {
      if (type == null) {
        return null;
      }
      switch (type.constructorIndex) {
        default:
          return null;
          return 1;
          if (type.1.constructorIndex == 1) {
            var n = type.0;
            return n;
          }
          return null;
      }
    };
    if (getN(newType) != null) {
      var oldN = getN(newType);
      var newN = oldN;
    } else {
      if (previousType != null) {
        return previousType;
      }
      return [unknown enum variant];
    }
    if (getN(previousType) != null) {
      oldN = getN(previousType);
    }
    var maxN = if (oldN > newN) {
      oldN;
    } else {
      newN;
    };
    switch (maxN) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("invalid float size " + maxN)
        return [unknown enum variant];
        return TVec(reg11, [unknown enum variant]);
    }
  }

  dynamic function unserializeSgType(): other {
    // split@7
    var split = s.split(",");
    // shift@66
    var name = split.shift();
    if (name == null) {
      // createEnum@16345
      return createEnum(hrt.shgraph.$SgType, name, null);
    }
    if (name == "SgFloat") {
      if (split.length <= 0) {
      }
      // parseInt@389
      return SgFloat(parseInt(split.array[0]));
    }
    // createEnum@16345
    return createEnum(hrt.shgraph.$SgType, name, null);
  }

  dynamic function getSgTypeDefVal(): Dynamic {
    switch (t.constructorIndex) {
      default:
        // string@388
        // __add__@21
        // thrown@23
        throw thrown("Can't have default value for type " + string(t))
        var n = t.0;
        if (n == 1) {
          return 0;
        }
        // alloc_array@333
        // <none>@334
        // alloc@626
        var i = 0;
        while (n > i) {
          i++;
          // push@559
        }
        return alloc(<none>(alloc_array([missing expr], 0)), true);
        return 0;
        return false;
    }
  }

  dynamic function typeToSgType(): other {
    switch (t.constructorIndex) {
      default:
        // thrown@23
        throw thrown("Unsuported type")
        return [unknown enum variant];
        return [unknown enum variant];
        return SgFloat(1);
        if (t.1.constructorIndex == 1) {
          var n = t.0;
          return SgFloat(n);
        }
        // thrown@23
        throw thrown("Unsuported type")
        if (t.0.constructorIndex == 1) {
          if (t.1 == false) {
            return [unknown enum variant];
          }
          // thrown@23
          throw thrown("Unsuported type")
        }
        // thrown@23
        throw thrown("Unsuported type")
    }
  }
}

class hrt.shgraph.ShaderGraphGenContext {
  var graph: hrt.shgraph.Graph;
  var includePreviews: Bool;
  var nodes: hl.types.ArrayObj;
  var inputNodes: hl.types.ArrayBytes_Int;

  static function __constructor__(graph: hrt.shgraph.ShaderGraphGenContext, includePreviews: hrt.shgraph.Graph, _: other) {
    includePreviews = if (includePreviews == null) {
      false;
    } else {
      includePreviews;
    };
    // alloc_bytes@14396
    // allocI32@53
    this.inputNodes = allocI32(alloc_bytes(0), 0);
    this.graph = graph;
    this.includePreviews = includePreviews;
  }

  function initNodes() {
    // alloc_array@333
    // <none>@334
    this.nodes = <none>(alloc_array([missing expr], 0));
    if (this.graph.nodes == null) {
    } else {
      if (this.graph.nodes. == null) {
        this.graph.nodes. = this.graph.nodes;
      }
    }
    while (reg10.keys().hasNext()) {
      var id = reg10.keys().next();
      var node = this.graph.nodes.get(id);
      // alloc_array@333
      // <none>@334
      // alloc_array@333
      // <none>@334
      if (this.nodes.length <= id) {
        // __expand@84
        this.nodes.__expand(id);
      }
      this.nodes.array[id] = {inputs: <none>(alloc_array([missing expr], 0)), node: node, outputs: <none>(alloc_array([missing expr], 0))};
    }
  }

  function generate(_: hrt.shgraph.NodeGenContext): hxsl.TExpr {
    // initNodes@35757
    this.initNodes();
    // sortGraph@35759
    var sortedNodes = this.sortGraph();
    if (genContext != null) {
    }
    genContext = new hrt.shgraph.NodeGenContext@6675(this.graph, this.graph.domain);
    // alloc_array@333
    // <none>@334
    var expressions = <none>(alloc_array([missing expr], 0));
    genContext.expressions = expressions;
    while (sortedNodes.length > 0) {
      if (sortedNodes.length <= 0) {
        var nodeId = 0;
      }
      nodeId = sortedNodes.bytes[0 << 2];
      0++;
      if (this.nodes.length <= nodeId) {
        var node = null;
      }
      node = this.nodes.array[nodeId];
      // initForNode@29121
      genContext.initForNode(node.node, node.inputs);
      node.node.y(genContext);
      while (genContext.outputs.length > 0) {
        if (genContext.outputs.length <= 0) {
        }
        var outputId = 0;
        outputId++;
        var expr = genContext.outputs.array[0];
        if (expr == null) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("null expr for output " + outputId)
        }
        if (node.outputs.length <= reg29) {
          var targets = null;
        }
        targets = targets.array[reg29];
        if (targets == null) {
          continue;
        }
        while (targets.length > 0) {
          if (targets.length <= 0) {
            var target = null;
          }
          target = targets.array[0];
          0++;
          if (this.nodes.length <= target.to) {
          }
          if (this.nodes.array[target.to].inputs.length <= target.input) {
            // __expand@84
            this.nodes.array[target.to].inputs.__expand(target.input);
          }
          this.nodes.array[target.to].inputs.array[target.input] = expr;
        }
      }
      // finishNode@29122
      genContext.finishNode();
    }
    if (hrt.shgraph.$Variables.Globals.length <= 21) {
    }
    // get@532
    var previewColor = genContext.globalVars.get(hrt.shgraph.$Variables.Globals.array[21].name);
    if (previewColor != null) {
      // getOrAllocateGlobal@29113
      var previewSelect = genContext.getOrAllocateGlobal(20);
      // getOrAllocateGlobal@29113
      var pixelColor = genContext.getOrAllocateGlobal(0);
      if (null != null) {
      }
      if (null != null) {
      }
      if (null != null) {
      }
      if (null != null) {
      }
      if (null != null) {
      }
      if (null != null) {
      }
      if (null != null) {
      }
      if (hrt.shgraph.$AstTools.defPos != null) {
      }
      // push@64
    }
    if (this.graph.parent.parametersAvailable == null) {
    } else {
      if (this.graph.parent.parametersAvailable. == null) {
        this.graph.parent.parametersAvailable. = this.graph.parent.parametersAvailable;
      }
    }
    while (reg66.keys().hasNext()) {
      var id = reg66.keys().next();
      var p = this.graph.parent.parametersAvailable.get(id);
      // get@532
      var global = genContext.globalVars.get(p.name);
      if (global == null) {
        continue;
      }
      global.defValue = p.defaultValue;
      global.paramIndex = p.index;
    }
    if (null != null) {
    }
    return new hxsl.TExpr@506(TBlock(expressions), [unknown enum variant], hrt.shgraph.$AstTools.defPos);
  }

  function sortGraph(): hl.types.ArrayBytes_Int {
    // alloc_bytes@14396
    // allocI32@53
    var nodeToExplore = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    var nodeTopology = <none>(alloc_array([missing expr], 0));
    // resize@83
    nodeTopology.resize(this.nodes.length);
    while (this.nodes.length > 0) {
      if (this.nodes.length <= 0) {
        var node = null;
      }
      node = this.nodes.array[0];
      var id = 0;
      id++;
      if (node == null) {
        continue;
      }
      // alloc_bytes@14396
      // allocI32@53
      if (nodeTopology.length <= id) {
        // __expand@84
        nodeTopology.__expand(id);
      }
      nodeTopology.array[id] = {incoming: 0, to: allocI32(alloc_bytes(0), 0)};
    }
    var totalEdges = 0;
    while (this.nodes.length > 0) {
      if (this.nodes.length <= 0) {
        node = null;
      }
      node = this.nodes.array[0];
      reg12++;
      id = 0;
      if (node == null) {
        continue;
      }
      var inst = node.node;
      var empty = true;
      var inputs = inst.id();
      // check@14
      if (hrt.shgraph.nodes.$ShaderVar.check(node.node)) {
        var asShaderVar = node.node;
      }
      asShaderVar = null;
      if (asShaderVar != null) {
        if (this.graph.parent.variables.length <= asShaderVar.varId) {
          var variable = null;
        }
        variable = this.graph.parent.variables.array[asShaderVar.varId];
        if (variable.isGlobal) {
          // check@14
          if (hrt.shgraph.nodes.$VarWrite.check(asShaderVar)) {
            var write = asShaderVar;
          }
          write = null;
          if (write != null) {
            while (this.nodes.length > 0) {
              if (this.nodes.length <= 0) {
                node = null;
              }
              node = this.nodes.array[0];
              0++;
              if (node != null) {
              }
              // check@14
              if (hrt.shgraph.nodes.$VarRead.check(null)) {
                var asRead = null;
              }
              asRead = null;
              if (asRead != null) {
              }
              if (asRead.varId != write.varId) {
                continue;
              }
              if (nodeTopology.length <= asRead.id) {
              }
              // push@302
              if (nodeTopology.length <= id) {
              }
              nodeTopology.array[id].incoming++;
              nodeTopology.array[id].incoming = nodeTopology.array[id].incoming;
              empty = false;
            }
          }
        }
        // check@14
        if (hrt.shgraph.nodes.$VarRead.check(node.node)) {
        }
        // findLocalVarWrite@25462
        write = this.graph.findLocalVarWrite(null);
        if (write != null) {
          if (nodeTopology.length <= write.id) {
          }
          // push@302
          if (nodeTopology.length <= id) {
          }
          nodeTopology.array[id].incoming++;
          nodeTopology.array[id].incoming = nodeTopology.array[id].incoming;
          empty = false;
        }
      }
      while (inst.connections.length > 0) {
        if (inst.connections.length <= 0) {
          var connection = null;
        }
        connection = inst.connections.array[0];
        var inputId = 0;
        inputId++;
        if (connection == null) {
          continue;
        }
        empty = false;
        var nodeOutputs = connection.from.x();
        if (this.nodes.length <= connection.from.id) {
        }
        var outputs = this.nodes.array[connection.from.id].outputs;
        if (outputs == null) {
          // alloc_array@333
          // <none>@334
          outputs = <none>(alloc_array([missing expr], 0));
          if (this.nodes.length <= connection.from.id) {
          }
          // alloc_array@333
          // <none>@334
          this.nodes.array[connection.from.id].outputs = <none>(alloc_array([missing expr], 0));
        }
        var outputId = connection.outputId;
        if (outputs.length <= outputId) {
          var output = null;
        }
        output = outputs.array[outputId];
        if (output == null) {
          // alloc_array@333
          // <none>@334
          output = <none>(alloc_array([missing expr], 0));
          if (outputs.length <= outputId) {
            // __expand@84
            outputs.__expand(outputId);
          }
          outputs.array[outputId] = output;
        }
        // push@64
        if (nodeTopology.length <= connection.from.id) {
        }
        // push@302
        if (nodeTopology.length <= id) {
        }
        nodeTopology.array[id].incoming++;
        nodeTopology.array[id].incoming = nodeTopology.array[id].incoming;
        totalEdges++;
      }
      if (empty) {
        // push@302
      }
    }
    // alloc_bytes@14396
    // allocI32@53
    var sortedNodes = allocI32(alloc_bytes(0), 0);
    while (nodeToExplore.length > 0) {
      // pop@301
      var currentNodeId = nodeToExplore.pop();
      // push@302
      if (nodeTopology.length <= currentNodeId) {
        var currentTopology = null;
      }
      currentTopology = nodeTopology.array[currentNodeId];
      while (currentTopology.to.length > 0) {
        if (currentTopology.to.length <= 0) {
          var to = 0;
        }
        to = currentTopology.to.bytes[0 << 2];
        0++;
        if (nodeTopology.length <= to) {
        }
        nodeTopology.array[to].incoming--;
        nodeTopology.array[to].incoming = nodeTopology.array[to].incoming;
        totalEdges--;
        if (nodeTopology.array[to].incoming == 0) {
          // push@302
        }
      }
    }
    if (totalEdges > 0) {
      return null;
    }
    return sortedNodes;
  }
}

static function <none>(a: other, b: other): Int {
  // dyn_compare@16406
  return dyn_compare(a.index, b.index);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(a: hrt.shgraph.ExternVarDef, b: hrt.shgraph.ExternVarDef): Int {
  if (a.paramIndex != null) {
  }
  if (b.paramIndex != null) {
  }
  // dyn_compare@16406
  return dyn_compare(-1, -1);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(node: other, visited: hrt.shgraph.ShaderNode, _: haxe.ds.ObjectMap): Bool {
  if (reg2 != null) {
    // copy@2574
  }
  visited = if (null != null) {
    null;
  } else {
    new haxe.ds.ObjectMap@347();
  };
  // get@2568
  if (visited.get(visited) != null) {
    return true;
  }
  // set@2567
  visited.set(visited, true);
  while (visited.connections.length > 0) {
    if (visited.connections.length <= 0) {
      var conn = null;
    }
    conn = visited.connections.array[0];
    var id = 0;
    id++;
    if (conn != null) {
      if (node.0.length <= 0) {
      }
      if (node.0.array[0](conn.from, visited)) {
        return true;
      }
    }
  }
  // check@14
  var asShaderVar = if (hrt.shgraph.nodes.$ShaderVar.check(visited)) {
    visited;
  } else {
    null;
  };
  if (asShaderVar != null) {
    var variable = if (node.1.parent.variables.length <= asShaderVar.varId) {
      null;
    } else {
      node.1.parent.variables.array[asShaderVar.varId];
    };
    if (variable.isGlobal) {
      // check@14
      var write = if (hrt.shgraph.nodes.$VarWrite.check(asShaderVar)) {
        asShaderVar;
      } else {
        null;
      };
      if (write != null) {
        // iterator@2584
        node = node.1.nodes.iterator();
        while (node.hasNext()) {
          node = node.next();
          // check@14
          if (hrt.shgraph.nodes.$VarRead.check(node)) {
            var asRead = node;
          }
          asRead = null;
          if (asRead != null) {
          }
          if (asRead.varId != write.varId) {
            continue;
          }
          if (node.0.length <= 0) {
          }
          if (node.0.array[0](asRead, visited)) {
            return true;
          }
        }
      }
    } else {
      // check@14
      if (hrt.shgraph.nodes.$VarRead.check(visited)) {
      }
      // findLocalVarWrite@25462
      write = node.1.findLocalVarWrite(null);
      if (write != null) {
        if (node.0.length <= 0) {
        }
        if (node.0.array[0](write, visited)) {
          return true;
        }
      }
    }
  }
  return false;
}

static function <none>(f: hrt.shgraph.nodes.VarRead, _: hrt.shgraph.ShaderNode): Bool {
  // check@14
  if (hrt.shgraph.nodes.$VarWrite.check(reg1)) {
  }
  if (null != null) {
  }
  if (null != null) {
  }
  if (null == f.varId) {
  }
  return false;
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

static function <none>(type: other): other {
  if (type == null) {
    return null;
  }
  switch (type.constructorIndex) {
    default:
      return null;
      return 1;
      if (type.1.constructorIndex == 1) {
        var n = type.0;
        return n;
      }
      return null;
  }
}

