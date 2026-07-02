// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.gpuemitter.$RandomColorSpawnShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.color2__ = 0;
    this.color1__ = 0;
    // __constructor__@31879
    __constructor__(this);
  }
}

class hrt.prefab.fx.gpuemitter.RandomColorSpawn extends hrt.prefab.fx.gpuemitter.SpawnShader {
  var color1: Int;
  var color2: Int;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.gpuemitter.$RandomColorSpawn.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 11)[0] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "color1", type: [unknown enum variant]};
      alloc_array([missing expr], 11)[1] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "color2", type: [unknown enum variant]};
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
      hrt.prefab.fx.gpuemitter.$RandomColorSpawn.serializablePropsFields = <none>(alloc_array([missing expr], 11));
    }
    return hrt.prefab.fx.gpuemitter.$RandomColorSpawn.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.fx.gpuemitter.RandomColorSpawn, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.color2 = -1;
    this.color1 = -1;
    // __constructor__@32168
    __constructor__(this, parent, contextShared);
  }

  function makeShader(): hxsl.Shader {
    return new hrt.prefab.fx.gpuemitter.RandomColorSpawnShader@26660();
  }

  function updateInstance(_: <none>) {
    // updateInstance@25276
    this.updateInstance(propName);
    var sh = this.shader;
    sh.color1__ = this.color1;
    sh.color2__ = this.color2;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var element = new hide.kit.Category@16470(ctx.root, null, "Spawn");
    element = new hide.kit.Color@16489(element, "color1");
    element.alpha = true;
    // set_label@24711
    element.fieldName = "color1";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32389
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.color1 = temp.0.get_value();
    };
    // closure : <none>@32390
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Color@16489(element, "color2");
    element.alpha = true;
    // set_label@24711
    element.fieldName = "color2";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32391
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.color2 = temp.1.get_value();
    };
    // closure : <none>@32392
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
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
    if (obj["color1"] != null) {
    }
    this.color1 = -1;
    if (obj["color2"] != null) {
    }
    this.color2 = -1;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@32172
    this.copyFromOther(obj);
    obj = obj;
    this.color1 = obj.color1;
    this.color2 = obj.color2;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@32173
    obj = this.copyToDynamic(obj);
    if (this.color1 != -1) {
      obj["color1"] = this.color1;
    }
    if (this.color2 != -1) {
      obj["color2"] = this.color2;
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
  temp.1.color1 = temp.0.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.RandomColorSpawn): Int {
  return reg0.color1;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.color2 = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.gpuemitter.RandomColorSpawn): Int {
  return reg0.color2;
}

