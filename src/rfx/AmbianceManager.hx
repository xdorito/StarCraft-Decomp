// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class rfx.AmbianceManager {
  var s3d: h3d.scene.Scene;
  var currentRenderProps: hrt.prefab.RenderProps;
  var currentAmbianceObj: h3d.scene.Object;
  var currentTransition: other;
  var ambiances: hl.types.ArrayObj;
  var stacks: haxe.ds.StringMap;
  var toRemove: hl.types.ArrayObj;
  var toRestore: hl.types.ArrayObj;
  var cachedTransitions: haxe.ds.StringMap;
  var usedTransitions: hl.types.ArrayObj;
  static var IGNORES: hl.types.ArrayObj;

  static function __constructor__(s3d: rfx.AmbianceManager, _: h3d.scene.Scene) {
    // alloc_array@333
    // <none>@334
    this.usedTransitions = <none>(alloc_array([missing expr], 0));
    this.cachedTransitions = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.toRestore = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.toRemove = <none>(alloc_array([missing expr], 0));
    this.stacks = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.ambiances = <none>(alloc_array([missing expr], 0));
    this.currentTransition = null;
    this.currentAmbianceObj = null;
    this.currentRenderProps = null;
    this.s3d = s3d;
  }

  function isSameEffect(e2: hrt.prefab.rfx.RendererFX, _: hrt.prefab.rfx.RendererFX): Bool {
    // getClass@15771
    // isOfType@387
    if (isOfType(e2, getClass(e1))) {
    }
    if (e1.name == e2.name) {
    }
    return false;
  }

  function sort(b: other, _: other): Int {
    if (a.priority != b.priority) {
      if (a.priority > b.priority) {
        return -1;
      }
      return 1;
    }
    if (a.factor != b.factor) {
      return -1;
      return 1;
    }
    return 0;
  }

  function update(_: Float) {
    var f = if (this.currentTransition != null) {
      this.currentTransition.elapsed = this.currentTransition.elapsed + dt;
      0;
    } else {
      f = 1;
      this.currentTransition.elapsed / this.currentTransition.duration;
    };
    this.currentTransition.setFactor(f);
    this.currentTransition.dispose();
    this.currentTransition = null;
  }

  function syncAmbiance() {
    var game = $Game._inst;
    // getAmbiance@4944
    var res = game.getAmbiance();
    // closure : <none>@40354
    // watch@4757
    res.watch(this.<none>);
    // setAmbiance@13121
    this.setAmbiance(res, null);
  }

  function setAmbiance(transitionDuration: hrt.prefab.Resource, _: other) {
    transitionDuration = if (transitionDuration == null) {
      0;
    } else {
      transitionDuration;
    };
    var prefab = res.reloadedVersion();
    if (transitionDuration == 0) {
      // applyAmbiance@13122
      this.applyAmbiance(prefab);
      return;
    }
    if (this.currentTransition != null) {
      new dynobj@10325()["fileName"] = "src/rfx/AmbianceManager.hx";
      new dynobj@10325()["lineNumber"] = 99;
      new dynobj@10325()["className"] = "rfx.AmbianceManager";
      new dynobj@10325()["methodName"] = "setAmbiance";
      trace("An existing transition is playing and will be removed by the new one");
    }
    // get@4782
    var targetRenderProps = prefab.<field23>(null).get(hrt.prefab.$RenderProps, null);
    // createRenderPropsTransition@13123
    this.currentTransition = this.createRenderPropsTransition(this.currentRenderProps, targetRenderProps, transitionDuration);
  }

  function applyAmbiance(_: hrt.prefab.Prefab) {
    if (this.currentAmbianceObj != null) {
      if (this.currentAmbianceObj != null) {
        if (this.currentAmbianceObj.parent != null) {
          // removeChild@3915
          this.currentAmbianceObj.parent.removeChild(this.currentAmbianceObj);
        }
      }
    }
    this.currentAmbianceObj = new h3d.scene.Object@653(this.s3d);
    // fromObject3D@14418
    // get@4782
    this.currentRenderProps = prefab.<field23>(fromObject3D(this.currentAmbianceObj)).get(hrt.prefab.$RenderProps, null);
    // applyProps@13140
  }

  function createRenderPropsTransition(r2: hrt.prefab.RenderProps, duration: hrt.prefab.RenderProps, _: Float): other {
    // alloc_array@333
    // <none>@334
    var transitions = <none>(alloc_array([missing expr], 0));
    // closure : <none>@40355
    if ((p: hrt.prefab.Light) -> {
      if (p.enabled) {
        if (!p.editorOnly) {
        }
      }
      if (p.isMainLight) {
      }
      return false;
    } == null) {
    } else {
      // closure : <none>@40356
    }
    // find@4788
    var originDirLight = find(r1, hrt.prefab.$Light, (p: hrt.prefab.Light) -> {
      if (p.enabled) {
        if (!p.editorOnly) {
        }
      }
      if (p.isMainLight) {
      }
      return false;
    }.<none>, null, null);
    // closure : <none>@40357
    if ((p: hrt.prefab.Light) -> {
      if (p.enabled) {
        if (!p.editorOnly) {
        }
      }
      if (p.isMainLight) {
      }
      return false;
    } == null) {
    } else {
      // closure : <none>@40356
    }
    // find@4788
    var targetDirLight = find(r2, hrt.prefab.$Light, (p: hrt.prefab.Light) -> {
      if (p.enabled) {
        if (!p.editorOnly) {
        }
      }
      if (p.isMainLight) {
      }
      return false;
    }.<none>, null, null);
    // blendLights@13126
    // push@64
    // get@4782
    var envOrigin = r1.get(hrt.prefab.l3d.$Environment, null);
    // get@4782
    var envTarget = r2.get(hrt.prefab.l3d.$Environment, null);
    // blendEnvironments@13125
    // push@64
    // flatten@4785
    var originRFXs = r1.flatten(hrt.prefab.rfx.$RendererFX, null);
    // flatten@4785
    var targetRFXs = r2.flatten(hrt.prefab.rfx.$RendererFX, null);
    // blendRFXs@13124
    // push@64
    // field@15987
    var pbrPropsOrigin = field(r1.props, "PBR");
    // field@15987
    var pbrPropsTarget = field(r1.props, "PBR");
    // blendTonemapping@13127
    // push@64
    while (transitions.length > 0) {
      if (transitions.length <= 0) {
        var t = null;
      }
      t = transitions.array[0];
      0++;
      t.onStart();
    }
    // closure : <none>@40358
    // closure capture
    <construct0>().0 = r2;
    // closure capture
    <construct0>().1 = transitions;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@40359
    return {dispose: (_: other) -> {
      while (reg0.1.length > 0) {
        if (reg0.1.length <= 0) {
          var t = null;
        }
        t = reg0.1.array[0];
        0++;
        t.onEnd();
      }
      // applyAmbiance@13122
      reg0.2.applyAmbiance(reg0.0);
    }, duration: duration, elapsed: 0, setFactor: transitions.<none>};
  }

  function blendRFXs(rfxs2: hl.types.ArrayObj, _: hl.types.ArrayObj): other {
    var effects = this.s3d.renderer.effects;
    var map = new haxe.ds.StringMap@137();
    while (rfxs1.length > 0) {
      if (rfxs1.length <= 0) {
        var e = null;
      }
      e = rfxs1.array[0];
      0++;
      if (e.enabled) {
      }
      if (e.editorOnly) {
        continue;
      }
      // getClass@15771
      // getClassName@15770
      // __add__@21
      // __add__@21
      // __add__@21
      var k = "" + getClassName(getClass(e)) + "@" + e.name;
      if (e.instance == null) {
      }
      if (e.instance. == null) {
        e.instance. = e.instance;
      }
      // set@533
      map.set(k, ModulateOut(e.instance));
    }
    while (rfxs2.length > 0) {
      if (rfxs2.length <= 0) {
        e = null;
      }
      e = rfxs2.array[0];
      0++;
      if (e.enabled) {
      }
      if (e.editorOnly) {
        continue;
      }
      // getClass@15771
      // getClassName@15770
      // __add__@21
      // __add__@21
      // __add__@21
      k = "" + getClassName(getClass(e)) + "@" + e.name;
      // get@532
      var obj = map.get(k);
      if (obj == null) {
        if (e.instance == null) {
        }
        if (e.instance. == null) {
          e.instance. = e.instance;
        }
        // set@533
        map.set(k, ModulateIn(e.instance));
        // push@64
        continue;
      }
      switch (obj.constructorIndex) {
        case 0:
        case 1:
          var effect = obj.0;
          if (e == null) {
          }
          if (e. == null) {
            e. = e;
          }
          var t = effect.transition(effect, e);
          // set@533
          map.set(k, Transition(t));
          // remove@74
          // push@64
        case 2:
          new dynobj@10325()["fileName"] = "src/rfx/AmbianceManager.hx";
          new dynobj@10325()["lineNumber"] = 191;
          new dynobj@10325()["className"] = "rfx.AmbianceManager";
          new dynobj@10325()["methodName"] = "blendRFXs";
          trace("More than 2 rfx with same name and same type are present in both render props, transition result is unknown");
      }
    }
    // closure : <none>@40363
    // closure : <none>@40364
    // closure capture
    <construct0>().0 = effects;
    // closure capture
    <construct0>().1 = map;
    // closure : <none>@40365
    return {onEnd: (_: other) -> {
      // iterator@537
      var e = reg0.1.iterator();
      while (e.hasNext()) {
        e = e.next();
        switch (e.constructorIndex) {
          case 0:
            var effect = e.0;
          case 1:
            effect = e.0;
          case 2:
            var transition = e.0;
            // remove@74
        }
      }
    }, onStart: () -> {
    }, onTransition: map.<none>};
  }

  function blendEnvironments(e2: hrt.prefab.l3d.Environment, _: hrt.prefab.l3d.Environment): other {
    var envOriginParams.rotation = e1.rotation;
    var envOriginParams.power = e1.power;
    var envOriginParams.diffSize = e1.diffSize;
    var envOriginParams.specSize = e1.specSize;
    var envOriginParams.sampleBits = e1.sampleBits;
    var envOriginParams.ignoredSpecLevels = e1.ignoredSpecLevels;
    var envOriginParams.hdrMax = e1.hdrMax;
    var envTargetParams.rotation = e2.rotation;
    var envTargetParams.power = e2.power;
    var envTargetParams.diffSize = e2.diffSize;
    var envTargetParams.specSize = e2.specSize;
    var envTargetParams.sampleBits = e2.sampleBits;
    var envTargetParams.ignoredSpecLevels = e2.ignoredSpecLevels;
    var envTargetParams.hdrMax = e2.hdrMax;
    // closure : <none>@40366
    // closure capture
    <construct0>().0 = e1;
    // closure capture
    <construct0>().1 = envOriginParams.rotation;
    // closure capture
    <construct0>().2 = envOriginParams.power;
    // closure capture
    <construct0>().3 = envOriginParams.diffSize;
    // closure capture
    <construct0>().4 = envOriginParams.specSize;
    // closure capture
    <construct0>().5 = envOriginParams.sampleBits;
    // closure capture
    <construct0>().6 = envOriginParams.ignoredSpecLevels;
    // closure capture
    <construct0>().7 = envOriginParams.hdrMax;
    // closure capture
    <construct0>().8 = envTargetParams.rotation;
    // closure capture
    <construct0>().9 = envTargetParams.power;
    // closure capture
    <construct0>().10 = envTargetParams.diffSize;
    // closure capture
    <construct0>().11 = envTargetParams.specSize;
    // closure capture
    <construct0>().12 = envTargetParams.sampleBits;
    // closure capture
    <construct0>().13 = envTargetParams.ignoredSpecLevels;
    // closure capture
    <construct0>().14 = envTargetParams.hdrMax;
    // closure : <none>@40367
    // closure : <none>@40368
    return {onEnd: () -> {
    }, onStart: () -> {
    }, onTransition: (t: other, _: Float) -> {
      t.0.rotation = t.1 + reg1 * t.8 - t.1;
      t.0.power = t.2 + reg1 * t.9 - t.2;
      t.0.diffSize = t.3 + reg1 * t.10 - t.3;
      t.0.specSize = t.4 + reg1 * t.11 - t.4;
      t.0.sampleBits = t.5 + reg1 * t.12 - t.5;
      t.0.ignoredSpecLevels = t.6 + reg1 * t.13 - t.6;
      t.0.hdrMax = t.7 + reg1 * t.14 - t.7;
      // updateInstance@31796
      t.0.updateInstance(null);
    }};
  }

  function blendLights(l2: hrt.prefab.Light, _: hrt.prefab.Light): other {
    var initialL1Power = if (l1 != null) {
      l1.power;
    } else {
      null;
    };
    // alloc_array@333
    if (l2 != null) {
    }
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var initialL2Power = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = l2;
    // closure capture
    <construct0>().1 = initialL2Power;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@40369
    // closure capture
    <construct0>().0 = l1;
    // closure capture
    <construct0>().1 = l2;
    // closure capture
    <construct0>().2 = initialL1Power;
    // closure capture
    <construct0>().3 = initialL2Power;
    // closure : <none>@40370
    // closure : <none>@40371
    return {onEnd: () -> {
    }, onStart: (_: other) -> {
      if (reg0.0 != null) {
        // fromObject3D@14418
        // make@31651
        if (reg0.1.length <= 0) {
          // __expand@84
          reg0.1.__expand(0);
        }
        reg0.1.array[0] = reg0.0.power;
        reg0.0.power = 0;
        // updateInstance@31649
        reg0.0.updateInstance(null);
      }
    }, onTransition: (t: other, _: Float) -> {
      if (t.0 != null) {
      }
      if (t.1 == null) {
        t.0.power = t.2 * 1 - reg1;
        // updateInstance@31649
        t.0.updateInstance(null);
      } else {
        if (t.0 == null) {
        }
        if (t.1 != null) {
          if (t.3.length <= 0) {
          }
          t.1.power = t.3.array[0] * reg1;
          // updateInstance@31649
          t.1.updateInstance(null);
        } else {
          if (t.0 != null) {
            if (t.1 != null) {
              var outT = 1 - reg1;
              t.0.power = t.2 * outT;
              // updateInstance@31649
              t.0.updateInstance(null);
              if (t.3.length <= 0) {
              }
              t.1.power = t.3.array[0] * reg1;
              // updateInstance@31649
              t.1.updateInstance(null);
            }
          }
        }
      }
    }};
  }

  function blendTonemapping(t2: Dynamic, _: Dynamic): other {
    var toneMappingOrigin.a = t1["a"];
    var toneMappingOrigin.b = t1["b"];
    var toneMappingOrigin.c = t1["c"];
    var toneMappingOrigin.d = t1["d"];
    var toneMappingTarget.a = t2["a"];
    var toneMappingTarget.b = t2["b"];
    var toneMappingTarget.c = t2["c"];
    var toneMappingTarget.d = t2["d"];
    // closure : <none>@40372
    // closure capture
    <construct0>().0 = t1;
    // closure capture
    <construct0>().1 = toneMappingOrigin.a;
    // closure capture
    <construct0>().2 = toneMappingOrigin.b;
    // closure capture
    <construct0>().3 = toneMappingOrigin.c;
    // closure capture
    <construct0>().4 = toneMappingOrigin.d;
    // closure capture
    <construct0>().5 = toneMappingTarget.a;
    // closure capture
    <construct0>().6 = toneMappingTarget.b;
    // closure capture
    <construct0>().7 = toneMappingTarget.c;
    // closure capture
    <construct0>().8 = toneMappingTarget.d;
    // closure : <none>@40373
    // closure : <none>@40374
    return {onEnd: () -> {
    }, onStart: () -> {
    }, onTransition: (t: other, _: Float) -> {
      t.0["a"] = t.1 + reg1 * t.5 - t.1;
      t.0["b"] = t.2 + reg1 * t.6 - t.2;
      t.0["c"] = t.3 + reg1 * t.7 - t.3;
      t.0["d"] = t.4 + reg1 * t.8 - t.4;
    }};
  }

  function processAmbianceEffects() {
    if (this.ambiances.length == 0) {
      return;
    }
    var effects = this.s3d.renderer.effects;
    if (effects == null) {
      return;
    }
    // alloc_array@333
    // <none>@334
    var newEffects = <none>(alloc_array([missing expr], 0));
    // closure : <none>@40375
    var getOrSetCachedTransition = this.<none>;
    // resize@83
    this.usedTransitions.resize(0);
    // alloc_array@333
    // <none>@334
    var order = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var ignoredEffects = <none>(alloc_array([missing expr], 0));
    // clear@541
    this.stacks.clear();
    while (effects.length > 0) {
      if (effects.length <= 0) {
        var e = null;
      }
      e = effects.array[0];
      0++;
      // getClass@15771
      // getClassName@15770
      var cl = getClassName(getClass(e));
      // contains@73
      if (rfx.$AmbianceManager.IGNORES.contains(cl)) {
        // push@64
        // push@64
        continue;
      }
      // indexOf@75
      if (0 > order.indexOf(cl, null)) {
        // push@64
      }
      // get@532
      if (this.stacks.get(cl) == null) {
        // alloc_array@333
        // <none>@334
        // set@533
        this.stacks.set(cl, <none>(alloc_array([missing expr], 0)));
      }
      // get@532
      // push@64
    }
    while (this.ambiances.length > 0) {
      if (this.ambiances.length <= 0) {
        var a = null;
      }
      a = this.ambiances.array[0];
      0++;
      while (a.effects.length > 0) {
        if (a.effects.length <= 0) {
          e = null;
        }
        e = a.effects.array[0];
        0++;
        // getClass@15771
        // getClassName@15770
        cl = getClassName(getClass(e));
        // contains@73
        if (rfx.$AmbianceManager.IGNORES.contains(cl)) {
          // push@64
          // push@64
          continue;
        }
        // indexOf@75
        if (0 > order.indexOf(cl, null)) {
          // push@64
        }
        e = {effect: e, factor: a.name(this.s3d.camera.pos), priority: a.priority, toRemove: true};
        // get@532
        if (this.stacks.get(cl) == null) {
          // alloc_array@333
          // <none>@334
          // set@533
          this.stacks.set(cl, <none>(alloc_array([missing expr], 0)));
          // get@532
          // push@64
        }
        var inserted = false;
        // get@532
        while (this.stacks.get(cl).length > 0) {
          var idx = 0;
          idx++;
          // get@532
          if (this.stacks.get(cl).length <= idx) {
          }
          if (e.priority != this.stacks.get(cl).array[idx].priority) {
            if (e.priority > this.stacks.get(cl).array[idx].priority) {
            }
          }
          if (e.factor != this.stacks.get(cl).array[idx].factor) {
          }
          if (0 == -1) {
            // get@532
            // insert@72
            this.stacks.get(cl).insert(idx, e);
            inserted = true;
            break;
          }
        }
        if (!inserted) {
          // get@532
          // push@64
        }
      }
    }
    while (order.length > 0) {
      if (order.length <= 0) {
        cl = null;
      }
      cl = order.array[0];
      0++;
      // get@532
      var stack = this.stacks.get(cl);
      if (stack == null) {
        while (ignoredEffects.length > 0) {
          if (ignoredEffects.length <= 0) {
            e = null;
          }
          e = ignoredEffects.array[0];
          0++;
          // getClass@15771
          // getClassName@15770
          if (getClassName(getClass(e)) == cl) {
            // remove@74
            // push@64
          }
        }
        continue;
      }
      if (stack.length <= 0) {
      }
      if (stack.array[0].factor == 1) {
        if (stack.length <= 0) {
        }
        // push@64
        if (stack.length <= 0) {
        }
        if (stack.array[0].toRemove) {
          if (stack.length <= 0) {
          }
          // push@64
        }
        while (stack.length > 1) {
          idx = 1;
          idx++;
          if (stack.length <= idx) {
          }
          if (!stack.array[idx].toRemove) {
            if (stack.length <= idx) {
            }
            // push@64
          }
        }
        break;
      }
      if (stack.length == 1) {
        if (stack.length <= 0) {
        }
        if (stack.length <= 0) {
        }
        var newEffect = stack.array[0].effect.modulate(stack.array[0].factor);
        // push@64
        // push@64
        if (stack.length <= 0) {
        }
        if (!stack.array[0].toRemove) {
          if (stack.length <= 0) {
          }
          // push@64
        }
        break;
      }
      if (stack.length <= 0) {
        var e1 = null;
      }
      e1 = stack.array[0];
      if (stack.length <= 1) {
        var e2 = null;
      }
      e2 = stack.array[1];
      var transition = getOrSetCachedTransition(e2.effect, e1.effect);
      transition.setFactor(e1.factor);
      // push@64
      // push@64
      if (!e1.toRemove) {
        // push@64
      }
      if (!e2.toRemove) {
        // push@64
      }
      while (stack.length > 2) {
        idx = 2;
        idx++;
        if (stack.length <= idx) {
        }
        if (!stack.array[idx].toRemove) {
          if (stack.length <= idx) {
          }
          // push@64
        }
      }
    }
    // keys@536
    var k = this.cachedTransitions.keys();
    while (k.hasNext()) {
      k = k.next();
      // contains@73
      if (this.usedTransitions.contains(k)) {
        continue;
      }
      // get@532
      var cached = this.cachedTransitions.get(k);
      while (cached.length > 0) {
        // pop@63
        var t = cached.pop();
      }
      // remove@535
    }
    this.s3d.renderer.effects = newEffects;
  }

  function removeAmbianceEffects() {
    var effects = this.s3d.renderer.effects;
    while (this.toRemove.length > 0) {
      if (this.toRemove.length <= 0) {
        var e = null;
      }
      e = this.toRemove.array[0];
      0++;
      // remove@74
      if (e.dispose) {
      }
    }
    // resize@83
    this.toRemove.resize(0);
    while (this.toRestore.length > 0) {
      if (this.toRestore.length <= 0) {
        e = null;
      }
      e = this.toRestore.array[0];
      0++;
      // push@64
    }
    // resize@83
    this.toRestore.resize(0);
  }
}

class rfx.$AmbianceManager extends hl.Class {
  var IGNORES: hl.types.ArrayObj;

  dynamic function __constructor__(_: h3d.scene.Scene) {
    // alloc_array@333
    // <none>@334
    this.usedTransitions = <none>(alloc_array([missing expr], 0));
    this.cachedTransitions = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.toRestore = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.toRemove = <none>(alloc_array([missing expr], 0));
    this.stacks = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.ambiances = <none>(alloc_array([missing expr], 0));
    this.currentTransition = null;
    this.currentAmbianceObj = null;
    this.currentRenderProps = null;
    this.s3d = s3d;
  }
}

class rfx.$TransitionType extends hl.Enum {

  dynamic function ModulateOut(): other {
    return ModulateOut(reg0);
  }

  dynamic function ModulateIn(): other {
    return ModulateIn(reg0);
  }

  dynamic function Transition(): other {
    return Transition(reg0);
  }
}

static function <none>(_: rfx.AmbianceManager) {
  // syncAmbiance@13120
  reg0.syncAmbiance();
}

static function <none>(p: hrt.prefab.Light): Bool {
  if (p.enabled) {
    if (!p.editorOnly) {
    }
  }
  if (p.isMainLight) {
  }
  return false;
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

static function <none>(p: hrt.prefab.Light): Bool {
  if (p.enabled) {
    if (!p.editorOnly) {
    }
  }
  if (p.isMainLight) {
  }
  return false;
}

static function <none>(factor: hl.types.ArrayObj, _: Float) {
  while (factor.length > 0) {
    if (factor.length <= 0) {
      var t = null;
    }
    t = factor.array[0];
    0++;
    t.onTransition(reg1);
  }
}

static function <none>(_: other) {
  while (reg0.1.length > 0) {
    if (reg0.1.length <= 0) {
      var t = null;
    }
    t = reg0.1.array[0];
    0++;
    t.onEnd();
  }
  // applyAmbiance@13122
  reg0.2.applyAmbiance(reg0.0);
}

static function <none>() {}

static function <none>(t: haxe.ds.StringMap, _: Float) {
  var inT = reg1;
  var outT = 1 - inT;
  // iterator@537
  var e = t.iterator();
  while (e.hasNext()) {
    e = e.next();
    switch (e.constructorIndex) {
      case 0:
        var effect = e.0;
      case 1:
        effect = e.0;
      case 2:
        var transition = e.0;
        transition.setFactor(inT);
    }
  }
}

static function <none>(_: other) {
  // iterator@537
  var e = reg0.1.iterator();
  while (e.hasNext()) {
    e = e.next();
    switch (e.constructorIndex) {
      case 0:
        var effect = e.0;
      case 1:
        effect = e.0;
      case 2:
        var transition = e.0;
        // remove@74
    }
  }
}

static function <none>() {}

static function <none>(t: other, _: Float) {
  t.0.rotation = t.1 + reg1 * t.8 - t.1;
  t.0.power = t.2 + reg1 * t.9 - t.2;
  t.0.diffSize = t.3 + reg1 * t.10 - t.3;
  t.0.specSize = t.4 + reg1 * t.11 - t.4;
  t.0.sampleBits = t.5 + reg1 * t.12 - t.5;
  t.0.ignoredSpecLevels = t.6 + reg1 * t.13 - t.6;
  t.0.hdrMax = t.7 + reg1 * t.14 - t.7;
  // updateInstance@31796
  t.0.updateInstance(null);
}

static function <none>() {}

static function <none>(_: other) {
  if (reg0.0 != null) {
    // fromObject3D@14418
    // make@31651
    if (reg0.1.length <= 0) {
      // __expand@84
      reg0.1.__expand(0);
    }
    reg0.1.array[0] = reg0.0.power;
    reg0.0.power = 0;
    // updateInstance@31649
    reg0.0.updateInstance(null);
  }
}

static function <none>(t: other, _: Float) {
  if (t.0 != null) {
  }
  if (t.1 == null) {
    t.0.power = t.2 * 1 - reg1;
    // updateInstance@31649
    t.0.updateInstance(null);
  } else {
    if (t.0 == null) {
    }
    if (t.1 != null) {
      if (t.3.length <= 0) {
      }
      t.1.power = t.3.array[0] * reg1;
      // updateInstance@31649
      t.1.updateInstance(null);
    } else {
      if (t.0 != null) {
        if (t.1 != null) {
          var outT = 1 - reg1;
          t.0.power = t.2 * outT;
          // updateInstance@31649
          t.0.updateInstance(null);
          if (t.3.length <= 0) {
          }
          t.1.power = t.3.array[0] * reg1;
          // updateInstance@31649
          t.1.updateInstance(null);
        }
      }
    }
  }
}

static function <none>() {}

static function <none>() {}

static function <none>(t: other, _: Float) {
  t.0["a"] = t.1 + reg1 * t.5 - t.1;
  t.0["b"] = t.2 + reg1 * t.6 - t.2;
  t.0["c"] = t.3 + reg1 * t.7 - t.3;
  t.0["d"] = t.4 + reg1 * t.8 - t.4;
}

static function <none>() {}

static function <none>(e1: rfx.AmbianceManager, e2: other, _: other): other {
  // getClass@15771
  // getClassName@15770
  var cl = getClassName(getClass(e2));
  // indexOf@75
  if (0 > e1.usedTransitions.indexOf(cl, null)) {
    // push@64
  }
  // get@532
  var transitions = e1.cachedTransitions.get(cl);
  if (transitions != null) {
    while (transitions.length > 0) {
      if (transitions.length <= 0) {
        var t = null;
      }
      t = transitions.array[0];
      0++;
      if (t.e1 == e2) {
        if (t.e2 == reg2) {
          return t.t;
        }
      }
    }
  }
  t = e2.transition(e2, reg2);
  var cachedTransition = {e1: e2, e2: reg2, t: t};
  // get@532
  if (e1.cachedTransitions.get(cl) == null) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = cachedTransition;
    // <none>@334
    // set@533
    e1.cachedTransitions.set(cl, <none>(alloc_array([missing expr], 1)));
  } else {
    // get@532
    // push@64
  }
  return t;
}

