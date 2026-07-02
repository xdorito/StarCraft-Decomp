// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.rfx.$TemporalFiltering extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.prevMatJittered = new h3d.MatrixImpl@649();
    this.curMatNoJitter = new h3d.MatrixImpl@649();
    this.pass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.TemporalFilteringShader@28753(), null);
    this.frustumJitter = new hrt.prefab.rfx.FrustumJitter@28399();
    this.keepSkyAlpha = false;
    this.keepAlpha = false;
    this.renderMode = "AfterTonemapping";
    this.jitterScale = 0.5;
    this.jitterPattern = "Halton_2_3_x8";
    this.velocity = true;
    this.catmullRom = true;
    this.varianceClipping = true;
    this.amount = 0.85;
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$TemporalFiltering.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 17)[0] = {defaultValue: 0.85, hasSetter: false, meta: new dynobj@10325(), name: "amount", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[1] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "varianceClipping", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[2] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "catmullRom", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "velocity", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "jitterPattern", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[5] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "jitterScale", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[6] = {defaultValue: "AfterTonemapping", hasSetter: false, meta: new dynobj@10325(), name: "renderMode", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "keepAlpha", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "keepSkyAlpha", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 17)[10] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 17)[11] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 17)[16] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$TemporalFiltering.serializablePropsFields = <none>(alloc_array([missing expr], 17));
    }
    return hrt.prefab.rfx.$TemporalFiltering.serializablePropsFields;
  }
}

class hrt.prefab.rfx.TemporalFiltering extends hrt.prefab.rfx.RendererFX {
  var amount: Float;
  var varianceClipping: Bool;
  var catmullRom: Bool;
  var velocity: Bool;
  var jitterPattern: <none>;
  var jitterScale: Float;
  var renderMode: <none>;
  var keepAlpha: Bool;
  var keepSkyAlpha: Bool;
  var frustumJitter: hrt.prefab.rfx.FrustumJitter;
  var pass: h3d.pass.ScreenFx;
  var curMatNoJitter: h3d.MatrixImpl;
  var prevMatJittered: h3d.MatrixImpl;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.rfx.TemporalFiltering, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.prevMatJittered = new h3d.MatrixImpl@649();
    this.curMatNoJitter = new h3d.MatrixImpl@649();
    this.pass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.TemporalFilteringShader@28753(), null);
    this.frustumJitter = new hrt.prefab.rfx.FrustumJitter@28399();
    this.keepSkyAlpha = false;
    this.keepAlpha = false;
    this.renderMode = "AfterTonemapping";
    this.jitterScale = 0.5;
    this.jitterPattern = "Halton_2_3_x8";
    this.velocity = true;
    this.catmullRom = true;
    this.varianceClipping = true;
    this.amount = 0.85;
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$TemporalFiltering.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 17)[0] = {defaultValue: 0.85, hasSetter: false, meta: new dynobj@10325(), name: "amount", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[1] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "varianceClipping", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[2] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "catmullRom", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "velocity", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "jitterPattern", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[5] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "jitterScale", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[6] = {defaultValue: "AfterTonemapping", hasSetter: false, meta: new dynobj@10325(), name: "renderMode", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "keepAlpha", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "keepSkyAlpha", type: [unknown enum variant]};
      alloc_array([missing expr], 17)[9] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 17)[10] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 17)[11] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 17)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 17)[16] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$TemporalFiltering.serializablePropsFields = <none>(alloc_array([missing expr], 17));
    }
    return hrt.prefab.rfx.$TemporalFiltering.serializablePropsFields;
  }

  function start(_: h3d.scene.Renderer) {
    r.ctx.computeVelocity = this.velocity;
  }

  function begin(step: h3d.scene.Renderer, _: other) {
    if (step == [unknown enum variant]) {
      var ctx = r.ctx;
      var s = this.pass.shader;
      this.frustumJitter.curPattern = this.jitterPattern;
      this.frustumJitter.patternScale = this.jitterScale;
      // update@34298
      this.frustumJitter.update();
      var prevJitterOffsetX = -this.frustumJitter.prevSample.x / ctx.renderResolutionWidth;
      var prevJitterOffsetY = this.frustumJitter.prevSample.y / ctx.renderResolutionHeight;
      var jitterOffsetX = -this.frustumJitter.curSample.x / ctx.renderResolutionWidth;
      var jitterOffsetY = this.frustumJitter.curSample.y / ctx.renderResolutionHeight;
      // load@4183
      this.curMatNoJitter.load(ctx.camera.m);
      ctx.camera.jitterOffsetX = jitterOffsetX;
      ctx.camera.jitterOffsetY = jitterOffsetY;
      // update@4123
      ctx.camera.update();
      // get@2580
      ctx.globals.map.get(ctx.cameraJitterOffsets_id).x = jitterOffsetX;
      ctx.globals.map.get(ctx.cameraJitterOffsets_id).y = jitterOffsetY;
      ctx.globals.map.get(ctx.cameraJitterOffsets_id).z = prevJitterOffsetX;
      ctx.globals.map.get(ctx.cameraJitterOffsets_id).w = prevJitterOffsetY;
      // initInverse@4176
      s.cameraInverseViewProj__.initInverse(this.curMatNoJitter);
      // get@2580
      // load@4183
      r.ctx.globals.map.get(r.ctx.cameraPreviousViewProj_id).load(this.prevMatJittered);
    }
  }

  function end(step: h3d.scene.Renderer, _: other) {
    var ctx = r.ctx;
    if (step == [unknown enum variant]) {
    }
    if (this.renderMode != "AfterTonemapping") {
    }
    if (step == [unknown enum variant]) {
      if (this.renderMode == "BeforeTonemapping") {
        r.passObjects("TemporalFiltering");
        // getCurrentTarget@2551
        var output = ctx.engine.getCurrentTarget();
        // get@3727
        var depthMap = ctx.globals.get("depthMap");
        // math_round@16697
        // math_round@16697
        // allocTarget@3741
        var prevFrame = allocTarget(r.ctx.textures, "prevFrame", math_round(r.ctx.renderResolutionWidth * 1), math_round(r.ctx.renderResolutionHeight * 1), false, output.format, null);
        if (prevFrame.flags && 256 == 0) {
          prevFrame.flags = prevFrame.flags || 256;
          // run@18504
          run(output, prevFrame, null, null, null, null, null);
          return;
        }
        // math_round@16697
        // math_round@16697
        // allocTarget@3741
        var curFrame = allocTarget(r.ctx.textures, "curFrame", math_round(r.ctx.renderResolutionWidth * 1), math_round(r.ctx.renderResolutionHeight * 1), false, output.format, null);
        // run@18504
        run(output, curFrame, null, null, null, null, null);
        var s = this.pass.shader;
        s.curFrame__ = curFrame;
        // set_filter@2623
        s.prevFrame__ = prevFrame;
        // set_filter@2623
        s.amount__ = this.amount;
        s.constModified = true;
        if (depthMap["packed"] != null) {
        }
        if (depthMap["packed"] == true) {
        }
        s.PACKED_DEPTH__ = false;
        if (s.PACKED_DEPTH__) {
          s.depthTexture__ = depthMap["texture"];
        } else {
          s.constModified = true;
          s.depthChannel__ = depthMap["texture"];
          s.constModified = true;
          if (depthMap["channel"] == null) {
          }
          s.depthChannelChannel__ = depthMap["channel"];
        }
        s.constModified = true;
        s.VARIANCE_CLIPPING__ = this.varianceClipping;
        s.constModified = true;
        s.CATMULL_ROM__ = this.catmullRom;
        s.constModified = true;
        s.VARIANCE_CLIPPING__ = this.varianceClipping;
        // check@14
        var pbrRenderer = if (h3d.scene.pbr.$Renderer.check(r)) {
          r;
        } else {
          null;
        };
        if (this.velocity) {
        }
        var useVelocity = if (pbrRenderer != null) {
          true;
        } else {
          false;
        };
        if (useVelocity) {
          // get@3727
          s.velocityBuffer__ = ctx.globals.get("velocity");
          // set_filter@2623
        }
        s.constModified = true;
        s.VELOCITY__ = useVelocity;
        s.constModified = true;
        s.KEEP_ALPHA__ = this.keepAlpha;
        s.constModified = true;
        s.KEEP_SKY_ALPHA__ = this.keepSkyAlpha;
        // setTarget@4315
        r.setTarget(output, [unknown enum variant]);
        // render@6564
        this.pass.render();
        // run@18504
        run(output, prevFrame, null, null, null, null, null);
        // load@4183
        s.prevCamMat__.load(this.curMatNoJitter);
        ctx.camera.jitterOffsetX = 0;
        ctx.camera.jitterOffsetY = 0;
        // load@4183
        this.prevMatJittered.load(r.ctx.camera.m);
        // update@4123
        r.ctx.camera.update();
      }
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Rendering");
    element = new hide.kit.Range@16892(element, "amount", 0, 1);
    element = new hide.kit.Range@16892("Amount");
    element.fieldName = "amount";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@34877
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.amount = temp.0.get_value();
    };
    // closure : <none>@34878
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "varianceClipping");
    // set_label@24711
    element.fieldName = "varianceClipping";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34879
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.varianceClipping = temp.1.get_value();
    };
    // closure : <none>@34880
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "catmullRom");
    // set_label@24711
    element.fieldName = "catmullRom";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34881
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.catmullRom = temp.1.get_value();
    };
    // closure : <none>@34882
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "velocity");
    // set_label@24711
    element.fieldName = "velocity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34883
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.velocity = temp.1.get_value();
    };
    // closure : <none>@34884
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    new dynobj@10325()["value"] = "BeforeTonemapping";
    new dynobj@10325()["label"] = "Before Tonemapping";
    [missing expr][0] = new dynobj@10325();
    [missing expr][1] = {label: "After Tonemapping", value: "AfterTonemapping"};
    element = new hide.kit.Select@16446(element, "renderMode", [missing expr]);
    // set_label@24711
    element.fieldName = "renderMode";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34885
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.renderMode = temp.1.get_value();
    };
    // closure : <none>@34886
    element.getFieldValue = this.<none>;
    element = new hide.kit.Checkbox@16484(element, "keepAlpha");
    // set_label@24711
    element.fieldName = "keepAlpha";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34887
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.keepAlpha = temp.1.get_value();
    };
    // closure : <none>@34888
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "keepSkyAlpha");
    // set_label@24711
    element.fieldName = "keepSkyAlpha";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34889
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.keepSkyAlpha = temp.1.get_value();
    };
    // closure : <none>@34890
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Jitter");
    new dynobj@10325()["value"] = "Still";
    new dynobj@10325()["label"] = "Still";
    [missing expr][0] = new dynobj@10325();
    [missing expr][1] = {label: "Uniform2", value: "Uniform2"};
    [missing expr][2] = {label: "Uniform4", value: "Uniform4"};
    [missing expr][3] = {label: "Uniform4 Helix", value: "Uniform4_Helix"};
    [missing expr][4] = {label: "SkewButterfly", value: "SkewButterfly"};
    [missing expr][5] = {label: "Rotated4 Helix", value: "Rotated4_Helix"};
    [missing expr][6] = {label: "Rotated4 Helix2", value: "Rotated4_Helix2"};
    [missing expr][7] = {label: "Poisson10", value: "Poisson10"};
    [missing expr][8] = {label: "Pentagram", value: "Pentagram"};
    [missing expr][9] = {label: "Halton_2_3_x8", value: "Halton_2_3_x8"};
    [missing expr][10] = {label: "Halton_2_3_x16", value: "Halton_2_3_x16"};
    [missing expr][11] = {label: "Halton_2_3_x32", value: "Halton_2_3_x32"};
    [missing expr][12] = {label: "Halton_2_3_x256", value: "Halton_2_3_x256"};
    [missing expr][13] = {label: "MotionPerp2", value: "MotionPerp2"};
    [missing expr][14] = {label: "MotionVPerp2", value: "MotionVPerp2"};
    element = new hide.kit.Select@16446(element, "jitterPattern", [missing expr]);
    // set_label@24711
    if (element.entries == null) {
      // alloc_array@333
      alloc_array([missing expr], 17)[0] = {label: "Still", value: "Still"};
      alloc_array([missing expr], 17)[1] = {label: "Uniform 2", value: "Uniform2"};
      alloc_array([missing expr], 17)[2] = {label: "Uniform 4", value: "Uniform4"};
      alloc_array([missing expr], 17)[3] = {label: "Uniform 4_Helix", value: "Uniform4_Helix"};
      alloc_array([missing expr], 17)[4] = {label: "Uniform 4_Double Helix", value: "Uniform4_DoubleHelix"};
      alloc_array([missing expr], 17)[5] = {label: "Skew Butterfly", value: "SkewButterfly"};
      alloc_array([missing expr], 17)[6] = {label: "Rotated 4", value: "Rotated4"};
      alloc_array([missing expr], 17)[7] = {label: "Rotated 4_Helix", value: "Rotated4_Helix"};
      alloc_array([missing expr], 17)[8] = {label: "Rotated 4_Helix 2", value: "Rotated4_Helix2"};
      alloc_array([missing expr], 17)[9] = {label: "Poisson 10", value: "Poisson10"};
      alloc_array([missing expr], 17)[10] = {label: "Pentagram", value: "Pentagram"};
      alloc_array([missing expr], 17)[11] = {label: "Halton _2_3_x 8", value: "Halton_2_3_x8"};
      alloc_array([missing expr], 17)[12] = {label: "Halton _2_3_x 16", value: "Halton_2_3_x16"};
      alloc_array([missing expr], 17)[13] = {label: "Halton _2_3_x 32", value: "Halton_2_3_x32"};
      alloc_array([missing expr], 17)[14] = {label: "Halton _2_3_x 256", value: "Halton_2_3_x256"};
      alloc_array([missing expr], 17)[15] = {label: "Motion Perp 2", value: "MotionPerp2"};
      alloc_array([missing expr], 17)[16] = {label: "Motion VPerp 2", value: "MotionVPerp2"};
      // <none>@334
      // setEntries@24759
      element.setEntries(<none>(alloc_array([missing expr], 17)));
    }
    element.fieldName = "jitterPattern";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34891
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.jitterPattern = temp.1.get_value();
    };
    // closure : <none>@34892
    element.getFieldValue = this.<none>;
    element = new hide.kit.Range@16892(element, "jitterScale", 0, 2);
    element = new hide.kit.Range@16892("Scale");
    element.fieldName = "jitterScale";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34893
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.jitterScale = temp.1.get_value();
    };
    // closure : <none>@34894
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
    // __makeInternal@6430
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@6435
    this.copyFromDynamic(obj);
    if (obj["amount"] != null) {
    }
    this.amount = 0.85;
    if (obj["varianceClipping"] != null) {
    }
    this.varianceClipping = true;
    if (obj["catmullRom"] != null) {
    }
    this.catmullRom = true;
    if (obj["velocity"] != null) {
    }
    this.velocity = true;
    if (obj["jitterPattern"] != null) {
    }
    this.jitterPattern = "Halton_2_3_x8";
    if (obj["jitterScale"] != null) {
    }
    this.jitterScale = 0.5;
    if (obj["renderMode"] != null) {
    }
    this.renderMode = "AfterTonemapping";
    if (obj["keepAlpha"] != null) {
    }
    if (obj["keepAlpha"]) {
    }
    this.keepAlpha = false;
    if (obj["keepSkyAlpha"] != null) {
    }
    if (obj["keepSkyAlpha"]) {
    }
    this.keepSkyAlpha = false;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6436
    this.copyFromOther(obj);
    obj = obj;
    this.amount = obj.amount;
    this.varianceClipping = obj.varianceClipping;
    this.catmullRom = obj.catmullRom;
    this.velocity = obj.velocity;
    this.jitterPattern = obj.jitterPattern;
    this.jitterScale = obj.jitterScale;
    this.renderMode = obj.renderMode;
    this.keepAlpha = obj.keepAlpha;
    this.keepSkyAlpha = obj.keepSkyAlpha;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6437
    obj = this.copyToDynamic(obj);
    if (this.amount != 0.85) {
      obj["amount"] = this.amount;
    }
    if (this.varianceClipping != true) {
      obj["varianceClipping"] = this.varianceClipping;
    }
    if (this.catmullRom != true) {
      obj["catmullRom"] = this.catmullRom;
    }
    if (this.velocity != true) {
      obj["velocity"] = this.velocity;
    }
    if (this.jitterPattern != "Halton_2_3_x8") {
      obj["jitterPattern"] = this.jitterPattern;
    }
    if (this.jitterScale != 0.5) {
      obj["jitterScale"] = this.jitterScale;
    }
    if (this.renderMode != "AfterTonemapping") {
      obj["renderMode"] = this.renderMode;
    }
    if (this.keepAlpha != false) {
      obj["keepAlpha"] = this.keepAlpha;
    }
    if (this.keepSkyAlpha != false) {
      obj["keepSkyAlpha"] = this.keepSkyAlpha;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6438
    this.postCloneInit();
    this.frustumJitter = new hrt.prefab.rfx.FrustumJitter@28399();
    this.pass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.TemporalFilteringShader@28753(), null);
    this.curMatNoJitter = new h3d.MatrixImpl@649();
    this.prevMatJittered = new h3d.MatrixImpl@649();
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.amount = temp.0.get_value();
}

static function <none>(_: hrt.prefab.rfx.TemporalFiltering): Float {
  return reg0.amount;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.varianceClipping = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.TemporalFiltering): Bool {
  return reg0.varianceClipping;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.catmullRom = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.TemporalFiltering): Bool {
  return reg0.catmullRom;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.velocity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.TemporalFiltering): Bool {
  return reg0.velocity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.renderMode = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.TemporalFiltering): <none> {
  return reg0.renderMode;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.keepAlpha = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.TemporalFiltering): Bool {
  return reg0.keepAlpha;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.keepSkyAlpha = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.TemporalFiltering): Bool {
  return reg0.keepSkyAlpha;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.jitterPattern = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.TemporalFiltering): <none> {
  return reg0.jitterPattern;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.jitterScale = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.TemporalFiltering): Float {
  return reg0.jitterScale;
}

