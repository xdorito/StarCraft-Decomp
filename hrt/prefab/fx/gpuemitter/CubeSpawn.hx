// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.gpuemitter.$CubeSpawnShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.boundsSize__ = new h3d.VectorImpl@664(0, 0, 0);
    this.boundsMin__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@31879
    __constructor__(this);
  }
}

class hrt.prefab.fx.gpuemitter.CubeSpawn extends hrt.prefab.fx.gpuemitter.SpawnShader {
  var cubeEdge: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.gpuemitter.$CubeSpawn.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 10)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "cubeEdge", type: [unknown enum variant]};
      alloc_array([missing expr], 10)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 10)[2] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 10)[3] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 10)[4] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[5] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[7] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 10)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 10)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.gpuemitter.$CubeSpawn.serializablePropsFields = <none>(alloc_array([missing expr], 10));
    }
    return hrt.prefab.fx.gpuemitter.$CubeSpawn.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.fx.gpuemitter.CubeSpawn, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.cubeEdge = 1;
    // __constructor__@32168
    __constructor__(this, parent, contextShared);
  }

  function makeShader(): hxsl.Shader {
    return new hrt.prefab.fx.gpuemitter.CubeSpawnShader@26412();
  }

  function updateInstance(_: <none>) {
    // updateInstance@25276
    this.updateInstance(propName);
    var sh = this.shader;
    sh.boundsSize__.x = this.cubeEdge;
    sh.boundsSize__.y = this.cubeEdge;
    sh.boundsSize__.z = this.cubeEdge;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var element = new hide.kit.Category@16470(ctx.root, null, "Spawn");
    element = new hide.kit.Slider@16839(element, "cubeEdge");
    element.min = 0.01;
    // syncValueUI@25244
    element.syncValueUI();
    // set_label@24711
    element.fieldName = "cubeEdge";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32185
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.cubeEdge = temp.0.get_value();
    };
    // closure : <none>@32186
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
    // __makeInternal@4767
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@32171
    this.copyFromDynamic(obj);
    if (obj["cubeEdge"] != null) {
    }
    this.cubeEdge = 1;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@32172
    this.copyFromOther(obj);
    obj = obj;
    this.cubeEdge = obj.cubeEdge;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@32173
    obj = this.copyToDynamic(obj);
    if (this.cubeEdge != 1) {
      obj["cubeEdge"] = this.cubeEdge;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@32174
    this.postCloneInit();
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.cubeEdge = temp.0.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.CubeSpawn): Float {
  return reg0.cubeEdge;
}

