// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.rfx.KuwaharaFilter extends hrt.prefab.rfx.RendererFX {
  var radius: Int;
  var startDist: Float;
  var endDist: Float;
  var startOpacity: Float;
  var endOpacity: Float;
  var pass: h3d.pass.ScreenFx;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$KuwaharaFilter.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 13)[0] = {defaultValue: 4, hasSetter: false, meta: new dynobj@10325(), name: "radius", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "startDist", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[2] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "endDist", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "startOpacity", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "endOpacity", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[5] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 13)[6] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 13)[7] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[8] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[10] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 13)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 13)[12] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$KuwaharaFilter.serializablePropsFields = <none>(alloc_array([missing expr], 13));
    }
    return hrt.prefab.rfx.$KuwaharaFilter.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.rfx.KuwaharaFilter, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.pass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.KuwaharaShader@28484(), null);
    this.endOpacity = 1;
    this.startOpacity = 0;
    this.endDist = 100;
    this.startDist = 0;
    this.radius = 4;
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  function getInput(_: h3d.scene.Renderer): h3d.mat.Texture {
    // math_round@16697
    // math_round@16697
    // allocTarget@3741
    var ldrCopy = allocTarget(r.ctx.textures, "ldrCopy", math_round(r.ctx.renderResolutionWidth * 1), math_round(r.ctx.renderResolutionHeight * 1), true, null, null);
    // getCurrentTarget@2551
    // run@18504
    run(r.ctx.engine.getCurrentTarget(), ldrCopy, null, null, null, null, null);
    return ldrCopy;
  }

  function execute(_: h3d.scene.Renderer) {
    r.passObjects("Kuwahara");
    r.ctx.engine.driver.<field47>("Kuwahara");
    // getInput@34508
    var input = this.getInput(r);
    this.pass.shader.texture__ = input;
    this.pass.shader.scaledRadius__ = this.radius * input.width / 1920;
    this.pass.shader.constModified = true;
    if (this.pass.shader.scaledRadius__ == 2) {
    }
    this.pass.shader.FETCH_OPTIM_2x2__ = false;
    this.pass.shader.startOpacity__ = this.startOpacity;
    this.pass.shader.endOpacity__ = this.endOpacity;
    this.pass.shader.startDist__ = this.startDist;
    this.pass.shader.endDist__ = this.endDist;
    // setBlendMode@3467
    this.pass.pass.setBlendMode([unknown enum variant]);
    // render@6564
    this.pass.render();
    r.ctx.engine.driver.<field48>();
  }

  function begin(step: h3d.scene.Renderer, _: other) {
    if (step == [unknown enum variant]) {
      // execute@34509
      this.execute(r);
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@6433
    this.edit2(ctx);
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Filter");
    element = new hide.kit.Slider@16839(element, "radius");
    element.min = 1;
    // syncValueUI@25244
    element.syncValueUI();
    // set_label@24711
    element.int = true;
    element.fieldName = "radius";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@34517
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.radius = temp.0.get_value();
    };
    // closure : <none>@34518
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Fade");
    element = new hide.kit.Slider@16839(element, "startDist");
    element.min = 0;
    // syncValueUI@25244
    element.syncValueUI();
    // set_label@24711
    element.fieldName = "startDist";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34519
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.startDist = temp.1.get_value();
    };
    // closure : <none>@34520
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "endDist");
    element.min = 0;
    // syncValueUI@25244
    element.syncValueUI();
    // set_label@24711
    element.fieldName = "endDist";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34521
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.endDist = temp.1.get_value();
    };
    // closure : <none>@34522
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "startOpacity", 0, 1);
    element = new hide.kit.Range@16892("Start Opacity");
    element.fieldName = "startOpacity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34523
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.startOpacity = temp.1.get_value();
    };
    // closure : <none>@34524
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "endOpacity", 0, 1);
    element = new hide.kit.Range@16892("End Opacity");
    element.fieldName = "endOpacity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34525
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.endOpacity = temp.1.get_value();
    };
    // closure : <none>@34526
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
    if (obj["radius"] != null) {
    }
    this.radius = 4;
    if (obj["startDist"] != null) {
    }
    this.startDist = 0;
    if (obj["endDist"] != null) {
    }
    this.endDist = 100;
    if (obj["startOpacity"] != null) {
    }
    this.startOpacity = 0;
    if (obj["endOpacity"] != null) {
    }
    this.endOpacity = 1;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6436
    this.copyFromOther(obj);
    obj = obj;
    this.radius = obj.radius;
    this.startDist = obj.startDist;
    this.endDist = obj.endDist;
    this.startOpacity = obj.startOpacity;
    this.endOpacity = obj.endOpacity;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6437
    obj = this.copyToDynamic(obj);
    if (this.radius != 4) {
      obj["radius"] = this.radius;
    }
    if (this.startDist != 0) {
      obj["startDist"] = this.startDist;
    }
    if (this.endDist != 100) {
      obj["endDist"] = this.endDist;
    }
    if (this.startOpacity != 0) {
      obj["startOpacity"] = this.startOpacity;
    }
    if (this.endOpacity != 1) {
      obj["endOpacity"] = this.endOpacity;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6438
    this.postCloneInit();
    this.pass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.KuwaharaShader@28484(), null);
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.radius = temp.0.get_value();
}

static function <none>(_: hrt.prefab.rfx.KuwaharaFilter): Int {
  return reg0.radius;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.startDist = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.KuwaharaFilter): Float {
  return reg0.startDist;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.endDist = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.KuwaharaFilter): Float {
  return reg0.endDist;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.startOpacity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.KuwaharaFilter): Float {
  return reg0.startOpacity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.endOpacity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.KuwaharaFilter): Float {
  return reg0.endOpacity;
}

