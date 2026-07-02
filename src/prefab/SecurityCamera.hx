// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.$SecurityCamera extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.setupPath = "prefabs/instances/securityCameraSetup.prefab";
    this.projectorPath = "prefabs/instances/securityCameraLight.prefab";
    this.startTimeOffset = 0;
    this.pauseTime = 0.5;
    this.speedDegreesPerSecond = 10;
    this.coverConeDegrees = 90;
    this.projectorMaxZ = 0;
    this.projectorOffsetZ = 0;
    this.minDistance = 2;
    this.viewDistance = 10;
    this.shapeConeDegrees = 45;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$SecurityCamera.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 28)[0] = {defaultValue: 45, hasSetter: false, meta: new dynobj@10325(), name: "shapeConeDegrees", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[1] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "viewDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[2] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "minDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "projectorOffsetZ", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "projectorMaxZ", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[5] = {defaultValue: 90, hasSetter: false, meta: new dynobj@10325(), name: "coverConeDegrees", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[6] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "speedDegreesPerSecond", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[7] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "pauseTime", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "startTimeOffset", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[9] = {defaultValue: "prefabs/instances/securityCameraLight.prefab", hasSetter: false, meta: new dynobj@10325(), name: "projectorPath", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[10] = {defaultValue: "prefabs/instances/securityCameraSetup.prefab", hasSetter: false, meta: new dynobj@10325(), name: "setupPath", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 28)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 28)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 28)[13] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[14] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[15] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[16] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[17] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[18] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[19] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[20] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 28)[21] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 28)[22] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 28)[23] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 28)[24] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 28)[25] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 28)[26] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 28)[27] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$SecurityCamera.serializablePropsFields = <none>(alloc_array([missing expr], 28));
    }
    return prefab.$SecurityCamera.serializablePropsFields;
  }
}

class prefab.$SecurityLight extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.zMax__ = 0;
    this.detection__ = 0;
    this.cosAngle__ = 0;
    this.upWorld__ = new h3d.VectorImpl@664(0, 0, 1);
    this.frontWorld__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@26540
    __constructor__(this);
  }
}

class prefab.$SecurityCameraObject extends hl.Class {

  dynamic function repeat(w: Float): Float {
    // fract@28165
    return fract(x / w) * w;
  }

  dynamic function sweepFun(pauseTime: Float, sweepFrequency: Float): Float {
    var w = 1 + pauseTime * sweepFrequency;
    // stri@28167
    return -1;
    return 1;
    return stri(sweepFrequency * time + 0.5 * pauseTime / w) * w;
  }

  dynamic function __constructor__(_: h3d.scene.Object) {
    this.detected = false;
    this.enabled = true;
    this.startTimeOffset = 0;
    this.pauseTime = 0.2;
    this.speedRadiansPerSecond = 1.5707963267948966;
    this.coverConeRadians = 1.5707963267948966;
    this.minDistance = 2;
    this.viewDistance = 10;
    this.shapeConeRadians = 1.5707963267948966;
    // __constructor__@3962
    __constructor__(this, parent);
    this.scanPivot = new h3d.scene.Object@653(this);
    this.setupRoot = new h3d.scene.Object@653(this);
    this.lightShader = new prefab.SecurityLight@20450();
  }

  dynamic function stri(): Float {
    // tri@28166
    return 2 * tri(x) - 1;
  }

  dynamic function tri(): Float {
    // math_floor@619
    return 2 * 0.5 * x - math_floor(0.5 * x - 0.5) - 1;
  }

  dynamic function fract(): Float {
    // math_floor@619
    return x - math_floor(x);
  }
}

class prefab.SecurityCameraObject extends h3d.scene.Object {
  var shapeConeRadians: Float;
  var viewDistance: Float;
  var minDistance: Float;
  var coverConeRadians: Float;
  var speedRadiansPerSecond: Float;
  var pauseTime: Float;
  var startTimeOffset: Float;
  var projectorOffsetZ: Float;
  var projectorMaxZ: Float;
  var scanPivot: h3d.scene.Object;
  var model: h3d.scene.Object;
  var setupRoot: h3d.scene.Object;
  var scanTip: h3d.scene.Object;
  var gunTip: h3d.scene.Object;
  var lightShader: prefab.SecurityLight;
  var projector: h3d.scene.Object;
  var lateGunYaw: Float;
  var lateGunPitch: Float;
  var enabled: Bool;
  var detected: Bool;

  static function repeat(x: Float, w: Float): Float {
    // fract@28165
    return fract(x / w) * w;
  }

  static function sweepFun(time: Float, pauseTime: Float, sweepFrequency: Float): Float {
    var w = 1 + pauseTime * sweepFrequency;
    // stri@28167
    return -1;
    return 1;
    return stri(sweepFrequency * time + 0.5 * pauseTime / w) * w;
  }

  static function __constructor__(parent: prefab.SecurityCameraObject, _: h3d.scene.Object) {
    this.detected = false;
    this.enabled = true;
    this.startTimeOffset = 0;
    this.pauseTime = 0.2;
    this.speedRadiansPerSecond = 1.5707963267948966;
    this.coverConeRadians = 1.5707963267948966;
    this.minDistance = 2;
    this.viewDistance = 10;
    this.shapeConeRadians = 1.5707963267948966;
    // __constructor__@3962
    __constructor__(this, parent);
    this.scanPivot = new h3d.scene.Object@653(this);
    this.setupRoot = new h3d.scene.Object@653(this);
    this.lightShader = new prefab.SecurityLight@20450();
  }

  static function stri(x: Float): Float {
    // tri@28166
    return 2 * tri(x) - 1;
  }

  static function tri(x: Float): Float {
    // math_floor@619
    return 2 * 0.5 * x - math_floor(0.5 * x - 0.5) - 1;
  }

  static function fract(x: Float): Float {
    // math_floor@619
    return x - math_floor(x);
  }

  function set_enabled(_: Bool): Bool {
    this.enabled = e;
    if (this.projector != null) {
      if (e) {
        this.projector.flags = this.projector.flags || 2;
      } else {
        this.projector.flags = this.projector.flags && 2 ^ -1;
      }
    }
    return e;
  }

  function updateProjector(_: hrt.prefab.Prefab) {
    if (this.projector != null) {
      if (this.projector != null) {
        if (this.projector.parent != null) {
          // removeChild@3915
          this.projector.parent.removeChild(this.projector);
        }
      }
    }
    if (prefab == null) {
      return;
    }
    // math_cos@16700
    this.lightShader.cosAngle__ = math_cos(this.shapeConeRadians * 0.5);
    this.lightShader.zMax__ = this.projectorMaxZ;
    // findFirstLocal3d@4781
    this.projector = prefab.<field23>(null).findFirstLocal3d(null);
    // addChild@3909
    this.scanPivot.addChild(this.projector);
    if (this.projector.z != this.projectorOffsetZ) {
      if (true) {
        this.projector.flags = this.projector.flags || 1;
      } else {
        this.projector.flags = this.projector.flags && 1 ^ -1;
      }
      if (true) {
        if (this.projector.flags && 131072 != 0) {
          this.projector.flags = this.projector.flags || 262144;
        }
      }
    }
    this.projector.z = this.projectorOffsetZ;
    // closure : <none>@38674
    // findAll@3898
    var pointLights = this.projector.findAll((o: h3d.scene.Object) -> {
      // check@14
      if (h3d.scene.pbr.$PointLight.check(o)) {
      }
      return null;
    }, null);
    while (pointLights.length > 0) {
      if (pointLights.length <= 0) {
        var light = null;
      }
      light = pointLights.array[0];
      0++;
      light.pbr = this.lightShader;
      light.shader = light.pbr;
      // set_range@26524
    }
  }

  function updateSetup(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // removeChildren@3916
    this.setupRoot.removeChildren();
    if (shared == null) {
      // fromObject3D@14418
    } else {
      var old3d = shared.current3d;
      var oldRoot3d = shared.root3d;
      shared.root3d = this.setupRoot;
      shared.current3d = this.setupRoot;
      shared.current3d = old3d;
      shared.root3d = oldRoot3d;
    }
    this.scanTip = this.setupRoot.cullingCollider("ScanTip");
    this.gunTip = this.setupRoot.cullingCollider("GunTip");
    if (this.setupRoot.children.length <= 0) {
    }
    this.model = this.setupRoot.children.array[0];
  }

  function sync(_: h3d.scene.RenderContext) {
    if (!this.enabled) {
      return;
    }
    var time = 0;
    var game = $Game._inst;
    time = game.state.time;
    // computeAngle@28147
    var hAngle = this.computeAngle(time);
    // setRotation@3948
    this.scanPivot.setRotation(0, 0, hAngle);
    if (this.model != null) {
      var modelHPivot = if (this.model.children.length > 0) {
        if (this.model.children.length <= 0) {
          null;
        } else {
          this.model.children.array[0];
        };
      } else {
        this.model;
      };
      // setRotation@3948
      modelHPivot.setRotation(0, 0, hAngle);
      if (modelHPivot.children.length > 0) {
        var subRotaryH = if (modelHPivot.children.length <= 0) {
          null;
        } else {
          modelHPivot.children.array[0];
        };
        var subRotaryV = if (subRotaryH.children.length > 0) {
          if (subRotaryH.children.length <= 0) {
            null;
          } else {
            subRotaryH.children.array[0];
          };
        } else {
          null;
        };
        var subYaw = 0;
        var subPitch = 0;
        if (this.detected) {
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game on server")
          }
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game on server")
          }
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
          } else {
            // thrown@23
            throw thrown("Can't access game on server")
          }
          var _this.x = game.me.persona.x + get_value(st.$State.CURRENT_MODE).0.s3d.x + 0;
          var _this.y = game.me.persona.y + get_value(st.$State.CURRENT_MODE).0.s3d.y + 0;
          var _this.z = game.me.persona.z + get_value(st.$State.CURRENT_MODE).0.s3d.z + 1;
          // globalToLocal@3901
          var targetPosLocal = subRotaryH.parent.globalToLocal(new h3d.VectorImpl@664(_this.x, _this.y, _this.z));
          targetPosLocal.x = targetPosLocal.x * this.model.defaultTransform._11 + targetPosLocal.y * this.model.defaultTransform._21 + targetPosLocal.z * this.model.defaultTransform._31;
          targetPosLocal.y = targetPosLocal.x * this.model.defaultTransform._12 + targetPosLocal.y * this.model.defaultTransform._22 + targetPosLocal.z * this.model.defaultTransform._32;
          targetPosLocal.z = targetPosLocal.x * this.model.defaultTransform._13 + targetPosLocal.y * this.model.defaultTransform._23 + targetPosLocal.z * this.model.defaultTransform._33;
        } else {
          // math_sqrt@15808
        }
        var targetDirLocal.x = targetPosLocal.x * 1 / math_sqrt(0);
        var targetDirLocal.y = targetPosLocal.y * 1 / math_sqrt(0);
        var targetDirLocal.z = targetPosLocal.z * 1 / math_sqrt(0);
      } else {
        // math_sqrt@15808
      }
      var targetDirLocal2D.x = targetDirLocal.x * 1 / math_sqrt(0);
      var targetDirLocal2D.y = targetDirLocal.y * 1 / math_sqrt(0);
      // math_atan2@16707
      subYaw = math_atan2(targetDirLocal2D.y, targetDirLocal2D.x);
      if (subRotaryV != null) {
        // math_asin@16706
        subPitch = math_asin(targetDirLocal.z);
      }
    } else {
      subYaw = -hAngle;
    }
    var angularSpeed = 6.283185307179586;
    this.lateGunYaw = this.lateGunYaw + ctx.elapsedTime * angularSpeed % 6.283185307179586 - 6.283185307179586 + 6.283185307179586;
    // setRotation@3948
    subRotaryH.setRotation(0, 0, this.lateGunYaw);
    if (subRotaryV != null) {
    }
    this.lateGunPitch = this.lateGunPitch + ctx.elapsedTime * angularSpeed % 6.283185307179586 - 6.283185307179586 + 6.283185307179586;
    // setRotation@3948
    subRotaryV.setRotation(0, this.lateGunPitch, 0);
    var worldUp.x = 0;
    var worldUp.y = 0;
    var worldUp.z = 1;
    // getAbsPos@3919
    var worldFront = new h3d.VectorImpl@664(this.scanPivot.getAbsPos()._11, this.scanPivot.getAbsPos()._12, this.scanPivot.getAbsPos()._13);
    // math_sqrt@15808
    worldFront.x = worldFront.x * 1 / math_sqrt(0);
    worldFront.y = worldFront.y * 1 / math_sqrt(0);
    worldFront.z = worldFront.z * 1 / math_sqrt(0);
    if (this.detected) {
      // tri@28166
      // setEmission@28146
      this.setEmission(tri(time * 10) * 0.5);
    } else {
      // setEmission@28146
      this.setEmission(0);
    }
    this.lightShader.frontWorld__ = worldFront;
  }

  function setEmission(_: Float) {
    this.lightShader.detection__ = 1 - e;
  }

  function computeAngle(_: Float): Float {
    var t = time + this.startTimeOffset;
    var animConeRadians = 0;
    animConeRadians = this.coverConeRadians - this.shapeConeRadians;
    // sweepFun@28168
    var a = animConeRadians * 0.5 * sweepFun(t, this.pauseTime, this.speedRadiansPerSecond / animConeRadians);
    return a;
  }
}

class prefab.SecurityCamera extends hrt.prefab.Object3D {
  var shapeConeDegrees: Float;
  var viewDistance: Float;
  var minDistance: Float;
  var projectorOffsetZ: Float;
  var projectorMaxZ: Float;
  var coverConeDegrees: Float;
  var speedDegreesPerSecond: Float;
  var pauseTime: Float;
  var startTimeOffset: Float;
  var projectorPath: <none>;
  var setupPath: <none>;
  var cam: prefab.SecurityCameraObject;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: prefab.SecurityCamera, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.setupPath = "prefabs/instances/securityCameraSetup.prefab";
    this.projectorPath = "prefabs/instances/securityCameraLight.prefab";
    this.startTimeOffset = 0;
    this.pauseTime = 0.5;
    this.speedDegreesPerSecond = 10;
    this.coverConeDegrees = 90;
    this.projectorMaxZ = 0;
    this.projectorOffsetZ = 0;
    this.minDistance = 2;
    this.viewDistance = 10;
    this.shapeConeDegrees = 45;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$SecurityCamera.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 28)[0] = {defaultValue: 45, hasSetter: false, meta: new dynobj@10325(), name: "shapeConeDegrees", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[1] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "viewDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[2] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "minDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "projectorOffsetZ", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "projectorMaxZ", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[5] = {defaultValue: 90, hasSetter: false, meta: new dynobj@10325(), name: "coverConeDegrees", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[6] = {defaultValue: 10, hasSetter: false, meta: new dynobj@10325(), name: "speedDegreesPerSecond", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[7] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "pauseTime", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "startTimeOffset", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[9] = {defaultValue: "prefabs/instances/securityCameraLight.prefab", hasSetter: false, meta: new dynobj@10325(), name: "projectorPath", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[10] = {defaultValue: "prefabs/instances/securityCameraSetup.prefab", hasSetter: false, meta: new dynobj@10325(), name: "setupPath", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 28)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 28)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 28)[13] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[14] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[15] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[16] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[17] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[18] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[19] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[20] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 28)[21] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 28)[22] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 28)[23] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 28)[24] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 28)[25] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 28)[26] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 28)[27] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$SecurityCamera.serializablePropsFields = <none>(alloc_array([missing expr], 28));
    }
    return prefab.$SecurityCamera.serializablePropsFields;
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, shared);
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    this.cam = new prefab.SecurityCameraObject@20448(parent);
    var setupPrefab = null;
    if (this.setupPath != null) {
      try {
        // load@11797
        // toPrefab@11790
        setupPrefab = hxd.res.$Loader.currentInstance.load(this.setupPath).toPrefab().reloadedVersion();
      }
      // caught@2493
      // isOfType@387
      if (!isOfType(caught([missing expr]).__exceptionMessage(), hxd.fs.$NotFound)) {
        throw [missing expr]
      }
    }
    // updateSetup@28144
    this.cam.updateSetup(setupPrefab, this.shared);
    return this.cam;
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    var obj = this.cam;
    obj.shapeConeRadians = this.shapeConeDegrees * 3.141592653589793 / 180;
    obj.viewDistance = this.viewDistance;
    obj.minDistance = this.minDistance;
    obj.projectorOffsetZ = this.projectorOffsetZ;
    obj.projectorMaxZ = this.projectorMaxZ;
    obj.coverConeRadians = this.coverConeDegrees * 3.141592653589793 / 180;
    obj.speedRadiansPerSecond = this.speedDegreesPerSecond * 3.141592653589793 / 180;
    obj.pauseTime = this.pauseTime;
    obj.startTimeOffset = this.startTimeOffset;
    var projectorPrefab = null;
    if (this.projectorPath != null) {
      try {
        // load@11797
        // toPrefab@11790
        projectorPrefab = hxd.res.$Loader.currentInstance.load(this.projectorPath).toPrefab().reloadedVersion();
      }
      // caught@2493
      // isOfType@387
      if (!isOfType(caught([missing expr]).__exceptionMessage(), hxd.fs.$NotFound)) {
        throw [missing expr]
      }
    }
    // updateProjector@28143
    obj.updateProjector(projectorPrefab);
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    this.edit2(ctx);
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Model");
    element = new hide.kit.File@16481(element, "setupPath");
    element.type = "prefab";
    // set_label@24711
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@38684
    element.onValueChange = (_: other, _: Bool) -> {
      // rebuildPrefab@13384
      _.0.rebuildPrefab(_.1);
    };
    element.fieldName = "setupPath";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38685
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.setupPath = temp.1.get_value();
    };
    // closure : <none>@38686
    element.getFieldValue = this.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Shape");
    element = new hide.kit.Range@16892(element, "shapeConeDegrees", 0, 160);
    element = new hide.kit.Range@16892("Shape Cone Degrees");
    element.fieldName = "shapeConeDegrees";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38687
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.shapeConeDegrees = temp.1.get_value();
    };
    // closure : <none>@38688
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "viewDistance", 1, 100);
    element = new hide.kit.Range@16892("View Distance");
    element.fieldName = "viewDistance";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38689
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.viewDistance = temp.1.get_value();
    };
    // closure : <none>@38690
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "minDistance", 0, 10);
    element = new hide.kit.Range@16892("Min Distance");
    element.fieldName = "minDistance";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38691
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.minDistance = temp.1.get_value();
    };
    // closure : <none>@38692
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Animation");
    element = new hide.kit.Range@16892(element, "coverConeDegrees", 0, 360);
    element = new hide.kit.Range@16892("Cover Cone Degrees");
    element.fieldName = "coverConeDegrees";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38693
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.coverConeDegrees = temp.1.get_value();
    };
    // closure : <none>@38694
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "speedDegreesPerSecond", 0, 360);
    element = new hide.kit.Range@16892("Speed Deg /s");
    element.fieldName = "speedDegreesPerSecond";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38695
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.speedDegreesPerSecond = temp.1.get_value();
    };
    // closure : <none>@38696
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "pauseTime", 0, 10);
    element = new hide.kit.Range@16892("Pause Time");
    element.fieldName = "pauseTime";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38697
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.pauseTime = temp.1.get_value();
    };
    // closure : <none>@38698
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "startTimeOffset", 0.1, 10);
    element = new hide.kit.Range@16892("Start Time Offset");
    element.fieldName = "startTimeOffset";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38699
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.startTimeOffset = temp.1.get_value();
    };
    // closure : <none>@38700
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Projector");
    element = new hide.kit.File@16481(element, "projectorPath");
    element.type = "prefab";
    // set_label@24711
    element.fieldName = "projectorPath";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38701
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.projectorPath = temp.1.get_value();
    };
    // closure : <none>@38702
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "projectorOffsetZ", -5, 5);
    element = new hide.kit.Range@16892("Offset Z");
    element.fieldName = "projectorOffsetZ";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38703
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.projectorOffsetZ = temp.1.get_value();
    };
    // closure : <none>@38704
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "projectorMaxZ", -5, 5);
    element = new hide.kit.Range@16892("Max Z");
    element.fieldName = "projectorMaxZ";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38705
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.projectorMaxZ = temp.1.get_value();
    };
    // closure : <none>@38706
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    var _ = true;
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
    if (this.shared.root3d == null) {
      this.shared.current3d = new h3d.scene.Object@653(null);
      this.shared.root3d = new h3d.scene.Object@653(null);
    }
    // __makeInternal@4861
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@4878
    this.copyFromDynamic(obj);
    if (obj["shapeConeDegrees"] != null) {
    }
    this.shapeConeDegrees = 45;
    if (obj["viewDistance"] != null) {
    }
    this.viewDistance = 10;
    if (obj["minDistance"] != null) {
    }
    this.minDistance = 2;
    if (obj["projectorOffsetZ"] != null) {
    }
    this.projectorOffsetZ = 0;
    if (obj["projectorMaxZ"] != null) {
    }
    this.projectorMaxZ = 0;
    if (obj["coverConeDegrees"] != null) {
    }
    this.coverConeDegrees = 90;
    if (obj["speedDegreesPerSecond"] != null) {
    }
    this.speedDegreesPerSecond = 10;
    if (obj["pauseTime"] != null) {
    }
    this.pauseTime = 0.5;
    if (obj["startTimeOffset"] != null) {
    }
    this.startTimeOffset = 0;
    if (obj["projectorPath"] != null) {
    }
    this.projectorPath = "prefabs/instances/securityCameraLight.prefab";
    if (obj["setupPath"] != null) {
    }
    this.setupPath = "prefabs/instances/securityCameraSetup.prefab";
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.shapeConeDegrees = obj.shapeConeDegrees;
    this.viewDistance = obj.viewDistance;
    this.minDistance = obj.minDistance;
    this.projectorOffsetZ = obj.projectorOffsetZ;
    this.projectorMaxZ = obj.projectorMaxZ;
    this.coverConeDegrees = obj.coverConeDegrees;
    this.speedDegreesPerSecond = obj.speedDegreesPerSecond;
    this.pauseTime = obj.pauseTime;
    this.startTimeOffset = obj.startTimeOffset;
    this.projectorPath = obj.projectorPath;
    this.setupPath = obj.setupPath;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.shapeConeDegrees != 45) {
      obj["shapeConeDegrees"] = this.shapeConeDegrees;
    }
    if (this.viewDistance != 10) {
      obj["viewDistance"] = this.viewDistance;
    }
    if (this.minDistance != 2) {
      obj["minDistance"] = this.minDistance;
    }
    if (this.projectorOffsetZ != 0) {
      obj["projectorOffsetZ"] = this.projectorOffsetZ;
    }
    if (this.projectorMaxZ != 0) {
      obj["projectorMaxZ"] = this.projectorMaxZ;
    }
    if (this.coverConeDegrees != 90) {
      obj["coverConeDegrees"] = this.coverConeDegrees;
    }
    if (this.speedDegreesPerSecond != 10) {
      obj["speedDegreesPerSecond"] = this.speedDegreesPerSecond;
    }
    if (this.pauseTime != 0.5) {
      obj["pauseTime"] = this.pauseTime;
    }
    if (this.startTimeOffset != 0) {
      obj["startTimeOffset"] = this.startTimeOffset;
    }
    if (this.projectorPath != "prefabs/instances/securityCameraLight.prefab") {
      obj["projectorPath"] = this.projectorPath;
    }
    if (this.setupPath != "prefabs/instances/securityCameraSetup.prefab") {
      obj["setupPath"] = this.setupPath;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

static function <none>(o: h3d.scene.Object): h3d.scene.pbr.PointLight {
  // check@14
  if (h3d.scene.pbr.$PointLight.check(o)) {
  }
  return null;
}

static function <none>(_: other, _: Bool) {
  // rebuildPrefab@13384
  _.0.rebuildPrefab(_.1);
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.setupPath = temp.1.get_value();
}

static function <none>(_: prefab.SecurityCamera): <none> {
  return reg0.setupPath;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.shapeConeDegrees = temp.1.get_value();
}

static function <none>(_: prefab.SecurityCamera): Float {
  return reg0.shapeConeDegrees;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.viewDistance = temp.1.get_value();
}

static function <none>(_: prefab.SecurityCamera): Float {
  return reg0.viewDistance;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.minDistance = temp.1.get_value();
}

static function <none>(_: prefab.SecurityCamera): Float {
  return reg0.minDistance;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.coverConeDegrees = temp.1.get_value();
}

static function <none>(_: prefab.SecurityCamera): Float {
  return reg0.coverConeDegrees;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.speedDegreesPerSecond = temp.1.get_value();
}

static function <none>(_: prefab.SecurityCamera): Float {
  return reg0.speedDegreesPerSecond;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.pauseTime = temp.1.get_value();
}

static function <none>(_: prefab.SecurityCamera): Float {
  return reg0.pauseTime;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.startTimeOffset = temp.1.get_value();
}

static function <none>(_: prefab.SecurityCamera): Float {
  return reg0.startTimeOffset;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.projectorPath = temp.1.get_value();
}

static function <none>(_: prefab.SecurityCamera): <none> {
  return reg0.projectorPath;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.projectorOffsetZ = temp.1.get_value();
}

static function <none>(_: prefab.SecurityCamera): Float {
  return reg0.projectorOffsetZ;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.projectorMaxZ = temp.1.get_value();
}

static function <none>(_: prefab.SecurityCamera): Float {
  return reg0.projectorMaxZ;
}

