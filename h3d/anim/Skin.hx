// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.anim.$Joint extends hl.Class {

  dynamic function __constructor__() {
    this.bindIndex = -1;
    this.splitIndex = -1;
    // alloc_array@333
    // <none>@334
    this.subs = <none>(alloc_array([missing expr], 0));
  }
}

class h3d.anim._Skin.$Influence extends hl.Class {

  dynamic function __constructor__(w: h3d.anim.Joint, _: Float) {
    this.j = j;
    this.w = w;
  }
}

class h3d.anim.$Skin extends hl.Class {

  dynamic function __constructor__(vertexCount: <none>, bonesPerVertex: Int, _: Int) {
    this.name = name;
    this.vertexCount = vertexCount;
    this.bonesPerVertex = bonesPerVertex;
    if (vertexCount > 0) {
      // alloc_bytes@14396
      // allocI32@53
      if (vertexCount * bonesPerVertex > 0) {
        if (allocI32(alloc_bytes(0), 0).length <= vertexCount * bonesPerVertex - 1) {
          // __expand@332
          allocI32(alloc_bytes(0), 0).__expand(vertexCount * bonesPerVertex - 1);
        }
        allocI32(alloc_bytes(0), 0).bytes[vertexCount * bonesPerVertex - 1 << 2] = null;
      }
      this.vertexJoints = allocI32(alloc_bytes(0), 0);
      // alloc_bytes@14396
      // allocF64@57
      if (vertexCount * bonesPerVertex > 0) {
        if (allocF64(alloc_bytes(0), 0).length <= vertexCount * bonesPerVertex - 1) {
          // __expand@196
          allocF64(alloc_bytes(0), 0).__expand(vertexCount * bonesPerVertex - 1);
        }
        allocF64(alloc_bytes(0), 0).bytes[vertexCount * bonesPerVertex - 1 << 3] = null;
      }
      this.vertexWeights = allocF64(alloc_bytes(0), 0);
      // alloc_array@333
      // <none>@334
      this.envelop = <none>(alloc_array([missing expr], 0));
    }
  }
}

// <failed to decompile class h3d.anim.Skin>

class h3d.anim.$DynamicJoint extends hl.Class {
  var SLEEP_THRESHOLD: Float;
  var MAX_THRESHOLD: Float;

  dynamic function __constructor__() {
    this.slackness = 0;
    this.resistance = 1;
    this.stiffness = 1;
    this.damping = 1;
    this.lockAxis = new h3d.VectorImpl@664(0, 0, 0);
    this.additive = false;
    this.globalForce = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@4552
    __constructor__(this);
  }
}

class h3d.anim._Skin.$Permut extends hl.Class {

  dynamic function __constructor__() {}
}

class h3d.anim.Joint {
  var index: Int;
  var name: <none>;
  var bindIndex: Int;
  var splitIndex: Int;
  var defMat: h3d.MatrixImpl;
  var transPos: h3d.MatrixImpl;
  var parent: h3d.anim.Joint;
  var follow: h3d.anim.Joint;
  var subs: hl.types.ArrayObj;
  var offsets: h3d.col.Bounds;
  var offsetRay: Float;
  var retargetAnim: Bool;

  static function __constructor__(_: h3d.anim.Joint) {
    this.bindIndex = -1;
    this.splitIndex = -1;
    // alloc_array@333
    // <none>@334
    this.subs = <none>(alloc_array([missing expr], 0));
  }

  function shouldReceiveAnimation(): Bool {
    return true;
  }

  function makeRuntimeData(): h3d.scene.JointData {
    return new h3d.scene.JointData@22256();
  }
}

class h3d.anim.DynamicJoint extends h3d.anim.Joint {
  var globalForce: h3d.VectorImpl;
  var additive: Bool;
  var lockAxis: h3d.VectorImpl;
  var damping: Float;
  var stiffness: Float;
  var resistance: Float;
  var slackness: Float;
  static var SLEEP_THRESHOLD: Float;
  static var MAX_THRESHOLD: Float;

  static function __constructor__(_: h3d.anim.DynamicJoint) {
    this.slackness = 0;
    this.resistance = 1;
    this.stiffness = 1;
    this.damping = 1;
    this.lockAxis = new h3d.VectorImpl@664(0, 0, 0);
    this.additive = false;
    this.globalForce = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@4552
    __constructor__(this);
  }

  function shouldReceiveAnimation(): Bool {
    return this.additive;
  }

  function makeRuntimeData(): h3d.scene.JointData {
    return new h3d.scene.DynamicJointData@22322();
  }
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(j1: other, j2: other): Int {
  return j2.pl.length + j2.priority * 100 - j1.pl.length + j1.priority * 100;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

