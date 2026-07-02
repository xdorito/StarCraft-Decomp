// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.SubFX extends hrt.prefab.Reference {
  var time: Float;
  var loop: Bool;
  var duration: Float;
  var instance: hrt.prefab.fx.FXAnimation;
  var hidden: Bool;
  var lock: Bool;
  var selected: Bool;
  var : other;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$SubFX.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 22)[0] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "time", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[1] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "loop", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "duration", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		How the reference can be edited in the editor
	";
      alloc_array([missing expr], 22)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "editMode", type: PEnum("hrt.prefab.EditMode")};
      new dynobj@10325()["doc"] = "
		List of all the properties that differs between this reference
		and the original prefab data. Use the format defined by
		hrt.prefab.Diff.diffPrefab
	";
      alloc_array([missing expr], 22)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "overrides", type: [unknown enum variant]};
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
      hrt.prefab.fx.$SubFX.serializablePropsFields = <none>(alloc_array([missing expr], 22));
    }
    return hrt.prefab.fx.$SubFX.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.fx.SubFX, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.selected = false;
    this.lock = false;
    this.hidden = false;
    // __constructor__@11779
    __constructor__(this, parent, contextShared);
  }

  function postMakeInstance() {
    if (this.refInstance != null) {
      // findFirstLocal3d@4781
      // closure : <none>@32014
      // find@3897
      var fxanim = this.refInstance.findFirstLocal3d(null).find((o: h3d.scene.Object) -> {
        // check@14
        if (hrt.prefab.fx.$FXAnimation.check(o)) {
        }
        return null;
      });
      if (fxanim != null) {
        fxanim.startDelay = this.time;
        // set_loop@6371
        this.instance = fxanim;
      }
    }
  }

  function set_time(_: Float): Float {
    this.time = v;
    return v;
  }

  function getDuration(): Float {
    if (this.instance != null) {
      return this.instance.duration;
    }
    return 0;
  }

  function set_loop(_: Bool): Bool {
    this.loop = v;
    return v;
  }

  function getEventPrefab(): hrt.prefab.fx.SubFX {
    return this;
  }

  function prepare(): other {
    if (this. == null) {
      this. = this;
    }
    new dynobj@10325()["evt"] = this;
    return new dynobj@10325();
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    if (propName == "loop") {
      // postMakeInstance@27945
      this.postMakeInstance();
    }
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var element = new hide.kit.Category@16470(ctx.root, null, "Event");
    element = new hide.kit.Slider@16839(element, "time");
    // set_label@24711
    element.fieldName = "time";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32015
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      // set_time@27946
    };
    // closure : <none>@32016
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "loop");
    // set_label@24711
    element.fieldName = "loop";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32017
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      // set_loop@27948
    };
    // closure : <none>@32018
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    var _ = true;
    // edit2@11770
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
    if (this.shared.root3d == null) {
      this.shared.current3d = new h3d.scene.Object@653(null);
      this.shared.root3d = new h3d.scene.Object@653(null);
    }
    // __makeInternal@4861
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@11774
    this.copyFromDynamic(obj);
    if (obj["time"] != null) {
    }
    // set_time@27946
    if (obj["loop"] != null) {
    }
    if (obj["loop"]) {
    }
    // set_loop@27948
    if (obj["duration"] != null) {
    }
    this.duration = 0;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@11775
    this.copyFromOther(obj);
    obj = obj;
    // set_time@27946
    // set_loop@27948
    this.duration = obj.duration;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@11776
    obj = this.copyToDynamic(obj);
    if (this.time != 0) {
      obj["time"] = this.time;
    }
    if (this.loop != false) {
      obj["loop"] = this.loop;
    }
    if (this.duration != 0) {
      obj["duration"] = this.duration;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@11777
    this.postCloneInit();
    this.hidden = false;
    this.lock = false;
    this.selected = false;
  }
}

static function <none>(o: h3d.scene.Object): hrt.prefab.fx.FXAnimation {
  // check@14
  if (hrt.prefab.fx.$FXAnimation.check(o)) {
  }
  return null;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  // set_time@27946
}

static function <none>(_: hrt.prefab.fx.SubFX): Float {
  return reg0.time;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  // set_loop@27948
}

static function <none>(_: hrt.prefab.fx.SubFX): Bool {
  return reg0.loop;
}

