// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.gpuemitter.$DiskSpawnShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.maxRadius__ = 0;
    this.minRadius__ = 0;
    // __constructor__@31879
    __constructor__(this);
  }
}

class hrt.prefab.fx.gpuemitter.$DiskSpawn extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.maxRadius = 1;
    this.minRadius = 0.2;
    // __constructor__@32168
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.gpuemitter.$DiskSpawn.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 11)[0] = {defaultValue: 0.2, hasSetter: false, meta: new dynobj@10325(), name: "minRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "maxRadius", type: [unknown enum variant]};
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
      hrt.prefab.fx.gpuemitter.$DiskSpawn.serializablePropsFields = <none>(alloc_array([missing expr], 11));
    }
    return hrt.prefab.fx.gpuemitter.$DiskSpawn.serializablePropsFields;
  }
}

class hrt.prefab.fx.gpuemitter.DiskSpawn extends hrt.prefab.fx.gpuemitter.SpawnShader {
  var minRadius: Float;
  var maxRadius: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.fx.gpuemitter.DiskSpawn, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.maxRadius = 1;
    this.minRadius = 0.2;
    // __constructor__@32168
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.gpuemitter.$DiskSpawn.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 11)[0] = {defaultValue: 0.2, hasSetter: false, meta: new dynobj@10325(), name: "minRadius", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "maxRadius", type: [unknown enum variant]};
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
      hrt.prefab.fx.gpuemitter.$DiskSpawn.serializablePropsFields = <none>(alloc_array([missing expr], 11));
    }
    return hrt.prefab.fx.gpuemitter.$DiskSpawn.serializablePropsFields;
  }

  function makeShader(): hxsl.Shader {
    return new hrt.prefab.fx.gpuemitter.DiskSpawnShader@26443();
  }

  function updateInstance(_: <none>) {
    // updateInstance@25276
    this.updateInstance(propName);
    var sh = this.shader;
    sh.minRadius__ = this.minRadius;
    sh.maxRadius__ = this.maxRadius;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var element = new hide.kit.Category@16470(ctx.root, null, "Spawn");
    element = new hide.kit.Slider@16839(element, "minRadius");
    element.min = 0.01;
    // syncValueUI@25244
    element.syncValueUI();
    // set_label@24711
    element.fieldName = "minRadius";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32207
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.minRadius = temp.0.get_value();
    };
    // closure : <none>@32208
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "maxRadius");
    element.min = 0.01;
    // syncValueUI@25244
    element.syncValueUI();
    // set_label@24711
    element.fieldName = "maxRadius";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32209
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.maxRadius = temp.1.get_value();
    };
    // closure : <none>@32210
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
    if (obj["minRadius"] != null) {
    }
    this.minRadius = 0.2;
    if (obj["maxRadius"] != null) {
    }
    this.maxRadius = 1;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@32172
    this.copyFromOther(obj);
    obj = obj;
    this.minRadius = obj.minRadius;
    this.maxRadius = obj.maxRadius;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@32173
    obj = this.copyToDynamic(obj);
    if (this.minRadius != 0.2) {
      obj["minRadius"] = this.minRadius;
    }
    if (this.maxRadius != 1) {
      obj["maxRadius"] = this.maxRadius;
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
  temp.1.minRadius = temp.0.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.DiskSpawn): Float {
  return reg0.minRadius;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.maxRadius = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.DiskSpawn): Float {
  return reg0.maxRadius;
}

