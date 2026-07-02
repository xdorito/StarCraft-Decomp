// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.$GravitySimulationShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.usePlanetGravity__ = false;
    // __constructor__@32262
    __constructor__(this);
  }
}

class prefab.GravitySimulation extends hrt.prefab.fx.gpuemitter.GravitySimulation {
  var usePlanetGravity: Bool;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$GravitySimulation.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 13)[0] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "usePlanetGravity", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "gravityX", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "gravityY", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[3] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "gravityZ", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "targetMaterial", type: [unknown enum variant]};
      alloc_array([missing expr], 13)[5] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "recursiveApply", type: [unknown enum variant]};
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
      prefab.$GravitySimulation.serializablePropsFields = <none>(alloc_array([missing expr], 13));
    }
    return prefab.$GravitySimulation.serializablePropsFields;
  }

  static function __constructor__(parent: prefab.GravitySimulation, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.usePlanetGravity = false;
    // __constructor__@32279
    __constructor__(this, parent, contextShared);
  }

  function makeShader(): hxsl.Shader {
    return new prefab.GravitySimulationShader@33278();
  }

  function updateInstance(_: <none>) {
    // updateInstance@32281
    this.updateInstance(propName);
    var sh = this.shader;
    sh.constModified = true;
    sh.usePlanetGravity__ = this.usePlanetGravity;
    sh.gravity__.x = this.gravityX;
    sh.gravity__.y = this.gravityY;
    sh.gravity__.z = this.gravityZ;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "Simulation");
    element = new hide.kit.Range@16892(element, "gravityX", -1, 1);
    element = new hide.kit.Range@16892("Gravity X");
    element.fieldName = "gravityX";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@38340
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.gravityX = temp.0.get_value();
    };
    // closure : <none>@38341
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "gravityY", -1, 1);
    element = new hide.kit.Range@16892("Gravity Y");
    element.fieldName = "gravityY";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38342
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.gravityY = temp.1.get_value();
    };
    // closure : <none>@38343
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "gravityZ", -1, 1);
    element = new hide.kit.Range@16892("Gravity Z");
    element.fieldName = "gravityZ";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38344
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.gravityZ = temp.1.get_value();
    };
    // closure : <none>@38345
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "usePlanetGravity");
    // set_label@24711
    element.fieldName = "usePlanetGravity";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@38346
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.usePlanetGravity = temp.1.get_value();
    };
    // closure : <none>@38347
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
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
    // copyFromDynamic@32284
    this.copyFromDynamic(obj);
    if (obj["usePlanetGravity"] != null) {
    }
    if (obj["usePlanetGravity"]) {
    }
    this.usePlanetGravity = false;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@32285
    this.copyFromOther(obj);
    obj = obj;
    this.usePlanetGravity = obj.usePlanetGravity;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@32286
    obj = this.copyToDynamic(obj);
    if (this.usePlanetGravity != false) {
      obj["usePlanetGravity"] = this.usePlanetGravity;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@32287
    this.postCloneInit();
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.gravityX = temp.0.get_value();
}

static function <none>(_: prefab.GravitySimulation): Float {
  return reg0.gravityX;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.gravityY = temp.1.get_value();
}

static function <none>(_: prefab.GravitySimulation): Float {
  return reg0.gravityY;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.gravityZ = temp.1.get_value();
}

static function <none>(_: prefab.GravitySimulation): Float {
  return reg0.gravityZ;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.usePlanetGravity = temp.1.get_value();
}

static function <none>(_: prefab.GravitySimulation): Bool {
  return reg0.usePlanetGravity;
}

