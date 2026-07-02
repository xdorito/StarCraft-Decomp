// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.rfx.$ChromaticAberrationShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.intensity__ = 0;
    this.softness__ = 0;
    this.radius__ = 0;
    this.opacity__ = 0;
    this.DEBUG__ = false;
    // __constructor__@6575
    __constructor__(this);
  }
}

class hrt.prefab.rfx.ChromaticAberration extends hrt.prefab.rfx.RendererFX {
  var DEBUG: Bool;
  var opacity: Float;
  var intensity: Float;
  var radius: Float;
  var softness: Float;
  var pass: h3d.pass.ScreenFx;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$ChromaticAberration.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 13)[0] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "DEBUG", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "opacity", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "radius", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[4] = {defaultValue: 0.2, hasSetter: false, meta: new dynobj@10325(), name: "softness", type: [unknown enum variant]};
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
      hrt.prefab.rfx.$ChromaticAberration.serializablePropsFields = <none>(alloc_array([missing expr], 13));
    }
    return hrt.prefab.rfx.$ChromaticAberration.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.rfx.ChromaticAberration, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.pass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.ChromaticAberrationShader@28165(), null);
    this.softness = 0.2;
    this.radius = 1;
    this.intensity = 1;
    this.opacity = 1;
    this.DEBUG = false;
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  function begin(step: h3d.scene.Renderer, _: other) {
    if (step == [unknown enum variant]) {
      r.passObjects("ChromaticAberration");
      // math_round@16697
      // math_round@16697
      // allocTarget@3741
      var ldrCopy = allocTarget(r.ctx.textures, "ldrCopy", math_round(r.ctx.renderResolutionWidth * 1), math_round(r.ctx.renderResolutionHeight * 1), true, null, null);
      // getCurrentTarget@2551
      // run@18504
      run(r.ctx.engine.getCurrentTarget(), ldrCopy, null, null, null, null, null);
      this.pass.shader.ldrCopy__ = ldrCopy;
      this.pass.shader.constModified = true;
      this.pass.shader.DEBUG__ = this.DEBUG;
      this.pass.shader.opacity__ = this.opacity;
      this.pass.shader.radius__ = this.radius;
      this.pass.shader.softness__ = this.softness;
      this.pass.shader.intensity__ = this.intensity * 0.01;
      // setBlendMode@3467
      this.pass.pass.setBlendMode([unknown enum variant]);
      // render@6564
      this.pass.render();
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@6433
    this.edit2(ctx);
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Aberration");
    element = new hide.kit.Range@16892(element, "intensity", 0, 3);
    element = new hide.kit.Range@16892("Intensity [%]");
    element.fieldName = "intensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@34043
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.intensity = temp.0.get_value();
    };
    // closure : <none>@34044
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Category@16470(__parent, null, "Vignetting");
    element = new hide.kit.Checkbox@16484(element, "DEBUG");
    // set_label@24711
    element.fieldName = "DEBUG";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34045
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.DEBUG = temp.1.get_value();
    };
    // closure : <none>@34046
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "opacity", 0, 1);
    element = new hide.kit.Range@16892("Opacity");
    element.fieldName = "opacity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34047
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.opacity = temp.1.get_value();
    };
    // closure : <none>@34048
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "radius", 0, 1);
    element = new hide.kit.Range@16892("Radius");
    element.fieldName = "radius";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34049
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.radius = temp.1.get_value();
    };
    // closure : <none>@34050
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "softness", 0, 1);
    element = new hide.kit.Range@16892("Softness");
    element.fieldName = "softness";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@34051
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.softness = temp.1.get_value();
    };
    // closure : <none>@34052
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
    if (obj["DEBUG"] != null) {
    }
    if (obj["DEBUG"]) {
    }
    this.DEBUG = false;
    if (obj["opacity"] != null) {
    }
    this.opacity = 1;
    if (obj["intensity"] != null) {
    }
    this.intensity = 1;
    if (obj["radius"] != null) {
    }
    this.radius = 1;
    if (obj["softness"] != null) {
    }
    this.softness = 0.2;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6436
    this.copyFromOther(obj);
    obj = obj;
    this.DEBUG = obj.DEBUG;
    this.opacity = obj.opacity;
    this.intensity = obj.intensity;
    this.radius = obj.radius;
    this.softness = obj.softness;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6437
    obj = this.copyToDynamic(obj);
    if (this.DEBUG != false) {
      obj["DEBUG"] = this.DEBUG;
    }
    if (this.opacity != 1) {
      obj["opacity"] = this.opacity;
    }
    if (this.intensity != 1) {
      obj["intensity"] = this.intensity;
    }
    if (this.radius != 1) {
      obj["radius"] = this.radius;
    }
    if (this.softness != 0.2) {
      obj["softness"] = this.softness;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6438
    this.postCloneInit();
    this.pass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.ChromaticAberrationShader@28165(), null);
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.intensity = temp.0.get_value();
}

static function <none>(_: hrt.prefab.rfx.ChromaticAberration): Float {
  return reg0.intensity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.DEBUG = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.ChromaticAberration): Bool {
  return reg0.DEBUG;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.opacity = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.ChromaticAberration): Float {
  return reg0.opacity;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.radius = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.ChromaticAberration): Float {
  return reg0.radius;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.softness = temp.1.get_value();
}

static function <none>(_: hrt.prefab.rfx.ChromaticAberration): Float {
  return reg0.softness;
}

