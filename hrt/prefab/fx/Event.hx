// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.$Event extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.selected = false;
    this.lock = false;
    this.hidden = false;
    this.duration = 0;
    this.time = 0;
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }

  dynamic function updateEvents(time: Float, prevTime: Float, duration: Float) {
    if (evts == null) {
      return;
    }
    while (evts.length > 0) {
      if (evts.length <= 0) {
        var evt = null;
      }
      evt = evts.array[0];
      0++;
      var start = evt.evt.time;
      var evtDuration = evt.evt.getDuration();
      var end = evtDuration + start;
      prevTime = prevTime - duration;
      if (evtDuration > 0) {
      }
      var shouldBePlaying = true;
      shouldBePlaying = false;
      if (!evt.playing) {
        if (shouldBePlaying) {
          evt.playing = true;
          if (evt.play != null) {
            evt.play();
          }
        }
      }
      if (evt.playing) {
        if (!shouldBePlaying) {
          evt.playing = false;
          if (evt.stop != null) {
            evt.stop();
          }
        }
      }
      if (evt.setTime != null) {
        evt.setTime(time - evt.evt.time);
      }
    }
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$Event.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 9)[0] = {defaultValue: 0, hasSetter: true, meta: new dynobj@10325(), name: "time", type: [unknown enum variant]};
      alloc_array([missing expr], 9)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "duration", type: [unknown enum variant]};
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
      hrt.prefab.fx.$Event.serializablePropsFields = <none>(alloc_array([missing expr], 9));
    }
    return hrt.prefab.fx.$Event.serializablePropsFields;
  }

  dynamic function stopAllEvents() {
    if (evts == null) {
      return;
    }
    while (evts.length > 0) {
      if (evts.length <= 0) {
        var evt = null;
      }
      evt = evts.array[0];
      0++;
      if (evt.playing) {
        evt.playing = false;
        if (evt.stop != null) {
          evt.stop();
        }
      }
    }
  }
}

class hrt.prefab.fx.$Event3D extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.selected = false;
    this.lock = false;
    this.hidden = false;
    this.duration = 0;
    this.time = 0;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$Event3D.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 19)[0] = {defaultValue: 0, hasSetter: true, meta: new dynobj@10325(), name: "time", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "duration", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[11] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 19)[12] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 19)[13] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[14] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[17] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 19)[18] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.$Event3D.serializablePropsFields = <none>(alloc_array([missing expr], 19));
    }
    return hrt.prefab.fx.$Event3D.serializablePropsFields;
  }
}

class hrt.prefab.fx.Event extends hrt.prefab.Prefab {
  var time: Float;
  var duration: Float;
  var hidden: Bool;
  var lock: Bool;
  var selected: Bool;
  var : other;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.fx.Event, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.selected = false;
    this.lock = false;
    this.hidden = false;
    this.duration = 0;
    this.time = 0;
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }

  static function updateEvents(evts: hl.types.ArrayObj, time: Float, prevTime: Float, duration: Float) {
    if (evts == null) {
      return;
    }
    while (evts.length > 0) {
      if (evts.length <= 0) {
        var evt = null;
      }
      evt = evts.array[0];
      0++;
      var start = evt.evt.time;
      var evtDuration = evt.evt.getDuration();
      var end = evtDuration + start;
      prevTime = prevTime - duration;
      if (evtDuration > 0) {
      }
      var shouldBePlaying = true;
      shouldBePlaying = false;
      if (!evt.playing) {
        if (shouldBePlaying) {
          evt.playing = true;
          if (evt.play != null) {
            evt.play();
          }
        }
      }
      if (evt.playing) {
        if (!shouldBePlaying) {
          evt.playing = false;
          if (evt.stop != null) {
            evt.stop();
          }
        }
      }
      if (evt.setTime != null) {
        evt.setTime(time - evt.evt.time);
      }
    }
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$Event.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 9)[0] = {defaultValue: 0, hasSetter: true, meta: new dynobj@10325(), name: "time", type: [unknown enum variant]};
      alloc_array([missing expr], 9)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "duration", type: [unknown enum variant]};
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
      hrt.prefab.fx.$Event.serializablePropsFields = <none>(alloc_array([missing expr], 9));
    }
    return hrt.prefab.fx.$Event.serializablePropsFields;
  }

  static function stopAllEvents(evts: hl.types.ArrayObj) {
    if (evts == null) {
      return;
    }
    while (evts.length > 0) {
      if (evts.length <= 0) {
        var evt = null;
      }
      evt = evts.array[0];
      0++;
      if (evt.playing) {
        evt.playing = false;
        if (evt.stop != null) {
          evt.stop();
        }
      }
    }
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, shared);
  }

  function set_time(_: Float): Float {
    this.time = v;
    return this.time;
  }

  function getDuration(): Float {
    return this.duration;
  }

  function prepare(): other {
    if (this. == null) {
      this. = this;
    }
    new dynobj@10325()["evt"] = this;
    return new dynobj@10325();
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4802
    this.edit2(ctx);
    var element = new hide.kit.Category@16470(ctx.root, null, "Event");
    element = new hide.kit.Slider@16839(element, "time");
    // set_label@24711
    element.fieldName = "time";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31832
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      // set_time@31822
    };
    // closure : <none>@31833
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "duration");
    // set_label@24711
    element.fieldName = "duration";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31834
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.duration = temp.1.get_value();
    };
    // closure : <none>@31835
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    var _ = true;
  }

  function getEventPrefab(): hrt.prefab.fx.Event {
    return this;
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
    // copyFromDynamic@4816
    this.copyFromDynamic(obj);
    if (obj["time"] != null) {
    }
    // set_time@31822
    if (obj["duration"] != null) {
    }
    this.duration = 0;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4817
    this.copyFromOther(obj);
    obj = obj;
    // set_time@31822
    this.duration = obj.duration;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4818
    obj = this.copyToDynamic(obj);
    if (this.time != 0) {
      obj["time"] = this.time;
    }
    if (this.duration != 0) {
      obj["duration"] = this.duration;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4819
    this.postCloneInit();
    this.hidden = false;
    this.lock = false;
    this.selected = false;
  }
}

class hrt.prefab.fx.Event3D extends hrt.prefab.Object3D {
  var time: Float;
  var duration: Float;
  var hidden: Bool;
  var lock: Bool;
  var selected: Bool;
  var : other;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.fx.Event3D, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.selected = false;
    this.lock = false;
    this.hidden = false;
    this.duration = 0;
    this.time = 0;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$Event3D.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 19)[0] = {defaultValue: 0, hasSetter: true, meta: new dynobj@10325(), name: "time", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "duration", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 19)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 19)[11] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 19)[12] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 19)[13] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[14] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 19)[17] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 19)[18] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.$Event3D.serializablePropsFields = <none>(alloc_array([missing expr], 19));
    }
    return hrt.prefab.fx.$Event3D.serializablePropsFields;
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, shared);
  }

  function set_time(_: Float): Float {
    this.time = v;
    return v;
  }

  function getDuration(): Float {
    return this.duration;
  }

  function prepare(): other {
    if (this. == null) {
      this. = this;
    }
    new dynobj@10325()["evt"] = this;
    return new dynobj@10325();
  }

  function getEventPrefab(): hrt.prefab.fx.Event3D {
    return this;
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
    if (obj["time"] != null) {
    }
    // set_time@31931
    if (obj["duration"] != null) {
    }
    this.duration = 0;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    // set_time@31931
    this.duration = obj.duration;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.time != 0) {
      obj["time"] = this.time;
    }
    if (this.duration != 0) {
      obj["duration"] = this.duration;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
    this.hidden = false;
    this.lock = false;
    this.selected = false;
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  // set_time@31822
}

static function <none>(_: hrt.prefab.fx.Event): Float {
  return reg0.time;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.duration = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.Event): Float {
  return reg0.duration;
}

