// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.animgraph.$Node extends hl.Class {
  var registeredNodes: haxe.ds.StringMap;
  var __inputs: hl.types.ArrayDyn;
  var __outputs: hl.types.ArrayDyn;

  dynamic function createFromDynamic(): hrt.animgraph.Node {
    // get@532
    var type = hrt.animgraph.$Node.registeredNodes.get(data["type"]);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createInstance@16368
    // check@14
    if (hrt.animgraph.$Node.check(createInstance(type, alloc(<none>(alloc_array([missing expr], 0)), true)))) {
    }
    var inst = null;
    if (inst == null) {
      // string@388
      // __add__@21
      // thrown@23
      throw thrown("Could't not create node form type " + string(data["type"]))
    }
    inst.inputEdges(data);
    while (inst.y().length > 0) {
      if (inst.y().length <= 0) {
        var inputInfo = null;
      }
      inputInfo = inst.y().array[0];
      0++;
      // getProperty@16404
      var val = getProperty(data, inputInfo.name);
      if (val != null) {
        // setProperty@16405
        setProperty(inst, inputInfo.name, val);
      }
    }
    return inst;
  }

  dynamic function register(cl: hl.Class): Bool {
    // set@533
    hrt.animgraph.$Node.registeredNodes.set(name, cl);
    return true;
  }

  dynamic function __constructor__() {
    this.tickedThisFrame = false;
    // alloc_array@333
    // <none>@334
    this.inputEdges = <none>(alloc_array([missing expr], 0));
    // resize@83
    this.inputEdges.resize(this.getInputs().length);
  }
}

class hrt.animgraph.Node {
  var x: Float;
  var y: Float;
  var id: Int;
  var inputEdges: hl.types.ArrayObj;
  var animGraph: hrt.animgraph.AnimGraph;
  var tickedThisFrame: Bool;
  static var registeredNodes: haxe.ds.StringMap;
  static var __inputs: hl.types.ArrayDyn;
  static var __outputs: hl.types.ArrayDyn;

  static function createFromDynamic(data: Dynamic): hrt.animgraph.Node {
    // get@532
    var type = hrt.animgraph.$Node.registeredNodes.get(data["type"]);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createInstance@16368
    // check@14
    if (hrt.animgraph.$Node.check(createInstance(type, alloc(<none>(alloc_array([missing expr], 0)), true)))) {
    }
    var inst = null;
    if (inst == null) {
      // string@388
      // __add__@21
      // thrown@23
      throw thrown("Could't not create node form type " + string(data["type"]))
    }
    inst.inputEdges(data);
    while (inst.y().length > 0) {
      if (inst.y().length <= 0) {
        var inputInfo = null;
      }
      inputInfo = inst.y().array[0];
      0++;
      // getProperty@16404
      var val = getProperty(data, inputInfo.name);
      if (val != null) {
        // setProperty@16405
        setProperty(inst, inputInfo.name, val);
      }
    }
    return inst;
  }

  static function register(name: <none>, cl: hl.Class): Bool {
    // set@533
    hrt.animgraph.$Node.registeredNodes.set(name, cl);
    return true;
  }

  static function __constructor__(_: hrt.animgraph.Node) {
    this.tickedThisFrame = false;
    // alloc_array@333
    // <none>@334
    this.inputEdges = <none>(alloc_array([missing expr], 0));
    // resize@83
    this.inputEdges.resize(this.getInputs().length);
  }

  function tick(_: Float) {}

  function resetSmoothedValues() {}

  function serializeToDynamic(): Dynamic {
    var data = {type: this.getNameId()};
    while (this.getInputs().length > 0) {
      if (this.getInputs().length <= 0) {
        var inputInfo = null;
      }
      inputInfo = this.getInputs().array[0];
      var i = 0;
      i++;
      if (this.inputEdges.length <= i) {
      }
      if (this.inputEdges.array[i] != null) {
        continue;
      }
      // getProperty@16404
      var inputValue = getProperty(this, inputInfo.name);
      if (inputValue == inputInfo.def) {
        continue;
      }
      if (inputInfo.type == [unknown enum variant]) {
        // setField@15989
        setField(data, inputInfo.name, inputValue);
      }
    }
    return data;
  }

  function getInputs(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    return <none>(alloc_array([missing expr], 0));
  }

  function getOutputs(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    return <none>(alloc_array([missing expr], 0));
  }

  function copyFromDynamic(_: Dynamic) {
    if (obj["x"] != null) {
    }
    this.x = 0;
    if (obj["y"] != null) {
    }
    this.y = 0;
  }

  function copyFromOther(_: hrt.animgraph.Node) {
    this.x = obj.x;
    this.y = obj.y;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    if (this.x != 0) {
      obj["x"] = this.x;
    }
    if (this.y != 0) {
      obj["y"] = this.y;
    }
    return obj;
  }

  function postCloneInit() {}

  function getNameId(): <none> {
    return "Node";
  }
}

