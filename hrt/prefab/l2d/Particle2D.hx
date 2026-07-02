// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l2d.$Particles extends hl.Class {

  dynamic function __constructor__(_: h2d.Object) {
    this.maxCatchupWindow = 0.5;
    this.catchupSpeed = 4;
    this.randomSeed = 0;
    this.curTime = 0;
    this.lastTime = -1;
    // __constructor__@29257
    __constructor__(this, parent);
    // random@386
    this.randomSeed = random(16777215);
    this.random = new hxd.Rand@940(this.randomSeed);
    this.evaluator = new hrt.prefab.fx.Evaluator@1002(null, null);
    // closure : <none>@32656
    this.onEnd = this.<none>;
  }
}

class hrt.prefab.l2d.Particles extends h2d.Particles {
  var evaluator: hrt.prefab.fx.Evaluator;
  var lastTime: Float;
  var curTime: Float;
  var random: hxd.Rand;
  var randomSeed: Int;
  var catchupSpeed: Int;
  var maxCatchupWindow: Float;
  var enable: other;
  var speed: other;
  var speedIncr: other;
  var gravity: other;
  var isBurstEmit: Bool;
  var burstDelay: Float;
  var initialBurstDelay: Float;
  var burstParticleCount: Int;

  static function __constructor__(parent: hrt.prefab.l2d.Particles, _: h2d.Object) {
    this.maxCatchupWindow = 0.5;
    this.catchupSpeed = 4;
    this.randomSeed = 0;
    this.curTime = 0;
    this.lastTime = -1;
    // __constructor__@29257
    __constructor__(this, parent);
    // random@386
    this.randomSeed = random(16777215);
    this.random = new hxd.Rand@940(this.randomSeed);
    this.evaluator = new hrt.prefab.fx.Evaluator@1002(null, null);
    // closure : <none>@32656
    this.onEnd = this.<none>;
  }

  function tick(full: Float, _: other) {
    full = if (full == null) {
      true;
    } else {
      full;
    };
    var group = if (this.groups.length <= 0) {
      null;
    } else {
      this.groups.array[0];
    };
    // getFloat@6134
    var enableValue = true;
    enableValue = false;
    if (group.enable != enableValue) {
      group.enable = enableValue;
      if (!enableValue) {
        // clear@14059
        group.batch.clear();
        group.needRebuild = true;
      }
    }
    if (this.isBurstEmit) {
      if (group.rebuildOnChange) {
        group.needRebuild = true;
      }
      group.emitSync = 1;
      if (group.rebuildOnChange) {
        group.needRebuild = true;
      }
      group.emitDelay = 0;
      if (this.initialBurstDelay <= this.lastTime) {
        if (this.lastTime <= this.curTime) {
        }
      }
      var shouldBurst = if (this.lastTime > this.curTime) {
        false;
      } else {
        true;
      };
      if (shouldBurst) {
        group.needRebuild = true;
        group.nparts = this.burstParticleCount;
        // rebuild@29243
        group.rebuild();
        group.needRebuild = true;
        group.nparts = 0;
        group.needRebuild = false;
      }
    }
    // getFloat@6134
    if (group.rebuildOnChange) {
      group.needRebuild = true;
    }
    group.speed = this.evaluator.getFloat(null, this.speed, this.curTime);
    // getFloat@6134
    if (group.rebuildOnChange) {
      group.needRebuild = true;
    }
    group.speedIncr = this.evaluator.getFloat(null, this.speedIncr, this.curTime);
    // getFloat@6134
    if (group.rebuildOnChange) {
      group.needRebuild = true;
    }
    group.gravity = this.evaluator.getFloat(null, this.gravity, this.curTime);
    this.lastTime = this.curTime;
    this.curTime = this.curTime + dt;
  }

  function reset() {
    while (this.groups.length > 0) {
      if (this.groups.length <= 0) {
        var g = null;
      }
      g = this.groups.array[0];
      0++;
      g.needRebuild = true;
    }
    // init@6200
    this.random.init(this.randomSeed);
    this.curTime = 0;
    this.lastTime = 0;
  }

  function setTime(_: Float) {
    if (this.lastTime <= time) {
    }
    // reset@32653
    this.reset();
    var catchupTime = time - this.curTime;
    this.curTime = time - this.maxCatchupWindow;
    catchupTime = this.maxCatchupWindow;
    var catchupTickRate = hxd.$Timer.wantedFPS / this.catchupSpeed;
    // math_ceil@621
    var numTicks = math_ceil(catchupTickRate * catchupTime);
    while (numTicks > 0) {
      var i = 0;
      i++;
      if (i == reg10 - 1) {
      }
      // tick@32652
      this.tick(catchupTime / reg10, false);
    }
  }

  function getBounds(out: h2d.Object, _: h2d.col.Bounds): h2d.col.Bounds {
    if (out == null) {
      out = new h2d.col.Bounds@598();
    } else {
      out.xMin = 100000000000000000000;
      out.yMin = 100000000000000000000;
      out.xMax = -100000000000000000000;
      out.yMax = -100000000000000000000;
    }
    // getBounds@3089
    out = this.getBounds(relativeTo, out);
    out.xMin = out.xMin - 25 * this.scaleX;
    out.xMax = out.xMax + 25 * this.scaleX;
    out.yMin = out.yMin - 25 * this.scaleY;
    out.yMax = out.yMax + 25 * this.scaleY;
    return out;
  }
}

class hrt.prefab.l2d.Particle2D extends hrt.prefab.Object2D {
  var paramsParticleGroup: Dynamic;
  var isBurstEmit: Bool;
  var burstParticleCount: Int;
  var initialBurstDelay: Float;
  var burstDelay: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l2d.$Particle2D.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 19)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "paramsParticleGroup", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "isBurstEmit", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "burstParticleCount", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "initialBurstDelay", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "burstDelay", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[11] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: PEnum("h2d.BlendMode")};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 19)[12] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 19)[13] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[14] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[17] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 19)[18] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l2d.$Particle2D.serializablePropsFields = <none>(alloc_array([missing expr], 19));
    }
    return hrt.prefab.l2d.$Particle2D.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.l2d.Particle2D, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@6477
    __constructor__(this, parent, contextShared);
  }

  function updateInstance(_: <none>) {
    // updateInstance@6464
    reg2.updateInstance(propName);
    var particles2d = this.local2d;
    // set_visible@3102
    particles2d.isBurstEmit = this.isBurstEmit;
    particles2d.burstParticleCount = this.burstParticleCount;
    particles2d.initialBurstDelay = this.initialBurstDelay;
    particles2d.burstDelay = this.burstDelay;
    if (this.isBurstEmit) {
      var g = new haxe.iterators.ArrayIterator@8845(particles2d.groups);
      while (g.hasNext()) {
        g = g.next();
        g.needRebuild = true;
        g.nparts = 0;
      }
    }
    // closure : <none>@32667
    var makeVal = this.<none>;
    if (this.paramsParticleGroup != null) {
      if (this.paramsParticleGroup["enable"]) {
      }
      particles2d.enable = makeVal("enable", VConst(0));
      particles2d.speed = makeVal("speed", VConst(this.paramsParticleGroup["speed"]));
      particles2d.speedIncr = makeVal("speedIncr", VConst(this.paramsParticleGroup["speedIncr"]));
      particles2d.gravity = makeVal("gravity", VConst(this.paramsParticleGroup["gravity"]));
    }
  }

  function makeObject(_: h2d.Object): h2d.Object {
    var particle2d = new hrt.prefab.l2d.Particles@26925(parent2d);
    var group = new h2d.ParticleGroup@5870(particle2d);
    // addGroup@29251
    if (this.paramsParticleGroup != null) {
      // load@29246
      group.load(1, this.paramsParticleGroup);
    } else {
      // save@29245
      this.paramsParticleGroup = group.save();
    }
    group.rebuildOnChange = false;
    return particle2d;
  }

  function makeInteractive(): other {
    if (this.local2d == null) {
      if (null == null) {
      } else {
        if (null. == null) {
          null. = null;
        }
      }
      return null;
    }
    var particles2d = this.local2d;
    var int = new h2d.Interactive@1075(50, 50, null, null);
    if (int == null) {
    } else {
      if (int. == null) {
      }
    }
    return int;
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
    this.paramsParticleGroup = obj["paramsParticleGroup"];
    if (obj["isBurstEmit"] != null) {
    }
    if (obj["isBurstEmit"]) {
    }
    this.isBurstEmit = false;
    if (obj["burstParticleCount"] != null) {
    }
    this.burstParticleCount = 0;
    if (obj["initialBurstDelay"] != null) {
    }
    this.initialBurstDelay = 0;
    if (obj["burstDelay"] != null) {
    }
    this.burstDelay = 0;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6472
    this.copyFromOther(obj);
    obj = obj;
    this.paramsParticleGroup = obj.paramsParticleGroup;
    this.isBurstEmit = obj.isBurstEmit;
    this.burstParticleCount = obj.burstParticleCount;
    this.initialBurstDelay = obj.initialBurstDelay;
    this.burstDelay = obj.burstDelay;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6473
    obj = this.copyToDynamic(obj);
    if (this.paramsParticleGroup != null) {
      obj["paramsParticleGroup"] = this.paramsParticleGroup;
    }
    if (this.isBurstEmit != false) {
      obj["isBurstEmit"] = this.isBurstEmit;
    }
    if (this.burstParticleCount != 0) {
      obj["burstParticleCount"] = this.burstParticleCount;
    }
    if (this.initialBurstDelay != 0) {
      obj["initialBurstDelay"] = this.initialBurstDelay;
    }
    if (this.burstDelay != 0) {
      obj["burstDelay"] = this.burstDelay;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6474
    this.postCloneInit();
  }
}

static function <none>(_: hrt.prefab.l2d.Particles) {
  while (reg0.groups.length > 0) {
    if (reg0.groups.length <= 0) {
      var g = null;
    }
    g = reg0.groups.array[0];
    0++;
    if (g.emitLoop) {
      g.needRebuild = true;
    }
  }
}

static function <none>(name: hrt.prefab.l2d.Particle2D, def: <none>, _: other): other {
  // getCurve@6177
  var c = getCurve(name, def, null);
  if (c != null) {
    return VCurve(c);
  }
  return reg2;
}

