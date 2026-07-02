// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shader.$RefractionPropsShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.albedoMultInput__ = 0;
    this.intensityInput__ = 0;
    // __constructor__@3459
    __constructor__(this);
  }
}

class hrt.shader.$Refraction extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.albedoMult = 1;
    this.intensity = 0.25;
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.shader.$Refraction.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 11)[0] = {defaultValue: 0.25, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "albedoMult", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 11)[4] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 11)[5] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[6] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 11)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.shader.$Refraction.serializablePropsFields = <none>(alloc_array([missing expr], 11));
    }
    return hrt.shader.$Refraction.serializablePropsFields;
  }
}

class hrt.shader.Refraction extends hrt.prefab.Shader {
  var intensity: Float;
  var albedoMult: Float;
  var refractionShader: hrt.shader.RefractionPropsShader;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.shader.Refraction, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.albedoMult = 1;
    this.intensity = 0.25;
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.shader.$Refraction.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 11)[0] = {defaultValue: 0.25, hasSetter: false, meta: new dynobj@10325(), name: "intensity", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "albedoMult", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[3] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 11)[4] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 11)[5] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[6] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 11)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 11)[10] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.shader.$Refraction.serializablePropsFields = <none>(alloc_array([missing expr], 11));
    }
    return hrt.shader.$Refraction.serializablePropsFields;
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@25273
    this.__newInit(parent, shared);
    this.refractionShader = new hrt.shader.RefractionPropsShader@29434();
  }

  function makeInstance() {
    // updateInstance@35662
    this.updateInstance(null);
  }

  function getMaterials(): hl.types.ArrayObj {
    // isOfType@387
    if (isOfType(this._parent, hrt.prefab.$Material)) {
      var material = this._parent;
      // getMaterials@24662
      return material.getMaterials(null, null, null);
    }
    // findFirstLocal3d@4781
    return this.findFirstLocal3d(null).children(null, null);
  }

  function updateInstance(_: <none>) {
    this.refractionShader.intensityInput__ = this.intensity * 0.025;
    this.refractionShader.albedoMultInput__ = this.albedoMult;
    // getMaterials@35661
    while (this.getMaterials().length > 0) {
      if (this.getMaterials().length <= 0) {
        var m = null;
      }
      m = this.getMaterials().array[0];
      0++;
      // getShader@3478
      var s = m.passes.getShader(hrt.shader.$RefractionPropsShader);
      if (s == null) {
        // addShader@3472
        // setPassName@3465
        m.passes.setPassName("refraction");
      }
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
    // __makeInternal@4767
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@25288
    this.copyFromDynamic(obj);
    if (obj["intensity"] != null) {
    }
    this.intensity = 0.25;
    if (obj["albedoMult"] != null) {
    }
    this.albedoMult = 1;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@25289
    this.copyFromOther(obj);
    obj = obj;
    this.intensity = obj.intensity;
    this.albedoMult = obj.albedoMult;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@25290
    obj = this.copyToDynamic(obj);
    if (this.intensity != 0.25) {
      obj["intensity"] = this.intensity;
    }
    if (this.albedoMult != 1) {
      obj["albedoMult"] = this.albedoMult;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@25291
    this.postCloneInit();
  }
}

