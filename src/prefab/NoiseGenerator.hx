// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.NoiseGenerator extends hrt.prefab.l2d.NoiseGenerator {
  var debug: Bool;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.$NoiseGenerator.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 32)[0] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "debug", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "seed", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mode", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scale", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "channels", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "normals", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "contrast", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "brightness", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "repeat", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[9] = {defaultValue: 512, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[10] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "octaves", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[11] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "persist", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[12] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "lacunarity", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[13] = {defaultValue: 2, hasSetter: false, meta: new dynobj@10325(), name: "gain", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[14] = {defaultValue: 0.5, hasSetter: false, meta: new dynobj@10325(), name: "offset", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[15] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "turbulence", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[16] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "turbulenceScale", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "inverse", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 32)[18] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 32)[19] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[20] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[21] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[22] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotation", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[23] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      alloc_array([missing expr], 32)[24] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendMode", type: PEnum("h2d.BlendMode")};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 32)[25] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 32)[26] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 32)[27] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 32)[28] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 32)[29] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 32)[30] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 32)[31] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      prefab.$NoiseGenerator.serializablePropsFields = <none>(alloc_array([missing expr], 32));
    }
    return prefab.$NoiseGenerator.serializablePropsFields;
  }

  static function __constructor__(parent: prefab.NoiseGenerator, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.debug = true;
    // __constructor__@31591
    __constructor__(this, parent, contextShared);
  }

  function updateInstance(_: <none>) {
    // updateInstance@6464
    this.updateInstance(propName);
    // updateTexture@31579
    this.updateTexture(this.tex);
    var p = this._parent;
    while (p != null) {
      p._parent(propName);
      p = p._parent;
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@6468
    this.edit2(ctx);
    var debugEl = null;
    var element = new hide.kit.Category@16470(ctx.root, null, "Debug");
    debugEl = new hide.kit.Checkbox@16484(element, "debugEl");
    // set_label@24711
    debugEl.fieldName = "debug";
    // set_value@24714
    // closure capture
    <construct0>().0 = debugEl;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@38625
    debugEl.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.debug = temp.0.get_value();
    };
    // closure : <none>@38626
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    debugEl.getFieldValue = this.<none>.<none>;
    var _ = true;
    var bmp = this.local2d;
    // set_visible@3102
    // closure : <none>@38627
    debugEl.onValueChange = this.<none>;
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
    if (this.shared.root2d == null) {
      this.shared.current2d = new h2d.Object@425(null);
      this.shared.root2d = new h2d.Object@425(null);
    }
    // __makeInternal@6459
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@31586
    this.copyFromDynamic(obj);
    if (obj["debug"] != null) {
    }
    this.debug = true;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@31587
    this.copyFromOther(obj);
    obj = obj;
    this.debug = obj.debug;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@31588
    obj = this.copyToDynamic(obj);
    if (this.debug != true) {
      obj["debug"] = this.debug;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@31589
    this.postCloneInit();
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.debug = temp.0.get_value();
}

static function <none>(_: prefab.NoiseGenerator): Bool {
  return reg0.debug;
}

static function <none>(_: prefab.NoiseGenerator, _: Bool) {
  var bmp = _.local2d;
  // set_visible@3102
}

