// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.LocomotionController extends lib.GameAccess {
  var moveDirection: h2d.col.PointImpl;
  var headLookPoint: h3d.VectorImpl;
  var enableHeadLook: Bool;
  var rotationSpeed: Float;
  var armPitch: other;
  var walking: Bool;
  var fps: Bool;
  var obj: prefab.NpcObject;
  var boneMapCache: haxe.ds.StringMap;
  var locomotionBlend: h3d.anim.BlendSpace2D;
  var rotateAnim: h3d.anim.Animation;
  var rotateAnimSpeedRatio: Float;
  var rotateBlend: h3d.anim.SmoothTarget;
  var rotateBlendOutTime: Float;
  var actionBlend: h3d.anim.SmoothTarget;
  var currentAction: other;
  var actionBlendOutTime: Float;
  var prevMoveAnim: h3d.anim.Animation;
  var curAnim: h3d.anim.Animation;
  var prevIsStationary: Bool;
  var chestObj: h3d.scene.Object;
  var clavicleAbsPos: h3d.MatrixImpl;
  var invClavicleAbsPos: h3d.MatrixImpl;
  var pitchM: h3d.MatrixImpl;
  var lookM: h3d.MatrixImpl;
  static var RUN_SPEED: Float;
  static var WALK_SPEED: Float;
  static var STOP_THRESHOLD: Float;
  static var ROTATE_BLEND_DURATION: Float;
  static var MIN_ROTATE_ANIM_SPEED: Float;
  static var MAX_ROTATE_ANIM_SPEED: Float;

  static function __constructor__(obj: logic.LocomotionController, _: prefab.NpcObject) {
    this.lookM = new h3d.MatrixImpl@649();
    this.pitchM = new h3d.MatrixImpl@649();
    this.invClavicleAbsPos = new h3d.MatrixImpl@649();
    this.clavicleAbsPos = new h3d.MatrixImpl@649();
    this.prevIsStationary = false;
    this.curAnim = null;
    this.prevMoveAnim = null;
    this.actionBlendOutTime = 0;
    this.rotateBlendOutTime = 0;
    this.fps = false;
    this.walking = false;
    this.armPitch = null;
    this.enableHeadLook = true;
    this.headLookPoint = new h3d.VectorImpl@664(0, 0, 0);
    this.moveDirection = new h2d.col.PointImpl@447(0, 0);
    this.obj = obj;
    this.boneMapCache = new haxe.ds.StringMap@137();
    // initLookAt@10362
    this.initLookAt();
    // initLocomotion@10365
    this.initLocomotion();
  }

  function set_fps(_: Bool): Bool {
    if (b == this.fps) {
      return this.fps;
    }
    this.fps = b;
    // initLocomotion@10365
    this.initLocomotion();
    return this.fps;
  }

  function initLookAt() {
    // createLookAtData@10363
    var headData = this.createLookAtData($Const.LookAt_HeadWeight);
    // createLookAtData@10363
    var neckData = this.createLookAtData($Const.LookAt_NeckWeight);
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = this.obj.body;
    alloc_array([missing expr], 2)[1] = this.obj.face;
    // <none>@334
    // setLookAtJoint@10364
    this.setLookAtJoint(<none>(alloc_array([missing expr], 2)), "B_Head", headData);
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = this.obj.body;
    alloc_array([missing expr], 2)[1] = this.obj.face;
    // <none>@334
    // setLookAtJoint@10364
    this.setLookAtJoint(<none>(alloc_array([missing expr], 2)), "B_Neck", neckData);
  }

  function createLookAtData(_: Float): other {
    // closure : <none>@37240
    new dynobj@10325()["getFocusPoint"] = this.<none>;
    // closure : <none>@37241
    new dynobj@10325()["isEnabled"] = this.<none>;
    new dynobj@10325()["weight"] = weight;
    new dynobj@10325()["maxHorizontalAngle"] = $Const.LookAt_MaxHorizontalAngle;
    new dynobj@10325()["maxVerticalAngle"] = $Const.LookAt_MaxVerticalAngle;
    new dynobj@10325()["horizontalSmoothFactor"] = $Const.LookAt_HorizontalSmooth;
    new dynobj@10325()["verticalSmoothFactor"] = $Const.LookAt_VerticalSmooth;
    new dynobj@10325()["delayBeforeReset"] = $Const.LookAt_DelayBeforeReset;
    new dynobj@10325()["resetFactor"] = $Const.LookAt_ResetFactor;
    return new dynobj@10325();
  }

  function setLookAtJoint(name: hl.types.ArrayObj, data: <none>, _: other) {
    while (skins.length > 0) {
      if (skins.length <= 0) {
        var skin = null;
      }
      skin = skins.array[0];
      0++;
      // getSkinData@4429
      var skinData = skin.getSkinData();
      if (skinData != null) {
      }
      if (skinData.allJoints == null) {
        // __add__@21
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Warning: Invalid skin data for " + name);
        if (null != null) {
        }
        if (null != null) {
        }
        // toString@14286
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 102;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace(toString(callStack()));
        shiro.online.$Log.maxErrorCount = 10;
        if (null == null) {
        }
        // fillExtra@14389
        fillExtra(new dynobj@10325());
        // aggregate@14390
        aggregate("stats.errors.sum", 1);
        // logError@14303
        logError("spacecraft", getVersion(), "Warning: Invalid skin data for " + name, false, new dynobj@10325(), null, null);
        continue;
      }
      var joint = null;
      while (skinData.allJoints.length > 0) {
        if (skinData.allJoints.length <= 0) {
        }
        0++;
        if (skinData.allJoints.array[0].name == name) {
          joint = skinData.allJoints.array[0];
          break;
        }
      }
      if (joint != null) {
        if (skin.jointsData.length <= joint.index) {
          // __expand@84
          skin.jointsData.__expand(joint.index);
        }
        skin.jointsData.array[joint.index] = new logic.LookAtJointData@31886(data);
      }
    }
  }

  function initLocomotion() {
    try {
      if (this.fps) {
      }
      // __add__@21
      // __add__@21
      var path = "prefabs/persona/locomotion" + "" + ".bs2d";
      // load@14468
      // toPrefab@11790
      var prefab = load(path).toPrefab().reloadedVersion();
      // makeAnimation@31390
      var blend = prefab.makeAnimation(null, $Game._inst.cache);
      // createInstance@4383
      this.locomotionBlend = blend.createInstance(this.obj.body);
      // loadAnimation@10366
      this.rotateAnim = this.loadAnimation("Rotate", null).speed(this.obj.body);
      this.rotateAnim.pause = false;
      this.rotateAnim.frameCount(0);
      this.rotateAnimSpeedRatio = 0.7853981633974483 * this.rotateAnim.frameCount / this.rotateAnim.sampling;
    }
    // caught@2493
    var e = caught([missing expr]).__exceptionMessage();
    // string@388
    // __add__@21
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "Error initializing locomotion: " + string(e));
    if (null != null) {
    }
    if (null != null) {
    }
    // toString@14286
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 102;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace(toString(callStack()));
    shiro.online.$Log.maxErrorCount = 10;
    if (null == null) {
    }
    // fillExtra@14389
    fillExtra(new dynobj@10325());
    // aggregate@14390
    aggregate("stats.errors.sum", 1);
    // logError@14303
    logError("spacecraft", getVersion(), "Error initializing locomotion: " + string(e), false, new dynobj@10325(), null, null);
    // thrown@23
    throw thrown(e)
  }

  function loadAnimation(opt: <none>, _: other): h3d.anim.Animation {
    opt = if (opt == null) {
      false;
    } else {
      opt;
    };
    try {
      var path = if (this.fps) {
        // __add__@21
        // __add__@21
        "assets/Characters/Anims/FPS/Anim_" + name + "_FPS.fbx";
      } else {
        // __add__@21
        // __add__@21
        "assets/Characters/Anims/Anim_" + name + ".fbx";
      };
      // load@14468
      // toModel@11784
      var model = load(path).toModel();
      // loadAnimation@13677
      return $Game._inst.cache.loadAnimation(model, null, null);
    }
    // caught@2493
    var e = caught([missing expr]).__exceptionMessage();
    if (opt) {
      return null;
    }
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "Error loading animation " + name + ": " + string(e));
    if (null != null) {
    }
    if (null != null) {
    }
    // toString@14286
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 102;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace(toString(callStack()));
    shiro.online.$Log.maxErrorCount = 10;
    if (null == null) {
    }
    // fillExtra@14389
    fillExtra(new dynobj@10325());
    // aggregate@14390
    aggregate("stats.errors.sum", 1);
    // logError@14303
    logError("spacecraft", getVersion(), "Error loading animation " + name + ": " + string(e), false, new dynobj@10325(), null, null);
    // thrown@23
    throw thrown(e)
  }

  function getBlendBoneMap(_: <none>): haxe.ds.StringMap {
    // exists@534
    if (this.boneMapCache.exists(name)) {
      // get@532
      return this.boneMapCache.get(name);
    }
    var boneMap = new haxe.ds.StringMap@137();
    // getSkinData@4429
    var skinData = this.obj.body.getSkinData();
    if (skinData != null) {
    }
    if (skinData.namedJoints == null) {
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Warning: Cannot get bone map for " + name);
      if (null != null) {
      }
      if (null != null) {
      }
      // toString@14286
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 102;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace(toString(callStack()));
      shiro.online.$Log.maxErrorCount = 10;
      if (null == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), "Warning: Cannot get bone map for " + name, false, new dynobj@10325(), null, null);
      return boneMap;
    }
    // get@532
    var rootJoint = skinData.namedJoints.get(name);
    if (rootJoint == null) {
      // __add__@21
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Warning: Joint " + name + " not found");
      if (null != null) {
      }
      if (null != null) {
      }
      // toString@14286
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 102;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace(toString(callStack()));
      shiro.online.$Log.maxErrorCount = 10;
      if (null == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), "Warning: Joint " + name + " not found", false, new dynobj@10325(), null, null);
      return boneMap;
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var flagJoint = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = boneMap;
    // closure capture
    <construct0>().1 = flagJoint;
    // closure : <none>@37244
    if (flagJoint.length <= 0) {
      // __expand@84
      flagJoint.__expand(0);
    }
    flagJoint.array[0] = (j: other, _: h3d.anim.Joint) -> {
      // set@533
      j.0.set(reg1.name, true);
      while (reg1.subs.length > 0) {
        if (reg1.subs.length <= 0) {
          var c = null;
        }
        c = reg1.subs.array[0];
        0++;
        if (j.1.length <= 0) {
        }
        j.1.array[0](c);
      }
    };
    if (flagJoint.length <= 0) {
    }
    flagJoint.array[0](rootJoint);
    // set@533
    this.boneMapCache.set(name, boneMap);
    return boneMap;
  }

  function unwrapSmoothTarget(_: h3d.anim.Animation): h3d.anim.Animation {
    // isOfType@387
    if (isOfType(anim, h3d.anim.$SmoothTarget)) {
      return anim.target;
    }
    return anim;
  }

  function updateLocomotion(_: Float) {
    var speed = if (this.walking) {
      logic.$LocomotionController.WALK_SPEED;
    } else {
      logic.$LocomotionController.RUN_SPEED;
    };
    // set_x@10391
    // set_y@10392
    // getMoveAnimation@10371
    var moveAnim = this.getMoveAnimation(dt);
    // applyActionBlend@10374
    var finalAnim = this.applyActionBlend(moveAnim, dt);
    if (this.curAnim != finalAnim) {
      // switchToAnimation@10358
      this.curAnim = finalAnim;
    }
    this.prevMoveAnim = moveAnim;
  }

  function isPositionStopped(): Bool {
    return false;
  }

  function getMoveAnimation(_: Float): h3d.anim.Animation {
    if (this.rotationSpeed != 0) {
      // handleRotationAnimation@10372
      return this.handleRotationAnimation(dt);
    }
    // handleLocomotionAnimation@10373
    return this.handleLocomotionAnimation(dt);
  }

  function handleRotationAnimation(_: Float): h3d.anim.Animation {
    this.rotateAnim.speed = this.rotationSpeed / this.rotateAnimSpeedRatio;
    this.rotateAnim.speed = this.rotationSpeed / this.rotateAnimSpeedRatio;
    // wrapBackwards@37140
    wrapBackwards(this.rotateAnim);
    if (this.rotateBlend != null) {
    }
    if (this.rotateBlend.target != this.rotateAnim) {
      var blend = new h3d.anim.SimpleBlend@22310(this.rotateAnim, this.locomotionBlend, [missing expr]);
      this.rotateBlend = new h3d.anim.SmoothTarget@1155(blend, logic.$LocomotionController.ROTATE_BLEND_DURATION);
    }
    return this.rotateBlend;
  }

  function handleLocomotionAnimation(_: Float): h3d.anim.Animation {
    if (this.rotateBlend != null) {
      this.rotateBlendOutTime = logic.$LocomotionController.ROTATE_BLEND_DURATION;
      // bind@10395
      this.locomotionBlend.bind(this.obj.body);
      this.rotateBlend = null;
    }
    if (this.rotateBlend == null) {
      this.rotateBlend = new h3d.anim.SmoothTarget@1155(this.locomotionBlend, this.rotateBlendOutTime);
    }
    this.rotateBlendOutTime = this.rotateBlendOutTime - dt;
    return this.rotateBlend;
    this.rotateBlend = null;
    return this.locomotionBlend;
  }

  function applyActionBlend(dt: h3d.anim.Animation, _: Float): h3d.anim.Animation {
    if (this.currentAction != null) {
      // handleActiveAction@10375
      return this.handleActiveAction(moveAnim);
    }
    // handleActionBlendOut@10376
    return this.handleActionBlendOut(moveAnim, dt);
  }

  function handleActiveAction(_: h3d.anim.Animation): h3d.anim.Animation {
    if (this.prevMoveAnim != moveAnim) {
      this.actionBlend = null;
    }
    var isStationary = if (this.rotationSpeed == 0) {
      true;
    } else {
      false;
    };
    if (this.currentAction.bone != null) {
      if (this.actionBlend != null) {
        if (isStationary != this.prevIsStationary) {
          this.actionBlend = null;
        }
      }
    }
    this.prevIsStationary = isStationary;
    if (this.actionBlend == null) {
      if (this.currentAction.bone != null) {
      }
      if (!isStationary) {
        this.actionBlendOutTime = this.currentAction.blendDuration;
        // isOfType@387
        var unwrapped = if (isOfType(moveAnim, h3d.anim.$SmoothTarget)) {
          moveAnim.target;
        } else {
          moveAnim;
        };
        var blend = new h3d.anim.SimpleBlend@22310(unwrapped, this.currentAction.anim, [missing expr]);
        this.actionBlend = new h3d.anim.SmoothTarget@1155(blend, this.currentAction.blendDuration);
      } else {
        this.actionBlend = new h3d.anim.SmoothTarget@1155(this.currentAction.anim, this.currentAction.blendDuration);
      }
    }
    return this.actionBlend;
  }

  function handleActionBlendOut(dt: h3d.anim.Animation, _: Float): h3d.anim.Animation {
    // isOfType@387
    var unwrappedMove = if (isOfType(moveAnim, h3d.anim.$SmoothTarget)) {
      moveAnim.target;
    } else {
      moveAnim;
    };
    if (this.actionBlend != null) {
      // isOfType@387
      if (isOfType(this.actionBlend, h3d.anim.$SmoothTarget)) {
      }
      if (unwrappedMove != this.actionBlend) {
      }
    }
    if (true) {
      this.actionBlend = new h3d.anim.SmoothTarget@1155(unwrappedMove, this.actionBlendOutTime);
    }
    this.actionBlendOutTime = this.actionBlendOutTime - dt;
    return this.actionBlend;
    this.actionBlend = null;
    return unwrappedMove;
  }

  function updateArmPitch(_: Float) {
    var body = this.obj.body;
    if (this.armPitch != null) {
      if (this.chestObj == null) {
        // getObjectByName@3907
        this.chestObj = this.obj.getObjectByName("B_Chest");
        if (this.chestObj == null) {
          // __add__@21
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 101;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace("[ERROR] " + "Warning: B_Chest object not found, arm pitch disabled");
          if (null != null) {
          }
          if (null != null) {
          }
          // toString@14286
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 102;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace(toString(callStack()));
          shiro.online.$Log.maxErrorCount = 10;
          if (null == null) {
          }
          // fillExtra@14389
          fillExtra(new dynobj@10325());
          // aggregate@14390
          aggregate("stats.errors.sum", 1);
          // logError@14303
          logError("spacecraft", getVersion(), "Warning: B_Chest object not found, arm pitch disabled", false, new dynobj@10325(), null, null);
          this.armPitch = null;
          return;
        }
      }
      // initRotation@4156
      this.pitchM.initRotation(0, this.armPitch, 0);
      // getAbsPos@3919
      var parentAbsPos = this.chestObj.getAbsPos();
      // getJointRelPosition@4430
      var relPos = body.getJointRelPosition("B_Clavicle_R", null);
      this.clavicleAbsPos._11 = relPos._11 * parentAbsPos._11 + relPos._12 * parentAbsPos._21 + relPos._13 * parentAbsPos._31;
      this.clavicleAbsPos._12 = relPos._11 * parentAbsPos._12 + relPos._12 * parentAbsPos._22 + relPos._13 * parentAbsPos._32;
      this.clavicleAbsPos._13 = relPos._11 * parentAbsPos._13 + relPos._12 * parentAbsPos._23 + relPos._13 * parentAbsPos._33;
      this.clavicleAbsPos._14 = 0;
      this.clavicleAbsPos._21 = relPos._21 * parentAbsPos._11 + relPos._22 * parentAbsPos._21 + relPos._23 * parentAbsPos._31;
      this.clavicleAbsPos._22 = relPos._21 * parentAbsPos._12 + relPos._22 * parentAbsPos._22 + relPos._23 * parentAbsPos._32;
      this.clavicleAbsPos._23 = relPos._21 * parentAbsPos._13 + relPos._22 * parentAbsPos._23 + relPos._23 * parentAbsPos._33;
      this.clavicleAbsPos._24 = 0;
      this.clavicleAbsPos._31 = relPos._31 * parentAbsPos._11 + relPos._32 * parentAbsPos._21 + relPos._33 * parentAbsPos._31;
      this.clavicleAbsPos._32 = relPos._31 * parentAbsPos._12 + relPos._32 * parentAbsPos._22 + relPos._33 * parentAbsPos._32;
      this.clavicleAbsPos._33 = relPos._31 * parentAbsPos._13 + relPos._32 * parentAbsPos._23 + relPos._33 * parentAbsPos._33;
      this.clavicleAbsPos._34 = 0;
      this.clavicleAbsPos._41 = relPos._41 * parentAbsPos._11 + relPos._42 * parentAbsPos._21 + relPos._43 * parentAbsPos._31 + parentAbsPos._41;
      this.clavicleAbsPos._42 = relPos._41 * parentAbsPos._12 + relPos._42 * parentAbsPos._22 + relPos._43 * parentAbsPos._32 + parentAbsPos._42;
      this.clavicleAbsPos._43 = relPos._41 * parentAbsPos._13 + relPos._42 * parentAbsPos._23 + relPos._43 * parentAbsPos._33 + parentAbsPos._43;
      this.clavicleAbsPos._44 = 1;
      // getInverse@4173
      // getAbsPos@3919
      var transform = this.obj.getAbsPos();
      // getInverse@4173
      this.lookM._11 = this.clavicleAbsPos._11 * transform.getInverse(null)._11 + this.clavicleAbsPos._12 * transform.getInverse(null)._21 + this.clavicleAbsPos._13 * transform.getInverse(null)._31;
      this.lookM._12 = this.clavicleAbsPos._11 * transform.getInverse(null)._12 + this.clavicleAbsPos._12 * transform.getInverse(null)._22 + this.clavicleAbsPos._13 * transform.getInverse(null)._32;
      this.lookM._13 = this.clavicleAbsPos._11 * transform.getInverse(null)._13 + this.clavicleAbsPos._12 * transform.getInverse(null)._23 + this.clavicleAbsPos._13 * transform.getInverse(null)._33;
      this.lookM._14 = 0;
      this.lookM._21 = this.clavicleAbsPos._21 * transform.getInverse(null)._11 + this.clavicleAbsPos._22 * transform.getInverse(null)._21 + this.clavicleAbsPos._23 * transform.getInverse(null)._31;
      this.lookM._22 = this.clavicleAbsPos._21 * transform.getInverse(null)._12 + this.clavicleAbsPos._22 * transform.getInverse(null)._22 + this.clavicleAbsPos._23 * transform.getInverse(null)._32;
      this.lookM._23 = this.clavicleAbsPos._21 * transform.getInverse(null)._13 + this.clavicleAbsPos._22 * transform.getInverse(null)._23 + this.clavicleAbsPos._23 * transform.getInverse(null)._33;
      this.lookM._24 = 0;
      this.lookM._31 = this.clavicleAbsPos._31 * transform.getInverse(null)._11 + this.clavicleAbsPos._32 * transform.getInverse(null)._21 + this.clavicleAbsPos._33 * transform.getInverse(null)._31;
      this.lookM._32 = this.clavicleAbsPos._31 * transform.getInverse(null)._12 + this.clavicleAbsPos._32 * transform.getInverse(null)._22 + this.clavicleAbsPos._33 * transform.getInverse(null)._32;
      this.lookM._33 = this.clavicleAbsPos._31 * transform.getInverse(null)._13 + this.clavicleAbsPos._32 * transform.getInverse(null)._23 + this.clavicleAbsPos._33 * transform.getInverse(null)._33;
      this.lookM._34 = 0;
      this.lookM._41 = this.clavicleAbsPos._41 * transform.getInverse(null)._11 + this.clavicleAbsPos._42 * transform.getInverse(null)._21 + this.clavicleAbsPos._43 * transform.getInverse(null)._31 + transform.getInverse(null)._41;
      this.lookM._42 = this.clavicleAbsPos._41 * transform.getInverse(null)._12 + this.clavicleAbsPos._42 * transform.getInverse(null)._22 + this.clavicleAbsPos._43 * transform.getInverse(null)._32 + transform.getInverse(null)._42;
      this.lookM._43 = this.clavicleAbsPos._41 * transform.getInverse(null)._13 + this.clavicleAbsPos._42 * transform.getInverse(null)._23 + this.clavicleAbsPos._43 * transform.getInverse(null)._33 + transform.getInverse(null)._43;
      this.lookM._44 = 1;
      this.lookM._11 = this.lookM._11 * this.pitchM._11 + this.lookM._12 * this.pitchM._21 + this.lookM._13 * this.pitchM._31;
      this.lookM._12 = this.lookM._11 * this.pitchM._12 + this.lookM._12 * this.pitchM._22 + this.lookM._13 * this.pitchM._32;
      this.lookM._13 = this.lookM._11 * this.pitchM._13 + this.lookM._12 * this.pitchM._23 + this.lookM._13 * this.pitchM._33;
      this.lookM._14 = 0;
      this.lookM._21 = this.lookM._21 * this.pitchM._11 + this.lookM._22 * this.pitchM._21 + this.lookM._23 * this.pitchM._31;
      this.lookM._22 = this.lookM._21 * this.pitchM._12 + this.lookM._22 * this.pitchM._22 + this.lookM._23 * this.pitchM._32;
      this.lookM._23 = this.lookM._21 * this.pitchM._13 + this.lookM._22 * this.pitchM._23 + this.lookM._23 * this.pitchM._33;
      this.lookM._24 = 0;
      this.lookM._31 = this.lookM._31 * this.pitchM._11 + this.lookM._32 * this.pitchM._21 + this.lookM._33 * this.pitchM._31;
      this.lookM._32 = this.lookM._31 * this.pitchM._12 + this.lookM._32 * this.pitchM._22 + this.lookM._33 * this.pitchM._32;
      this.lookM._33 = this.lookM._31 * this.pitchM._13 + this.lookM._32 * this.pitchM._23 + this.lookM._33 * this.pitchM._33;
      this.lookM._34 = 0;
      this.lookM._41 = this.lookM._41 * this.pitchM._11 + this.lookM._42 * this.pitchM._21 + this.lookM._43 * this.pitchM._31 + this.pitchM._41;
      this.lookM._42 = this.lookM._41 * this.pitchM._12 + this.lookM._42 * this.pitchM._22 + this.lookM._43 * this.pitchM._32 + this.pitchM._42;
      this.lookM._43 = this.lookM._41 * this.pitchM._13 + this.lookM._42 * this.pitchM._23 + this.lookM._43 * this.pitchM._33 + this.pitchM._43;
      this.lookM._44 = 1;
      this.lookM._11 = this.lookM._11 * transform._11 + this.lookM._12 * transform._21 + this.lookM._13 * transform._31;
      this.lookM._12 = this.lookM._11 * transform._12 + this.lookM._12 * transform._22 + this.lookM._13 * transform._32;
      this.lookM._13 = this.lookM._11 * transform._13 + this.lookM._12 * transform._23 + this.lookM._13 * transform._33;
      this.lookM._14 = 0;
      this.lookM._21 = this.lookM._21 * transform._11 + this.lookM._22 * transform._21 + this.lookM._23 * transform._31;
      this.lookM._22 = this.lookM._21 * transform._12 + this.lookM._22 * transform._22 + this.lookM._23 * transform._32;
      this.lookM._23 = this.lookM._21 * transform._13 + this.lookM._22 * transform._23 + this.lookM._23 * transform._33;
      this.lookM._24 = 0;
      this.lookM._31 = this.lookM._31 * transform._11 + this.lookM._32 * transform._21 + this.lookM._33 * transform._31;
      this.lookM._32 = this.lookM._31 * transform._12 + this.lookM._32 * transform._22 + this.lookM._33 * transform._32;
      this.lookM._33 = this.lookM._31 * transform._13 + this.lookM._32 * transform._23 + this.lookM._33 * transform._33;
      this.lookM._34 = 0;
      this.lookM._41 = this.lookM._41 * transform._11 + this.lookM._42 * transform._21 + this.lookM._43 * transform._31 + transform._41;
      this.lookM._42 = this.lookM._41 * transform._12 + this.lookM._42 * transform._22 + this.lookM._43 * transform._32 + transform._42;
      this.lookM._43 = this.lookM._41 * transform._13 + this.lookM._42 * transform._23 + this.lookM._43 * transform._33 + transform._43;
      this.lookM._44 = 1;
      this.lookM._11 = this.lookM._11 * this.invClavicleAbsPos._11 + this.lookM._12 * this.invClavicleAbsPos._21 + this.lookM._13 * this.invClavicleAbsPos._31;
      this.lookM._12 = this.lookM._11 * this.invClavicleAbsPos._12 + this.lookM._12 * this.invClavicleAbsPos._22 + this.lookM._13 * this.invClavicleAbsPos._32;
      this.lookM._13 = this.lookM._11 * this.invClavicleAbsPos._13 + this.lookM._12 * this.invClavicleAbsPos._23 + this.lookM._13 * this.invClavicleAbsPos._33;
      this.lookM._14 = 0;
      this.lookM._21 = this.lookM._21 * this.invClavicleAbsPos._11 + this.lookM._22 * this.invClavicleAbsPos._21 + this.lookM._23 * this.invClavicleAbsPos._31;
      this.lookM._22 = this.lookM._21 * this.invClavicleAbsPos._12 + this.lookM._22 * this.invClavicleAbsPos._22 + this.lookM._23 * this.invClavicleAbsPos._32;
      this.lookM._23 = this.lookM._21 * this.invClavicleAbsPos._13 + this.lookM._22 * this.invClavicleAbsPos._23 + this.lookM._23 * this.invClavicleAbsPos._33;
      this.lookM._24 = 0;
      this.lookM._31 = this.lookM._31 * this.invClavicleAbsPos._11 + this.lookM._32 * this.invClavicleAbsPos._21 + this.lookM._33 * this.invClavicleAbsPos._31;
      this.lookM._32 = this.lookM._31 * this.invClavicleAbsPos._12 + this.lookM._32 * this.invClavicleAbsPos._22 + this.lookM._33 * this.invClavicleAbsPos._32;
      this.lookM._33 = this.lookM._31 * this.invClavicleAbsPos._13 + this.lookM._32 * this.invClavicleAbsPos._23 + this.lookM._33 * this.invClavicleAbsPos._33;
      this.lookM._34 = 0;
      this.lookM._41 = this.lookM._41 * this.invClavicleAbsPos._11 + this.lookM._42 * this.invClavicleAbsPos._21 + this.lookM._43 * this.invClavicleAbsPos._31 + this.invClavicleAbsPos._41;
      this.lookM._42 = this.lookM._41 * this.invClavicleAbsPos._12 + this.lookM._42 * this.invClavicleAbsPos._22 + this.lookM._43 * this.invClavicleAbsPos._32 + this.invClavicleAbsPos._42;
      this.lookM._43 = this.lookM._41 * this.invClavicleAbsPos._13 + this.lookM._42 * this.invClavicleAbsPos._23 + this.lookM._43 * this.invClavicleAbsPos._33 + this.invClavicleAbsPos._43;
      this.lookM._44 = 1;
      this.lookM._43 = 0;
      this.lookM._42 = 0;
      this.lookM._41 = 0;
      this.lookM._44 = 1;
      // setJointRelPosition@4431
      body.setJointRelPosition("B_Clavicle_R", this.lookM, true);
    } else {
      // setJointRelPosition@4431
      body.setJointRelPosition("B_Clavicle_R", I(), true);
    }
  }

  function update(_: Float) {
    // updateLocomotion@10369
    this.updateLocomotion(dt);
    // updateArmPitch@10377
    this.updateArmPitch(dt);
  }

  function setEvents(_: Function) {
    this.locomotionBlend.onEvent = onEvent;
    this.rotateAnim.onEvent = onEvent;
  }

  function setAction(opt: <none>, _: other) {
    if (opt == null) {
      new dynobj@10325()["blendDuration"] = 0;
      opt = new dynobj@10325();
    }
    if (opt.loop == null) {
      opt.loop = true;
    }
    if (opt.speed == null) {
      opt.speed = 1;
    }
    if (this.currentAction != null) {
      if (this.currentAction.name == name) {
        if (this.currentAction.bone == opt.boneName) {
          return;
        }
      }
    }
    // stopAction@10381
    this.stopAction();
    try {
      if (opt.optional == null) {
      }
      // loadAnimation@10366
      var anim = this.loadAnimation(name, opt.optional);
      if (anim == null) {
        if (opt.optional) {
          return;
        }
      }
      var inst = anim.speed(this.obj.body);
      inst.onEvent = opt.onEvent;
      inst.onAnimEnd = opt.onEnd;
      inst.loop = opt.loop;
      inst.speed = opt.speed;
      inst.pause = false;
      inst.frameCount(0);
      this.currentAction = {anim: inst, blendDuration: opt.blendDuration, bone: opt.boneName, name: name};
    }
    // caught@2493
    var e = caught([missing expr]).__exceptionMessage();
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "Error setting action " + name + ": " + string(e));
    if (null != null) {
    }
    if (null != null) {
    }
    // toString@14286
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 102;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace(toString(callStack()));
    shiro.online.$Log.maxErrorCount = 10;
    if (null == null) {
    }
    // fillExtra@14389
    fillExtra(new dynobj@10325());
    // aggregate@14390
    aggregate("stats.errors.sum", 1);
    // logError@14303
    logError("spacecraft", getVersion(), "Error setting action " + name + ": " + string(e), false, new dynobj@10325(), null, null);
  }

  function stopAction() {
    if (this.currentAction != null) {
      this.actionBlendOutTime = this.currentAction.blendDuration;
      if (this.currentAction.bone != null) {
        // bind@10395
        this.locomotionBlend.bind(this.obj.body);
        this.rotateAnim.onAnimEnd(this.obj.body);
        this.rotateBlend = null;
      }
      this.currentAction = null;
    }
    this.actionBlend = null;
  }

  function dispose() {
    // stopAction@10381
    this.stopAction();
    if (this.boneMapCache != null) {
      // clear@541
      this.boneMapCache.clear();
    }
    this.curAnim = null;
    this.locomotionBlend = null;
    this.rotateAnim = null;
    this.actionBlend = null;
    this.rotateBlend = null;
    this.chestObj = null;
  }
}

class logic.$LocomotionController extends hl.Class {
  var RUN_SPEED: Float;
  var WALK_SPEED: Float;
  var STOP_THRESHOLD: Float;
  var ROTATE_BLEND_DURATION: Float;
  var MIN_ROTATE_ANIM_SPEED: Float;
  var MAX_ROTATE_ANIM_SPEED: Float;

  dynamic function __constructor__(_: prefab.NpcObject) {
    this.lookM = new h3d.MatrixImpl@649();
    this.pitchM = new h3d.MatrixImpl@649();
    this.invClavicleAbsPos = new h3d.MatrixImpl@649();
    this.clavicleAbsPos = new h3d.MatrixImpl@649();
    this.prevIsStationary = false;
    this.curAnim = null;
    this.prevMoveAnim = null;
    this.actionBlendOutTime = 0;
    this.rotateBlendOutTime = 0;
    this.fps = false;
    this.walking = false;
    this.armPitch = null;
    this.enableHeadLook = true;
    this.headLookPoint = new h3d.VectorImpl@664(0, 0, 0);
    this.moveDirection = new h2d.col.PointImpl@447(0, 0);
    this.obj = obj;
    this.boneMapCache = new haxe.ds.StringMap@137();
    // initLookAt@10362
    this.initLookAt();
    // initLocomotion@10365
    this.initLocomotion();
  }
}

class logic.$LookAtJointData extends hl.Class {

  dynamic function __constructor__(_: other) {
    this.elapsedBeforeReset = 0;
    this.currentVerticalAngle = 0;
    this.currentHorizontalAngle = 0;
    this.data = data;
    // __constructor__@4539
    __constructor__(this);
    this.additivePose = new h3d.MatrixImpl@649();
    this.invTransform = data.transform;
    this.targetVector = new h3d.VectorImpl@664(0, 0, 0);
  }
}

class logic.LookAtJointData extends h3d.scene.JointData {
  var data: other;
  var invTransform: h3d.MatrixImpl;
  var targetVector: h3d.VectorImpl;
  var currentHorizontalAngle: Float;
  var currentVerticalAngle: Float;
  var elapsedBeforeReset: Float;

  static function __constructor__(data: logic.LookAtJointData, _: other) {
    this.elapsedBeforeReset = 0;
    this.currentVerticalAngle = 0;
    this.currentHorizontalAngle = 0;
    this.data = data;
    // __constructor__@4539
    __constructor__(this);
    this.additivePose = new h3d.MatrixImpl@649();
    this.invTransform = data.transform;
    this.targetVector = new h3d.VectorImpl@664(0, 0, 0);
  }

  function sync(j: h3d.scene.Skin, syncDyn: h3d.anim.Joint, _: Bool) {
    var jPos.x = 0;
    var jPos.y = 0;
    var jPos.z = 0;
    jPos.x = this.currentAbsPos._41;
    jPos.y = this.currentAbsPos._42;
    jPos.z = this.currentAbsPos._43;
    var focusPoint = this.data.getFocusPoint();
    var enabled = this.data.isEnabled();
    this.targetVector.x = focusPoint.x;
    this.targetVector.y = focusPoint.y;
    this.targetVector.z = focusPoint.z;
    this.targetVector.x = this.targetVector.x - jPos.x;
    this.targetVector.y = this.targetVector.y - jPos.y;
    this.targetVector.z = this.targetVector.z - jPos.z;
    // getInvPos@3902
    this.targetVector.x = this.targetVector.x * skin.getInvPos()._11 + this.targetVector.y * skin.getInvPos()._21 + this.targetVector.z * skin.getInvPos()._31;
    this.targetVector.y = this.targetVector.x * skin.getInvPos()._12 + this.targetVector.y * skin.getInvPos()._22 + this.targetVector.z * skin.getInvPos()._32;
    this.targetVector.z = this.targetVector.x * skin.getInvPos()._13 + this.targetVector.y * skin.getInvPos()._23 + this.targetVector.z * skin.getInvPos()._33;
    if (this.invTransform != null) {
      this.targetVector.x = this.targetVector.x * this.invTransform._11 + this.targetVector.y * this.invTransform._21 + this.targetVector.z * this.invTransform._31 + this.invTransform._41;
      this.targetVector.y = this.targetVector.x * this.invTransform._12 + this.targetVector.y * this.invTransform._22 + this.targetVector.z * this.invTransform._32 + this.invTransform._42;
      this.targetVector.z = this.targetVector.x * this.invTransform._13 + this.targetVector.y * this.invTransform._23 + this.targetVector.z * this.invTransform._33 + this.invTransform._43;
    }
    // math_sqrt@15808
    this.targetVector.x = this.targetVector.x * 1 / math_sqrt(0);
    this.targetVector.y = this.targetVector.y * 1 / math_sqrt(0);
    this.targetVector.z = this.targetVector.z * 1 / math_sqrt(0);
    if (enabled) {
      // math_acos@16705
    }
    var targetHorizontalAngle = -math_acos(this.targetVector.x) * -1;
    targetHorizontalAngle = 0;
    var targetVerticalAngle = if (enabled) {
      // math_sqrt@15808
      // math_atan2@16707
      math_atan2(this.targetVector.z, math_sqrt(1 - this.targetVector.z * this.targetVector.z));
    } else {
      0;
    };
    var smoothFactor = 1;
    if (targetHorizontalAngle <= this.data.maxHorizontalAngle) {
    }
    this.elapsedBeforeReset = this.elapsedBeforeReset + hxd.$Timer.dt;
    targetHorizontalAngle = 0;
    targetVerticalAngle = 0;
    targetHorizontalAngle = this.data.maxHorizontalAngle * -1;
    targetVerticalAngle = this.data.maxVerticalAngle * -1;
    smoothFactor = smoothFactor * this.data.resetFactor;
    this.elapsedBeforeReset = 0;
    targetHorizontalAngle = targetHorizontalAngle * this.data.weight;
    targetVerticalAngle = targetVerticalAngle * this.data.weight;
    this.currentHorizontalAngle = this.currentHorizontalAngle + targetHorizontalAngle - this.currentHorizontalAngle * this.data.horizontalSmoothFactor * smoothFactor;
    this.currentVerticalAngle = this.currentVerticalAngle + targetVerticalAngle - this.currentVerticalAngle * this.data.verticalSmoothFactor * smoothFactor;
    // initRotation@4156
    this.additivePose.initRotation(this.currentHorizontalAngle, 0, this.currentVerticalAngle);
    // sync@4538
    this.sync(skin, j, syncDyn);
  }
}

static function <none>(_: logic.LocomotionController): h3d.VectorImpl {
  return reg0.headLookPoint;
}

static function <none>(_: logic.LocomotionController): Bool {
  return reg0.enableHeadLook;
}

static function <none>(j: other, _: h3d.anim.Joint) {
  // set@533
  j.0.set(reg1.name, true);
  while (reg1.subs.length > 0) {
    if (reg1.subs.length <= 0) {
      var c = null;
    }
    c = reg1.subs.array[0];
    0++;
    if (j.1.length <= 0) {
    }
    j.1.array[0](c);
  }
}

