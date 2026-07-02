// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class gfx.FxHandler extends lib.GameAccess {
  var res: other;
  var parent: h3d.scene.Object;
  var ent: ent.Entity;
  var duration: Float;
  var options: other;
  var soundParams: haxe.ds.StringMap;
  var isShader: Bool;
  var stopping: Bool;
  var x: Float;
  var y: Float;
  var z: Float;
  var dx: Float;
  var dy: Float;
  var dz: Float;
  var up: h3d.VectorImpl;
  var obj: h3d.scene.Object;
  var fx: hrt.prefab.fx.FXAnimation;
  var partsRatio: Float;
  var scale: Float;
  var burstParticleCount: other;
  var postParticleUpdate: Function;
  var alpha: Float;
  var visible: Bool;
  var gradient: h3d.mat.Texture;
  var renderDistance: Float;
  var startTime: Float;
  var changed: Bool;
  var delayedParameters: hl.types.ArrayObj;
  var boundLoopStart: Float;
  var boundEndStart: Float;
  var isPlayingEnd: Bool;
  static var tmpVec: h3d.VectorImpl;

  dynamic function onEvent(_: <none>) {
    if (this.ent != null) {
      this.ent.<field84>(name);
    }
  }

  static function __constructor__(res: gfx.FxHandler, ent: other, opts: ent.Entity, soundParams: other, _: haxe.ds.StringMap) {
    if (this.onEvent == null) {
      // closure : onEvent@5996
      this.onEvent = this.onEvent;
    }
    this.isPlayingEnd = false;
    this.boundEndStart = -1;
    this.boundLoopStart = -1;
    this.renderDistance = $Const.FxBaseDisplayDist;
    this.visible = true;
    this.alpha = 1;
    this.scale = 1;
    this.partsRatio = 1;
    this.dz = 0;
    this.dy = 0;
    this.dx = 1;
    if (opts == null) {
      opts = new dynobj@10325();
    }
    this.res = res;
    this.ent = ent;
    this.options = opts;
    this.soundParams = soundParams;
    if (opts.world) {
      if (opts.worldPosition == null) {
        opts.worldPosition = new h3d.VectorImpl@664(ent.x, ent.y, ent.z);
      }
    }
    var pos1 = if (opts.worldPosition != null) {
      opts.worldPosition;
    } else {
      opts.offset;
    };
    if (pos1 != null) {
      if (this.x != pos1.x) {
        this.changed = true;
      }
      this.x = pos1.x;
      if (this.y != pos1.y) {
        this.changed = true;
      }
      this.y = pos1.y;
      if (this.z != pos1.z) {
        this.changed = true;
      }
      this.z = pos1.z;
    }
    if (opts.follow != null) {
    } else {
      if (opts.worldPosition != null) {
      } else {
        if (ent != null) {
        }
      }
    }
    this.parent = null;
    this.startTime = $Game._inst.state.time;
    // register@13150
    $Game._inst.fx.register(this);
    var prefab = res.prefab;
    // getFxPrefab@5993
    var fxPrefab = this.getFxPrefab(prefab);
    if (fxPrefab == null) {
      // get_source@28722
      // string@388
      // __add__@21
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown(get_source(res) + " is not a 3d fx (" + string(ent) + ")")
    }
    if (this.parent != null) {
      // setTarget@6525
      fxPrefab.setTarget(this.parent);
      this.isShader = true;
    }
    this.duration = fxPrefab.startDelay + fxPrefab.duration;
  }

  function getFxPrefab(_: hrt.prefab.Prefab): hrt.prefab.fx.FX {
    // check@14
    var fxPrefab = if (hrt.prefab.fx.$FX.check(prefab)) {
      prefab;
    } else {
      null;
    };
    if (fxPrefab == null) {
      // check@14
      var subFx = if (hrt.prefab.fx.$SubFX.check(prefab)) {
        prefab;
      } else {
        null;
      };
      if (subFx != null) {
        // check@14
        if (hrt.prefab.fx.$FX.check(subFx.refInstance)) {
        }
        fxPrefab = null;
      }
    }
    return fxPrefab;
  }

  function setEmitterModel(name: <none>, searchVariant: <none>, _: other) {
    searchVariant = if (searchVariant == null) {
      false;
    } else {
      searchVariant;
    };
    if (searchVariant) {
      var count = 0;
      // substr@8
      var base = modelPath.substr(0, modelPath.length - 5);
      // substr@8
      var ext = modelPath.substr(-4, 4);
      var error = false;
      while (!error) {
        count++;
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        var file = base + count + ext;
        try {
          // load@14468
        }
        // caught@2493
        // isOfType@387
        if (isOfType(caught([missing expr]).__exceptionMessage(), hxd.fs.$NotFound)) {
          error = true;
        }
        throw [missing expr]
      }
      if (reg9 > 1) {
        // random@386
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        modelPath = base + random(reg9 - 1) + 1 + ext;
      }
    }
    var prefab = this.res.prefab;
    prefab = prefab.editorOnly(null, null, null);
    // get@4782
    var emitter = prefab.get(hrt.prefab.fx.$Emitter, name);
    // load@14468
    var model = load(modelPath);
    // check@14
    var any = if (hxd.res.$Any.check(model)) {
      model;
    } else {
      null;
    };
    // get_extension@3432
    if (any.entry.get_extension() != null) {
      if (any.entry.get_extension().length == 3) {
        // string_compare@2484
      }
    }
    if (string_compare(any.entry.get_extension().bytes, "fbx", any.entry.get_extension().length) != 0) {
      if (any.entry.get_extension() != null) {
        if (any.entry.get_extension().length == 6) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(any.entry.get_extension().bytes, "prefab", any.entry.get_extension().length) != 0) {
    } else {
      // get@4782
      // set_source@4761
      // toPrefab@11790
      model = any.toPrefab();
      prefab = model.reloadedVersion();
      // get@4782
      var oldModel = emitter.get(hrt.prefab.$Model, null);
      // addChild@4776
      oldModel._parent.addChild(prefab);
      // remove@4779
      oldModel.remove();
    }
  }

  function isInViewRange(): Bool {
    if (this.parent != null) {
      // getScene@3918
      if (this.parent.getScene() == null) {
        return false;
      }
      // getAbsPos@3919
      new h3d.VectorImpl@664(0, 0, 0).x = this.parent.getAbsPos()._41;
      new h3d.VectorImpl@664(0, 0, 0).y = this.parent.getAbsPos()._42;
      new h3d.VectorImpl@664(0, 0, 0).z = this.parent.getAbsPos()._43;
      // getScene@3918
      if (this.parent.getScene() == null) {
      }
      gfx.$FxHandler.tmpVec.x = new h3d.VectorImpl@664(reg15.x - this.parent.getScene().x, reg15.y - this.parent.getScene().y, reg15.z - this.parent.getScene().z).x + this.x;
      gfx.$FxHandler.tmpVec.y = new h3d.VectorImpl@664(reg15.x - this.parent.getScene().x, reg15.y - this.parent.getScene().y, reg15.z - this.parent.getScene().z).y + this.y;
      gfx.$FxHandler.tmpVec.z = new h3d.VectorImpl@664(reg15.x - this.parent.getScene().x, reg15.y - this.parent.getScene().y, reg15.z - this.parent.getScene().z).z + this.z;
    } else {
      gfx.$FxHandler.tmpVec.x = this.x;
      gfx.$FxHandler.tmpVec.y = this.y;
      gfx.$FxHandler.tmpVec.z = this.z;
    }
    // math_sqrt@15808
    return false;
  }

  function load() {
    if (this.obj != null) {
      return;
    }
    var parentObj = if (this.parent != null) {
      this.parent;
    } else {
      $Game._inst.s3d;
    };
    try {
      if (this.isShader) {
        var p = this.res.prefab;
        var sh = new hrt.prefab.ContextShared@775(null, null, parentObj, null);
        var cloned = p.editorOnly(null, sh, null);
        this.obj = cloned.<field23>(sh).local3d;
      } else {
        this.obj = cloned.<field23>(sh).local3d;
      }
    }
    this.fx = [missing expr];
    if (this.ent != null) {
      // closure : <none>@28739
      while (null.length > 0) {
        if (null.length <= 0) {
          var s = null;
        }
        s = null.array[0];
        0++;
      }
    }
    if (!this.options.loop) {
      // closure : <none>@28740
    }
    if (this.options.lifeStates) {
    }
    if (this.options.playSpeed != null) {
    }
    if (this.fx.emitters != null) {
      while (this.fx.emitters.length > 0) {
        if (this.fx.emitters.length <= 0) {
          var e = null;
        }
        e = this.fx.emitters.array[0];
        0++;
        if (this.postParticleUpdate != null) {
          // closure : <none>@28741
        }
      }
    }
    if (this.delayedParameters != null) {
      while (this.delayedParameters.length > 0) {
        if (this.delayedParameters.length <= 0) {
          var d = null;
        }
        d = this.delayedParameters.array[0];
        0++;
      }
      this.delayedParameters = null;
    }
    if (this.gradient != null) {
      while (this.obj.children(null, null).length > 0) {
        if (this.obj.children(null, null).length <= 0) {
          var m = null;
        }
        m = this.obj.children(null, null).array[0];
        0++;
        while (m.passes.shaders != m.passes.parentShaders) {
          sh = m.passes.shaders.s;
          if ([missing expr]) {
            var gr = sh;
          }
          gr = null;
          if (gr == null) {
            continue;
          }
        }
      }
    }
  }

  function unload() {
    if (this.obj == null) {
      return;
    }
    if (this.obj != null) {
      if (this.obj.parent != null) {
        // removeChild@3915
        this.obj.parent.removeChild(this.obj);
      }
    }
    this.obj = null;
    if (this.fx != null) {
      this.fx.onEnd = null;
    }
    this.fx = null;
  }

  function restart() {
    this.startTime = $Game._inst.state.time;
    if (this.fx != null) {
      // seek@6389
      this.fx.seek(0, null);
    }
  }

  function set_x(_: Float): Float {
    if (this.x != v) {
      this.changed = true;
    }
    this.x = v;
    return v;
  }

  function set_y(_: Float): Float {
    if (this.y != v) {
      this.changed = true;
    }
    this.y = v;
    return v;
  }

  function set_z(_: Float): Float {
    if (this.z != v) {
      this.changed = true;
    }
    this.z = v;
    return v;
  }

  function set_dx(_: Float): Float {
    if (this.dx != v) {
      this.changed = true;
    }
    this.dx = v;
    return v;
  }

  function set_dy(_: Float): Float {
    if (this.dy != v) {
      this.changed = true;
    }
    this.dy = v;
    return v;
  }

  function set_dz(_: Float): Float {
    if (this.dz != v) {
      this.changed = true;
    }
    this.dz = v;
    return v;
  }

  function set_up(_: h3d.VectorImpl): h3d.VectorImpl {
    if (this.up != v) {
      this.changed = true;
    }
    this.up = v;
    return v;
  }

  function set_partsRatio(_: Float): Float {
    if (this.partsRatio != v) {
      this.changed = true;
    }
    this.partsRatio = v;
    return v;
  }

  function set_burstParticleCount(_: other): other {
    if (this.burstParticleCount != v) {
      this.changed = true;
    }
    this.burstParticleCount = v;
    return v;
  }

  function set_alpha(_: Float): Float {
    if (this.alpha != v) {
      this.changed = true;
    }
    this.alpha = v;
    return v;
  }

  function set_visible(_: Bool): Bool {
    if (this.visible != v) {
      this.changed = true;
    }
    this.visible = v;
    return v;
  }

  function set_scale(_: Float): Float {
    if (this.scale != v) {
      this.changed = true;
    }
    this.scale = v;
    return v;
  }

  function set_gradient(_: h3d.mat.Texture): h3d.mat.Texture {
    if (this.gradient != v) {
      this.changed = true;
    }
    this.gradient = v;
    return v;
  }

  function get_pos(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.x, this.y, this.z);
  }

  function set_pos(_: h3d.VectorImpl): h3d.VectorImpl {
    if (this.x != v.x) {
      this.changed = true;
    }
    this.x = v.x;
    if (this.y != v.y) {
      this.changed = true;
    }
    this.y = v.y;
    if (this.z != v.z) {
      this.changed = true;
    }
    this.z = v.z;
    return v;
  }

  function get_dir(): h3d.VectorImpl {
    return new h3d.VectorImpl@664(this.dx, this.dy, this.dz);
  }

  function set_dir(_: h3d.VectorImpl): h3d.VectorImpl {
    if (this.dx != v.x) {
      this.changed = true;
    }
    this.dx = v.x;
    if (this.dy != v.y) {
      this.changed = true;
    }
    this.dy = v.y;
    if (this.dz != v.z) {
      this.changed = true;
    }
    this.dz = v.z;
    return v;
  }

  function set_postParticleUpdate(_: Function): Function {
    this.postParticleUpdate = cb;
    if (this.fx != null) {
      if (this.fx.emitters != null) {
        while (this.fx.emitters.length > 0) {
          if (this.fx.emitters.length <= 0) {
            var e = null;
          }
          e = this.fx.emitters.array[0];
          0++;
          e.postParticleUpdate = this.postParticleUpdate;
        }
      }
    }
    return this.postParticleUpdate;
  }

  function setDirection(up: h3d.VectorImpl, _: h3d.VectorImpl) {
    if (this.dx != dir.x) {
      this.changed = true;
    }
    this.dx = dir.x;
    if (this.dy != dir.y) {
      this.changed = true;
    }
    this.dy = dir.y;
    if (this.dz != dir.z) {
      this.changed = true;
    }
    this.dz = dir.z;
    if (this.up != up) {
      this.changed = true;
    }
    this.up = up;
  }

  function setParameter(value: <none>, _: Dynamic) {
    if (this.fx == null) {
      if (this.delayedParameters == null) {
        // alloc_array@333
        // <none>@334
        this.delayedParameters = <none>(alloc_array([missing expr], 0));
      }
      while (this.delayedParameters.length > 0) {
        if (this.delayedParameters.length <= 0) {
          var d = null;
        }
        d = this.delayedParameters.array[0];
        0++;
        if (d.name == name) {
          d.value = value;
          return;
        }
      }
      // push@64
      return;
    }
    // setParameter@6381
    this.fx.setParameter(name, value);
  }

  function getParameter(_: <none>): other {
    if (this.fx == null) {
      return null;
    }
    // getParameter@6382
    return this.fx.getParameter(name);
  }

  function stop() {
    if (this.partsRatio != 0) {
      this.changed = true;
    }
    this.partsRatio = 0;
    if (this.obj != null) {
      // closure : <none>@28742
      // findAll@3898
      while (this.obj.findAll((f: h3d.scene.Object) -> {
        // isOfType@387
        if (isOfType(f, h3d.scene.$Light)) {
          return f;
        }
        return null;
      }, null).length > 0) {
        if (this.obj.findAll((f: h3d.scene.Object) -> {
          // isOfType@387
          if (isOfType(f, h3d.scene.$Light)) {
            return f;
          }
          return null;
        }, null).length <= 0) {
          var l = null;
        }
        l = this.obj.findAll((f: h3d.scene.Object) -> {
          // isOfType@387
          if (isOfType(f, h3d.scene.$Light)) {
            return f;
          }
          return null;
        }, null).array[0];
        0++;
        if (l != null) {
          if (l.parent != null) {
            // removeChild@3915
            l.parent.removeChild(l);
          }
        }
      }
    }
    this.stopping = true;
    if (this.fx != null) {
      // closure capture
      <construct0>().0 = false;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@28743
      // stop@6396
      this.fx.stop(false, (_: other) -> {
        // remove@6022
        reg0.1.remove(reg0.0);
      });
    }
  }

  function remove(_: other) {
    skipOnEnd = if (skipOnEnd == null) {
      false;
    } else {
      skipOnEnd;
    };
    if (!skipOnEnd) {
      if (this.options.lifeStates) {
        if (!this.isPlayingEnd) {
          if (this.fx != null) {
            // indexOf@75
            if (0 <= this.fx.parent.children.indexOf(this.fx, null)) {
              // getScene@3918
              if (this.fx.getScene() != null) {
                this.isPlayingEnd = true;
                // closure capture
                <construct0>().0 = false;
                // closure capture
                <construct0>().1 = this;
                // closure : <none>@28744
                // stop@6396
                this.fx.stop(false, (_: other) -> {
                  // remove@6022
                  reg0.1.remove(reg0.0);
                });
                return;
              }
            }
          }
        }
      }
    }
    // unload@5998
    this.unload();
    // unregister@13151
    $Game._inst.fx.unregister(this);
  }

  function isRemoved(): Bool {
    // isRegistered@13152
    return !$Game._inst.fx.isRegistered(this);
  }

  function canDelete(): Bool {
    if (!this.options.loop) {
      if (!this.options.lifeStates) {
        return true;
      }
    }
    if (this.obj == null) {
      if (this.stopping) {
        return true;
      }
    } else {
      // getScene@3918
      if (this.obj.getScene() == null) {
        return true;
      }
      if (this.stopping) {
        var active = false;
        if (this.fx.emitters != null) {
          while (this.fx.emitters.length > 0) {
            if (this.fx.emitters.length <= 0) {
              var e = null;
            }
            e = this.fx.emitters.array[0];
            0++;
            // hasActiveParts@6072
            if (e.hasActiveParts()) {
              active = true;
              break;
            }
          }
        }
        if (!active) {
          return true;
        }
      }
    }
    return false;
  }

  function sync(_: other) {
    forced = if (forced == null) {
      false;
    } else {
      forced;
    };
    if (!this.changed) {
      if (!forced) {
        return;
      }
    }
    this.changed = false;
    if (this.fx != null) {
      // getMaterials@3899
      while (this.fx.getMaterials(null, null).length > 0) {
        if (this.fx.getMaterials(null, null).length <= 0) {
          var m = null;
        }
        m = this.fx.getMaterials(null, null).array[0];
        0++;
        m.mshader.color__.w = this.alpha;
      }
      if (this.fx.emitters != null) {
        while (this.fx.emitters.length > 0) {
          if (this.fx.emitters.length <= 0) {
            var e = null;
          }
          e = this.fx.emitters.array[0];
          0++;
          e.emitScale = this.partsRatio;
          if (this.burstParticleCount != null) {
            e.burstParticleCount = VConst(this.burstParticleCount);
          }
        }
      }
    }
    if (this.obj != null) {
      if (this.obj.x != this.x) {
        if (true) {
          this.obj.flags = this.obj.flags || 1;
        } else {
          this.obj.flags = this.obj.flags && 1 ^ -1;
        }
        if (true) {
          if (this.obj.flags && 131072 != 0) {
            this.obj.flags = this.obj.flags || 262144;
          }
        }
      }
      this.obj.x = this.x;
      if (this.obj.y != this.y) {
        if (true) {
          this.obj.flags = this.obj.flags || 1;
        } else {
          this.obj.flags = this.obj.flags && 1 ^ -1;
        }
        if (true) {
          if (this.obj.flags && 131072 != 0) {
            this.obj.flags = this.obj.flags || 262144;
          }
        }
      }
      this.obj.y = this.y;
      if (this.obj.z != this.z) {
        if (true) {
          this.obj.flags = this.obj.flags || 1;
        } else {
          this.obj.flags = this.obj.flags && 1 ^ -1;
        }
        if (true) {
          if (this.obj.flags && 131072 != 0) {
            this.obj.flags = this.obj.flags || 262144;
          }
        }
      }
      this.obj.z = this.z;
    }
    if (this.obj != null) {
      // setDirection@3950
      this.obj.setDirection(new h3d.VectorImpl@664(this.dx, this.dy, this.dz), this.up);
    }
    if (this.obj != null) {
      if (this.visible) {
      }
      if (false) {
        this.obj.flags = this.obj.flags || 2;
      } else {
        this.obj.flags = this.obj.flags && 2 ^ -1;
      }
    }
    if (this.obj != null) {
      if (this.obj.scaleX != this.scale) {
        if (true) {
          this.obj.flags = this.obj.flags || 1;
        } else {
          this.obj.flags = this.obj.flags && 1 ^ -1;
        }
        if (true) {
          if (this.obj.flags && 131072 != 0) {
            this.obj.flags = this.obj.flags || 262144;
          }
        }
      }
      this.obj.scaleX = this.scale;
      if (this.obj.scaleY != this.scale) {
        if (true) {
          this.obj.flags = this.obj.flags || 1;
        } else {
          this.obj.flags = this.obj.flags && 1 ^ -1;
        }
        if (true) {
          if (this.obj.flags && 131072 != 0) {
            this.obj.flags = this.obj.flags || 262144;
          }
        }
      }
      this.obj.scaleY = this.scale;
      if (this.obj.scaleZ != this.scale) {
        if (true) {
          this.obj.flags = this.obj.flags || 1;
        } else {
          this.obj.flags = this.obj.flags && 1 ^ -1;
        }
        if (true) {
          if (this.obj.flags && 131072 != 0) {
            this.obj.flags = this.obj.flags || 262144;
          }
        }
      }
      this.obj.scaleZ = this.scale;
      if (true) {
        this.obj.flags = this.obj.flags || 1;
      } else {
        this.obj.flags = this.obj.flags && 1 ^ -1;
      }
      if (true) {
        if (this.obj.flags && 131072 != 0) {
          this.obj.flags = this.obj.flags || 262144;
        }
      }
    }
  }
}

class gfx.$FxHandler extends hl.Class {
  var tmpVec: h3d.VectorImpl;

  dynamic function __constructor__(ent: other, opts: ent.Entity, soundParams: other, _: haxe.ds.StringMap) {
    if (this.onEvent == null) {
      // closure : onEvent@5996
      this.onEvent = this.onEvent;
    }
    this.isPlayingEnd = false;
    this.boundEndStart = -1;
    this.boundLoopStart = -1;
    this.renderDistance = $Const.FxBaseDisplayDist;
    this.visible = true;
    this.alpha = 1;
    this.scale = 1;
    this.partsRatio = 1;
    this.dz = 0;
    this.dy = 0;
    this.dx = 1;
    if (opts == null) {
      opts = new dynobj@10325();
    }
    this.res = res;
    this.ent = ent;
    this.options = opts;
    this.soundParams = soundParams;
    if (opts.world) {
      if (opts.worldPosition == null) {
        opts.worldPosition = new h3d.VectorImpl@664(ent.x, ent.y, ent.z);
      }
    }
    var pos1 = if (opts.worldPosition != null) {
      opts.worldPosition;
    } else {
      opts.offset;
    };
    if (pos1 != null) {
      if (this.x != pos1.x) {
        this.changed = true;
      }
      this.x = pos1.x;
      if (this.y != pos1.y) {
        this.changed = true;
      }
      this.y = pos1.y;
      if (this.z != pos1.z) {
        this.changed = true;
      }
      this.z = pos1.z;
    }
    if (opts.follow != null) {
    } else {
      if (opts.worldPosition != null) {
      } else {
        if (ent != null) {
        }
      }
    }
    this.parent = null;
    this.startTime = $Game._inst.state.time;
    // register@13150
    $Game._inst.fx.register(this);
    var prefab = res.prefab;
    // getFxPrefab@5993
    var fxPrefab = this.getFxPrefab(prefab);
    if (fxPrefab == null) {
      // get_source@28722
      // string@388
      // __add__@21
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown(get_source(res) + " is not a 3d fx (" + string(ent) + ")")
    }
    if (this.parent != null) {
      // setTarget@6525
      fxPrefab.setTarget(this.parent);
      this.isShader = true;
    }
    this.duration = fxPrefab.startDelay + fxPrefab.duration;
  }
}

class gfx._FxHandler.$FxSource_Impl_ extends hl.Class {

  dynamic function fromPrefabRes(): other {
    return {name: res.entry.<field10>(), prefab: res.reloadedVersion()};
  }

  dynamic function _hx_new(name: <none>): other {
    return {name: name, prefab: prefab};
  }

  dynamic function load(): hrt.prefab.Prefab {
    return this.prefab;
  }

  dynamic function fromPrefab(): other {
    new dynobj@10325()["prefab"] = ref;
    new dynobj@10325()["name"] = ref.source;
    return new dynobj@10325();
  }

  dynamic function get_source(): <none> {
    return this.name;
  }
}

static function <none>(p: h3d.scene.Object): shiro.audio.SoundObject3D {
  // check@14
  if (shiro.audio.$SoundObject3D.check(p)) {
  }
  return null;
}

static function <none>(_: gfx.FxHandler) {
  // remove@6022
  reg0.remove(null);
}

static function <none>(p: gfx.FxHandler, dt: other, _: Float) {
  p.postParticleUpdate(dt, reg2);
}

static function <none>(f: h3d.scene.Object): h3d.scene.Object {
  // isOfType@387
  if (isOfType(f, h3d.scene.$Light)) {
    return f;
  }
  return null;
}

static function <none>(_: other) {
  // remove@6022
  reg0.1.remove(reg0.0);
}

static function <none>(_: other) {
  // remove@6022
  reg0.1.remove(reg0.0);
}

