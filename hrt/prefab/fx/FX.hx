// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.FXAnimation extends h3d.scene.Object {
  var onEnd: Function;
  var playSpeed: Float;
  var localTime: Float;
  var startDelay: Float;
  var loop: Bool;
  var loopStart: Float;
  var loopEnd: Float;
  var hasLoopPoints: Bool;
  var duration: Float;
  var prefab: hrt.prefab.fx.FX;
  var fxId: Int;
  var debugShader: hrt.prefab.fx.DebugFXShader;
  var autoCull: Bool;
  var cullingRadius: Float;
  var cullingDistance: Float;
  var objAnims: hl.types.ArrayObj;
  var events: hl.types.ArrayObj;
  var emitters: hl.types.ArrayObj;
  var trails: hl.types.ArrayObj;
  var customAnims: hl.types.ArrayObj;
  var constraints: hl.types.ArrayObj;
  var effects: hl.types.ArrayObj;
  var shaderTargets: hl.types.ArrayObj;
  var subFXs: hl.types.ArrayObj;
  var evaluator: hrt.prefab.fx.Evaluator;
  var parentFX: hrt.prefab.fx.FXAnimation;
  var random: hxd.Rand;
  var randSeed: Int;
  var firstSync: Bool;
  var playState: other;
  var stopTime: Float;
  static var defaultCullingDistance: Float;
  static var debugFX: Bool;
  static var debugRFX: hrt.prefab.fx.DesaturateRFX;
  static var fxCount: Int;
  static var tmpSphere: h3d.col.Sphere;
  static var closest: haxe.ds.ObjectMap;
  static var tempMat: h3d.MatrixImpl;
  static var tempTransform: h3d.MatrixImpl;
  static var tempVec: h3d.Vector4Impl;

  dynamic function onPlayStateChange(_: other) {}

  static function setDebugFX(enabled: other, renderer: h3d.scene.Renderer) {
    if (enabled == null) {
      enabled = !hrt.prefab.fx.$FXAnimation.debugFX;
    }
    if (enabled != null) {
      if (enabled == hrt.prefab.fx.$FXAnimation.debugFX) {
        return;
      }
    }
    hrt.prefab.fx.$FXAnimation.debugFX = enabled;
    if (hrt.prefab.fx.$FXAnimation.debugFX) {
      hrt.prefab.fx.$FXAnimation.debugRFX = new hrt.prefab.fx.DesaturateRFX@1364();
      // push@64
    } else {
      // remove@74
      hrt.prefab.fx.$FXAnimation.debugRFX = null;
    }
  }

  static function __constructor__(parent: hrt.prefab.fx.FXAnimation, _: h3d.scene.Object) {
    if (this.onPlayStateChange == null) {
      // closure : onPlayStateChange@6373
      this.onPlayStateChange = this.onPlayStateChange;
    }
    this.stopTime = -1;
    this.playState = [unknown enum variant];
    this.firstSync = true;
    // alloc_array@333
    // <none>@334
    this.subFXs = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.customAnims = <none>(alloc_array([missing expr], 0));
    this.autoCull = true;
    reg13++;
    hrt.prefab.fx.$FXAnimation.fxCount = reg13;
    this.fxId = hrt.prefab.fx.$FXAnimation.fxCount;
    this.hasLoopPoints = false;
    this.loopEnd = -1;
    this.loopStart = -1;
    this.loop = false;
    this.startDelay = 0;
    this.localTime = 0;
    this.playSpeed = 0;
    // __constructor__@3962
    __constructor__(this, parent);
    // random@386
    this.randSeed = random(16777215);
    this.random = new hxd.Rand@940(this.randSeed);
    this.evaluator = new hrt.prefab.fx.Evaluator@1002(null, null);
    this.name = "FXAnimation";
    this.flags = this.flags || 128;
  }

  function set_loop(_: Bool): Bool {
    this.loop = v;
    return this.loop;
  }

  function set_playState(_: other): other {
    this.playState = newPlayState;
    this.onPlayStateChange(this.playState);
    return this.playState;
  }

  function init(root: hrt.prefab.fx.FX, _: hrt.prefab.Prefab) {
    this.prefab = def;
    if (root == null) {
      root = def;
    }
    // flatten@4785
    while (root.flatten(hrt.prefab.fx.$ShaderTarget, null).length > 0) {
      if (root.flatten(hrt.prefab.fx.$ShaderTarget, null).length <= 0) {
        var shaderTarget = null;
      }
      shaderTarget = root.flatten(hrt.prefab.fx.$ShaderTarget, null).array[0];
      0++;
      if (!shaderTarget.enabled) {
        continue;
      }
      // applyShaderTarget@6411
      shaderTarget.applyShaderTarget(root, shaderTarget.target);
    }
    // initSubFXs@6375
    this.initSubFXs(root);
    // initObjAnimations@6398
    this.initObjAnimations(root);
    // initEmitters@6399
    this.initEmitters(root);
    // updateCustomAnims@6380
    this.updateCustomAnims(root);
    // initEvents@6397
    this.events = this.initEvents(root, this.events);
    // getFXRoot@31880
    root = getFXRoot(root);
    if (root != null) {
    }
    // initConstraints@6400
    this.initConstraints(root);
    // closure : <none>@31940
    // findAll@3898
    this.trails = this.findAll((p: h3d.scene.Object) -> {
      // check@14
      if (hrt.prefab.l3d.$TrailObj.check(p)) {
      }
      return null;
    }, null);
    // setParameters@6384
    this.setParameters(reg16.parameters);
    // initLoop@6376
    this.initLoop();
    // flatten@4785
    while (reg16.flatten(hrt.prefab.rfx.$RendererFX, null).length > 0) {
      if (reg16.flatten(hrt.prefab.rfx.$RendererFX, null).length <= 0) {
        var p = null;
      }
      p = reg16.flatten(hrt.prefab.rfx.$RendererFX, null).array[0];
      0++;
      if (p.instance == null) {
        continue;
      }
      if (this.effects == null) {
        // alloc_array@333
        // <none>@334
        this.effects = <none>(alloc_array([missing expr], 0));
      }
      // push@64
    }
    // resetSelf@6379
    this.resetSelf();
  }

  function initSubFXs(_: hrt.prefab.Prefab) {
    // alloc_array@333
    // <none>@334
    this.subFXs = <none>(alloc_array([missing expr], 0));
    if (null == null) {
    } else {
      // closure : <none>@27960
    }
    // findAll@4790
    while (findAll(root, hrt.prefab.fx.$SubFX, null.<none>, null, null).length > 0) {
      if (findAll(root, hrt.prefab.fx.$SubFX, null.<none>, null, null).length <= 0) {
        var fx = null;
      }
      fx = findAll(root, hrt.prefab.fx.$SubFX, null.<none>, null, null).array[0];
      0++;
      if (fx.refInstance != null) {
        // findFirstLocal3d@4781
      }
      // check@14
      if (hrt.prefab.fx.$FXAnimation.check(null)) {
        var anim = null;
      }
      anim = null;
      if (anim != null) {
        // push@64
      }
    }
  }

  function initLoop() {
    this.loopStart = 0;
    this.loopEnd = this.duration;
    this.hasLoopPoints = false;
    if (this.events == null) {
      return;
    }
    while (this.events.length > 0) {
      if (this.events.length <= 0) {
        var event = null;
      }
      event = this.events.array[0];
      0++;
      // toLowerCase@1
      var nameLower = event.evt.name.toLowerCase();
      if (nameLower == "loop") {
        this.loopStart = event.evt.time;
        var duration = event.evt.getDuration();
        this.loopEnd = this.loopStart + duration;
        this.hasLoopPoints = true;
      }
      if (nameLower == "end") {
        this.loopEnd = event.evt.time;
        this.hasLoopPoints = true;
      }
    }
  }

  function hasEnd(): Bool {
    return false;
  }

  function reset() {
    // resetSelf@6379
    this.resetSelf();
    if (this.parentFX == null) {
      // closure : <none>@31941
      // findAll@3898
      while (this.findAll((o: h3d.scene.Object) -> {
        // check@14
        if (hrt.prefab.fx.$FXAnimation.check(o)) {
        }
        return null;
      }, null).length > 0) {
        if (this.findAll((o: h3d.scene.Object) -> {
          // check@14
          if (hrt.prefab.fx.$FXAnimation.check(o)) {
          }
          return null;
        }, null).length <= 0) {
          var c = null;
        }
        c = this.findAll((o: h3d.scene.Object) -> {
          // check@14
          if (hrt.prefab.fx.$FXAnimation.check(o)) {
          }
          return null;
        }, null).array[0];
        0++;
        if (c != this) {
          // reset@6378
          c.reset();
        }
      }
    }
    if (this.customAnims != null) {
      while (this.customAnims.length > 0) {
        if (this.customAnims.length <= 0) {
          var anim = null;
        }
        anim = this.customAnims.array[0];
        0++;
        anim.startedPlaying = false;
      }
    }
  }

  function resetSelf() {
    this.firstSync = true;
    this.localTime = 0;
    // set_playState@6372
  }

  function updateCustomAnims(_: hrt.prefab.Prefab) {
    if (this.customAnims == null) {
      // alloc_array@333
      // <none>@334
      this.customAnims = <none>(alloc_array([missing expr], 0));
    }
    // getCustomAnimations@31878
    getCustomAnimations(root, this.customAnims, null);
    if (this.customAnims.length == 0) {
      this.customAnims = null;
    } else {
      while (this.customAnims.length > 0) {
        if (this.customAnims.length <= 0) {
          var a = null;
        }
        a = this.customAnims.array[0];
        0++;
        a.parameters = this.evaluator.parameters;
      }
    }
  }

  function setParameter(value: <none>, _: Dynamic) {
    // set@533
    this.evaluator.parameters.set(name, value);
  }

  function getParameter(_: <none>): other {
    // get@532
    return this.evaluator.parameters.get(name);
  }

  function getParameters(): other {
    // keys@536
    return this.evaluator.parameters.keys();
  }

  function setParameters(_: hl.types.ArrayObj) {
    // clear@541
    this.evaluator.parameters.clear();
    if (params == null) {
      return;
    }
    while (params.length > 0) {
      if (params.length <= 0) {
        var p = null;
      }
      p = params.array[0];
      0++;
      // set@533
      this.evaluator.parameters.set(p.name, p.def);
    }
  }

  function setRandSeed(_: Int) {
    this.randSeed = seed;
    // init@6200
    this.random.init(seed);
    if (this.emitters != null) {
      while (this.emitters.length > 0) {
        if (this.emitters.length <= 0) {
          var em = null;
        }
        em = this.emitters.array[0];
        0++;
        // setRandSeed@6073
        em.setRandSeed(this.randSeed);
      }
    }
  }

  function set_autoCull(_: Bool): Bool {
    if (this.autoCull) {
      if (!b) {
        this.flags = this.flags && 4 ^ -1;
      }
    }
    this.autoCull = b;
    return b;
  }

  function updateCulling(_: h3d.Camera) {
    this.flags = this.flags && 4 ^ -1;
    // getAbsPos@3919
    var scale.x = 0;
    var scale.y = 0;
    var scale.z = 0;
    // math_sqrt@15808
    scale.x = math_sqrt(this.getAbsPos()._11 * this.getAbsPos()._11 + this.getAbsPos()._12 * this.getAbsPos()._12 + this.getAbsPos()._13 * this.getAbsPos()._13);
    // math_sqrt@15808
    scale.y = math_sqrt(this.getAbsPos()._21 * this.getAbsPos()._21 + this.getAbsPos()._22 * this.getAbsPos()._22 + this.getAbsPos()._23 * this.getAbsPos()._23);
    // math_sqrt@15808
    scale.z = math_sqrt(this.getAbsPos()._31 * this.getAbsPos()._31 + this.getAbsPos()._32 * this.getAbsPos()._32 + this.getAbsPos()._33 * this.getAbsPos()._33);
    scale.x = scale.x * -1;
    scale.y = scale.y * -1;
    scale.z = scale.z * -1;
    var uniScale = -scale.x;
    uniScale = scale.x;
    // getAbsPos@3919
    var pos.x = 0;
    var pos.y = 0;
    var pos.z = 0;
    pos.x = this.getAbsPos()._41;
    pos.y = this.getAbsPos()._42;
    pos.z = this.getAbsPos()._43;
    hrt.prefab.fx.$FXAnimation.tmpSphere.x = pos.x;
    hrt.prefab.fx.$FXAnimation.tmpSphere.y = pos.y;
    hrt.prefab.fx.$FXAnimation.tmpSphere.z = pos.z;
    hrt.prefab.fx.$FXAnimation.tmpSphere.r = this.cullingRadius * uniScale;
    // hasSphere@4208
    if (!camera.frustum.hasSphere(hrt.prefab.fx.$FXAnimation.tmpSphere)) {
      this.flags = this.flags || 4;
    }
    if (this.flags && 4 == 0) {
      var distSq = pos.x - camera.pos.x * pos.x - camera.pos.x + pos.y - camera.pos.y * pos.y - camera.pos.y + pos.z - camera.pos.z * pos.z - camera.pos.z;
      this.flags = this.flags || 4;
    }
  }

  function syncRec(_: h3d.scene.RenderContext) {
    if (hrt.prefab.fx.$FXAnimation.debugFX) {
      if (this.debugShader == null) {
        this.debugShader = new hrt.prefab.fx.DebugFXShader@999();
        // setPriority@3343
        this.debugShader.setPriority(-99999);
        // getMaterials@3899
        var mats = this.getMaterials(null, true);
        while (mats.length > 0) {
          if (mats.length <= 0) {
            var m = null;
          }
          m = mats.array[0];
          0++;
          // allocPass@4560
          var pass = m.allocPass("debug", true);
          // getShader@3478
          if (pass.getShader(hrt.prefab.fx.$DebugFXShader) == null) {
            // addShader@3472
          }
          // set_depthTest@3497
          // setBlendMode@3467
          pass.setBlendMode([unknown enum variant]);
          // set_culling@3494
        }
        if (this.emitters != null) {
          while (this.emitters.length > 0) {
            if (this.emitters.length <= 0) {
              var emitter = null;
            }
            emitter = this.emitters.array[0];
            0++;
            emitter.batch.shadersChanged = true;
          }
        }
      }
      if (this.flags && 8192 != 0) {
        this.debugShader.color__.x = 0;
        this.debugShader.color__.y = 1;
        this.debugShader.color__.z = 1;
        this.debugShader.color__.w = 1;
      } else {
        this.debugShader.color__.x = this.fxId * 1.618033988749 % 1;
        this.debugShader.color__.y = 0.75;
        this.debugShader.color__.z = 0.75;
        this.debugShader.color__.w = 1;
      }
    } else {
      if (this.debugShader != null) {
        // getMaterials@3899
        mats = this.getMaterials(null, true);
        while (mats.length > 0) {
          if (mats.length <= 0) {
            m = null;
          }
          m = mats.array[0];
          0++;
          // getPass@4559
          // removePass@4556
        }
        this.debugShader = null;
        if (this.emitters != null) {
          while (this.emitters.length > 0) {
            if (this.emitters.length <= 0) {
              emitter = null;
            }
            emitter = this.emitters.array[0];
            0++;
            emitter.batch.shadersChanged = true;
          }
        }
      }
    }
    var changed = if (this.flags && 1 != 0) {
      true;
    } else {
      false;
    };
    if (changed) {
      // calcAbsPos@3930
      this.calcAbsPos();
    }
    if (this.autoCull) {
      // updateCulling@6387
      this.updateCulling(ctx.camera);
    }
    var old = ctx.visibleFlag;
    if (this.flags && 2 != 0) {
    }
    if (this.flags && 4 != 0) {
      if (this.flags && 128 != 0) {
        ctx.visibleFlag = false;
      }
    }
    if (!ctx.visibleFlag) {
      if (this.flags && 64 == 0) {
      }
    }
    var fullSync = if (!this.firstSync) {
      false;
    } else {
      true;
    };
    var finishedPlaying = false;
    if (this.firstSync) {
      if (ctx.scene != null) {
        if (this.effects != null) {
          var renderer = ctx.scene.renderer;
          while (this.effects.length > 0) {
            if (this.effects.length <= 0) {
              var rfx = null;
            }
            rfx = this.effects.array[0];
            0++;
            if (rfx.instance == null) {
              continue;
            }
            // push@64
          }
        }
      }
    }
    var needIncrement = false;
    var curTime = this.localTime;
    if (this.playSpeed <= 0) {
    }
    if (this.firstSync) {
      if (this.parentFX == null) {
        var dt = if (this.firstSync) {
          0;
        } else {
          ctx.elapsedTime * this.playSpeed;
        };
        // setTimeInternal@6392
        setTimeInternal(this, curTime + dt, dt, false, fullSync);
      }
    }
    if (this.trails != null) {
    } else {
      // alloc_array@333
      // <none>@334
    }
    while (<none>(alloc_array([missing expr], 0)).length > 0) {
      if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        var t = null;
      }
      t = <none>(alloc_array([missing expr], 0)).array[0];
      0++;
      t.timeScale = 0;
    }
    if (reg44) {
      // syncRec@3932
      this.syncRec(ctx);
    }
    if (this.playState == [unknown enum variant]) {
      // stop@6396
      this.stop(null, this.onEnd);
    }
    if (this.playState == [unknown enum variant]) {
      // set_playState@6372
      finishedPlaying = true;
    }
    if (finishedPlaying) {
      // stopAllEvents@31818
      stopAllEvents(this.events);
      if (this.onEnd != null) {
        this.onEnd();
      }
    }
    this.firstSync = false;
    ctx.visibleFlag = old;
  }

  function seek(fullsync: Float, _: other) {
    fullsync = if (fullsync == null) {
      true;
    } else {
      fullsync;
    };
    // setTimeInternal@6392
    setTimeInternal(this, newTime, 0, true, fullsync);
  }

  function update(fullsync: Float, _: other) {
    fullsync = if (fullsync == null) {
      true;
    } else {
      fullsync;
    };
    // setTimeInternal@6392
    setTimeInternal(this, this.localTime + dt, dt, false, fullsync);
  }

  function setTime(fullsync: Float, _: other) {
    fullsync = if (fullsync == null) {
      true;
    } else {
      fullsync;
    };
    // seek@6389
    this.seek(newTime, fullsync);
  }

  function setTimeInternal(dt: Float, isSeek: Float, fullSync: Bool, _: other) {
    fullSync = if (fullSync == null) {
      true;
    } else {
      fullSync;
    };
    var oldLocalTime = this.localTime;
    this.localTime = newTimeParent - this.startDelay;
    if (isSeek) {
      if (this.loop) {
        // set_playState@6372
      } else {
        // set_playState@6372
        // set_playState@6372
      }
    } else {
      if (this.loop) {
        if (this.playState == [unknown enum variant]) {
          // set_playState@6372
        }
        if (this.playState == [unknown enum variant]) {
          if (isSeek) {
            // set_playState@6372
          } else {
            // set_playState@6372
          }
        }
        if (this.playState == [unknown enum variant]) {
          this.localTime = oldLocalTime + dt;
          this.localTime = this.localTime - this.loopStart % this.loopEnd - this.loopStart + this.loopStart;
        }
        if (this.playState == [unknown enum variant]) {
          var loopCatchTime = this.loopEnd - this.stopTime;
          var passedTime = this.localTime - this.stopTime;
          this.localTime = this.stopTime + passedTime / 0.1 * this.loopEnd - this.stopTime;
        } else {
          this.localTime = this.loopEnd;
        }
      }
    }
    while (this.subFXs.length > 0) {
      if (this.subFXs.length <= 0) {
        var subFX = null;
      }
      subFX = this.subFXs.array[0];
      0++;
      // setTimeInternal@6392
      setTimeInternal(subFX, this.localTime, dt, isSeek, fullSync);
    }
    if (reg25) {
      // syncAnims@6395
      this.syncAnims(this.localTime, dt);
    }
    if (this.customAnims != null) {
      while (this.customAnims.length > 0) {
        if (this.customAnims.length <= 0) {
          var anim = null;
        }
        anim = this.customAnims.array[0];
        0++;
        if (!reg25) {
        }
        if (anim.startedPlaying) {
          if (anim.finishSync) {
            anim.randValues(this.localTime);
            anim.startedPlaying = true;
          }
        }
      }
    }
    // syncParticles@6394
    syncParticles(this, this.localTime, dt, isSeek, reg25);
    if (reg25) {
      if (this.trails != null) {
      } else {
        // alloc_array@333
        // <none>@334
      }
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          var t = null;
        }
        t = <none>(alloc_array([missing expr], 0)).array[0];
        0++;
        // update@6247
        t.update(dt);
      }
    }
    // updateEvents@31817
    updateEvents(this.events, this.localTime, oldLocalTime, this.duration);
  }

  function fixEventSeek() {
    var time = this.localTime;
    if (this.events == null) {
      return;
    }
    var closest = new haxe.ds.ObjectMap@347();
    while (this.events.length > 0) {
      if (this.events.length <= 0) {
        var instance = null;
      }
      instance = this.events.array[0];
      0++;
      // check@14
      if (hrt.prefab.fx.$AnimEvent.check(instance.evt)) {
        var event = instance.evt;
      }
      event = null;
      if (event == null) {
        continue;
      }
      // findFirstLocal3d@4781
      var ___k = event.findFirstLocal3d(null);
      // get@2568
      var ___v = closest.get(___k);
      if (___v == null) {
        ___v = {distance: $Math.POSITIVE_INFINITY, instance: instance, jumpTo: 0};
        // set@2567
        closest.set(___k, ___v);
      }
      if (___v.distance == 0) {
        continue;
      }
      var firstFrame = event.time;
      var toFirstFrame = firstFrame - time;
      ___v.instance = instance;
      ___v.distance = toFirstFrame;
      ___v.jumpTo = 0.0001;
      if (event.animation != null) {
        // loadAnimation@4829
        var anim = event.shared.loadAnimation(event.animation);
      }
      anim = null;
      var duration = event.duration;
      if (anim != null) {
        // getDuration@4368
      }
      if (null != null) {
      }
      duration = 0;
      var lastFrame = event.time + duration;
      var toLastFrame = time - lastFrame;
      ___v.instance = instance;
      ___v.distance = toLastFrame;
      ___v.jumpTo = duration - 0.0001;
      ___v.instance = null;
      ___v.distance = 0;
      continue;
    }
    // iterator@2572
    var obj = closest.iterator();
    while (obj.hasNext()) {
      obj = obj.next();
      if (obj.instance == null) {
        continue;
      }
      obj.instance.setTime(obj.jumpTo);
    }
  }

  function syncParticles(dt: Float, seek: Float, full: Bool, _: Bool) {
    if (this.emitters != null) {
      while (this.emitters.length > 0) {
        if (this.emitters.length <= 0) {
          var em = null;
        }
        em = this.emitters.array[0];
        0++;
        if (em.flags && 2 != 0) {
          if (full) {
          }
        }
        // setTime@6074
        setTime(em, newTime, dt, seek, false);
      }
    }
  }

  function syncAnims(dt: Float, _: Float) {
    if (this.objAnims != null) {
      while (this.objAnims.length > 0) {
        if (this.objAnims.length <= 0) {
          var anim = null;
        }
        anim = this.objAnims.array[0];
        0++;
        if (anim.obj != null) {
          if (anim.scale == null) {
            if (anim.rotation == null) {
            }
          }
          if (anim.position != null) {
            var m = hrt.prefab.fx.$FXAnimation.tempMat;
            if (anim.scale != null) {
              // getVector@6136
              var scale = getVector(this.evaluator, null, anim.scale, newTime, hrt.prefab.fx.$FXAnimation.tempVec);
              // initScale@4154
              m.initScale(scale.x, scale.y, scale.z);
            }
            // identity@4147
            m.identity();
            if (anim.rotation != null) {
              // getVector@6136
              var rotation = getVector(this.evaluator, null, anim.rotation, newTime, hrt.prefab.fx.$FXAnimation.tempVec);
              rotation.x = rotation.x * $Math.PI / 180;
              rotation.y = rotation.y * $Math.PI / 180;
              rotation.z = rotation.z * $Math.PI / 180;
              // rotate@4159
              m.rotate(rotation.x, rotation.y, rotation.z);
            }
            // getTransform@4867
            var baseMat = anim.elt.getTransform(hrt.prefab.fx.$FXAnimation.tempTransform);
            var offset.x = 0;
            var offset.y = 0;
            var offset.z = 0;
            offset.x = baseMat._41;
            offset.y = baseMat._42;
            offset.z = baseMat._43;
            baseMat._43 = 0;
            baseMat._42 = 0;
            baseMat._41 = 0;
            // multiply@4170
            m.multiply(baseMat, m);
            // translate@4157
            m.translate(offset.x, offset.y, offset.z);
            if (anim.position != null) {
              // getVector@6136
              var pos = getVector(this.evaluator, null, anim.position, newTime, hrt.prefab.fx.$FXAnimation.tempVec);
              // translate@4157
              m.translate(pos.x, pos.y, pos.z);
            }
            // setTransform@3945
            anim.obj.setTransform(m);
          }
        }
        if (anim.localRotation == null) {
        }
        if (anim.localPosition != null) {
          // closure : <none>@31942
          if ((o: hrt.prefab.Object3D) -> {
            if (o._children != null) {
            }
            if (hrt.prefab.$Prefab.NULL_CHILDREN != null) {
              if (o._children != null) {
              }
              if (hrt.prefab.$Prefab.NULL_CHILDREN.length == 0) {
              }
              return false;
            }
            return true;
          } == null) {
          }
          // closure : <none>@24689
          // findAll@4790
          var leafObjects = findAll(anim.elt, hrt.prefab.$Object3D, (o: hrt.prefab.Object3D) -> {
            if (o._children != null) {
            }
            if (hrt.prefab.$Prefab.NULL_CHILDREN != null) {
              if (o._children != null) {
              }
              if (hrt.prefab.$Prefab.NULL_CHILDREN.length == 0) {
              }
              return false;
            }
            return true;
          }.<none>, null, null);
          while (leafObjects.length > 0) {
            if (leafObjects.length <= 0) {
              var o = null;
            }
            o = leafObjects.array[0];
            0++;
            if (o.local3d == null) {
              continue;
            }
            // getTransform@4867
            baseMat = o.getTransform(null);
            // identity@4147
            hrt.prefab.fx.$FXAnimation.tempMat.identity();
            m = hrt.prefab.fx.$FXAnimation.tempMat;
            if (anim.localRotation != null) {
              // getVector@6136
              var localRotation = getVector(this.evaluator, null, anim.localRotation, newTime, hrt.prefab.fx.$FXAnimation.tempVec);
              localRotation.x = localRotation.x * $Math.PI / 180;
              localRotation.y = localRotation.y * $Math.PI / 180;
              localRotation.z = localRotation.z * $Math.PI / 180;
              // rotate@4159
              m.rotate(localRotation.x, localRotation.y, localRotation.z);
            }
            if (anim.localPosition != null) {
              // getVector@6136
              var localPosition = getVector(this.evaluator, null, anim.localPosition, newTime, hrt.prefab.fx.$FXAnimation.tempVec);
              // translate@4157
              m.translate(localPosition.x, localPosition.y, localPosition.z);
            }
            // multiply@4170
            m.multiply(m, baseMat);
            // setTransform@3945
            o.local3d.setTransform(m);
          }
        }
        if (anim.visibility != null) {
          var visible = anim.elt.visible;
          if (visible) {
            // getFloat@6134
          }
          if (false) {
            anim.obj.flags = anim.obj.flags || 2;
          }
          anim.obj.flags = anim.obj.flags && 2 ^ -1;
        }
        if (anim.color != null) {
          if (anim.color == null) {
            while (anim.obj.children(null, null).length > 0) {
              if (anim.obj.children(null, null).length <= 0) {
                var mat = null;
              }
              mat = anim.obj.children(null, null).array[0];
              0++;
              // getVector@6136
              mat.mshader.color__.x = getVector(this.evaluator, null, anim.color, newTime, hrt.prefab.fx.$FXAnimation.tempVec).x;
              mat.mshader.color__.y = getVector(this.evaluator, null, anim.color, newTime, hrt.prefab.fx.$FXAnimation.tempVec).y;
              mat.mshader.color__.z = getVector(this.evaluator, null, anim.color, newTime, hrt.prefab.fx.$FXAnimation.tempVec).z;
              mat.mshader.color__.w = getVector(this.evaluator, null, anim.color, newTime, hrt.prefab.fx.$FXAnimation.tempVec).w;
            }
            break;
          }
          if (anim.color.constructorIndex == 3) {
            var a = anim.color.0;
            while (anim.obj.children(null, null).length > 0) {
              if (anim.obj.children(null, null).length <= 0) {
                mat = null;
              }
              mat = anim.obj.children(null, null).array[0];
              0++;
              // getFloat@6134
              mat.mshader.color__.w = this.evaluator.getFloat(null, anim.color, newTime);
            }
            break;
          }
          while (anim.obj.children(null, null).length > 0) {
            if (anim.obj.children(null, null).length <= 0) {
              mat = null;
            }
            mat = anim.obj.children(null, null).array[0];
            0++;
            // getVector@6136
            mat.mshader.color__.x = getVector(this.evaluator, null, anim.color, newTime, hrt.prefab.fx.$FXAnimation.tempVec).x;
            mat.mshader.color__.y = getVector(this.evaluator, null, anim.color, newTime, hrt.prefab.fx.$FXAnimation.tempVec).y;
            mat.mshader.color__.z = getVector(this.evaluator, null, anim.color, newTime, hrt.prefab.fx.$FXAnimation.tempVec).z;
            mat.mshader.color__.w = getVector(this.evaluator, null, anim.color, newTime, hrt.prefab.fx.$FXAnimation.tempVec).w;
          }
        }
        if (anim.additionalProperies != null) {
          switch (anim.additionalProperies.constructorIndex) {
            case 0:
            case 1:
              var color = anim.additionalProperies.0;
              var power = anim.additionalProperies.1;
              var size = anim.additionalProperies.2;
              var range = anim.additionalProperies.3;
              // check@14
              if (h3d.scene.pbr.$PointLight.check(anim.obj)) {
                var l = anim.obj;
              }
              l = null;
              if (l != null) {
                if (color != null) {
                  // getVector@6136
                  var v = getVector(this.evaluator, null, color, newTime, hrt.prefab.fx.$FXAnimation.tempVec);
                  // get_color@9256
                  l.get_color().x = v.x;
                  l.get_color().y = v.y;
                  l.get_color().z = v.z;
                }
                if (power != null) {
                  // getFloat@6134
                  l.power = this.evaluator.getFloat(null, power, newTime);
                }
                if (size != null) {
                  // getFloat@6134
                  l.size = this.evaluator.getFloat(null, size, newTime);
                }
                if (range != null) {
                  // getFloat@6134
                  // set_range@26524
                }
              }
            case 2:
              color = anim.additionalProperies.0;
              power = anim.additionalProperies.1;
              range = anim.additionalProperies.2;
              var angle = anim.additionalProperies.3;
              var fallOff = anim.additionalProperies.4;
              // check@14
              if (h3d.scene.pbr.$SpotLight.check(anim.obj)) {
                l = anim.obj;
              }
              l = null;
              if (l != null) {
                if (color != null) {
                  // getVector@6136
                  v = getVector(this.evaluator, null, color, newTime, hrt.prefab.fx.$FXAnimation.tempVec);
                  // get_color@9256
                  l.get_color().x = v.x;
                  l.get_color().y = v.y;
                  l.get_color().z = v.z;
                }
                if (power != null) {
                  // getFloat@6134
                  l.power = this.evaluator.getFloat(null, power, newTime);
                }
                if (range != null) {
                  // getFloat@6134
                  // set_range@9262
                }
                if (angle != null) {
                  // getFloat@6134
                  // set_angle@9263
                }
                if (fallOff != null) {
                  // getFloat@6134
                  l.fallOff = this.evaluator.getFloat(null, fallOff, newTime);
                }
              }
            case 3:
              color = anim.additionalProperies.0;
              power = anim.additionalProperies.1;
              // check@14
              if (h3d.scene.pbr.$DirLight.check(anim.obj)) {
                l = anim.obj;
              }
              l = null;
              if (l != null) {
                if (color != null) {
                  // getVector@6136
                  v = getVector(this.evaluator, null, color, newTime, hrt.prefab.fx.$FXAnimation.tempVec);
                  // get_color@9256
                  l.get_color().x = v.x;
                  l.get_color().y = v.y;
                  l.get_color().z = v.z;
                }
                if (power != null) {
                  // getFloat@6134
                  l.power = this.evaluator.getFloat(null, power, newTime);
                }
              }
          }
        }
      }
    }
    if (this.effects != null) {
      while (this.effects.length > 0) {
        if (this.effects.length <= 0) {
          var e = null;
        }
        e = this.effects.array[0];
        0++;
        e._parent(null);
      }
    }
  }

  function stop(onEnd: other, _: Function) {
    instant = if (instant == null) {
      false;
    } else {
      instant;
    };
    this.onEnd = onEnd;
    // set_playState@6372
    if (0 <= this.loopEnd) {
    }
    if (this.loopEnd == this.duration) {
      instant = true;
    }
    if (instant == true) {
      // setTimeInternal@6392
      setTimeInternal(this, this.startDelay + this.duration, 0, true, true);
    } else {
      this.stopTime = this.localTime;
    }
  }

  function initEvents(out: hrt.prefab.Prefab, _: hl.types.ArrayObj): hl.types.ArrayObj {
    if (elt != null) {
      if (elt.<field19>()) {
        // findFirstLocal3d@4781
      }
    }
    if (elt.findFirstLocal3d(null) == null) {
      return out;
    }
    // isOfType@387
    if (isOfType(elt, hrt.prefab.fx.$IEvent)) {
      // check@14
      if (!hrt.prefab.fx.$IEvent.check(elt)) {
        if (elt != null) {
          throw "Cast error"
        }
      }
      var asEvent = elt;
      var eventObj = asEvent.prepare();
      if (eventObj != null) {
        if (out == null) {
          // alloc_array@333
          // <none>@334
          out = <none>(alloc_array([missing expr], 0));
        }
        // push@64
      }
    }
    if (elt._children != null) {
    }
    while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
      if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
        var child = null;
      }
      child = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
      0++;
      // initEvents@6397
      out = this.initEvents(child, out);
    }
    return out;
  }

  function initObjAnimations(_: hrt.prefab.Prefab) {
    if (!elt.<field19>()) {
      return;
    }
    // check@14
    if (hrt.prefab.fx.$Emitter.check(elt)) {
    }
    if (null == null) {
      if (elt._children != null) {
      }
      while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
        if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
          var c = null;
        }
        c = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
        0++;
        // initObjAnimations@6398
        this.initObjAnimations(c);
      }
    }
    // to@4787
    var obj3d = elt.to(hrt.prefab.$Object3D);
    if (obj3d == null) {
      return;
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = false;
    // <none>@334
    var anyFound = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = elt;
    // closure capture
    <construct0>().1 = anyFound;
    // closure : <none>@31943
    var makeVal = (name: other, def: <none>, _: other) -> {
      // getCurve@6177
      var c = getCurve(name.0, def, null);
      if (c != null) {
        if (name.1.length <= 0) {
          // __expand@84
          name.1.__expand(0);
        }
        name.1.array[0] = true;
      }
      if (c == null) {
        return reg2;
      }
      // makeVal@6153
      return c.makeVal(null);
    };
    // closure capture
    <construct0>().0 = elt;
    // closure capture
    <construct0>().1 = anyFound;
    // closure : <none>@31944
    var makeVector = (name: other, defVal: <none>, uniform: Float, scale: other, _: other) -> {
      uniform = if (scale == null) {
        true;
      } else {
        scale;
      };
      scale = if (reg4 == null) {
        1;
      } else {
        reg4;
      };
      // getCurves@6178
      var curves = getCurves(name.0, defVal);
      if (curves != null) {
      }
      if (curves.length == 0) {
        return null;
      }
      if (name.1.length <= 0) {
        // __expand@84
        name.1.__expand(0);
      }
      name.1.array[0] = true;
      if (uniform) {
        if (curves.length == 1) {
          if (curves.length <= 0) {
          }
          if (curves.array[0].name == defVal) {
            if (scale != 1) {
              if (curves.length <= 0) {
              }
              // makeVal@6153
              return VMult(curves.array[0].makeVal(null), VConst(scale));
            }
            if (curves.length <= 0) {
            }
            // makeVal@6153
            return curves.array[0].makeVal(null);
          }
        }
      }
      // getVectorValue@6181
      return getVectorValue(curves, uniform, scale, null);
    };
    // closure capture
    <construct0>().0 = elt;
    // closure capture
    <construct0>().1 = anyFound;
    // closure : <none>@31945
    var makeColor = (name: other, _: <none>) -> {
      // getCurves@6178
      var curves = getCurves(name.0, reg1);
      if (curves != null) {
      }
      if (curves.length == 0) {
        return null;
      }
      if (name.1.length <= 0) {
        // __expand@84
        name.1.__expand(0);
      }
      name.1.array[0] = true;
      // getColorValue@6182
      return getColorValue(curves);
    };
    var ap = null;
    // check@14
    if (hrt.prefab.$Object3D.check(elt)) {
    }
    var local3d = if (null != null) {
      null.local3d;
    } else {
      null;
    };
    // isOfType@387
    if (isOfType(local3d, h3d.scene.pbr.$PointLight)) {
      ap = PointLight(makeColor("color"), makeVal("power", null), makeVal("size", null), makeVal("range", null));
    } else {
      // isOfType@387
      if (isOfType(local3d, h3d.scene.pbr.$SpotLight)) {
        ap = SpotLight(makeColor("color"), makeVal("power", null), makeVal("range", null), makeVal("angle", null), makeVal("fallOff", null));
      } else {
        // isOfType@387
        if (isOfType(local3d, h3d.scene.pbr.$DirLight)) {
          ap = DirLight(makeColor("color"), makeVal("power", null));
        }
      }
    }
    new dynobj@10325()["elt"] = obj3d;
    new dynobj@10325()["obj"] = local3d;
    new dynobj@10325()["position"] = makeVector("position", 0, null, null);
    new dynobj@10325()["localPosition"] = makeVector("localPosition", 0, null, null);
    new dynobj@10325()["scale"] = makeVector("scale", 1, true, null);
    new dynobj@10325()["rotation"] = makeVector("rotation", 0, null, 360);
    new dynobj@10325()["localRotation"] = makeVector("localRotation", 0, null, 360);
    new dynobj@10325()["color"] = makeColor("color");
    new dynobj@10325()["visibility"] = makeVal("visibility", null);
    new dynobj@10325()["additionalProperies"] = ap;
    var anim = new dynobj@10325();
    if (anyFound.length <= 0) {
    }
    if (anyFound.array[0]) {
      if (this.objAnims == null) {
        // alloc_array@333
        // <none>@334
        this.objAnims = <none>(alloc_array([missing expr], 0));
      }
      // push@64
    }
  }

  function initEmitters(_: hrt.prefab.Prefab) {
    if (this.emitters != null) {
      // resize@83
      this.emitters.resize(0);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var rec = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = rec;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31946
    if (rec.length <= 0) {
      // __expand@84
      rec.__expand(0);
    }
    rec.array[0] = (elt: other, _: hrt.prefab.Prefab) -> {
      if (!reg1.enabled) {
        return;
      }
      // check@14
      var em = if (hrt.prefab.fx.$Emitter.check(reg1)) {
        reg1;
      } else {
        null;
      };
      if (em != null) {
        // check@14
        if (hrt.prefab.$Object3D.check(em)) {
        }
        var local3d = if (null != null) {
          null.local3d;
        } else {
          null;
        };
        if (local3d != null) {
          if (elt.1.emitters == null) {
            // alloc_array@333
            // <none>@334
            elt.1.emitters = <none>(alloc_array([missing expr], 0));
          }
          var emobj = local3d;
          // setRandSeed@6073
          emobj.setRandSeed(elt.1.randSeed);
          // push@64
        }
      } else {
        if (reg1._children != null) {
        }
        while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
          if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
            var c = null;
          }
          c = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
          0++;
          if (elt.0.length <= 0) {
          }
          elt.0.array[0](c);
        }
      }
    };
    if (rec.length <= 0) {
    }
    rec.array[0](elt);
  }

  function initConstraints(_: hrt.prefab.Prefab) {
    if (elt != null) {
    }
    if (!elt.<field19>()) {
      return;
    }
    // check@14
    var co = if (hrt.prefab.l3d.$Constraint.check(elt)) {
      elt;
    } else {
      null;
    };
    if (co != null) {
      if (this.constraints == null) {
        // alloc_array@333
        // <none>@334
        this.constraints = <none>(alloc_array([missing expr], 0));
      }
      // push@64
    }
    // check@14
    var sub = if (hrt.prefab.fx.$SubFX.check(elt)) {
      elt;
    } else {
      null;
    };
    if (sub != null) {
      // initConstraints@6400
      this.initConstraints(sub.refInstance);
    }
    if (elt._children != null) {
    }
    while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
      if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
        var c = null;
      }
      c = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
      0++;
      // initConstraints@6400
      this.initConstraints(c);
    }
  }

  function resolveConstraints(_: h3d.scene.Object) {
    if (this.constraints == null) {
      return;
    }
    while (this.constraints.length > 0) {
      if (this.constraints.length <= 0) {
        var co = null;
      }
      co = this.constraints.array[0];
      0++;
      if (!co.enabled) {
        continue;
      }
      // split@7
      // pop@63
      var objectName = co.object.split(".").pop();
      // split@7
      // pop@63
      var targetName = co.target.split(".").pop();
      // split@7
      if (co.object.split(".").length <= 1) {
      }
      if (co.object.split(".").array[1] == "FXRoot") {
        var isInFX = true;
      }
      isInFX = false;
      if (objectName == "FXRoot") {
        var srcObj = this;
      }
      if (isInFX) {
        // getObjectByName@3907
        srcObj = srcObj.getObjectByName(objectName);
      }
      srcObj = caster.cullingCollider(objectName);
      var targetObj = caster.cullingCollider(targetName);
      if (srcObj != null) {
        if (targetObj != null) {
          // set_follow@3927
          if (co.positionOnly) {
            srcObj.flags = srcObj.flags || 8;
          }
          srcObj.flags = srcObj.flags && 8 ^ -1;
        }
      }
    }
  }

  function onRemove() {
    if (this.effects != null) {
      // getScene@3918
      var scene = this.getScene();
      if (scene != null) {
        while (this.effects.length > 0) {
          if (this.effects.length <= 0) {
            var rfx = null;
          }
          rfx = this.effects.array[0];
          0++;
          if (rfx.instance == null) {
            continue;
          }
          // remove@74
        }
      }
    }
    if (this.shaderTargets != null) {
      while (this.shaderTargets.length > 0) {
        if (this.shaderTargets.length <= 0) {
          var st = null;
        }
        st = this.shaderTargets.array[0];
        0++;
        if (st != null) {
          if (st.parent != null) {
            // removeChild@3915
            st.parent.removeChild(st);
          }
        }
      }
    }
    // onRemove@3914
    this.onRemove();
  }
}

class hrt.prefab.fx.FX extends hrt.prefab.Object3D {
  var duration: Float;
  var startDelay: Float;
  var scriptCode: <none>;
  var cullingRadius: Float;
  var cullingDistance: Float;
  var markers: hl.types.ArrayObj;
  var parameters: hl.types.ArrayObj;
  var : other;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.fx.FX, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // alloc_array@333
    // <none>@334
    this.parameters = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.markers = <none>(alloc_array([missing expr], 0));
    this.startDelay = 0;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$FX.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 23)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "duration", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "startDelay", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "cullingRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "cullingDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "markers", type: PArray([unknown enum variant])};
      alloc_array([missing expr], 23)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "parameters", type: null};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 23)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 23)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 23)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[10] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[13] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[15] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 23)[16] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 23)[17] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[18] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[19] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[20] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[21] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 23)[22] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.$FX.serializablePropsFields = <none>(alloc_array([missing expr], 23));
    }
    return hrt.prefab.fx.$FX.serializablePropsFields;
  }

  function __newInit(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, contextShared);
    this.duration = 5;
    this.cullingRadius = 3;
  }

  function __makeInternal(_: hrt.prefab.ContextShared): hrt.prefab.Prefab {
    var fromRef = if (this.shared.parentPrefab != null) {
      true;
    } else {
      false;
    };
    var useFXRoot = true;
    // getFXRoot@31880
    var root = getFXRoot(this);
    if (useFXRoot) {
      if (root != null) {
        var childrenBackup = this._children;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = root;
        // <none>@334
        this._children = <none>(alloc_array([missing expr], 1));
        // __makeInternal@4861
        var r = this.__makeInternal(sh);
        this._children = childrenBackup;
        return r;
      }
    }
    // __makeInternal@4861
    return this.__makeInternal(sh);
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    // createInstance@6526
    var fxanim = this.createInstance(parent3d);
    fxanim.duration = this.duration;
    fxanim.cullingRadius = this.cullingRadius;
    fxanim.cullingDistance = hrt.prefab.fx.$FXAnimation.defaultCullingDistance;
    var p = fxanim.parent;
    while (p != null) {
      // check@14
      if (hrt.prefab.fx.$FXAnimation.check(p)) {
        var fx = p;
      }
      fx = null;
      if (fx != null) {
        fxanim.parentFX = fx;
        break;
      }
      p = p.parent;
    }
    var fromRef = if (this.shared.parentPrefab != null) {
      true;
    } else {
      false;
    };
    fxanim.playSpeed = 1;
    return fxanim;
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(null);
    // check@14
    var fxanim = if (hrt.prefab.fx.$FXAnimation.check(this.local3d)) {
      this.local3d;
    } else {
      null;
    };
    fxanim.duration = this.duration;
    fxanim.cullingRadius = this.cullingRadius;
    // setParameters@6384
    fxanim.setParameters(this.parameters);
  }

  function postMakeInstance() {
    // getFXRoot@31880
    var root = getFXRoot(this);
    // check@14
    var fxAnim = if (hrt.prefab.fx.$FXAnimation.check(this.local3d)) {
      this.local3d;
    } else {
      null;
    };
    if (fxAnim == null) {
      return;
    }
    // init@6374
    fxAnim.init(this, root);
  }

  function setTarget(_: h3d.scene.Object) {
    if (null == null) {
    } else {
      // closure : <none>@31947
    }
    // findAll@4790
    while (findAll(this, hrt.prefab.fx.$ShaderTarget, null.<none>, null, null).length > 0) {
      if (findAll(this, hrt.prefab.fx.$ShaderTarget, null.<none>, null, null).length <= 0) {
        var shaderTarget = null;
      }
      shaderTarget = findAll(this, hrt.prefab.fx.$ShaderTarget, null.<none>, null, null).array[0];
      0++;
      shaderTarget.target = target;
    }
  }

  function createInstance(_: h3d.scene.Object): hrt.prefab.fx.FXAnimation {
    return new hrt.prefab.fx.FXAnimation@996(parent);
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
    // __makeInternal@6521
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@4878
    this.copyFromDynamic(obj);
    if (obj["duration"] != null) {
    }
    this.duration = 0;
    if (obj["startDelay"] != null) {
    }
    this.startDelay = 0;
    if (obj["cullingRadius"] != null) {
    }
    this.cullingRadius = 0;
    if (obj["cullingDistance"] != null) {
    }
    this.cullingDistance = 0;
    if (obj["markers"] == null) {
      // alloc_array@333
      // <none>@334
    } else {
      var _a = obj["markers"];
      // alloc_array@333
      // <none>@334
      var target = <none>(alloc_array([missing expr], 0));
      // get_length@552
      // resize@83
      target.resize(_a.get_length());
      while (_a.get_length() > 0) {
        // get_length@552
        var _elem = _a.array(0);
        var idx = 0;
        idx++;
        if (_elem != null) {
        }
        if (target.length <= idx) {
          // __expand@84
          target.__expand(idx);
        }
        target.array[idx] = null;
      }
    }
    this.markers = target;
    if (obj["parameters"] == null) {
      // alloc_array@333
      // <none>@334
    } else {
      _a = obj["parameters"];
      // alloc_array@333
      // <none>@334
      target = <none>(alloc_array([missing expr], 0));
      // get_length@552
      // resize@83
      target.resize(_a.get_length());
      while (_a.get_length() > 0) {
        // get_length@552
        _elem = _a.array(0);
        idx = 0;
        idx++;
        if (_elem != null) {
        }
        if (target.length <= idx) {
          // __expand@84
          target.__expand(idx);
        }
        target.array[idx] = null;
      }
    }
    this.parameters = target;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.duration = obj.duration;
    this.startDelay = obj.startDelay;
    this.scriptCode = obj.scriptCode;
    this.cullingRadius = obj.cullingRadius;
    this.cullingDistance = obj.cullingDistance;
    this.markers = obj.markers;
    this.parameters = obj.parameters;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.duration != 0) {
      obj["duration"] = this.duration;
    }
    if (this.startDelay != 0) {
      obj["startDelay"] = this.startDelay;
    }
    if (this.cullingRadius != 0) {
      obj["cullingRadius"] = this.cullingRadius;
    }
    if (this.cullingDistance != 0) {
      obj["cullingDistance"] = this.cullingDistance;
    }
    if (this.markers.length > 0) {
      if (this.markers == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
      } else {
        var _a = this.markers;
        // alloc_array@333
        // <none>@334
        var target = <none>(alloc_array([missing expr], 0));
        // get_length@552
        // resize@83
        target.resize(_a.get_length());
        while (_a.get_length() > 0) {
          // get_length@552
          var _elem = _a.array(0);
          var idx = 0;
          idx++;
          if (_elem != null) {
          }
          if (target.length <= idx) {
            // __expand@84
            target.__expand(idx);
          }
          target.array[idx] = null;
        }
      }
      obj["markers"] = target;
    }
    if (this.parameters.length > 0) {
      if (this.parameters == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
      } else {
        _a = this.parameters;
        // alloc_array@333
        // <none>@334
        target = <none>(alloc_array([missing expr], 0));
        // get_length@552
        // resize@83
        target.resize(_a.get_length());
        while (_a.get_length() > 0) {
          // get_length@552
          _elem = _a.array(0);
          idx = 0;
          idx++;
          if (_elem != null) {
          }
          if (target.length <= idx) {
            // __expand@84
            target.__expand(idx);
          }
          target.array[idx] = null;
        }
      }
      obj["parameters"] = target;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

class hrt.prefab.fx.$DebugFXShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.reverseDepth__ = false;
    this.color__ = new h3d.Vector4Impl@323(0, 0, 0, 1);
  }
}

class hrt.prefab.fx.$FX extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // alloc_array@333
    // <none>@334
    this.parameters = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.markers = <none>(alloc_array([missing expr], 0));
    this.startDelay = 0;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$FX.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 23)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "duration", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "startDelay", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "cullingRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "cullingDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "markers", type: PArray([unknown enum variant])};
      alloc_array([missing expr], 23)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "parameters", type: null};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 23)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 23)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 23)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[10] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[13] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[15] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 23)[16] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 23)[17] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[18] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[19] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[20] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[21] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 23)[22] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.$FX.serializablePropsFields = <none>(alloc_array([missing expr], 23));
    }
    return hrt.prefab.fx.$FX.serializablePropsFields;
  }
}

class hrt.prefab.fx.$DesaturateRFX extends hl.Class {

  dynamic function __constructor__() {
    this.enabled = true;
    this.desaturatePass = new h3d.pass.ScreenFx@972(new hrt.prefab.fx.Desaturate@26223(), null);
  }
}

class hrt.prefab.fx.$FXAnimation extends hl.Class {
  var defaultCullingDistance: Float;
  var debugFX: Bool;
  var debugRFX: hrt.prefab.fx.DesaturateRFX;
  var fxCount: Int;
  var tmpSphere: h3d.col.Sphere;
  var closest: haxe.ds.ObjectMap;
  var tempMat: h3d.MatrixImpl;
  var tempTransform: h3d.MatrixImpl;
  var tempVec: h3d.Vector4Impl;

  dynamic function setDebugFX(renderer: h3d.scene.Renderer) {
    if (enabled == null) {
      enabled = !hrt.prefab.fx.$FXAnimation.debugFX;
    }
    if (enabled != null) {
      if (enabled == hrt.prefab.fx.$FXAnimation.debugFX) {
        return;
      }
    }
    hrt.prefab.fx.$FXAnimation.debugFX = enabled;
    if (hrt.prefab.fx.$FXAnimation.debugFX) {
      hrt.prefab.fx.$FXAnimation.debugRFX = new hrt.prefab.fx.DesaturateRFX@1364();
      // push@64
    } else {
      // remove@74
      hrt.prefab.fx.$FXAnimation.debugRFX = null;
    }
  }

  dynamic function __constructor__(_: h3d.scene.Object) {
    if (this.onPlayStateChange == null) {
      // closure : onPlayStateChange@6373
      this.onPlayStateChange = this.onPlayStateChange;
    }
    this.stopTime = -1;
    this.playState = [unknown enum variant];
    this.firstSync = true;
    // alloc_array@333
    // <none>@334
    this.subFXs = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.customAnims = <none>(alloc_array([missing expr], 0));
    this.autoCull = true;
    reg13++;
    hrt.prefab.fx.$FXAnimation.fxCount = reg13;
    this.fxId = hrt.prefab.fx.$FXAnimation.fxCount;
    this.hasLoopPoints = false;
    this.loopEnd = -1;
    this.loopStart = -1;
    this.loop = false;
    this.startDelay = 0;
    this.localTime = 0;
    this.playSpeed = 0;
    // __constructor__@3962
    __constructor__(this, parent);
    // random@386
    this.randSeed = random(16777215);
    this.random = new hxd.Rand@940(this.randSeed);
    this.evaluator = new hrt.prefab.fx.Evaluator@1002(null, null);
    this.name = "FXAnimation";
    this.flags = this.flags || 128;
  }
}

// <failed to decompile class hrt.prefab.fx.DesaturateRFX>

class hrt.prefab.fx.$Desaturate extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    // __constructor__@6575
    __constructor__(this);
  }
}

static function <none>(p: h3d.scene.Object): hrt.prefab.l3d.TrailObj {
  // check@14
  if (hrt.prefab.l3d.$TrailObj.check(p)) {
  }
  return null;
}

static function <none>(o: h3d.scene.Object): hrt.prefab.fx.FXAnimation {
  // check@14
  if (hrt.prefab.fx.$FXAnimation.check(o)) {
  }
  return null;
}

static function <none>(o: hrt.prefab.Object3D): Bool {
  if (o._children != null) {
  }
  if (hrt.prefab.$Prefab.NULL_CHILDREN != null) {
    if (o._children != null) {
    }
    if (hrt.prefab.$Prefab.NULL_CHILDREN.length == 0) {
    }
    return false;
  }
  return true;
}

static function <none>(name: other, def: <none>, _: other): other {
  // getCurve@6177
  var c = getCurve(name.0, def, null);
  if (c != null) {
    if (name.1.length <= 0) {
      // __expand@84
      name.1.__expand(0);
    }
    name.1.array[0] = true;
  }
  if (c == null) {
    return reg2;
  }
  // makeVal@6153
  return c.makeVal(null);
}

static function <none>(name: other, defVal: <none>, uniform: Float, scale: other, _: other): other {
  uniform = if (scale == null) {
    true;
  } else {
    scale;
  };
  scale = if (reg4 == null) {
    1;
  } else {
    reg4;
  };
  // getCurves@6178
  var curves = getCurves(name.0, defVal);
  if (curves != null) {
  }
  if (curves.length == 0) {
    return null;
  }
  if (name.1.length <= 0) {
    // __expand@84
    name.1.__expand(0);
  }
  name.1.array[0] = true;
  if (uniform) {
    if (curves.length == 1) {
      if (curves.length <= 0) {
      }
      if (curves.array[0].name == defVal) {
        if (scale != 1) {
          if (curves.length <= 0) {
          }
          // makeVal@6153
          return VMult(curves.array[0].makeVal(null), VConst(scale));
        }
        if (curves.length <= 0) {
        }
        // makeVal@6153
        return curves.array[0].makeVal(null);
      }
    }
  }
  // getVectorValue@6181
  return getVectorValue(curves, uniform, scale, null);
}

static function <none>(name: other, _: <none>): other {
  // getCurves@6178
  var curves = getCurves(name.0, reg1);
  if (curves != null) {
  }
  if (curves.length == 0) {
    return null;
  }
  if (name.1.length <= 0) {
    // __expand@84
    name.1.__expand(0);
  }
  name.1.array[0] = true;
  // getColorValue@6182
  return getColorValue(curves);
}

static function <none>(elt: other, _: hrt.prefab.Prefab) {
  if (!reg1.enabled) {
    return;
  }
  // check@14
  var em = if (hrt.prefab.fx.$Emitter.check(reg1)) {
    reg1;
  } else {
    null;
  };
  if (em != null) {
    // check@14
    if (hrt.prefab.$Object3D.check(em)) {
    }
    var local3d = if (null != null) {
      null.local3d;
    } else {
      null;
    };
    if (local3d != null) {
      if (elt.1.emitters == null) {
        // alloc_array@333
        // <none>@334
        elt.1.emitters = <none>(alloc_array([missing expr], 0));
      }
      var emobj = local3d;
      // setRandSeed@6073
      emobj.setRandSeed(elt.1.randSeed);
      // push@64
    }
  } else {
    if (reg1._children != null) {
    }
    while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
      if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
        var c = null;
      }
      c = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
      0++;
      if (elt.0.length <= 0) {
      }
      elt.0.array[0](c);
    }
  }
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

static function <none>(f: Float) {}

