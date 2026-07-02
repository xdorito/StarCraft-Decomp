// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.rfx.$Outline extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.outlineBlur = new h3d.pass.Blur@1219(4, null, null, null);
    this.outlineShader = new h3d.pass.ScreenFx@972(new hide.ScreenOutline@24835(), null);
    this.outlineColor = 16777215;
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$Outline.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 8)[0] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 8)[1] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 8)[2] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 8)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$Outline.serializablePropsFields = <none>(alloc_array([missing expr], 8));
    }
    return hrt.prefab.rfx.$Outline.serializablePropsFields;
  }
}

class hrt.prefab.rfx.Outline extends hrt.prefab.rfx.RendererFX {
  var outlineColor: Int;
  var outlineShader: h3d.pass.ScreenFx;
  var outlineBlur: h3d.pass.Blur;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.rfx.Outline, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.outlineBlur = new h3d.pass.Blur@1219(4, null, null, null);
    this.outlineShader = new h3d.pass.ScreenFx@972(new hide.ScreenOutline@24835(), null);
    this.outlineColor = 16777215;
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.rfx.$Outline.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 8)[0] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 8)[1] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 8)[2] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 8)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 8)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.rfx.$Outline.serializablePropsFields = <none>(alloc_array([missing expr], 8));
    }
    return hrt.prefab.rfx.$Outline.serializablePropsFields;
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, shared);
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

  function end(step: h3d.scene.Renderer, _: other) {
    if (step != [unknown enum variant]) {
      return;
    }
    r.passObjects("Outline");
    // math_round@16697
    // math_round@16697
    // allocTarget@3741
    var outlineTex = allocTarget(r.ctx.textures, "outline", math_round(r.ctx.renderResolutionWidth * 1), math_round(r.ctx.renderResolutionHeight * 1), true, null, null);
    // pushTarget@2552
    pushTarget(r.ctx.engine, outlineTex, null, null, null);
    // clear@2560
    r.ctx.engine.clear(0, null, null);
    r.ctx("highlightBack");
    r.ctx("highlight");
    // popTarget@2556
    r.ctx.engine.popTarget();
    // math_round@16697
    // math_round@16697
    // allocTarget@3741
    var outlineBlurTex = allocTarget(r.ctx.textures, "outlineBlur", math_round(r.ctx.renderResolutionWidth * 1), math_round(r.ctx.renderResolutionHeight * 1), false, null, null);
    // setBlendMode@3467
    this.outlineShader.pass.setBlendMode([unknown enum variant]);
    this.outlineShader.shader.outlineColor__ = new h3d.VectorImpl@664(this.outlineColor >> 16 && 255 * 0.00392156862745098, this.outlineColor >> 8 && 255 * 0.00392156862745098, this.outlineColor && 255 * 0.00392156862745098);
    // apply@9335
    this.outlineBlur.apply(r.ctx, outlineTex, outlineBlurTex);
    this.outlineShader.shader.texture__ = outlineBlurTex;
    // render@6564
    this.outlineShader.render();
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Outline");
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
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@6436
    this.copyFromOther(obj);
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@6437
    obj = this.copyToDynamic(obj);
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@6438
    this.postCloneInit();
    this.outlineColor = 16777215;
    this.outlineShader = new h3d.pass.ScreenFx@972(new hide.ScreenOutline@24835(), null);
    this.outlineBlur = new h3d.pass.Blur@1219(4, null, null, null);
  }
}

