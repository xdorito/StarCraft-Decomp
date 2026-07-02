// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.Reference extends hrt.prefab.Object3D {
  var refInstance: hrt.prefab.Prefab;
  var refInstanceVersion: Int;
  var editMode: other;
  var overrides: Dynamic;
  var originalSource: Dynamic;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.$Reference.serializablePropsFields == null) {
      // alloc_array@333
      new dynobj@10325()["doc"] = "
		How the reference can be edited in the editor
	";
      alloc_array([missing expr], 19)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "editMode", type: PEnum("hrt.prefab.EditMode")};
      new dynobj@10325()["doc"] = "
		List of all the properties that differs between this reference
		and the original prefab data. Use the format defined by
		hrt.prefab.Diff.diffPrefab
	";
      alloc_array([missing expr], 19)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "overrides", type: [unknown enum variant]};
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
      hrt.prefab.$Reference.serializablePropsFields = <none>(alloc_array([missing expr], 19));
    }
    return hrt.prefab.$Reference.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.Reference, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.overrides = null;
    this.editMode = [unknown enum variant];
    this.refInstanceVersion = -1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  function set_source(_: <none>): <none> {
    if (newSource != this.source) {
      // resetRefInstance@11769
      this.resetRefInstance();
    }
    this.source = newSource;
    return newSource;
  }

  function save(): Dynamic {
    // save@4811
    var obj = this.save();
    return obj;
  }

  function load(_: Dynamic) {
    // typeof@15985
    if (typeof(obj["editMode"]) == [unknown enum variant]) {
      obj["editMode"] = "Edit";
    }
    // load@4809
    this.load(obj);
    if (this.source != null) {
      // shouldBeInstanciated@4808
    }
    if (this.shouldBeInstanciated()) {
      if (hxd.res.$Loader.currentInstance != null) {
        // exists@11796
      }
    }
    if (false) {
      // initRefInstance@11760
      this.initRefInstance();
    }
  }

  function copy(_: hrt.prefab.Prefab) {
    // copy@4810
    this.copy(obj);
    var otherRef = obj;
    if (this.source != null) {
      // shouldBeInstanciated@4808
      if (this.shouldBeInstanciated()) {
        try {
          // load@11797
          // toPrefab@11790
          var newVersion = hxd.res.$Loader.currentInstance.load(this.source).toPrefab().reloadedVersion;
        }
        if (true) {
          newVersion = -1;
        } else {
          throw [missing expr]
        }
        if (newVersion != otherRef.refInstanceVersion) {
          otherRef.refInstance = null;
          // initRefInstance@11760
          otherRef.initRefInstance();
        }
        if (otherRef.refInstance != null) {
          this.refInstance = otherRef.refInstance.editorOnly(null, new hrt.prefab.ContextShared@775(this.source, null, null, true), null);
        }
        if (this.refInstance != null) {
        }
      }
    }
  }

  function computeDiffFromSource(): Dynamic {
    var orig = this.originalSource;
    if (this.refInstance != null) {
      // serialize@4805
    }
    var ref = if (null != null) {
      null;
    } else {
      null;
    };
    // diffPrefab@31576
    var diff = diffPrefab(orig, ref);
    switch (diff.constructorIndex) {
      case 0:
        return null;
        var v = diff.0;
        // deepCopy@31093
        return deepCopy(v);
    }
    return null;
  }

  function initRefInstance() {
    if (this.refInstance == null) {
    }
    var shouldLoad = if (this.source != null) {
      true;
    } else {
      false;
    };
    if (shouldLoad) {
      // shouldBeInstanciated@4808
    }
    shouldLoad = if (this.shouldBeInstanciated()) {
      true;
    } else {
      false;
    };
    if (shouldLoad) {
      // resolve@11762
    }
  }

  function resolveRef(): hrt.prefab.Prefab {
    // resolve@11762
    return this.resolve();
  }

  function resolve(): hrt.prefab.Prefab {
    if (this.refInstance != null) {
      return this.refInstance;
    }
    if (this.shared.parentPrefab != null) {
      if (this.editorOnly) {
        return null;
      }
    }
    // load@11797
    // toPrefab@11790
    var res = hxd.res.$Loader.currentInstance.load(this.source).toPrefab();
    if (this.overrides != null) {
      // loadData@4758
      var refInstanceData = res.loadData();
      // apply@31577
      refInstanceData = apply(refInstanceData, this.overrides);
      this.refInstance = null;
    } else {
      if (!this.shared.isInstance) {
      }
      if (false) {
        this.refInstance = res.reloadedVersion();
      } else {
        this.refInstance = res.reloadedVersion().editorOnly(null, null, null);
      }
    }
    this.refInstanceVersion = res.reloadedVersion;
    return this.refInstance;
  }

  function makeInstance() {
    if (this.source == null) {
      return;
    }
    if (this.refInstance != null) {
    }
    if (null != this.source) {
      // initRefInstance@11760
      this.initRefInstance();
      if (this.refInstance == null) {
        return;
      }
      this.refInstance = this.refInstance.editorOnly(null, null, null);
    }
    var refLocal3d = null;
    // check@14
    if (hrt.prefab.$Object3D.check(this.refInstance)) {
    }
    refLocal3d = if (null != null) {
      this.shared.current3d;
    } else {
      // makeInstance@4862
      this.makeInstance();
      this.local3d;
    };
    if (this.refInstance == null) {
      return;
    }
    var sh = this.refInstance.shared;
    sh.current3d = refLocal3d;
    sh.root3d = refLocal3d;
    // findFirstLocal2d@4780
    sh.current2d = this.findFirstLocal2d(null);
    sh.root2d = this.findFirstLocal2d(null);
    sh.parentPrefab = this;
    sh.customMake = this.shared.customMake;
    // to@4787
    if (this.refInstance.to(hrt.prefab.$Object3D) != null) {
      // to@4787
      var obj3d = this.refInstance.to(hrt.prefab.$Object3D);
      // loadTransform@4869
      obj3d.loadTransform(this);
      obj3d.name = this.name;
      obj3d.visible = this.visible;
      // check@14
      if (hrt.prefab.$Object3D.check(this.refInstance)) {
      }
      if (null != null) {
      }
      this.local3d = null;
    }
  }

  function editorRemoveInstanceObjects() {
    // editorRemoveInstanceObjects@4874
    this.editorRemoveInstanceObjects();
    if (this.source != null) {
      // get@532
      // check@14
      var cachedPrefab = if (hrt.prefab.$Resource.check(hxd.res.$Loader.currentInstance.cache.get(this.source))) {
        hxd.res.$Loader.currentInstance.cache.get(this.source);
      } else {
        null;
      };
      if (cachedPrefab != null) {
        cachedPrefab.prefab = null;
      }
    }
    this.refInstance = null;
  }

  function findRec(filter: hl.Class, followRefs: Function, includeDisabled: other, _: other): hrt.prefab.Prefab {
    followRefs = if (followRefs == null) {
      false;
    } else {
      followRefs;
    };
    includeDisabled = if (includeDisabled == null) {
      true;
    } else {
      includeDisabled;
    };
    if (!includeDisabled) {
      if (!this.enabled) {
        return null;
      }
    }
    // findRec@4789
    var res = findRec(this, cl, filter, followRefs, includeDisabled);
    if (res == null) {
      if (reg7) {
        // resolve@11762
        var p = this.resolve();
        if (p != null) {
          return p.<field13>(cl, filter, reg7, reg9);
        }
      }
    }
    return res;
  }

  function getOpt(name: hl.Class, followRefs: <none>, _: other): hrt.prefab.Prefab {
    // getOpt@4783
    var res = this.getOpt(cl, name, followRefs);
    if (res == null) {
      if (followRefs) {
        // resolve@11762
        if (this.resolve() != null) {
          return this.refInstance.<field11>(cl, name, followRefs);
        }
      }
    }
    return res;
  }

  function flatten(arr: hl.Class, _: hl.types.ArrayObj): hl.types.ArrayObj {
    // flatten@4785
    arr = this.flatten(cl, arr);
    if (this.editMode != [unknown enum variant]) {
      // resolve@11762
      if (this.resolve() != null) {
        arr = this.refInstance.<field12>(cl, arr);
      }
    }
    return arr;
  }

  function dispose() {
    // dispose@4775
    this.dispose();
    if (this.refInstance != null) {
      this.refInstance.<field10>();
    }
  }

  function resetRefInstance() {
    this.refInstance = null;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    var fileSource = null;
    var editModeSelect = null;
    var element = new hide.kit.Category@16470(ctx.root, null, "Reference");
    fileSource = new hide.kit.File@16481(element, "fileSource");
    fileSource.type = "prefab";
    // set_label@24711
    fileSource.fieldName = "source";
    // set_value@24714
    // closure capture
    <construct0>().0 = fileSource;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31780
    fileSource.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      // set_source@11755
    };
    // closure : <none>@31781
    fileSource.getFieldValue = this.<none>;
    editModeSelect = new hide.kit.Select@16446(element, "editModeSelect", null);
    // set_label@24711
    if (editModeSelect.entries == null) {
      // alloc_array@333
      alloc_array([missing expr], 3)[0] = {label: "None", value: [unknown enum variant]};
      alloc_array([missing expr], 3)[1] = {label: "Edit", value: [unknown enum variant]};
      alloc_array([missing expr], 3)[2] = {label: "Override", value: [unknown enum variant]};
      // <none>@334
      // setEntries@24759
      editModeSelect.setEntries(<none>(alloc_array([missing expr], 3)));
    }
    editModeSelect.fieldName = "editMode";
    // set_value@24714
    // closure capture
    <construct0>().0 = editModeSelect;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31782
    editModeSelect.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.editMode = temp.0.get_value();
    };
    // closure : <none>@31783
    editModeSelect.getFieldValue = this.<none>;
    if (this.overrides != null) {
      if (this.editMode == [unknown enum variant]) {
        element = new hide.kit.Text@24889(element, "#Text:2", "Warning : Edit mode enabled while there are override on this reference. Saving will cause the overrides to be applied to the original reference !");
      }
    }
    var _ = true;
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31784
    fileSource.onValueChange = (_: other, _: Bool) -> {
      // rebuildPrefab@13384
      _.0.rebuildPrefab(_.1);
    };
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31785
    editModeSelect.onValueChange = (_: other, _: Bool) -> {
      // rebuildPrefab@13384
      _.0.rebuildPrefab(_.1);
      // rebuildTree@13386
      _.0.rebuildTree(_.1);
      // rebuildInspector@13383
      _.0.rebuildInspector();
    };
    // edit2@4875
    this.edit2(ctx);
    // computeDiffFromSource@11759
    var hasOverrides = if (this.computeDiffFromSource() != null) {
      true;
    } else {
      false;
    };
    var btnClearOverrides = null;
    element = new hide.kit.Category@16470(ctx.root, null, "Overrides");
    if (hasOverrides) {
    }
    btnClearOverrides = new hide.kit.Button@16460(element, "btnClearOverrides", "Clear Overrides");
    // set_disabled@13418
    _ = true;
    // closure capture
    <construct0>().0 = ctx;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@31786
    btnClearOverrides.onClick = (_: other) -> {
      reg0.1.overrides = null;
      if (reg0.1.originalSource != null) {
        reg0.1.originalSource = null;
        reg0.1.refInstance = null;
        // rebuildPrefab@13384
        reg0.0.rebuildPrefab(reg0.1);
        // rebuildInspector@13383
        reg0.0.rebuildInspector();
      }
    };
  }

  function makeInteractive(): other {
    if (this.editMode != [unknown enum variant]) {
      return null;
    }
    // makeInteractive@4876
    return this.makeInteractive();
  }

  function hasCycle(): Bool {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var rec = <none>(alloc_array([missing expr], 1));
    // closure : <none>@31787
    if (rec.length <= 0) {
      // __expand@84
      rec.__expand(0);
    }
    rec.array[0] = rec.<none>;
    if (rec.length <= 0) {
    }
    // set@533
    new haxe.ds.StringMap@137().set(this.shared.currentPath, true);
    return rec.array[0](this, new haxe.ds.StringMap@137());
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
    // isOfType@387
    if (!isOfType(obj["editMode"], $String)) {
    }
    if (obj["editMode"] == null) {
      // enumOrNullByName@31754
    }
    this.editMode = obj["editMode"];
    this.overrides = obj["overrides"];
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.editMode = obj.editMode;
    this.overrides = obj.overrides;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.editMode != [unknown enum variant]) {
      // enumConstructor@16378
      obj["editMode"] = enumConstructor(this.editMode);
    }
    if (this.overrides != null) {
      obj["overrides"] = this.overrides;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
    this.refInstanceVersion = -1;
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  // set_source@11755
}

static function <none>(_: hrt.prefab.Reference): <none> {
  return reg0.source;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.editMode = temp.0.get_value();
}

static function <none>(_: hrt.prefab.Reference): other {
  return reg0.editMode;
}

static function <none>(_: other, _: Bool) {
  // rebuildPrefab@13384
  _.0.rebuildPrefab(_.1);
}

static function <none>(_: other, _: Bool) {
  // rebuildPrefab@13384
  _.0.rebuildPrefab(_.1);
  // rebuildTree@13386
  _.0.rebuildTree(_.1);
  // rebuildInspector@13383
  _.0.rebuildInspector();
}

static function <none>(_: other) {
  reg0.1.overrides = null;
  if (reg0.1.originalSource != null) {
    reg0.1.originalSource = null;
    reg0.1.refInstance = null;
    // rebuildPrefab@13384
    reg0.0.rebuildPrefab(reg0.1);
    // rebuildInspector@13383
    reg0.0.rebuildInspector();
  }
}

static function <none>(prefab: hl.types.ArrayObj, seenPaths: hrt.prefab.Prefab, _: haxe.ds.StringMap): Bool {
  if (seenPaths == null) {
    return false;
  }
  // check@14
  var ref = if (hrt.prefab.$Reference.check(seenPaths)) {
    seenPaths;
  } else {
    null;
  };
  if (ref != null) {
    if (ref.source != null) {
      // shouldBeInstanciated@4808
      if (ref.shouldBeInstanciated()) {
        if (!ref.editorOnly) {
          // get@532
          if (reg2.get(ref.source) != null) {
            if (reg2.get(ref.source) == true) {
              return true;
            }
          }
          // set@533
          reg2.set(ref.source, true);
          if (prefab.length <= 0) {
          }
          // resolve@11762
          // copy@539
          if (prefab.array[0](ref.resolve(), reg2.copy())) {
            return true;
          }
        }
      }
    }
  }
  if (seenPaths._children != null) {
  }
  while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
    if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
      var child = null;
    }
    child = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
    0++;
    if (prefab.length <= 0) {
    }
    // copy@539
    if (prefab.array[0](child, reg2.copy())) {
      return true;
    }
  }
  return false;
}

