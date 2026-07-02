// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.gpuemitter.SimulationShader extends hrt.prefab.Shader {
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.gpuemitter.$SimulationShader.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 9)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 9)[1] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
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
      hrt.prefab.fx.gpuemitter.$SimulationShader.serializablePropsFields = <none>(alloc_array([missing expr], 9));
    }
    return hrt.prefab.fx.gpuemitter.$SimulationShader.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.fx.gpuemitter.SimulationShader, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@25293
    __constructor__(this, parent, contextShared);
  }

  function applyShader(mat: h3d.scene.Object, sh: h3d.mat.Material, _: hxsl.Shader) {
    // check@14
    var gpuEmitter = if (hrt.prefab.fx.gpuemitter.$GPUEmitterObject.check(obj)) {
      obj;
    } else {
      null;
    };
    if (gpuEmitter == null) {
      return;
    }
    // getClass@15771
    // getShader@3478
    var prevSh = gpuEmitter.simulationPass.getShader(getClass(sh));
    if (prevSh != null) {
      // removeShader@3476
    }
    // addShader@3472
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
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@25289
    this.copyFromOther(obj);
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@25290
    obj = this.copyToDynamic(obj);
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@25291
    this.postCloneInit();
  }
}

