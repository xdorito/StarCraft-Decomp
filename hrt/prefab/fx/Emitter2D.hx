// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.$Particle2DInstance extends hl.Class {
  var tmpSpeed: h2d.col.PointImpl;
  var tmpVec: h2d.col.PointImpl;
  var tmpMat: h2d.col.Matrix;

  dynamic function __constructor__(e: h2d.Tile, _: hrt.prefab.fx.Emitter2DObject) {
    this.speed = new h2d.col.PointImpl@447(0, 0);
    this.movementAbsPos = new h2d.col.Matrix@1353();
    this.basisAbsPos = new h2d.col.Matrix@1353();
    // __constructor__@14075
    __constructor__(this, t);
    this.emitter = e;
  }
}

class hrt.prefab.fx.$Emitter2DObject extends hl.Class {

  dynamic function __constructor__(_: h2d.Object) {
    this.invTransform = new h2d.col.Matrix@1353();
    this.useRandomGradient = false;
    this.useRandomColor = false;
    this.animationBlendBetweenFrames = true;
    this.animationUseSourceUVs = true;
    this.animationLoop = true;
    this.animationSpeed = 1;
    this.frameDivisionY = 1;
    this.frameDivisionX = 1;
    this.frameCount = 0;
    this.spriteType = [unknown enum variant];
    this.emitSurface = false;
    this.emitShape = [unknown enum variant];
    this.maxCount = 20;
    this.emitScale = 1;
    this.emitRateChangeDelay = 1;
    this.emitDuration = 1;
    this.burstDelay = 1;
    this.burstCount = 1;
    this.emitType = [unknown enum variant];
    this.emitOrientation = [unknown enum variant];
    this.delay = 0;
    this.warmUpTime = 0;
    this.speedFactor = 1;
    this.lifeTimeRand = 0;
    this.lifeTime = 2;
    this.seed = 0;
    this.animatedTexShader = null;
    this.instanceCounter = 0;
    this.totalBurstCount = 0;
    this.countToEmit = 0;
    this.curTime = 0;
    // alloc_array@333
    // <none>@334
    this.particles = <none>(alloc_array([missing expr], 0));
    // __constructor__@3146
    __constructor__(this, parent);
    this.batch = new h2d.SpriteBatch@5873([missing expr], this);
    this.batch.hasRotationScale = true;
    [missing expr][0 << 3] = 0;
    0++;
    this.evaluator = new hrt.prefab.fx.Evaluator@1002([missing expr], 1);
    this.rand = new hxd.Rand@940(this.seed);
  }
}

// <failed to decompile class hrt.prefab.fx.Emitter2DObject>

// <failed to decompile class hrt.prefab.fx.Particle2DInstance>

class hrt.prefab.fx.Emitter2D extends hrt.prefab.Object2D {
  static var emitterParams: hl.types.ArrayObj;
  static var instanceParams: hl.types.ArrayObj;
  static var PARAMS: haxe.ds.StringMap;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.fx.Emitter2D, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@6477
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$Emitter2D.serializablePropsFields == null) {
      // alloc_array@333
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 14)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 14)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[5] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      alloc_array([missing expr], 14)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: PEnum("h2d.BlendMode")};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 14)[7] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 14)[8] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[10] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 14)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 14)[13] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.$Emitter2D.serializablePropsFields = <none>(alloc_array([missing expr], 14));
    }
    return hrt.prefab.fx.$Emitter2D.serializablePropsFields;
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, shared);
    this.props = new dynobj@10325();
    while (hrt.prefab.fx.$Emitter2D.emitterParams.length > 0) {
      if (hrt.prefab.fx.$Emitter2D.emitterParams.length <= 0) {
        var param = null;
      }
      param = hrt.prefab.fx.$Emitter2D.emitterParams.array[0];
      0++;
      if (param.def != null) {
        // resetParam@31903
        resetParam(this.props, param);
      }
    }
  }

  function save(): Dynamic {
    // save@4811
    var data = this.save();
    // obj_copy@16411
    data.props = obj_copy(this.props);
    // iterator@537
    var param = hrt.prefab.fx.$Emitter2D.PARAMS.iterator();
    while (param.hasNext()) {
      param = param.next();
      // field@15987
      var f = field(this.props, param.name);
      if (f != null) {
        // print@16673
        // print@16673
        if (print(f, null, null) != print(param.def, null, null)) {
          var val = f;
          if (param.t.constructorIndex == 10) {
            var en = param.t.0;
            // enumConstructor@16378
            val = enumConstructor(val);
          }
          // setField@15989
          setField(data.props, param.name, val);
        }
      }
      // deleteField@16410
    }
    return data;
  }

  function load(_: Dynamic) {
    // load@4809
    this.load(obj);
    while (hrt.prefab.fx.$Emitter2D.emitterParams.length > 0) {
      if (hrt.prefab.fx.$Emitter2D.emitterParams.length <= 0) {
        var param = null;
      }
      param = hrt.prefab.fx.$Emitter2D.emitterParams.array[0];
      0++;
      // hasField@15988
      if (hasField(obj["props"], param.name)) {
        // field@15987
        var val = field(obj["props"], param.name);
        if (param.t.constructorIndex == 10) {
          var en = param.t.0;
          // createEnum@16345
          val = createEnum(en, val, null);
        }
        // setField@15989
        setField(this.props, param.name, val);
      }
      if (param.def != null) {
        // resetParam@31903
        resetParam(this.props, param);
      }
      if (param.name == "randomGradient") {
        this.props["randomGradient"] = getDefaultGradientData();
      }
    }
  }

  function copy(_: hrt.prefab.Prefab) {
    // copy@4810
    this.copy(obj);
    while (hrt.prefab.fx.$Emitter2D.emitterParams.length > 0) {
      if (hrt.prefab.fx.$Emitter2D.emitterParams.length <= 0) {
        var param = null;
      }
      param = hrt.prefab.fx.$Emitter2D.emitterParams.array[0];
      0++;
      // hasField@15988
      if (hasField(obj.props, param.name)) {
        // field@15987
        var val = field(obj.props, param.name);
        // setField@15989
        setField(this.props, param.name, val);
      }
      if (param.def != null) {
        // resetParam@31903
        resetParam(this.props, param);
      }
    }
  }

  function makeObject(_: h2d.Object): h2d.Object {
    return new hrt.prefab.fx.Emitter2DObject@25730(parent2d);
  }

  function updateInstance(_: <none>) {
    // updateInstance@6464
    this.updateInstance(propName);
    // check@14
    var emitterObj = if (hrt.prefab.fx.$Emitter2DObject.check(this.local2d)) {
      this.local2d;
    } else {
      null;
    };
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    var randIdx = allocI32(alloc_bytes(4), 1);
    // closure capture
    <construct0>().0 = randIdx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31924
    var makeParam = (scope: other, name: hrt.prefab.Prefab, _: <none>) -> {
      // closure : <none>@31925
      var getCurve = name.<none>;
      // closure capture
      <construct0>().0 = scope.0;
      // closure capture
      <construct0>().1 = getCurve;
      // closure : <none>@31926
      var makeCompVal = (baseProp: other, defVal: other, randProp: Float, pname: other, suffix: <none>, _: <none>) -> {
        if (defVal != null) {
        }
        // vVal@6138
        var xVal = vVal(randProp);
        // __add__@21
        // __add__@21
        var randCurve = baseProp.1(suffix + reg5 + ":rand", null);
        var randVal = [unknown enum variant];
        if (randCurve != null) {
          if (baseProp.0.length <= 0) {
            // __expand@332
            baseProp.0.__expand(0);
          }
          reg22++;
          baseProp.0.bytes[0 << 2] = reg22;
          // makeVal@6153
          if (pname != null) {
          }
          randVal = VRandom(baseProp.0.bytes[0 << 2], VMult(randCurve.makeVal(null), VConst(1)));
        } else {
          if (pname != null) {
            if (pname != null) {
            }
            if (pname != 0) {
              if (baseProp.0.length <= 0) {
                // __expand@332
                baseProp.0.__expand(0);
              }
              reg22++;
              baseProp.0.bytes[0 << 2] = reg22;
              randVal = VRandomScale(baseProp.0.bytes[0 << 2], pname);
            }
          }
        }
        // __add__@21
        var xCurve = baseProp.1(suffix + reg5, null);
        if (xCurve != null) {
          if (xCurve.blendMode == 2) {
            if (baseProp.0.length <= 0) {
              // __expand@332
              baseProp.0.__expand(0);
            }
            reg22++;
            baseProp.0.bytes[0 << 2] = reg22;
            return VRandomBetweenCurves(baseProp.0.bytes[0 << 2], xCurve);
          }
          // indexOf@5
          if (0 > suffix.indexOf("Rotation", null)) {
            // indexOf@5
          }
          if (0 <= suffix.indexOf("Offset", null)) {
            // vAdd@6140
            // makeVal@6153
            // vAdd@6140
            return vAdd(vAdd(xVal, randVal), xCurve.makeVal(null));
          }
          // vAdd@6140
          // makeVal@6153
          // vMult@6139
          return vMult(vAdd(xVal, randVal), xCurve.makeVal(null));
        }
        // vAdd@6140
        return vAdd(xVal, randVal);
      };
      // field@15987
      var baseProp = field(scope.1.props, reg2);
      // randProp@31909
      // field@15987
      var randProp = field(scope.1.props, randProp(reg2));
      // get@532
      var param = hrt.prefab.fx.$Emitter2D.PARAMS.get(reg2);
      if (param.t.constructorIndex == 2) {
        if (baseProp != null) {
        }
        if (param.def != null) {
        }
        if (randProp != null) {
        }
        if (baseProp != null) {
        }
        if (param.def != null) {
        }
        if (randProp != null) {
        }
        if (baseProp != null) {
        }
        if (param.def != null) {
        }
        if (randProp != null) {
        }
        var v = VVector(makeCompVal(null, 0, null, param.name, ":x"), makeCompVal(null, 0, null, param.name, ":y"), makeCompVal(null, 0, null, param.name, ":z"), null);
        if (v.constructorIndex == 13) {
          if (v.0.constructorIndex == 0) {
            if (v.1.constructorIndex == 0) {
            }
          }
        }
        if (v.2.constructorIndex == 0) {
          v = [unknown enum variant];
        } else {
          if (v.constructorIndex == 13) {
            if (v.0.constructorIndex == 1) {
              if (v.1.constructorIndex == 1) {
                if (v.2.constructorIndex == 1) {
                  v = [unknown enum variant];
                }
              }
            }
          }
        }
        return v;
      }
      if (param.def != null) {
      }
      return makeCompVal(baseProp, 0, randProp, param.name, "");
    };
    var d = new hrt.prefab.fx.InstanceDef@2300();
    d.localSpeed = makeParam(this, "instSpeed");
    d.worldSpeed = makeParam(this, "instWorldSpeed");
    d.orbitSpeed = makeParam(this, "instOrbitSpeed");
    d.orbitSpeedOverTime = makeParam(this, "instOrbitSpeedOverTime");
    d.acceleration = makeParam(this, "instAcceleration");
    d.worldAcceleration = makeParam(this, "instWorldAcceleration");
    d.localOffset = makeParam(this, "instOffset");
    d.scale = makeParam(this, "instScale");
    d.scaleOverTime = makeParam(this, "instScaleOverTime");
    d.dampen = makeParam(this, "instDampen");
    d.maxVelocity = makeParam(this, "instMaxVelocity");
    d.stretch = makeParam(this, "instStretch");
    d.rotation = makeParam(this, "instRotation");
    emitterObj.instDef = d;
    emitterObj.blendMode = this.blendMode;
    emitterObj.batch.blendMode = this.blendMode;
    // getParamVal@31904
    emitterObj.spriteType = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "spriteType", null);
    // getParamVal@31904
    emitterObj.texture = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "texture", null);
    // getParamVal@31904
    emitterObj.color = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "color", null);
    // getParamVal@31904
    emitterObj.seed = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "seed", null);
    // getParamVal@31904
    emitterObj.lifeTime = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "lifeTime", null);
    // getParamVal@31904
    emitterObj.lifeTimeRand = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "lifeTimeRand", null);
    // getParamVal@31904
    emitterObj.speedFactor = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "speedFactor", null);
    // getParamVal@31904
    emitterObj.warmUpTime = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "warmUpTime", null);
    // getParamVal@31904
    emitterObj.delay = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "delay", null);
    // getParamVal@31904
    emitterObj.emitType = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "emitType", null);
    // getParamVal@31904
    emitterObj.burstCount = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "burstCount", null);
    // getParamVal@31904
    emitterObj.burstDelay = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "burstDelay", null);
    emitterObj.burstParticleCount = makeParam(this, "burstParticleCount");
    // getParamVal@31904
    emitterObj.emitDuration = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "emitDuration", null);
    // getParamVal@31904
    emitterObj.emitOrientation = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "emitOrientation", null);
    // getParamVal@31904
    emitterObj.maxCount = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "maxCount", null);
    emitterObj.emitRate = makeParam(this, "emitRate");
    emitterObj.emitRateMin = makeParam(this, "emitRateMin");
    emitterObj.emitRateMax = makeParam(this, "emitRateMax");
    // getParamVal@31904
    emitterObj.emitRateChangeDelay = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "emitRateChangeDelay", null);
    // getParamVal@31904
    emitterObj.emitShape = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "emitShape", null);
    emitterObj.emitRadius = makeParam(this, "emitRadius");
    emitterObj.emitAngle1 = makeParam(this, "emitAngle1");
    emitterObj.emitAngle2 = makeParam(this, "emitAngle2");
    emitterObj.emitWidth = makeParam(this, "emitWidth");
    emitterObj.emitHeight = makeParam(this, "emitHeight");
    // getParamVal@31904
    emitterObj.emitSurface = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "emitSurface", null);
    // getParamVal@31904
    emitterObj.spriteSheet = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "spriteSheet", null);
    // getParamVal@31904
    emitterObj.frameCount = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "frameCount", null);
    // getParamVal@31904
    emitterObj.frameDivisionX = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "frameDivisionX", null);
    // getParamVal@31904
    emitterObj.frameDivisionY = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "frameDivisionY", null);
    // getParamVal@31904
    emitterObj.animationSpeed = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "animationSpeed", null);
    // getParamVal@31904
    emitterObj.animationLoop = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "animationLoop", null);
    // getParamVal@31904
    emitterObj.animationUseSourceUVs = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "animationUseSourceUVs", null);
    // getParamVal@31904
    emitterObj.animationBlendBetweenFrames = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "animationBlendBetweenFrames", null);
    // getParamVal@31904
    emitterObj.useRandomColor = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "useRandomColor", null);
    // getParamVal@31904
    emitterObj.useRandomGradient = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "useRandomGradient", null);
    // getParamVal@31904
    emitterObj.randomColor1 = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "randomColor1", null);
    // getParamVal@31904
    emitterObj.randomColor2 = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "randomColor2", null);
    // getParamVal@31904
    emitterObj.randomGradient = getParamVal(hrt.prefab.fx.$Emitter2D.PARAMS, this.props, "randomGradient", null);
    emitterObj.startSpeed = makeParam(this, "instStartSpeed");
    emitterObj.startWorldSpeed = makeParam(this, "instStartWorldSpeed");
    if (randIdx.length <= 0) {
    }
    // init@14052
    emitterObj.init(randIdx.bytes[0 << 2], this);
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
    if (this.shared.root2d == null) {
      this.shared.current2d = new h2d.Object@425(null);
      this.shared.root2d = new h2d.Object@425(null);
    }
    // __makeInternal@6459
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@6471
    this.copyFromDynamic(obj);
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6472
    this.copyFromOther(obj);
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6473
    obj = this.copyToDynamic(obj);
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6474
    this.postCloneInit();
  }
}

static function <none>(name: hrt.prefab.Prefab, onlyEnabled: <none>, _: other): hrt.prefab.Curve {
  if (reg2 == null) {
  }
  // getCurve@6177
  return getCurve(name, onlyEnabled, reg2);
}

static function <none>(baseProp: other, defVal: other, randProp: Float, pname: other, suffix: <none>, _: <none>): other {
  if (defVal != null) {
  }
  // vVal@6138
  var xVal = vVal(randProp);
  // __add__@21
  // __add__@21
  var randCurve = baseProp.1(suffix + reg5 + ":rand", null);
  var randVal = [unknown enum variant];
  if (randCurve != null) {
    if (baseProp.0.length <= 0) {
      // __expand@332
      baseProp.0.__expand(0);
    }
    reg22++;
    baseProp.0.bytes[0 << 2] = reg22;
    // makeVal@6153
    if (pname != null) {
    }
    randVal = VRandom(baseProp.0.bytes[0 << 2], VMult(randCurve.makeVal(null), VConst(1)));
  } else {
    if (pname != null) {
      if (pname != null) {
      }
      if (pname != 0) {
        if (baseProp.0.length <= 0) {
          // __expand@332
          baseProp.0.__expand(0);
        }
        reg22++;
        baseProp.0.bytes[0 << 2] = reg22;
        randVal = VRandomScale(baseProp.0.bytes[0 << 2], pname);
      }
    }
  }
  // __add__@21
  var xCurve = baseProp.1(suffix + reg5, null);
  if (xCurve != null) {
    if (xCurve.blendMode == 2) {
      if (baseProp.0.length <= 0) {
        // __expand@332
        baseProp.0.__expand(0);
      }
      reg22++;
      baseProp.0.bytes[0 << 2] = reg22;
      return VRandomBetweenCurves(baseProp.0.bytes[0 << 2], xCurve);
    }
    // indexOf@5
    if (0 > suffix.indexOf("Rotation", null)) {
      // indexOf@5
    }
    if (0 <= suffix.indexOf("Offset", null)) {
      // vAdd@6140
      // makeVal@6153
      // vAdd@6140
      return vAdd(vAdd(xVal, randVal), xCurve.makeVal(null));
    }
    // vAdd@6140
    // makeVal@6153
    // vMult@6139
    return vMult(vAdd(xVal, randVal), xCurve.makeVal(null));
  }
  // vAdd@6140
  return vAdd(xVal, randVal);
}

static function <none>(scope: other, name: hrt.prefab.Prefab, _: <none>): other {
  // closure : <none>@31925
  var getCurve = name.<none>;
  // closure capture
  <construct0>().0 = scope.0;
  // closure capture
  <construct0>().1 = getCurve;
  // closure : <none>@31926
  var makeCompVal = (baseProp: other, defVal: other, randProp: Float, pname: other, suffix: <none>, _: <none>) -> {
    if (defVal != null) {
    }
    // vVal@6138
    var xVal = vVal(randProp);
    // __add__@21
    // __add__@21
    var randCurve = baseProp.1(suffix + reg5 + ":rand", null);
    var randVal = [unknown enum variant];
    if (randCurve != null) {
      if (baseProp.0.length <= 0) {
        // __expand@332
        baseProp.0.__expand(0);
      }
      reg22++;
      baseProp.0.bytes[0 << 2] = reg22;
      // makeVal@6153
      if (pname != null) {
      }
      randVal = VRandom(baseProp.0.bytes[0 << 2], VMult(randCurve.makeVal(null), VConst(1)));
    } else {
      if (pname != null) {
        if (pname != null) {
        }
        if (pname != 0) {
          if (baseProp.0.length <= 0) {
            // __expand@332
            baseProp.0.__expand(0);
          }
          reg22++;
          baseProp.0.bytes[0 << 2] = reg22;
          randVal = VRandomScale(baseProp.0.bytes[0 << 2], pname);
        }
      }
    }
    // __add__@21
    var xCurve = baseProp.1(suffix + reg5, null);
    if (xCurve != null) {
      if (xCurve.blendMode == 2) {
        if (baseProp.0.length <= 0) {
          // __expand@332
          baseProp.0.__expand(0);
        }
        reg22++;
        baseProp.0.bytes[0 << 2] = reg22;
        return VRandomBetweenCurves(baseProp.0.bytes[0 << 2], xCurve);
      }
      // indexOf@5
      if (0 > suffix.indexOf("Rotation", null)) {
        // indexOf@5
      }
      if (0 <= suffix.indexOf("Offset", null)) {
        // vAdd@6140
        // makeVal@6153
        // vAdd@6140
        return vAdd(vAdd(xVal, randVal), xCurve.makeVal(null));
      }
      // vAdd@6140
      // makeVal@6153
      // vMult@6139
      return vMult(vAdd(xVal, randVal), xCurve.makeVal(null));
    }
    // vAdd@6140
    return vAdd(xVal, randVal);
  };
  // field@15987
  var baseProp = field(scope.1.props, reg2);
  // randProp@31909
  // field@15987
  var randProp = field(scope.1.props, randProp(reg2));
  // get@532
  var param = hrt.prefab.fx.$Emitter2D.PARAMS.get(reg2);
  if (param.t.constructorIndex == 2) {
    if (baseProp != null) {
    }
    if (param.def != null) {
    }
    if (randProp != null) {
    }
    if (baseProp != null) {
    }
    if (param.def != null) {
    }
    if (randProp != null) {
    }
    if (baseProp != null) {
    }
    if (param.def != null) {
    }
    if (randProp != null) {
    }
    var v = VVector(makeCompVal(null, 0, null, param.name, ":x"), makeCompVal(null, 0, null, param.name, ":y"), makeCompVal(null, 0, null, param.name, ":z"), null);
    if (v.constructorIndex == 13) {
      if (v.0.constructorIndex == 0) {
        if (v.1.constructorIndex == 0) {
        }
      }
    }
    if (v.2.constructorIndex == 0) {
      v = [unknown enum variant];
    } else {
      if (v.constructorIndex == 13) {
        if (v.0.constructorIndex == 1) {
          if (v.1.constructorIndex == 1) {
            if (v.2.constructorIndex == 1) {
              v = [unknown enum variant];
            }
          }
        }
      }
    }
    return v;
  }
  if (param.def != null) {
  }
  return makeCompVal(baseProp, 0, randProp, param.name, "");
}

static function <none>(): haxe.ds.StringMap {
  var map = new haxe.ds.StringMap@137();
  while (hrt.prefab.fx.$Emitter2D.emitterParams.length > 0) {
    if (hrt.prefab.fx.$Emitter2D.emitterParams.length <= 0) {
      var e = null;
    }
    e = hrt.prefab.fx.$Emitter2D.emitterParams.array[0];
    0++;
    // set@533
    map.set(e.name, e);
  }
  while (hrt.prefab.fx.$Emitter2D.instanceParams.length > 0) {
    if (hrt.prefab.fx.$Emitter2D.instanceParams.length <= 0) {
      var i = null;
    }
    i = hrt.prefab.fx.$Emitter2D.instanceParams.array[0];
    0++;
    if (i.instance != null) {
    }
    i.instance = true;
    i.animate = true;
    // set@533
    map.set(i.name, i);
  }
  return map;
}

