// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.Constraint extends hrt.prefab.Prefab {
  var object: <none>;
  var target: <none>;
  var positionOnly: Bool;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Constraint.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 10)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "object", type: [unknown enum variant]};
      alloc_array([missing expr], 10)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "target", type: [unknown enum variant]};
      alloc_array([missing expr], 10)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "positionOnly", type: [unknown enum variant]};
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
      hrt.prefab.l3d.$Constraint.serializablePropsFields = <none>(alloc_array([missing expr], 10));
    }
    return hrt.prefab.l3d.$Constraint.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.l3d.Constraint, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }

  function apply(_: h3d.scene.Object): Bool {
    // getBindedObjects@6442
    var binds = this.getBindedObjects(root);
    if (binds.object != null) {
      if (binds.target != null) {
        // set_follow@3927
        if (this.positionOnly) {
          binds.object.flags = binds.object.flags || 8;
        } else {
          binds.object.flags = binds.object.flags && 8 ^ -1;
        }
      }
    }
    return true;
  }

  function getBindedObjects(_: h3d.scene.Object): other {
    var res = {object: null, target: null};
    if (this.object != null) {
      if (this.object.length > 0) {
        if (root != null) {
          // split@7
          // pop@63
        } else {
          // locateObject@4806
        }
        res.object = this.locateObject(this.object);
      }
    }
    if (this.target != null) {
      if (this.target.length > 0) {
        if (root != null) {
          // split@7
          // pop@63
        } else {
          // locateObject@4806
        }
        res.target = this.locateObject(this.target);
      }
    }
    return res;
  }

  function makeInstance() {
    // apply@6441
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@32793
    var checkLoop = (_: other, _: Bool) -> {
      // getRoot@4784
      // locateObject@4806
      var curObj = _.1.getRoot(null).locateObject(_.1.object);
      if (curObj != null) {
        // set_follow@3927
      }
      // apply@6441
      if (!_.1.apply(_.1.shared.root3d)) {
        // quickError@13397
        _.0.quickError("Loop detected in constraints");
        // rebuildInspector@13383
        _.0.rebuildInspector();
      }
      // rebuildTree@13386
      _.0.rebuildTree(_.1);
    };
    var element = new hide.kit.Category@16470(ctx.root, null, "Constraint");
    element = new hide.kit.Object3dRef@25021(element, "object");
    element.onValueChange = checkLoop;
    // set_label@24711
    element.fieldName = "object";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32794
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.object = temp.1.get_value();
    };
    // closure : <none>@32795
    element.getFieldValue = this.<none>;
    element = new hide.kit.Object3dRef@25021(element, "target");
    element.onValueChange = checkLoop;
    // set_label@24711
    element.fieldName = "target";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32796
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.target = temp.1.get_value();
    };
    // closure : <none>@32797
    element.getFieldValue = this.<none>;
    element = new hide.kit.Checkbox@16484(element, "positionOnly");
    // set_label@24711
    element.fieldName = "positionOnly";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32798
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.positionOnly = temp.1.get_value();
    };
    // closure : <none>@32799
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
    // copyFromDynamic@4816
    this.copyFromDynamic(obj);
    this.object = obj["object"];
    this.target = obj["target"];
    if (obj["positionOnly"] != null) {
    }
    if (obj["positionOnly"]) {
    }
    this.positionOnly = false;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4817
    this.copyFromOther(obj);
    obj = obj;
    this.object = obj.object;
    this.target = obj.target;
    this.positionOnly = obj.positionOnly;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4818
    obj = this.copyToDynamic(obj);
    if (this.object != null) {
      obj["object"] = this.object;
    }
    if (this.target != null) {
      obj["target"] = this.target;
    }
    if (this.positionOnly != false) {
      obj["positionOnly"] = this.positionOnly;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4819
    this.postCloneInit();
  }
}

static function <none>(_: other, _: Bool) {
  // getRoot@4784
  // locateObject@4806
  var curObj = _.1.getRoot(null).locateObject(_.1.object);
  if (curObj != null) {
    // set_follow@3927
  }
  // apply@6441
  if (!_.1.apply(_.1.shared.root3d)) {
    // quickError@13397
    _.0.quickError("Loop detected in constraints");
    // rebuildInspector@13383
    _.0.rebuildInspector();
  }
  // rebuildTree@13386
  _.0.rebuildTree(_.1);
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.object = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Constraint): <none> {
  return reg0.object;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.target = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Constraint): <none> {
  return reg0.target;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.positionOnly = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.Constraint): Bool {
  return reg0.positionOnly;
}

