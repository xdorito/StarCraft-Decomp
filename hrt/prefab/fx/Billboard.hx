// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.fx.$BillboardObject extends hl.Class {
  var tmpMat: h3d.MatrixImpl;
  var tmpVec: h3d.VectorImpl;
  var tmpQuat: h3d.Quat;

  dynamic function __constructor__(_: h3d.scene.Object) {
    // __constructor__@3962
    __constructor__(this, parent);
  }
}

class hrt.prefab.fx.BillboardObject extends h3d.scene.Object {
  var graphics: h3d.scene.Graphics;
  var IsAbsolute: Bool;
  var LockX: Bool;
  var LockY: Bool;
  var LockZ: Bool;
  var initFwd: h3d.VectorImpl;
  static var tmpMat: h3d.MatrixImpl;
  static var tmpVec: h3d.VectorImpl;
  static var tmpQuat: h3d.Quat;

  static function __constructor__(parent: hrt.prefab.fx.BillboardObject, _: h3d.scene.Object) {
    // __constructor__@3962
    __constructor__(this, parent);
  }

  function syncRec(_: h3d.scene.RenderContext) {
    if (true) {
      this.flags = this.flags || 1;
    } else {
      this.flags = this.flags && 1 ^ -1;
    }
    if (true) {
      if (this.flags && 131072 != 0) {
        this.flags = this.flags || 262144;
      }
    }
    // syncRec@3932
    this.syncRec(ctx);
  }

  function calcAbsPos() {
    // calcAbsPos@3930
    this.calcAbsPos();
    // getScene@3918
    var camera = if (this.getScene() != null) {
      this.getScene().camera;
    } else {
      null;
    };
    if (camera == null) {
      return;
    }
    // load@4183
    hrt.prefab.fx.$BillboardObject.tmpMat.load(this.absPos);
    var fwd = hrt.prefab.fx.$BillboardObject.tmpVec;
    fwd.x = camera.target.x - camera.pos.x;
    fwd.y = camera.target.y - camera.pos.y;
    fwd.z = camera.target.z - camera.pos.z;
    // math_sqrt@15808
    fwd.x = fwd.x * 1 / math_sqrt(0);
    fwd.y = fwd.y * 1 / math_sqrt(0);
    fwd.z = fwd.z * 1 / math_sqrt(0);
    if (this.LockX) {
      fwd.x = this.initFwd.x;
    }
    if (this.LockY) {
      fwd.y = this.initFwd.y;
    }
    if (this.LockZ) {
      fwd.z = this.initFwd.z;
    }
    if (this.IsAbsolute) {
    }
    if (this.parent == null) {
      // initDirection@4347
      this.qRot.initDirection(fwd, camera.up);
    } else {
      // initDirection@4347
      hrt.prefab.fx.$BillboardObject.tmpQuat.initDirection(fwd, camera.up);
      // alloc_array@333
      // <none>@334
      var parents = <none>(alloc_array([missing expr], 0));
      var p = if (this.follow != null) {
        this.follow;
      } else {
        this.parent;
      };
      while (p != null) {
        // push@64
        p = p.parent;
      }
      var idx = parents.length - 1;
      while (0 <= idx) {
        if (parents.length <= idx) {
          p = null;
        }
        p = parents.array[idx];
        var q = new h3d.Quat@656(p.qRot.x, p.qRot.y, p.qRot.z, p.qRot.w);
        idx--;
      }
    }
  }
}

class hrt.prefab.fx.Billboard extends hrt.prefab.Object3D {
  var IsAbsolute: Bool;
  var LockX: Bool;
  var LockY: Bool;
  var LockZ: Bool;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.fx.$Billboard.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 21)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "IsAbsolute", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "LockX", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "LockY", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "LockZ", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 21)[14] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 21)[15] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 21)[16] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 21)[17] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 21)[18] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 21)[19] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 21)[20] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.fx.$Billboard.serializablePropsFields = <none>(alloc_array([missing expr], 21));
    }
    return hrt.prefab.fx.$Billboard.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.fx.Billboard, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    var billboard = new hrt.prefab.fx.BillboardObject@26026(parent3d);
    // getLocalDirection@3951
    billboard.initFwd = billboard.getLocalDirection();
    // math_sqrt@15808
    billboard.initFwd.x = billboard.initFwd.x * 1 / math_sqrt(0);
    billboard.initFwd.y = billboard.initFwd.y * 1 / math_sqrt(0);
    billboard.initFwd.z = billboard.initFwd.z * 1 / math_sqrt(0);
    return billboard;
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(null);
    // check@14
    var billboard = if (hrt.prefab.fx.$BillboardObject.check(this.local3d)) {
      this.local3d;
    } else {
      null;
    };
    billboard.IsAbsolute = this.IsAbsolute;
    billboard.LockX = this.LockX;
    billboard.LockY = this.LockY;
    billboard.LockZ = this.LockZ;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    this.edit2(ctx);
    var element = new hide.kit.Category@16470(ctx.root, null, "Billboard");
    element = new hide.kit.Checkbox@16484(element, "IsAbsolute");
    // set_label@24711
    element.fieldName = "IsAbsolute";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31894
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.IsAbsolute = temp.0.get_value();
    };
    // closure : <none>@31895
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Line@16459(element, "Axis constraints");
    element.label = "Axis constraints";
    element = new hide.kit.Checkbox@16484(element, "LockX");
    // set_label@24711
    element.fieldName = "LockX";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31896
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.LockX = temp.1.get_value();
    };
    // closure : <none>@31897
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "LockY");
    // set_label@24711
    element.fieldName = "LockY";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31898
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.LockY = temp.1.get_value();
    };
    // closure : <none>@31899
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "LockZ");
    // set_label@24711
    element.fieldName = "LockZ";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@31900
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.LockZ = temp.1.get_value();
    };
    // closure : <none>@31901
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
    if (obj["IsAbsolute"] != null) {
    }
    if (obj["IsAbsolute"]) {
    }
    this.IsAbsolute = false;
    if (obj["LockX"] != null) {
    }
    if (obj["LockX"]) {
    }
    this.LockX = false;
    if (obj["LockY"] != null) {
    }
    if (obj["LockY"]) {
    }
    this.LockY = false;
    if (obj["LockZ"] != null) {
    }
    if (obj["LockZ"]) {
    }
    this.LockZ = false;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.IsAbsolute = obj.IsAbsolute;
    this.LockX = obj.LockX;
    this.LockY = obj.LockY;
    this.LockZ = obj.LockZ;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.IsAbsolute != false) {
      obj["IsAbsolute"] = this.IsAbsolute;
    }
    if (this.LockX != false) {
      obj["LockX"] = this.LockX;
    }
    if (this.LockY != false) {
      obj["LockY"] = this.LockY;
    }
    if (this.LockZ != false) {
      obj["LockZ"] = this.LockZ;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.IsAbsolute = temp.0.get_value();
}

static function <none>(_: hrt.prefab.fx.Billboard): Bool {
  return reg0.IsAbsolute;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.LockX = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.Billboard): Bool {
  return reg0.LockX;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.LockY = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.Billboard): Bool {
  return reg0.LockY;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.LockZ = temp.1.get_value();
}

static function <none>(_: hrt.prefab.fx.Billboard): Bool {
  return reg0.LockZ;
}

