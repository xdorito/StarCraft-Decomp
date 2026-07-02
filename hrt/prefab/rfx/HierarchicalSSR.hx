// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.rfx.$HierarchicalSSR extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.debugIteration = 0;
    this.debugRoughnessFactor = 1;
    this.debugEnabled = false;
    this.marginSize = 0.1;
    this.distancePowerBias = 1;
    this.distanceBias = 0;
    this.depthTolerance = 0.5;
    this.fadeOutExponent = 2;
    this.fadeInExponent = 0.2;
    this.stepCount = 64;
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$HierarchicalSSR.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: 64, hasSetter: false, meta: new dynobj@10325(), name: "stepCount", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[1] = {defaultValue: 0.2, hasSetter: false, meta: new dynobj@10325(), name: "fadeInExponent", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[2] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "fadeOutExponent", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[3] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "depthTolerance", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "distanceBias", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "distancePowerBias", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "marginSize", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugEnabled", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "debugRoughnessFactor", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "debugIteration", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 18)[11] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 18)[12] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 18)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$HierarchicalSSR.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return hrt.prefab.rfx.$HierarchicalSSR.serializablePropsFields;
  }
}

class hrt.prefab.rfx.HierarchicalSSR extends hrt.prefab.rfx.RendererFX {
  var stepCount: Int;
  var fadeInExponent: Float;
  var fadeOutExponent: Float;
  var depthTolerance: Float;
  var distanceBias: Float;
  var distancePowerBias: Float;
  var marginSize: Float;
  var debugEnabled: Bool;
  var debugRoughnessFactor: Float;
  var debugIteration: Int;
  var ssrResolve: h3d.pass.ScreenFx;
  var ssrFilter: h3d.pass.ScreenFx;
  var ssrShader: h3d.shader.pbr.SSR;
  var copyPass: h3d.pass.Copy;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.rfx.HierarchicalSSR, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.debugIteration = 0;
    this.debugRoughnessFactor = 1;
    this.debugEnabled = false;
    this.marginSize = 0.1;
    this.distancePowerBias = 1;
    this.distanceBias = 0;
    this.depthTolerance = 0.5;
    this.fadeOutExponent = 2;
    this.fadeInExponent = 0.2;
    this.stepCount = 64;
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$HierarchicalSSR.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: 64, hasSetter: false, meta: new dynobj@10325(), name: "stepCount", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[1] = {defaultValue: 0.2, hasSetter: false, meta: new dynobj@10325(), name: "fadeInExponent", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[2] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "fadeOutExponent", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[3] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "depthTolerance", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "distanceBias", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "distancePowerBias", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 0.1, hasSetter: false, meta: new dynobj@10325(), name: "marginSize", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "debugEnabled", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "debugRoughnessFactor", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "debugIteration", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 18)[11] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 18)[12] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 18)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$HierarchicalSSR.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return hrt.prefab.rfx.$HierarchicalSSR.serializablePropsFields;
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, shared);
    this.ssrResolve = new h3d.pass.ScreenFx@972(new h3d.shader.pbr.SSRResolve@24457(), null);
    this.ssrFilter = new h3d.pass.ScreenFx@972(new h3d.shader.pbr.SSRFilter@24466(), null);
    this.ssrFilter.shader.invSize__ = new h3d.VectorImpl@664(0, 0, 0);
    this.ssrShader = new h3d.shader.pbr.SSR@24479();
    this.ssrShader.screenSize__ = new h3d.VectorImpl@664(0, 0, 0);
    this.copyPass = new h3d.pass.Copy@16510();
  }

  function execute(step: h3d.scene.pbr.Renderer, _: other) {
    if (!this.enabled) {
      return;
    }
    var ctx = r.ctx;
    r.passObjects("SSR");
    var hdr = r.textures.hdr;
    var normal = r.textures.normal;
    var roughness = r.textures.pbr;
    var hzbMax = ctx.camera.reverseDepth;
    // updateHZB@14477
    r.updateHZB(hzbMax);
    var hzb = ctx.hzb;
    var width = hdr.width;
    var height = hdr.height;
    // math_round@16697
    // math_round@16697
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = [unknown enum variant];
    alloc_array([missing expr], 3)[1] = [unknown enum variant];
    alloc_array([missing expr], 3)[2] = [unknown enum variant];
    // <none>@334
    // allocTarget@3741
    var ssrTarget = allocTarget(r.ctx.textures, "SSR", math_round(r.ctx.renderResolutionWidth * 1), math_round(r.ctx.renderResolutionHeight * 1), false, [unknown enum variant], <none>(alloc_array([missing expr], 3)));
    // math_round@16697
    // math_round@16697
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = [unknown enum variant];
    alloc_array([missing expr], 3)[1] = [unknown enum variant];
    alloc_array([missing expr], 3)[2] = [unknown enum variant];
    // <none>@334
    // allocTarget@3741
    var ssrTargetCopy = allocTarget(r.ctx.textures, "SSRCopy", math_round(r.ctx.renderResolutionWidth * 1), math_round(r.ctx.renderResolutionHeight * 1), false, [unknown enum variant], <none>(alloc_array([missing expr], 3)));
    // math_round@16697
    // math_round@16697
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = [unknown enum variant];
    alloc_array([missing expr], 3)[1] = [unknown enum variant];
    alloc_array([missing expr], 3)[2] = [unknown enum variant];
    // <none>@334
    // allocTarget@3741
    var ssrMipLevels = allocTarget(r.ctx.textures, "SSRMipLevels", math_round(r.ctx.renderResolutionWidth * 1), math_round(r.ctx.renderResolutionHeight * 1), false, [unknown enum variant], <none>(alloc_array([missing expr], 3)));
    var ssrDebug = null;
    // set_filter@2623
    // set_mipMap@2622
    this.ssrShader.constModified = true;
    this.ssrShader.DEBUG__ = this.debugEnabled;
    if (this.debugEnabled) {
      // math_round@16697
      // math_round@16697
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = [unknown enum variant];
      // <none>@334
      // allocTarget@3741
      ssrDebug = allocTarget(r.ctx.textures, "SSRDebug", math_round(r.ctx.renderResolutionWidth * 1), math_round(r.ctx.renderResolutionHeight * 1), false, [unknown enum variant], <none>(alloc_array([missing expr], 1)));
      // clear@2612
      ssrDebug.clear(0, 0, null);
      var window = getInstance();
      // get_mouseX@2971
      this.ssrShader.debugPixelX__ = window.get_mouseX();
      // get_mouseY@2972
      this.ssrShader.debugPixelY__ = window.get_mouseY();
      this.ssrShader.debugIteration__ = this.debugIteration;
      this.ssrShader.debugRoughnessFactor__ = this.debugRoughnessFactor;
      this.ssrShader.debugSSR__ = ssrDebug;
    }
    this.ssrShader.hdrMap__ = hdr;
    this.ssrShader.depthMap__ = hzb;
    this.ssrShader.normalMap__ = normal;
    this.ssrShader.roughnessMap__ = roughness;
    this.ssrShader.outputColor__ = ssrTarget;
    this.ssrShader.outputMipLevel__ = ssrMipLevels;
    this.ssrShader.screenSize__.x = width;
    this.ssrShader.screenSize__.y = height;
    this.ssrShader.screenSize__.z = 0;
    // get_mipLevels@2595
    this.ssrShader.mipMaps__ = hzb.get_mipLevels();
    this.ssrShader.stepCount__ = this.stepCount;
    this.ssrShader.fadeInExponent__ = this.fadeInExponent;
    this.ssrShader.fadeOutExponent__ = this.fadeOutExponent;
    this.ssrShader.depthTolerance__ = this.depthTolerance;
    this.ssrShader.distanceBias__ = this.distanceBias;
    this.ssrShader.distancePowerBias__ = this.distancePowerBias;
    this.ssrShader.marginSize__ = this.marginSize;
    this.ssrShader.constModified = true;
    if (ctx.camera.orthoBounds != null) {
    }
    this.ssrShader.ORTHOGONAL__ = false;
    // computeDispatch@4037
    computeDispatch(ctx, this.ssrShader, width + 8 - 1 / 8, height + 8 - 1 / 8, null, null);
    this.copyPass.shader.texture__ = ssrTarget;
    // pushTarget@2552
    pushTarget(ctx.engine, ssrTargetCopy, null, null, null);
    // render@6564
    this.copyPass.render();
    // popTarget@2556
    ctx.engine.popTarget();
    var curWidth = width;
    var curHeight = height;
    // get_mipLevels@2595
    var mipLevels = ssrTarget.get_mipLevels();
    while (mipLevels > 1) {
      var lvl = 1;
      lvl++;
      if (lvl && 1 == 0) {
        var source = ssrTargetCopy;
      }
      source = ssrTarget;
      if (lvl && 1 == 0) {
        var target = source;
      }
      target = source;
      this.ssrFilter.shader.ssrColor__ = source;
      this.ssrFilter.shader.invSize__.x = 1 / curWidth;
      this.ssrFilter.shader.invSize__.y = 1 / curHeight;
      this.ssrFilter.shader.invSize__.z = 0;
      this.ssrFilter.shader.mipLevel__ = lvl;
      if (source.flags && 512 != 0) {
        source.flags = source.flags || 65536;
      }
      // set___startingMip@2626
      // pushTarget@2552
      pushTarget(ctx.engine, target, 0, lvl, null);
      // render@6564
      this.ssrFilter.render();
      // popTarget@2556
      ctx.engine.popTarget();
      if (target == target) {
        if (target.flags && 512 != 0) {
          target.flags = target.flags || 65536;
        }
        // set___startingMip@2626
        // run@18504
        run(target, target, [unknown enum variant], null, 0, reg61, null);
      }
      if (target.flags && 512 != 0) {
        target.flags = target.flags || 65536;
      }
      // set___startingMip@2626
      // pushTarget@2552
      pushTarget(ctx.engine, target, 0, reg61, null);
      // render@6564
      this.copyPass.render();
      // popTarget@2556
      ctx.engine.popTarget();
      curWidth = curWidth >> 1;
      curHeight = curHeight >> 1;
    }
    if (target.flags && 512 != 0) {
      target.flags = target.flags || 65536;
    }
    // set___startingMip@2626
    if (target.flags && 512 != 0) {
      target.flags = target.flags || 65536;
    }
    // set___startingMip@2626
    this.ssrResolve.shader.ssrMipLevel__ = ssrMipLevels;
    this.ssrResolve.shader.ssrColor__ = target;
    // setBlendMode@3467
    this.ssrResolve.pass.setBlendMode([unknown enum variant]);
    // pushTarget@2552
    pushTarget(ctx.engine, hdr, null, null, null);
    // render@6564
    this.ssrResolve.render();
    // popTarget@2556
    ctx.engine.popTarget();
    if (this.debugEnabled) {
      // run@18504
      run(ssrDebug, hdr, [unknown enum variant], null, null, null, null);
    }
  }

  function end(step: h3d.scene.Renderer, _: other) {
    // check@14
    r = if (h3d.scene.pbr.$Renderer.check(r)) {
      r;
    } else {
      null;
    };
    if (step == [unknown enum variant]) {
      if (r != null) {
        // execute@34458
        this.execute(r, step);
      }
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "SSR");
    element = new hide.kit.Range@16892(element, "stepCount", 1, 64);
    element = new hide.kit.Range@16892("Step Count");
    element.int = true;
    element.fieldName = "stepCount";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@34466
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.stepCount = temp.0.get_value();
    };
    // closure : <none>@34467
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "fadeInExponent");
    element.min = 0;
    // syncValueUI@25244
    element.syncValueUI();
    // set_label@24711
    element.fieldName = "fadeInExponent";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34468
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.fadeInExponent = temp.1.get_value();
    };
    // closure : <none>@34469
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "fadeOutExponent");
    element.min = 0;
    // syncValueUI@25244
    element.syncValueUI();
    // set_label@24711
    element.fieldName = "fadeOutExponent";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34470
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.fadeOutExponent = temp.1.get_value();
    };
    // closure : <none>@34471
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "depthTolerance");
    element.min = 0;
    // syncValueUI@25244
    element.syncValueUI();
    // set_label@24711
    element.fieldName = "depthTolerance";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34472
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.depthTolerance = temp.1.get_value();
    };
    // closure : <none>@34473
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "distanceBias");
    element.min = 0;
    // syncValueUI@25244
    element.syncValueUI();
    // set_label@24711
    element.fieldName = "distanceBias";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34474
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.distanceBias = temp.1.get_value();
    };
    // closure : <none>@34475
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "distancePowerBias");
    element.min = 0;
    // syncValueUI@25244
    element.syncValueUI();
    // set_label@24711
    element.fieldName = "distancePowerBias";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34476
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.distancePowerBias = temp.1.get_value();
    };
    // closure : <none>@34477
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "marginSize", 0, 1);
    element = new hide.kit.Range@16892("Margin Size");
    element.fieldName = "marginSize";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34478
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.marginSize = temp.1.get_value();
    };
    // closure : <none>@34479
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Debug");
    element = new hide.kit.Checkbox@16484(element, "debugEnabled");
    // set_label@24711
    element.fieldName = "debugEnabled";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34480
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.debugEnabled = temp.1.get_value();
    };
    // closure : <none>@34481
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "debugRoughnessFactor", 0, 1);
    element = new hide.kit.Range@16892("Roughness factor");
    element.fieldName = "debugRoughnessFactor";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34482
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.debugRoughnessFactor = temp.1.get_value();
    };
    // closure : <none>@34483
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "debugIteration");
    element.int = true;
    // set_label@24711
    element.int = true;
    element.fieldName = "debugIteration";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34484
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.debugIteration = temp.1.get_value();
    };
    // closure : <none>@34485
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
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
    // __makeInternal@6430
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@6435
    this.copyFromDynamic(obj);
    if (obj["stepCount"] != null) {
    }
    this.stepCount = 64;
    if (obj["fadeInExponent"] != null) {
    }
    this.fadeInExponent = 0.2;
    if (obj["fadeOutExponent"] != null) {
    }
    this.fadeOutExponent = 2;
    if (obj["depthTolerance"] != null) {
    }
    this.depthTolerance = 0.5;
    if (obj["distanceBias"] != null) {
    }
    this.distanceBias = 0;
    if (obj["distancePowerBias"] != null) {
    }
    this.distancePowerBias = 1;
    if (obj["marginSize"] != null) {
    }
    this.marginSize = 0.1;
    if (obj["debugEnabled"] != null) {
    }
    if (obj["debugEnabled"]) {
    }
    this.debugEnabled = false;
    if (obj["debugRoughnessFactor"] != null) {
    }
    this.debugRoughnessFactor = 1;
    if (obj["debugIteration"] != null) {
    }
    this.debugIteration = 0;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6436
    this.copyFromOther(obj);
    obj = obj;
    this.stepCount = obj.stepCount;
    this.fadeInExponent = obj.fadeInExponent;
    this.fadeOutExponent = obj.fadeOutExponent;
    this.depthTolerance = obj.depthTolerance;
    this.distanceBias = obj.distanceBias;
    this.distancePowerBias = obj.distancePowerBias;
    this.marginSize = obj.marginSize;
    this.debugEnabled = obj.debugEnabled;
    this.debugRoughnessFactor = obj.debugRoughnessFactor;
    this.debugIteration = obj.debugIteration;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6437
    obj = this.copyToDynamic(obj);
    if (this.stepCount != 64) {
      obj["stepCount"] = this.stepCount;
    }
    if (this.fadeInExponent != 0.2) {
      obj["fadeInExponent"] = this.fadeInExponent;
    }
    if (this.fadeOutExponent != 2) {
      obj["fadeOutExponent"] = this.fadeOutExponent;
    }
    if (this.depthTolerance != 0.5) {
      obj["depthTolerance"] = this.depthTolerance;
    }
    if (this.distanceBias != 0) {
      obj["distanceBias"] = this.distanceBias;
    }
    if (this.distancePowerBias != 1) {
      obj["distancePowerBias"] = this.distancePowerBias;
    }
    if (this.marginSize != 0.1) {
      obj["marginSize"] = this.marginSize;
    }
    if (this.debugEnabled != false) {
      obj["debugEnabled"] = this.debugEnabled;
    }
    if (this.debugRoughnessFactor != 1) {
      obj["debugRoughnessFactor"] = this.debugRoughnessFactor;
    }
    if (this.debugIteration != 0) {
      obj["debugIteration"] = this.debugIteration;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6438
    this.postCloneInit();
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.stepCount = temp.0.get_value();
}

static function <none>(_: hrt.prefab.rfx.HierarchicalSSR): Int {
  return reg0.stepCount;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fadeInExponent = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.HierarchicalSSR): Float {
  return reg0.fadeInExponent;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.fadeOutExponent = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.HierarchicalSSR): Float {
  return reg0.fadeOutExponent;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.depthTolerance = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.HierarchicalSSR): Float {
  return reg0.depthTolerance;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.distanceBias = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.HierarchicalSSR): Float {
  return reg0.distanceBias;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.distancePowerBias = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.HierarchicalSSR): Float {
  return reg0.distancePowerBias;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.marginSize = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.HierarchicalSSR): Float {
  return reg0.marginSize;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.debugEnabled = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.HierarchicalSSR): Bool {
  return reg0.debugEnabled;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.debugRoughnessFactor = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.HierarchicalSSR): Float {
  return reg0.debugRoughnessFactor;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.debugIteration = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.HierarchicalSSR): Int {
  return reg0.debugIteration;
}

