// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.rfx.$DualFilterDown extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.halfPixel__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@6575
    __constructor__(this);
  }
}

class hrt.prefab.rfx.$DualFilterUp extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.halfPixel__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@6575
    __constructor__(this);
  }
}

class hrt.prefab.rfx.TemporalBloom extends hrt.prefab.rfx.RendererFX {
  var size: Float;
  var downScaleCount: Int;
  var threshold: Float;
  var intensity: Float;
  var maxValue: Float;
  var useTemporalFilter: Bool;
  var temporalStrength: Float;
  var thresholdPass: h3d.pass.ScreenFx;
  var downScale: h3d.pass.ScreenFx;
  var upScale: h3d.pass.ScreenFx;
  var prevResult: h3d.mat.Texture;
  var prevCamMat: h3d.MatrixImpl;
  var tonemap: hrt.prefab.rfx.BloomTonemap;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$TemporalBloom.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 15)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "downScaleCount", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "threshold", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "maxValue", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[5] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "useTemporalFilter", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "temporalStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 15)[7] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 15)[8] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 15)[9] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 15)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 15)[14] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$TemporalBloom.serializablePropsFields = <none>(alloc_array([missing expr], 15));
    }
    return hrt.prefab.rfx.$TemporalBloom.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.rfx.TemporalBloom, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.tonemap = new hrt.prefab.rfx.BloomTonemap@15539();
    this.upScale = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.DualFilterUp@28709(), null);
    this.downScale = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.DualFilterDown@28698(), null);
    this.thresholdPass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.Threshold@28720(), null);
    this.useTemporalFilter = true;
    this.intensity = 1;
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, shared);
    this.size = 0.5;
    this.downScaleCount = 5;
    this.threshold = 0.5;
    this.maxValue = 100;
  }

  function end(step: h3d.scene.Renderer, _: other) {
    if (step == [unknown enum variant]) {
      r.passObjects("TBloom");
      var ctx = r.ctx;
      // math_round@16697
      // math_round@16697
      // allocTarget@3741
      var source = allocTarget(r.ctx.textures, "source", math_round(r.ctx.renderResolutionWidth * this.size), math_round(r.ctx.renderResolutionHeight * this.size), false, [unknown enum variant], null);
      // pushTarget@2552
      pushTarget(ctx.engine, source, null, null, null);
      // get@3727
      this.thresholdPass.shader.hdr__ = ctx.globals.get("hdrMap");
      this.thresholdPass.shader.threshold__ = this.threshold;
      this.thresholdPass.shader.intensity__ = this.intensity;
      this.thresholdPass.shader.maxIntensity__ = this.maxValue;
      if (this.useTemporalFilter) {
        if (this.prevCamMat == null) {
          this.prevCamMat = new h3d.MatrixImpl@649();
          // load@4183
          this.prevCamMat.load(ctx.camera.m);
        }
        this.thresholdPass.shader.constModified = true;
        this.thresholdPass.shader.USE_TEMPORAL_FILTER__ = true;
        // math_round@16697
        // math_round@16697
        // allocTarget@3741
        this.prevResult = allocTarget(r.ctx.textures, "pr", math_round(r.ctx.renderResolutionWidth * this.size), math_round(r.ctx.renderResolutionHeight * this.size), false, [unknown enum variant], null);
        if (this.prevResult.flags && 256 == 0) {
          // clear@2612
          this.prevResult.clear(0, null, null);
          this.prevResult.flags = this.prevResult.flags || 256;
        }
        this.thresholdPass.shader.prev__ = this.prevResult;
        // load@4183
        this.thresholdPass.shader.prevCamMat__.load(this.prevCamMat);
        // getInverseViewProj@4113
        // load@4183
        this.thresholdPass.shader.cameraInverseViewProj__.load(ctx.camera.getInverseViewProj());
        this.thresholdPass.shader.strength__ = this.temporalStrength;
        // render@6564
        this.thresholdPass.render();
        // popTarget@2556
        ctx.engine.popTarget();
        // run@18504
        run(source, this.prevResult, null, null, null, null, null);
        // load@4183
        this.prevCamMat.load(ctx.camera.m);
      } else {
        this.thresholdPass.shader.constModified = true;
        this.thresholdPass.shader.USE_TEMPORAL_FILTER__ = false;
        // render@6564
        this.thresholdPass.render();
        // popTarget@2556
        ctx.engine.popTarget();
      }
      var curSize = this.size;
      var curTarget = source;
      while (this.downScaleCount > 0) {
        var i = 0;
        i++;
        curSize = curSize * 0.5;
        var prevTarget = curTarget;
        // itos@24
        // __alloc__@16
        // __add__@21
        // math_round@16697
        // math_round@16697
        // allocTarget@3741
        curTarget = allocTarget(r.ctx.textures, "dso_" + i, math_round(r.ctx.renderResolutionWidth * curSize), math_round(r.ctx.renderResolutionHeight * curSize), false, [unknown enum variant], null);
        // pushTarget@2552
        pushTarget(ctx.engine, curTarget, null, null, null);
        this.downScale.shader.source__ = prevTarget;
        this.downScale.shader.halfPixel__.x = 1 / prevTarget.width;
        this.downScale.shader.halfPixel__.y = 1 / prevTarget.height;
        this.downScale.shader.halfPixel__.z = 0;
        // render@6564
        this.downScale.render();
        // popTarget@2556
        ctx.engine.popTarget();
      }
      while (this.downScaleCount > 0) {
        i = 0;
        i++;
        curSize = curSize * 2;
        prevTarget = curTarget;
        // itos@24
        // __alloc__@16
        // __add__@21
        // math_round@16697
        // math_round@16697
        // allocTarget@3741
        curTarget = allocTarget(r.ctx.textures, "uso_" + i, math_round(r.ctx.renderResolutionWidth * curSize), math_round(r.ctx.renderResolutionHeight * curSize), false, [unknown enum variant], null);
        // pushTarget@2552
        pushTarget(ctx.engine, curTarget, null, null, null);
        this.upScale.shader.source__ = prevTarget;
        this.upScale.shader.halfPixel__.x = 1 / prevTarget.width;
        this.upScale.shader.halfPixel__.y = 1 / prevTarget.height;
        this.upScale.shader.halfPixel__.z = 0;
        // render@6564
        this.upScale.render();
        // popTarget@2556
        ctx.engine.popTarget();
      }
      this.tonemap.bloomTexture__ = curTarget;
      r.allPasses(this.tonemap);
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@6433
    this.edit2(ctx);
    var temporalFiltering = null;
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Bloom");
    element = new hide.kit.Range@16892(element, "threshold", 0, 1);
    element = new hide.kit.Range@16892("Threshold");
    element.fieldName = "threshold";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@34816
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.threshold = temp.0.get_value();
    };
    // closure : <none>@34817
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "intensity", 0, 1);
    element = new hide.kit.Range@16892("Intensity");
    element.fieldName = "intensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34818
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.intensity = temp.1.get_value();
    };
    // closure : <none>@34819
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "maxValue", 0, 100);
    element = new hide.kit.Range@16892("Max");
    element.fieldName = "maxValue";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34820
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.maxValue = temp.1.get_value();
    };
    // closure : <none>@34821
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "size", 0.1, 1);
    element = new hide.kit.Range@16892("Texture Size");
    element.fieldName = "size";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34822
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.size = temp.1.get_value();
    };
    // closure : <none>@34823
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "downScaleCount", 1, 5);
    element = new hide.kit.Range@16892("Down Scale Count");
    element.int = true;
    element.fieldName = "downScaleCount";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34824
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.downScaleCount = temp.1.get_value();
    };
    // closure : <none>@34825
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    temporalFiltering = new hide.kit.Category@16470(__parent, "temporalFiltering", "Temporal Filtering");
    element = new hide.kit.Checkbox@16484(temporalFiltering, "useTemporalFilter");
    // set_label@24711
    element.fieldName = "useTemporalFilter";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34826
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.useTemporalFilter = temp.1.get_value();
    };
    // closure : <none>@34827
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(temporalFiltering, "temporalStrength", 0, 1);
    element = new hide.kit.Range@16892("Strength");
    element.fieldName = "temporalStrength";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34828
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.temporalStrength = temp.1.get_value();
    };
    // closure : <none>@34829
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
    if (obj["size"] != null) {
    }
    this.size = 0;
    if (obj["downScaleCount"] != null) {
    }
    this.downScaleCount = 0;
    if (obj["threshold"] != null) {
    }
    this.threshold = 0;
    if (obj["intensity"] != null) {
    }
    this.intensity = 1;
    if (obj["maxValue"] != null) {
    }
    this.maxValue = 0;
    if (obj["useTemporalFilter"] != null) {
    }
    this.useTemporalFilter = true;
    if (obj["temporalStrength"] != null) {
    }
    this.temporalStrength = 0;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6436
    this.copyFromOther(obj);
    obj = obj;
    this.size = obj.size;
    this.downScaleCount = obj.downScaleCount;
    this.threshold = obj.threshold;
    this.intensity = obj.intensity;
    this.maxValue = obj.maxValue;
    this.useTemporalFilter = obj.useTemporalFilter;
    this.temporalStrength = obj.temporalStrength;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6437
    obj = this.copyToDynamic(obj);
    if (this.size != 0) {
      obj["size"] = this.size;
    }
    if (this.downScaleCount != 0) {
      obj["downScaleCount"] = this.downScaleCount;
    }
    if (this.threshold != 0) {
      obj["threshold"] = this.threshold;
    }
    if (this.intensity != 1) {
      obj["intensity"] = this.intensity;
    }
    if (this.maxValue != 0) {
      obj["maxValue"] = this.maxValue;
    }
    if (this.useTemporalFilter != true) {
      obj["useTemporalFilter"] = this.useTemporalFilter;
    }
    if (this.temporalStrength != 0) {
      obj["temporalStrength"] = this.temporalStrength;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6438
    this.postCloneInit();
    this.thresholdPass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.Threshold@28720(), null);
    this.downScale = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.DualFilterDown@28698(), null);
    this.upScale = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.DualFilterUp@28709(), null);
    this.tonemap = new hrt.prefab.rfx.BloomTonemap@15539();
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.threshold = temp.0.get_value();
}

static function <none>(_: hrt.prefab.rfx.TemporalBloom): Float {
  return reg0.threshold;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.intensity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.TemporalBloom): Float {
  return reg0.intensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.maxValue = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.TemporalBloom): Float {
  return reg0.maxValue;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.size = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.TemporalBloom): Float {
  return reg0.size;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.downScaleCount = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.TemporalBloom): Int {
  return reg0.downScaleCount;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.useTemporalFilter = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.TemporalBloom): Bool {
  return reg0.useTemporalFilter;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.temporalStrength = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.TemporalBloom): Float {
  return reg0.temporalStrength;
}

