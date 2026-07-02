// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.rfx.$SharpenShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.resolution__ = new h3d.VectorImpl@664(0, 0, 0);
    this.intensity__ = 0;
    // __constructor__@6575
    __constructor__(this);
  }
}

class hrt.prefab.rfx.$Sharpen extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.sharpenPass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.SharpenShader@28672(), null);
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$Sharpen.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 9)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 9)[1] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 9)[2] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 9)[3] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[4] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 9)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$Sharpen.serializablePropsFields = <none>(alloc_array([missing expr], 9));
    }
    return hrt.prefab.rfx.$Sharpen.serializablePropsFields;
  }
}

class hrt.prefab.rfx.Sharpen extends hrt.prefab.rfx.RendererFX {
  var sharpenPass: h3d.pass.ScreenFx;
  var intensity: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.rfx.Sharpen, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.sharpenPass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.SharpenShader@28672(), null);
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$Sharpen.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 9)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 9)[1] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 9)[2] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 9)[3] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[4] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 9)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 9)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$Sharpen.serializablePropsFields = <none>(alloc_array([missing expr], 9));
    }
    return hrt.prefab.rfx.$Sharpen.serializablePropsFields;
  }

  function end(step: h3d.scene.Renderer, _: other) {
    if (step == [unknown enum variant]) {
      r.passObjects("Sharpen");
      // math_round@16697
      // math_round@16697
      // allocTarget@3741
      var sharpen = allocTarget(r.ctx.textures, "sharpen", math_round(r.ctx.renderResolutionWidth * 1), math_round(r.ctx.renderResolutionHeight * 1), true, [unknown enum variant], null);
      var ctx = r.ctx;
      // pushTarget@2552
      pushTarget(ctx.engine, sharpen, null, null, [unknown enum variant]);
      // get@3727
      this.sharpenPass.shader.source__ = ctx.globals.get("ldrMap");
      this.sharpenPass.shader.intensity__ = this.intensity;
      this.sharpenPass.shader.resolution__.x = ctx.renderResolutionWidth;
      this.sharpenPass.shader.resolution__.y = ctx.renderResolutionHeight;
      this.sharpenPass.shader.resolution__.z = 0;
      // render@6564
      this.sharpenPass.render();
      // popTarget@2556
      ctx.engine.popTarget();
      // set@3726
      ctx.globals.set("ldrMap", sharpen);
      // setTarget@4315
      r.setTarget(sharpen, null);
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var element = new hide.kit.Category@16470(ctx.root, null, "Sharpen");
    element = new hide.kit.Range@16892(element, "intensity", 0, 1);
    element = new hide.kit.Range@16892("Intensity");
    element.fieldName = "intensity";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@34768
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.intensity = temp.0.get_value();
    };
    // closure : <none>@34769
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
    if (obj["intensity"] != null) {
    }
    this.intensity = 0;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6436
    this.copyFromOther(obj);
    obj = obj;
    this.intensity = obj.intensity;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6437
    obj = this.copyToDynamic(obj);
    if (this.intensity != 0) {
      obj["intensity"] = this.intensity;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6438
    this.postCloneInit();
    this.sharpenPass = new h3d.pass.ScreenFx@972(new hrt.prefab.rfx.SharpenShader@28672(), null);
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.intensity = temp.0.get_value();
}

static function <none>(_: hrt.prefab.rfx.Sharpen): Float {
  return reg0.intensity;
}

