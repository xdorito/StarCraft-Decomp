// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.animgraph.$Parameter extends hl.Class {

  dynamic function __constructor__() {
    this.runtimeValue = 0;
    this.defaultValue = 0;
    this.name = null;
  }
}

class hrt.animgraph.AnimGraph extends hrt.prefab.Prefab {
  var animFolder: <none>;
  var nodes: hl.types.ArrayObj;
  var parameters: hl.types.ArrayObj;
  var nodeIdCount: Int;
  static var customResolverProvider: Function;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.animgraph.$AnimGraph.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 8)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "animFolder", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 8)[1] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 8)[2] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 8)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.animgraph.$AnimGraph.serializablePropsFields = <none>(alloc_array([missing expr], 8));
    }
    return hrt.animgraph.$AnimGraph.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.animgraph.AnimGraph, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.nodeIdCount = 0;
    // alloc_array@333
    // <none>@334
    this.parameters = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.nodes = <none>(alloc_array([missing expr], 0));
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }

  function makeInstance() {
    // thrown@23
    throw thrown("don't make this")
  }

  function getAnimation(modelCache: hrt.animgraph.nodes.AnimNode, resolver: h3d.prim.ModelCache, _: Function): hrt.animgraph.AnimGraphInstance {
    if (resolver == null) {
      if (hrt.animgraph.$AnimGraph.customResolverProvider != null) {
        resolver = hrt.animgraph.$AnimGraph.customResolverProvider(this);
      }
    }
    // fromAnimGraph@20482
    return fromAnimGraph(this, previewNode, modelCache, resolver);
  }

  function save(): Dynamic {
    // save@4811
    var json = this.save();
    var nodeIdMapping = new haxe.ds.ObjectMap@347();
    var parametersIdMapping = new haxe.ds.ObjectMap@347();
    while (this.nodes.length > 0) {
      if (this.nodes.length <= 0) {
        var node = null;
      }
      node = this.nodes.array[0];
      var i = 0;
      i++;
      // set@2567
      nodeIdMapping.set(node, i);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    var serializedNodes = alloc(<none>(alloc_array([missing expr], 0)), true);
    // alloc_array@333
    // <none>@334
    var serializedEdges = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var serializedParameters = <none>(alloc_array([missing expr], 0));
    while (this.parameters.length > 0) {
      if (this.parameters.length <= 0) {
        var parameter = null;
      }
      parameter = this.parameters.array[0];
      var id = 0;
      id++;
      // copyToDynamic@20423
      var serializedParameter = parameter.copyToDynamic(new dynobj@10325());
      // set@2567
      parametersIdMapping.set(parameter, id);
      if (serializedParameters.length <= id) {
        // __expand@84
        serializedParameters.__expand(id);
      }
      serializedParameters.array[id] = serializedParameter;
    }
    while (this.nodes.length > 0) {
      if (this.nodes.length <= 0) {
      }
      reg8++;
      id = 0;
      node = this.nodes.array[0];
      // serializeToDynamic@20428
      var nodeSer = node.serializeToDynamic();
      // push@559
      while (node.inputEdges.length > 0) {
        if (node.inputEdges.length <= 0) {
          var input = null;
        }
        input = node.inputEdges.array[0];
        var inputId = 0;
        inputId++;
        if (input == null) {
          continue;
        }
        // get@2568
        var output = nodeIdMapping.get(input.target);
        if (output == null) {
          // thrown@23
          throw thrown("Invalid output")
        }
        // push@64
      }
      // check@14
      if (hrt.animgraph.nodes.$FloatParameter.check(node)) {
        var param = node;
      }
      param = null;
      if (param != null) {
        // get@2568
        nodeSer.parameter = parametersIdMapping.get(param.parameter);
        if (nodeSer.parameter == null) {
          // thrown@23
          throw thrown("save impossible")
        }
      }
    }
    json.nodes = serializedNodes;
    json.edges = serializedEdges;
    json.parameters = serializedParameters;
    return json;
  }

  function load(_: Dynamic) {
    // load@4809
    this.load(json);
    // alloc_array@333
    // <none>@334
    this.nodes = <none>(alloc_array([missing expr], 0));
    this.nodeIdCount = 0;
    // alloc_array@333
    // <none>@334
    var unserializedParameters = <none>(alloc_array([missing expr], 0));
    if (json["parameters"] != null) {
      while (json["parameters"].get_length() > 0) {
        // get_length@552
        var parameter = json["parameters"].array(0);
        0++;
        var copyParameter = new hrt.animgraph.Parameter@25426();
        // copyFromDynamic@20421
        copyParameter.copyFromDynamic(parameter);
        // push@64
        copyParameter.runtimeValue = copyParameter.defaultValue;
      }
    }
    this.parameters = unserializedParameters;
    // alloc_array@333
    // <none>@334
    var unserializedNodes = <none>(alloc_array([missing expr], 0));
    if (json["nodes"] != null) {
      while (json["nodes"].get_length() > 0) {
        // get_length@552
        var nodeData = json["nodes"].array(0);
        0++;
        try {
          // createFromDynamic@20436
          var node = createFromDynamic(reg14);
          reg12++;
          this.nodeIdCount = reg12;
          node.id = this.nodeIdCount;
          // push@64
          // check@14
          if (hrt.animgraph.nodes.$FloatParameter.check(node)) {
            var param = node;
          }
          param = null;
          if (param != null) {
            if (this.parameters.length <= reg14["parameter"]) {
            }
            param.parameter = this.parameters.array[reg14["parameter"]];
          }
        }
        if (true) {
          // push@64
          // __add__@21
          // __add__@21
          // string@388
          // __add__@21
          // thrown@23
          throw thrown("Graph " + this.shared.prefabSource + " contains unknown node " + string(reg14["type"]))
        }
        throw this.parameters.array[reg14["parameter"]]
      }
    }
    if (json["edges"] != null) {
      while (json["edges"].length > 0) {
        if (json["edges"].length <= 0) {
          var edgeData = null;
        }
        edgeData = json["edges"].array[0];
        0++;
        if (unserializedNodes.length <= edgeData.input) {
          var input = null;
        }
        input = unserializedNodes.array[edgeData.input];
        if (input == null) {
          continue;
        }
        if (unserializedNodes.length <= edgeData.output) {
          var output = null;
        }
        output = unserializedNodes.array[edgeData.output];
        if (output == null) {
          continue;
        }
        if (input.inputEdges.length <= edgeData.inputId) {
          // __expand@84
          input.inputEdges.__expand(edgeData.inputId);
        }
        input.inputEdges.array[edgeData.inputId] = {outputIndex: edgeData.outputId, target: output};
      }
    }
    while (unserializedNodes.length > 0) {
      if (unserializedNodes.length <= 0) {
        node = null;
      }
      node = unserializedNodes.array[0];
      0++;
      if (node != null) {
        // push@64
      }
    }
  }

  function copy(_: hrt.prefab.Prefab) {
    // load@20414
    this.load(other.<field22>());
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
    this.animFolder = obj["animFolder"];
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4817
    this.copyFromOther(obj);
    obj = obj;
    this.animFolder = obj.animFolder;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4818
    obj = this.copyToDynamic(obj);
    if (this.animFolder != null) {
      obj["animFolder"] = this.animFolder;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4819
    this.postCloneInit();
    // alloc_array@333
    // <none>@334
    this.nodes = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.parameters = <none>(alloc_array([missing expr], 0));
    this.nodeIdCount = 0;
  }
}

