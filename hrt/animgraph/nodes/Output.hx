// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.animgraph.nodes.$Output extends hl.Class {
  var __inputs: hl.types.ArrayObj;
  var __outputs: hl.types.ArrayObj;
  var _build: Bool;

  dynamic function __constructor__() {
    // __constructor__@20466
    __constructor__(this);
  }
}

class hrt.animgraph.nodes.Output extends hrt.animgraph.nodes.AnimNode {
  var a: hrt.animgraph.nodes.AnimNode;
  static var __inputs: hl.types.ArrayObj;
  static var __outputs: hl.types.ArrayObj;
  static var _build: Bool;

  static function __constructor__(_: hrt.animgraph.nodes.Output) {
    // __constructor__@20466
    __constructor__(this);
  }

  function tick(_: Float) {}

  function setupAnimEvents() {
    this.a.onEvent = this.onEvent;
  }

  function getBones(_: hrt.animgraph.nodes.GetBoneContext): haxe.ds.StringMap {
    return this.a.onEvent(ctx);
  }

  function getBoneTransform(outMatrix: Int, ctx: h3d.MatrixImpl, _: hrt.animgraph.nodes.GetBoneTransformContext) {
    this.a.<field9>(boneId, outMatrix, ctx);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@20459
    this.copyFromDynamic(obj);
  }

  function copyFromOther(_: hrt.animgraph.Node) {
    // copyFromOther@20460
    this.copyFromOther(obj);
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@20461
    obj = this.copyToDynamic(obj);
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@20462
    this.postCloneInit();
  }

  function getNameId(): <none> {
    return "Output";
  }

  function getInputs(): hl.types.ArrayObj {
    return hrt.animgraph.nodes.$Output.__inputs;
  }

  function getOutputs(): hl.types.ArrayObj {
    return hrt.animgraph.nodes.$Output.__outputs;
  }
}

