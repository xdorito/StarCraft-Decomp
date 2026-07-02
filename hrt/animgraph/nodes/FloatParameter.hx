// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.animgraph.nodes.$FloatParameter extends hl.Class {
  var __inputs: hl.types.ArrayObj;
  var __outputs: hl.types.ArrayObj;
  var _build: Bool;

  dynamic function __constructor__() {
    // __constructor__@20438
    __constructor__(this);
  }
}

class hrt.animgraph.nodes.FloatParameter extends hrt.animgraph.Node {
  var value: Float;
  var parameter: hrt.animgraph.Parameter;
  static var __inputs: hl.types.ArrayObj;
  static var __outputs: hl.types.ArrayObj;
  static var _build: Bool;

  static function __constructor__(_: hrt.animgraph.nodes.FloatParameter) {
    // __constructor__@20438
    __constructor__(this);
  }

  function tick(_: Float) {
    if (this.parameter != null) {
    }
    if (null != null) {
    }
    this.value = 0;
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@20431
    this.copyFromDynamic(obj);
  }

  function copyFromOther(_: hrt.animgraph.Node) {
    // copyFromOther@20432
    this.copyFromOther(obj);
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@20433
    obj = this.copyToDynamic(obj);
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@20434
    this.postCloneInit();
  }

  function getNameId(): <none> {
    return "FloatParameter";
  }

  function getInputs(): hl.types.ArrayObj {
    return hrt.animgraph.nodes.$FloatParameter.__inputs;
  }

  function getOutputs(): hl.types.ArrayObj {
    return hrt.animgraph.nodes.$FloatParameter.__outputs;
  }
}

