// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.rfx.$DistanceBlurShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.affectSky__ = false;
    this.DEBUG__ = false;
    this.farEndIntensity__ = 0;
    this.farStartIntensity__ = 0;
    this.farEndDistance__ = 0;
    this.farStartDistance__ = 0;
    this.nearEndIntensity__ = 0;
    this.nearStartIntensity__ = 0;
    this.nearEndDistance__ = 0;
    this.nearStartDistance__ = 0;
    // __constructor__@28951
    __constructor__(this);
  }
}

class hrt.prefab.rfx.$DistanceBlur extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.farEndIntensity = 1;
    this.nearStartIntensity = 1;
    this.lbrBlur = new h3d.pass.Blur@1219(null, null, null, null);
    this.blurPass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.DistanceBlurShader@28345(), null);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$DistanceBlur.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 19)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "nearStartDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "nearEndDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "nearStartIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "nearEndIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "farStartDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "farEndDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "farStartIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "farEndIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "showDebug", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blurTextureSize", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blurRange", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[11] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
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
      hrt.prefab.rfx.$DistanceBlur.serializablePropsFields = <none>(alloc_array([missing expr], 19));
    }
    return hrt.prefab.rfx.$DistanceBlur.serializablePropsFields;
  }
}

class hrt.prefab.rfx.DistanceBlur extends hrt.prefab.rfx.RendererFX {
  var blurPass: h3d.pass.ScreenFx;
  var lbrBlur: h3d.pass.Blur;
  var nearStartDistance: Float;
  var nearEndDistance: Float;
  var nearStartIntensity: Float;
  var nearEndIntensity: Float;
  var farStartDistance: Float;
  var farEndDistance: Float;
  var farStartIntensity: Float;
  var farEndIntensity: Float;
  var showDebug: Bool;
  var blurTextureSize: Float;
  var blurRange: Int;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.rfx.DistanceBlur, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.farEndIntensity = 1;
    this.nearStartIntensity = 1;
    this.lbrBlur = new h3d.pass.Blur@1219(null, null, null, null);
    this.blurPass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.DistanceBlurShader@28345(), null);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$DistanceBlur.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 19)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "nearStartDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "nearEndDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "nearStartIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "nearEndIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "farStartDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "farEndDistance", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "farStartIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "farEndIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "showDebug", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blurTextureSize", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blurRange", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[11] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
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
      hrt.prefab.rfx.$DistanceBlur.serializablePropsFields = <none>(alloc_array([missing expr], 19));
    }
    return hrt.prefab.rfx.$DistanceBlur.serializablePropsFields;
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, shared);
    this.nearEndDistance = 10;
    this.farStartDistance = 100;
    this.farEndDistance = 500;
    this.blurTextureSize = 0.5;
    this.blurRange = 6;
    // setBlendMode@3467
    this.blurPass.pass.setBlendMode([unknown enum variant]);
  }

  function end(step: h3d.scene.Renderer, _: other) {
    if (!this.enabled) {
      return;
    }
    if (step == [unknown enum variant]) {
      var ctx = r.ctx;
      this.blurPass.shader.nearStartDistance__ = this.nearStartDistance;
      this.blurPass.shader.nearEndDistance__ = this.nearEndDistance;
      this.blurPass.shader.nearStartIntensity__ = this.nearStartIntensity;
      this.blurPass.shader.nearEndIntensity__ = this.nearEndIntensity;
      this.blurPass.shader.farStartDistance__ = this.farStartDistance;
      this.blurPass.shader.farEndDistance__ = this.farEndDistance;
      this.blurPass.shader.farStartIntensity__ = this.farStartIntensity;
      this.blurPass.shader.farEndIntensity__ = this.farEndIntensity;
      this.blurPass.shader.constModified = true;
      this.blurPass.shader.DEBUG__ = false;
      // get@3727
      var ldr = ctx.globals.get("ldrMap");
      // math_round@16697
      // math_round@16697
      // allocTarget@3741
      var lbrBlurred = allocTarget(r.ctx.textures, "ldrBlurred", math_round(r.ctx.renderResolutionWidth * this.blurTextureSize), math_round(r.ctx.renderResolutionHeight * this.blurTextureSize), false, [unknown enum variant], null);
      // copy@4314
      r.copy(ldr, lbrBlurred, null);
      // set_radius@9328
      // apply@9335
      this.lbrBlur.apply(ctx, lbrBlurred, null);
      this.blurPass.shader.blurredTexture__ = lbrBlurred;
      // render@6564
      this.blurPass.render();
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Near Blur");
    element = new hide.kit.Range@16892(element, "nearStartDistance", 0, 20);
    element = new hide.kit.Range@16892("Start Distance");
    element.fieldName = "nearStartDistance";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@34254
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.nearStartDistance = temp.0.get_value();
    };
    // closure : <none>@34255
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "nearEndDistance", 0, 20);
    element = new hide.kit.Range@16892("End Distance");
    element.fieldName = "nearEndDistance";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34256
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.nearEndDistance = temp.1.get_value();
    };
    // closure : <none>@34257
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "nearStartIntensity", 0, 1);
    element = new hide.kit.Range@16892("Start Opacity");
    element.fieldName = "nearStartIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34258
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.nearStartIntensity = temp.1.get_value();
    };
    // closure : <none>@34259
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "nearEndIntensity", 0, 1);
    element = new hide.kit.Range@16892("End Opacity");
    element.fieldName = "nearEndIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34260
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.nearEndIntensity = temp.1.get_value();
    };
    // closure : <none>@34261
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Far Blur");
    element = new hide.kit.Range@16892(element, "farStartDistance", 0, 50);
    element = new hide.kit.Range@16892("Start Distance");
    element.fieldName = "farStartDistance";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34262
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.farStartDistance = temp.1.get_value();
    };
    // closure : <none>@34263
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "farEndDistance", 0, 50);
    element = new hide.kit.Range@16892("End Distance");
    element.fieldName = "farEndDistance";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34264
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.farEndDistance = temp.1.get_value();
    };
    // closure : <none>@34265
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "farStartIntensity", 0, 1);
    element = new hide.kit.Range@16892("Start Opacity");
    element.fieldName = "farStartIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34266
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.farStartIntensity = temp.1.get_value();
    };
    // closure : <none>@34267
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "farEndIntensity", 0, 1);
    element = new hide.kit.Range@16892("End Opacity");
    element.fieldName = "farEndIntensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34268
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.farEndIntensity = temp.1.get_value();
    };
    // closure : <none>@34269
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Blur");
    element = new hide.kit.Range@16892(element, "blurTextureSize", 0, 1);
    element = new hide.kit.Range@16892("Texture Size");
    element.fieldName = "blurTextureSize";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34270
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.blurTextureSize = temp.1.get_value();
    };
    // closure : <none>@34271
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "blurRange", 0, 20);
    element = new hide.kit.Range@16892("Range");
    element.int = true;
    element.fieldName = "blurRange";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34272
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.blurRange = temp.1.get_value();
    };
    // closure : <none>@34273
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Debug");
    element = new hide.kit.Checkbox@16484(element, "showDebug");
    // set_label@24711
    element.fieldName = "showDebug";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34274
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.showDebug = temp.1.get_value();
    };
    // closure : <none>@34275
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    var _ = true;
    // edit2@6433
    this.edit2(ctx);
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
    if (obj["nearStartDistance"] != null) {
    }
    this.nearStartDistance = 0;
    if (obj["nearEndDistance"] != null) {
    }
    this.nearEndDistance = 0;
    if (obj["nearStartIntensity"] != null) {
    }
    this.nearStartIntensity = 1;
    if (obj["nearEndIntensity"] != null) {
    }
    this.nearEndIntensity = 0;
    if (obj["farStartDistance"] != null) {
    }
    this.farStartDistance = 0;
    if (obj["farEndDistance"] != null) {
    }
    this.farEndDistance = 0;
    if (obj["farStartIntensity"] != null) {
    }
    this.farStartIntensity = 0;
    if (obj["farEndIntensity"] != null) {
    }
    this.farEndIntensity = 1;
    if (obj["showDebug"] != null) {
    }
    if (obj["showDebug"]) {
    }
    this.showDebug = false;
    if (obj["blurTextureSize"] != null) {
    }
    this.blurTextureSize = 0;
    if (obj["blurRange"] != null) {
    }
    this.blurRange = 0;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6436
    this.copyFromOther(obj);
    obj = obj;
    this.nearStartDistance = obj.nearStartDistance;
    this.nearEndDistance = obj.nearEndDistance;
    this.nearStartIntensity = obj.nearStartIntensity;
    this.nearEndIntensity = obj.nearEndIntensity;
    this.farStartDistance = obj.farStartDistance;
    this.farEndDistance = obj.farEndDistance;
    this.farStartIntensity = obj.farStartIntensity;
    this.farEndIntensity = obj.farEndIntensity;
    this.showDebug = obj.showDebug;
    this.blurTextureSize = obj.blurTextureSize;
    this.blurRange = obj.blurRange;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6437
    obj = this.copyToDynamic(obj);
    if (this.nearStartDistance != 0) {
      obj["nearStartDistance"] = this.nearStartDistance;
    }
    if (this.nearEndDistance != 0) {
      obj["nearEndDistance"] = this.nearEndDistance;
    }
    if (this.nearStartIntensity != 1) {
      obj["nearStartIntensity"] = this.nearStartIntensity;
    }
    if (this.nearEndIntensity != 0) {
      obj["nearEndIntensity"] = this.nearEndIntensity;
    }
    if (this.farStartDistance != 0) {
      obj["farStartDistance"] = this.farStartDistance;
    }
    if (this.farEndDistance != 0) {
      obj["farEndDistance"] = this.farEndDistance;
    }
    if (this.farStartIntensity != 0) {
      obj["farStartIntensity"] = this.farStartIntensity;
    }
    if (this.farEndIntensity != 1) {
      obj["farEndIntensity"] = this.farEndIntensity;
    }
    if (this.showDebug != false) {
      obj["showDebug"] = this.showDebug;
    }
    if (this.blurTextureSize != 0) {
      obj["blurTextureSize"] = this.blurTextureSize;
    }
    if (this.blurRange != 0) {
      obj["blurRange"] = this.blurRange;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6438
    this.postCloneInit();
    this.blurPass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.DistanceBlurShader@28345(), null);
    this.lbrBlur = new h3d.pass.Blur@1219(null, null, null, null);
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.nearStartDistance = temp.0.get_value();
}

static function <none>(_: hrt.prefab.rfx.DistanceBlur): Float {
  return reg0.nearStartDistance;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.nearEndDistance = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.DistanceBlur): Float {
  return reg0.nearEndDistance;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.nearStartIntensity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.DistanceBlur): Float {
  return reg0.nearStartIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.nearEndIntensity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.DistanceBlur): Float {
  return reg0.nearEndIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.farStartDistance = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.DistanceBlur): Float {
  return reg0.farStartDistance;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.farEndDistance = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.DistanceBlur): Float {
  return reg0.farEndDistance;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.farStartIntensity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.DistanceBlur): Float {
  return reg0.farStartIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.farEndIntensity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.DistanceBlur): Float {
  return reg0.farEndIntensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blurTextureSize = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.DistanceBlur): Float {
  return reg0.blurTextureSize;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.blurRange = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.DistanceBlur): Int {
  return reg0.blurRange;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.showDebug = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.DistanceBlur): Bool {
  return reg0.showDebug;
}

