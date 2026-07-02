// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.gpuemitter.$GravitySimulationShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.gravity__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@31879
    __constructor__(this);
  }
}

class hrt.prefab.fx.gpuemitter.GravitySimulation extends hrt.prefab.fx.gpuemitter.SimulationShader {
  var gravityX: Float;
  var gravityY: Float;
  var gravityZ: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.gpuemitter.$GravitySimulation.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 12)[0] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "gravityX", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "gravityY", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[2] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "gravityZ", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 12)[4] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 12)[5] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 12)[6] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 12)[7] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 12)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 12)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 12)[10] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 12)[11] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.gpuemitter.$GravitySimulation.serializablePropsFields = <none>(alloc_array([missing expr], 12));
    }
    return hrt.prefab.fx.gpuemitter.$GravitySimulation.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.fx.gpuemitter.GravitySimulation, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.gravityZ = -1;
    this.gravityY = 0;
    this.gravityX = 0;
    // __constructor__@32271
    __constructor__(this, parent, contextShared);
  }

  function makeShader(): hxsl.Shader {
    return new hrt.prefab.fx.gpuemitter.GravitySimulationShader@26545();
  }

  function updateInstance(_: <none>) {
    // updateInstance@25276
    this.updateInstance(propName);
    var sh = this.shader;
    sh.gravity__.x = this.gravityX;
    sh.gravity__.y = this.gravityY;
    sh.gravity__.z = this.gravityZ;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var element = new hide.kit.Category@16470(ctx.root, null, "Simulation");
    element = new hide.kit.Line@16459(element, "Gravity");
    element.label = "Gravity";
    element = new hide.kit.Range@16892(element, "gravityX", -1, 1);
    element = new hide.kit.Range@16892("X");
    element.fieldName = "gravityX";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32288
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.gravityX = temp.0.get_value();
    };
    // closure : <none>@32289
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "gravityY", -1, 1);
    element = new hide.kit.Range@16892("Y");
    element.fieldName = "gravityY";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32290
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.gravityY = temp.1.get_value();
    };
    // closure : <none>@32291
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "gravityZ", -1, 1);
    element = new hide.kit.Range@16892("Z");
    element.fieldName = "gravityZ";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32292
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.gravityZ = temp.1.get_value();
    };
    // closure : <none>@32293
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
    // copyFromDynamic@32274
    this.copyFromDynamic(obj);
    if (obj["gravityX"] != null) {
    }
    this.gravityX = 0;
    if (obj["gravityY"] != null) {
    }
    this.gravityY = 0;
    if (obj["gravityZ"] != null) {
    }
    this.gravityZ = -1;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@32275
    this.copyFromOther(obj);
    obj = obj;
    this.gravityX = obj.gravityX;
    this.gravityY = obj.gravityY;
    this.gravityZ = obj.gravityZ;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@32276
    obj = this.copyToDynamic(obj);
    if (this.gravityX != 0) {
      obj["gravityX"] = this.gravityX;
    }
    if (this.gravityY != 0) {
      obj["gravityY"] = this.gravityY;
    }
    if (this.gravityZ != -1) {
      obj["gravityZ"] = this.gravityZ;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@32277
    this.postCloneInit();
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.gravityX = temp.0.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.GravitySimulation): Float {
  return reg0.gravityX;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.gravityY = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.GravitySimulation): Float {
  return reg0.gravityY;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.gravityZ = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.GravitySimulation): Float {
  return reg0.gravityZ;
}

