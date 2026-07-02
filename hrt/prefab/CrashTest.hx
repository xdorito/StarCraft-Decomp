// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.$CrashTestObject extends hl.Class {

  dynamic function __constructor__(parent: hrt.prefab.CrashTest, _: h3d.scene.Object) {
    // __constructor__@3962
    __constructor__(this, parent);
    this.prefab = prefab;
  }
}

class hrt.prefab.CrashTest extends hrt.prefab.Object3D {
  var crashOnLoad: Bool;
  var crashOnInspector: Bool;
  var crashOnMake: Bool;
  var crashOnSync: Bool;
  var crashOnUpdateInstance: Bool;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.$CrashTest.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 22)[0] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "crashOnLoad", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[1] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "crashOnInspector", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[2] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "crashOnMake", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[3] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "crashOnSync", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "crashOnUpdateInstance", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 22)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 22)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 22)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[10] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[13] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[14] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 22)[15] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 22)[16] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 22)[17] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 22)[18] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 22)[19] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 22)[20] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 22)[21] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.$CrashTest.serializablePropsFields = <none>(alloc_array([missing expr], 22));
    }
    return hrt.prefab.$CrashTest.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.CrashTest, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.crashOnUpdateInstance = false;
    this.crashOnSync = false;
    this.crashOnMake = false;
    this.crashOnInspector = false;
    this.crashOnLoad = false;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  function load(_: Dynamic) {
    // load@4809
    this.load(data);
    if (this.crashOnLoad) {
      // thrown@23
      throw thrown("CrashTest crashOnLoad")
    }
  }

  function copy(_: hrt.prefab.Prefab) {
    // copy@4810
    this.copy(_tmp_p);
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    if (this.crashOnMake) {
      // thrown@23
      throw thrown("CrastTest crashOnMake")
    }
    return new hrt.prefab.CrashTestObject@25651(this, parent3d);
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    this.edit2(ctx);
    var element = new hide.kit.Category@16470(ctx.root, null, "Crash Test");
    element = new hide.kit.Checkbox@16484(element, "crashOnLoad");
    // set_label@24711
    element.fieldName = "crashOnLoad";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31548
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.crashOnLoad = temp.1.get_value();
    };
    // closure : <none>@31549
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "crashOnInspector");
    // set_label@24711
    element.fieldName = "crashOnInspector";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31550
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.crashOnInspector = temp.1.get_value();
    };
    // closure : <none>@31551
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "crashOnMake");
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31552
    element.onValueChange = (_: other, _: Bool) -> {
      // rebuildPrefab@13384
      _.0.rebuildPrefab(_.1);
    };
    // set_label@24711
    element.fieldName = "crashOnMake";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31553
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.crashOnMake = temp.1.get_value();
    };
    // closure : <none>@31554
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "crashOnSync");
    // set_label@24711
    element.fieldName = "crashOnSync";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31555
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.crashOnSync = temp.1.get_value();
    };
    // closure : <none>@31556
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "crashOnUpdateInstance");
    // set_label@24711
    element.fieldName = "crashOnUpdateInstance";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31557
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.crashOnUpdateInstance = temp.1.get_value();
    };
    // closure : <none>@31558
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    var _ = true;
    if (this.crashOnInspector) {
      // thrown@23
      throw thrown("CrashTest crashOnInspector")
    }
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    if (this.crashOnUpdateInstance) {
      // thrown@23
      throw thrown("CrashTest crashOnUpdateInstance")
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
    if (this.shared.root3d == null) {
      this.shared.current3d = new h3d.scene.Object@653(null);
      this.shared.root3d = new h3d.scene.Object@653(null);
    }
    // __makeInternal@4861
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@4878
    this.copyFromDynamic(obj);
    if (obj["crashOnLoad"] != null) {
    }
    if (obj["crashOnLoad"]) {
    }
    this.crashOnLoad = false;
    if (obj["crashOnInspector"] != null) {
    }
    if (obj["crashOnInspector"]) {
    }
    this.crashOnInspector = false;
    if (obj["crashOnMake"] != null) {
    }
    if (obj["crashOnMake"]) {
    }
    this.crashOnMake = false;
    if (obj["crashOnSync"] != null) {
    }
    if (obj["crashOnSync"]) {
    }
    this.crashOnSync = false;
    if (obj["crashOnUpdateInstance"] != null) {
    }
    if (obj["crashOnUpdateInstance"]) {
    }
    this.crashOnUpdateInstance = false;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.crashOnLoad = obj.crashOnLoad;
    this.crashOnInspector = obj.crashOnInspector;
    this.crashOnMake = obj.crashOnMake;
    this.crashOnSync = obj.crashOnSync;
    this.crashOnUpdateInstance = obj.crashOnUpdateInstance;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.crashOnLoad != false) {
      obj["crashOnLoad"] = this.crashOnLoad;
    }
    if (this.crashOnInspector != false) {
      obj["crashOnInspector"] = this.crashOnInspector;
    }
    if (this.crashOnMake != false) {
      obj["crashOnMake"] = this.crashOnMake;
    }
    if (this.crashOnSync != false) {
      obj["crashOnSync"] = this.crashOnSync;
    }
    if (this.crashOnUpdateInstance != false) {
      obj["crashOnUpdateInstance"] = this.crashOnUpdateInstance;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

class hrt.prefab.CrashTestObject extends h3d.scene.Object {
  var prefab: hrt.prefab.CrashTest;

  static function __constructor__(prefab: hrt.prefab.CrashTestObject, parent: hrt.prefab.CrashTest, _: h3d.scene.Object) {
    // __constructor__@3962
    __constructor__(this, parent);
    this.prefab = prefab;
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@3931
    this.sync(ctx);
    if (this.prefab.crashOnSync) {
      // thrown@23
      throw thrown("CrashTest crashOnSync")
    }
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.crashOnLoad = temp.1.get_value();
}

static function <none>(_: hrt.prefab.CrashTest): Bool {
  return reg0.crashOnLoad;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.crashOnInspector = temp.1.get_value();
}

static function <none>(_: hrt.prefab.CrashTest): Bool {
  return reg0.crashOnInspector;
}

static function <none>(_: other, _: Bool) {
  // rebuildPrefab@13384
  _.0.rebuildPrefab(_.1);
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.crashOnMake = temp.1.get_value();
}

static function <none>(_: hrt.prefab.CrashTest): Bool {
  return reg0.crashOnMake;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.crashOnSync = temp.1.get_value();
}

static function <none>(_: hrt.prefab.CrashTest): Bool {
  return reg0.crashOnSync;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.crashOnUpdateInstance = temp.1.get_value();
}

static function <none>(_: hrt.prefab.CrashTest): Bool {
  return reg0.crashOnUpdateInstance;
}

