// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.animgraph.nodes.$DefaultPose extends hl.Class {
  var __inputs: hl.types.ArrayObj;
  var __outputs: hl.types.ArrayObj;
  var _build: Bool;

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.objects = <none>(alloc_array([missing expr], 0));
    this.object = h3d.scene.$Object;
    // __constructor__@20466
    __constructor__(this);
  }
}

class hrt.animgraph.nodes.DefaultPose extends hrt.animgraph.nodes.AnimNode {
  var object: h3d.scene.$Object;
  var objects: hl.types.ArrayObj;
  static var __inputs: hl.types.ArrayObj;
  static var __outputs: hl.types.ArrayObj;
  static var _build: Bool;

  static function __constructor__(_: hrt.animgraph.nodes.DefaultPose) {
    // alloc_array@333
    // <none>@334
    this.objects = <none>(alloc_array([missing expr], 0));
    this.object = h3d.scene.$Object;
    // __constructor__@20466
    __constructor__(this);
  }

  function getBones(_: hrt.animgraph.nodes.GetBoneContext): haxe.ds.StringMap {
    // alloc_array@333
    // <none>@334
    this.objects = <none>(alloc_array([missing expr], 0));
    var bones = new haxe.ds.StringMap@137();
    // closure : <none>@31400
    // findAll@3898
    var targetObjects = ctx.targetObject.findAll((f: h3d.scene.Object) -> {
      return f;
    }, null);
    while (targetObjects.length > 0) {
      if (targetObjects.length <= 0) {
        var obj = null;
      }
      obj = targetObjects.array[0];
      0++;
      var index = this.objects.length;
      new dynobj@10325()["object"] = obj;
      // push@64
      // set@533
      bones.set(obj.name, index);
    }
    // closure : <none>@31401
    // findAll@3898
    var skins = ctx.targetObject.findAll((f: h3d.scene.Object) -> {
      // check@14
      if (h3d.scene.$Skin.check(f)) {
      }
      return null;
    }, null);
    while (skins.length > 0) {
      if (skins.length <= 0) {
        var skin = null;
      }
      skin = skins.array[0];
      0++;
      // getSkinData@4429
      while (skin.getSkinData().allJoints.length > 0) {
        if (skin.getSkinData().allJoints.length <= 0) {
          var joint = null;
        }
        joint = skin.getSkinData().allJoints.array[0];
        0++;
        index = this.objects.length;
        new dynobj@10325()["skin"] = skin;
        new dynobj@10325()["joint"] = joint.index;
        // push@64
        // set@533
        bones.set(joint.name, index);
      }
    }
    return bones;
  }

  function setupAnimEvents() {}

  function getBoneTransform(outMatrix: Int, ctx: h3d.MatrixImpl, _: hrt.animgraph.nodes.GetBoneTransformContext) {
    var bone = if (this.objects.length <= boneId) {
      null;
    } else {
      this.objects.array[boneId];
    };
    if (bone.matDecomposed == null) {
      var m = if (bone.skin != null) {
        // getSkinData@4429
        if (bone.skin.getSkinData().allJoints.length <= bone.joint) {
        }
        bone.skin.getSkinData().allJoints.array[bone.joint].defMat;
      } else {
        bone.object.defaultTransform;
      };
      if (m != null) {
        bone.matDecomposed = new h3d.MatrixImpl@649();
        // decomposeMatrix@31399
        decomposeMatrix(m, bone.matDecomposed);
      } else {
        bone.matDecomposed = h3d.anim.$SmoothTransition.MZERO;
      }
    }
    // load@4183
    outMatrix.load(bone.matDecomposed);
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
    this.object = h3d.scene.$Object;
    // alloc_array@333
    // <none>@334
    this.objects = <none>(alloc_array([missing expr], 0));
  }

  function getNameId(): <none> {
    return "DefaultPose";
  }

  function getInputs(): hl.types.ArrayObj {
    return hrt.animgraph.nodes.$DefaultPose.__inputs;
  }

  function getOutputs(): hl.types.ArrayObj {
    return hrt.animgraph.nodes.$DefaultPose.__outputs;
  }
}

static function <none>(f: h3d.scene.Object): h3d.scene.Object {
  return f;
}

static function <none>(f: h3d.scene.Object): h3d.scene.Skin {
  // check@14
  if (h3d.scene.$Skin.check(f)) {
  }
  return null;
}

