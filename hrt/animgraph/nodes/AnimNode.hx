// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.animgraph.nodes.$AnimNode extends hl.Class {
  var __inputs: hl.types.ArrayObj;
  var __outputs: hl.types.ArrayObj;
  var _build: Bool;

  dynamic function __constructor__() {
    // __constructor__@20438
    __constructor__(this);
  }
}

class hrt.animgraph.nodes.$GetBoneTransformContext extends hl.Class {

  dynamic function __constructor__() {
    this.defMatrix = null;
    this.tmpDefMatrix = new h3d.MatrixImpl@649();
  }
}

class hrt.animgraph.nodes.AnimNode extends hrt.animgraph.Node {
  var numAnimInput: Int;
  var boneIdToAnimInputBone: hl.types.ArrayBytes_Int;
  var onEvent: Function;
  static var __inputs: hl.types.ArrayObj;
  static var __outputs: hl.types.ArrayObj;
  static var _build: Bool;

  static function __constructor__(_: hrt.animgraph.nodes.AnimNode) {
    // __constructor__@20438
    __constructor__(this);
  }

  function getInputBoneId(inputId: Int, _: Int): Int {
    return boneId * this.numAnimInput + inputId;
  }

  function getBones(_: hrt.animgraph.nodes.GetBoneContext): haxe.ds.StringMap {
    var inputs = this.getInputs();
    this.numAnimInput = 0;
    while (inputs.length > 0) {
      if (inputs.length <= 0) {
        var input = null;
      }
      input = inputs.array[0];
      var inputId = 0;
      inputId++;
      if (input.type.constructorIndex == 1) {
        this.numAnimInput++;
        this.numAnimInput = this.numAnimInput;
      }
    }
    var boneMap = new haxe.ds.StringMap@137();
    // alloc_bytes@14396
    // allocI32@53
    this.boneIdToAnimInputBone = allocI32(alloc_bytes(0), 0);
    var currentBoneId = 0;
    var currentInputId = 0;
    while (reg5.length > 0) {
      if (reg5.length <= 0) {
        input = null;
      }
      input = reg5.array[0];
      0++;
      if (input.type.constructorIndex == 1) {
        // getProperty@16404
        var anim = getProperty(this, input.name);
        if (anim == null) {
          currentInputId++;
          continue;
        }
        var animBones = anim.onEvent(ctx);
        if (animBones == null) {
        }
        if (animBones. == null) {
          animBones. = animBones;
        }
        while (reg22.keys().hasNext()) {
          var name = reg22.keys().next();
          var id = animBones.get(name);
          var ___k = name;
          var ___m = boneMap;
          // get@532
          var ___v = ___m.get(___k);
          if (___v == null) {
            currentBoneId++;
            while (this.numAnimInput > 0) {
              var i = 0;
              i++;
              if (this.boneIdToAnimInputBone.length <= currentBoneId * this.numAnimInput + i) {
                // __expand@332
                this.boneIdToAnimInputBone.__expand(currentBoneId * this.numAnimInput + i);
              }
              this.boneIdToAnimInputBone.bytes[currentBoneId * this.numAnimInput + i << 2] = -1;
            }
            ___v = currentBoneId;
            // set@533
            ___m.set(___k, ___v);
          }
          if (this.boneIdToAnimInputBone.length <= ___v * this.numAnimInput + currentInputId) {
            // __expand@332
            this.boneIdToAnimInputBone.__expand(___v * this.numAnimInput + currentInputId);
          }
          this.boneIdToAnimInputBone.bytes[___v * this.numAnimInput + currentInputId << 2] = id;
        }
        currentInputId++;
      }
    }
    return ___m;
  }

  function getBoneTransform(outMatrix: Int, ctx: h3d.MatrixImpl, _: hrt.animgraph.nodes.GetBoneTransformContext) {}

  function setupAnimEvents() {
    throw null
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
    return "AnimNode";
  }

  function getInputs(): hl.types.ArrayObj {
    return hrt.animgraph.nodes.$AnimNode.__inputs;
  }

  function getOutputs(): hl.types.ArrayObj {
    return hrt.animgraph.nodes.$AnimNode.__outputs;
  }
}

class hrt.animgraph.nodes.GetBoneTransformContext {
  var targetObj: hrt.animgraph.AnimGraphAnimatedObject;
  var tmpDefMatrix: h3d.MatrixImpl;
  var defMatrix: h3d.MatrixImpl;

  static function __constructor__(_: hrt.animgraph.nodes.GetBoneTransformContext) {
    this.defMatrix = null;
    this.tmpDefMatrix = new h3d.MatrixImpl@649();
  }

  function reset(_: hrt.animgraph.AnimGraphAnimatedObject) {
    this.defMatrix = null;
    this.targetObj = target;
  }

  function getDefPose(): h3d.MatrixImpl {
    if (this.defMatrix != null) {
      return this.defMatrix;
    }
    var m = if (this.targetObj.targetSkin != null) {
      // getSkinData@4429
      if (this.targetObj.targetSkin.getSkinData().allJoints.length <= this.targetObj.targetJoint) {
      }
      if (this.targetObj.targetSkin.getSkinData().allJoints.array[this.targetObj.targetJoint].defMat != null) {
        this.targetObj.targetSkin.getSkinData().allJoints.array[this.targetObj.targetJoint].defMat;
      } else {
        h3d.anim.$SmoothTransition.MZERO;
      };
    } else {
      if (this.targetObj.targetObject.defaultTransform != null) {
        this.targetObj.targetObject.defaultTransform;
      } else {
        h3d.anim.$SmoothTransition.MZERO;
      };
    };
    // decomposeMatrix@31399
    decomposeMatrix(m, this.tmpDefMatrix);
    this.defMatrix = this.tmpDefMatrix;
    return this.defMatrix;
  }
}

class hrt.animgraph.nodes.$GetBoneContext extends hl.Class {

  dynamic function __constructor__() {}
}

