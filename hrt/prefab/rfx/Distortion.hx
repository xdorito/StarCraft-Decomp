// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.rfx.$DistortionTonemap extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.amount__ = 0;
    // __constructor__@3459
    __constructor__(this);
  }
}

class hrt.prefab.rfx.Distortion extends hrt.prefab.rfx.RendererFX {
  var tonemap: hrt.prefab.rfx.DistortionTonemap;
  var amount: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$Distortion.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 9)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "amount", type: [unknown enum variant]};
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
      hrt.prefab.rfx.$Distortion.serializablePropsFields = <none>(alloc_array([missing expr], 9));
    }
    return hrt.prefab.rfx.$Distortion.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.rfx.Distortion, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.amount = 1;
    this.tonemap = new hrt.prefab.rfx.DistortionTonemap@28377();
    // __constructor__@6440
    __constructor__(this, parent, contextShared);
  }

  function end(step: h3d.scene.Renderer, _: other) {
    if (step == [unknown enum variant]) {
      r.passObjects("Distortion");
      // math_round@16697
      // math_round@16697
      // allocTarget@3741
      var distortionMap = allocTarget(r.ctx.textures, "distortion", math_round(r.ctx.renderResolutionWidth * 1), math_round(r.ctx.renderResolutionHeight * 1), true, [unknown enum variant], null);
      // set@3726
      r.ctx.globals.set("distortion", distortionMap);
      // pushTarget@2552
      pushTarget(r.ctx.engine, distortionMap, null, null, null);
      // clear@2560
      r.ctx.engine.clear(0, null, null);
      r.ctx("distortion");
      // popTarget@2556
      r.ctx.engine.popTarget();
      this.tonemap.amount__ = this.amount;
      this.tonemap.distortionMap__ = distortionMap;
      r.allPasses(this.tonemap);
    }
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
    this.amount = 1;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6436
    this.copyFromOther(obj);
    obj = obj;
    this.amount = obj.amount;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6437
    obj = this.copyToDynamic(obj);
    if (this.amount != 1) {
      obj["amount"] = this.amount;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6438
    this.postCloneInit();
    this.tonemap = new hrt.prefab.rfx.DistortionTonemap@28377();
  }
}

