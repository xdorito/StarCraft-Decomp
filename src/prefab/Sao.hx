// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.Sao extends hrt.prefab.rfx.Sao {
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$Sao.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 26)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blur", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "blurQuality", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "noiseScale", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "samples", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "radius", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "bias", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "microIntensity", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "useWorldUV", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "noiseTexturePath", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[11] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "USE_START_FADE", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "startFadeStart", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[13] = {defaultValue: 50, hasSetter: false, meta: new dynobj@10325(), name: "startFadeEnd", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "USE_FADE", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[15] = {defaultValue: 100, hasSetter: false, meta: new dynobj@10325(), name: "fadeStart", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[16] = {defaultValue: 200, hasSetter: false, meta: new dynobj@10325(), name: "fadeEnd", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "useScalableBias", type: [unknown enum variant]};
      alloc_array([missing expr], 26)[18] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enableInEditor", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 26)[19] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 26)[20] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[21] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[22] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[23] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 26)[24] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 26)[25] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$Sao.serializablePropsFields = <none>(alloc_array([missing expr], 26));
    }
    return prefab.$Sao.serializablePropsFields;
  }

  static function __constructor__(parent: prefab.Sao, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@34690
    __constructor__(this, parent, contextShared);
  }

  function begin(step: h3d.scene.Renderer, _: other) {
    if (!isSSAOEnabled()) {
      return;
    }
    // begin@34693
    this.begin(r, step);
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@34696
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
    // copyFromDynamic@34698
    this.copyFromDynamic(obj);
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@34699
    this.copyFromOther(obj);
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@34700
    obj = this.copyToDynamic(obj);
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@34701
    this.postCloneInit();
  }
}

