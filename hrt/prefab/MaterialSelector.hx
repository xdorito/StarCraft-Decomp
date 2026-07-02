// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.$MaterialSelector extends hl.Class {
  var CONFIG_KEY: <none>;
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {inclusion: [unknown enum variant], passName: "all"};
    // <none>@334
    this.selections = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    // <none>@334
    this.blendModesSelected = <none>(alloc_array([missing expr], 0));
    this.blendModeEnabled = false;
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.$MaterialSelector.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 10)[0] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "blendModeEnabled", type: [unknown enum variant]};
      alloc_array([missing expr], 10)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendModesSelected", type: PArray([unknown enum variant])};
      alloc_array([missing expr], 10)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "selections", type: null};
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
      hrt.prefab.$MaterialSelector.serializablePropsFields = <none>(alloc_array([missing expr], 10));
    }
    return hrt.prefab.$MaterialSelector.serializablePropsFields;
  }
}

class hrt.prefab.MaterialSelector extends hrt.prefab.Prefab {
  var blendModeEnabled: Bool;
  var blendModesSelected: hl.types.ArrayObj;
  var selections: hl.types.ArrayObj;
  static var CONFIG_KEY: <none>;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.MaterialSelector, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = {inclusion: [unknown enum variant], passName: "all"};
    // <none>@334
    this.selections = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    // <none>@334
    this.blendModesSelected = <none>(alloc_array([missing expr], 0));
    this.blendModeEnabled = false;
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.$MaterialSelector.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 10)[0] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "blendModeEnabled", type: [unknown enum variant]};
      alloc_array([missing expr], 10)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "blendModesSelected", type: PArray([unknown enum variant])};
      alloc_array([missing expr], 10)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "selections", type: null};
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
      hrt.prefab.$MaterialSelector.serializablePropsFields = <none>(alloc_array([missing expr], 10));
    }
    return hrt.prefab.$MaterialSelector.serializablePropsFields;
  }

  function getPasses(filterObj: h3d.scene.Object, _: Function): hl.types.ArrayObj {
    if (local3d == null) {
      // findFirstLocal3d@4781
      local3d = this.findFirstLocal3d(null);
    }
    // alloc_array@333
    // alloc_array@333
    // <none>@334
    alloc_array([missing expr], 1)[0] = <none>(alloc_array([missing expr], 0));
    // <none>@334
    var mats = <none>(alloc_array([missing expr], 1));
    if (filterObj == null) {
      if (mats.length <= 0) {
        // __expand@84
        mats.__expand(0);
      }
      mats.array[0] = local3d.children(null, null);
    } else {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var recObj = <none>(alloc_array([missing expr], 1));
      // closure capture
      <construct0>().0 = filterObj;
      // closure capture
      <construct0>().1 = mats;
      // closure capture
      <construct0>().2 = recObj;
      // closure : <none>@31756
      if (recObj.length <= 0) {
        // __expand@84
        recObj.__expand(0);
      }
      recObj.array[0] = (o: other, _: h3d.scene.Object) -> {
        if (o.1.length <= 0) {
        }
        // concat@60
        if (o.1.length <= 0) {
          // __expand@84
          o.1.__expand(0);
        }
        o.1.array[0] = null.array[0].concat(reg1.children(null, false));
        while (reg1.children.length > 0) {
          if (reg1.children.length <= 0) {
            var c = null;
          }
          c = reg1.children.array[0];
          0++;
          if (!o.0(c)) {
            continue;
          }
          if (o.2.length <= 0) {
          }
          o.2.array[0](c);
        }
      };
      if (recObj.length <= 0) {
      }
      recObj.array[0](local3d);
    }
    // alloc_array@333
    // <none>@334
    var passes = <none>(alloc_array([missing expr], 0));
    if (this.blendModesSelected.length > 0) {
    }
    if (this.blendModeEnabled) {
      while (mats.array[0].length > 0) {
        if (mats.length <= 0) {
        }
        if (mats.length <= 0) {
        }
        if (mats.array[0].length <= 0) {
          var m = null;
        }
        m = mats.array[0].array[0];
        0++;
        if (this.blendModesSelected.length > 0) {
          if (this.blendModeEnabled) {
            // enumConstructor@16378
            // contains@73
            if (this.blendModesSelected.contains(enumConstructor(m.blendMode))) {
              // push@64
            }
            continue;
          }
        }
      }
    } else {
      // alloc_array@333
      // <none>@334
      var availablePasses = <none>(alloc_array([missing expr], 0));
      while (mats.array[0].length > 0) {
        if (mats.length <= 0) {
        }
        if (mats.length <= 0) {
        }
        if (mats.array[0].length <= 0) {
          m = null;
        }
        m = mats.array[0].array[0];
        0++;
        // getPasses@4558
        while (m.getPasses().length > 0) {
          if (m.getPasses().length <= 0) {
            var p = null;
          }
          p = m.getPasses().array[0];
          0++;
          // push@64
        }
      }
      // copy@78
      var selectionSorted = this.selections.copy();
      // closure : <none>@31757
      if ((s1: other, s2: other) -> {
        if (s1.inclusion.constructorIndex == 0) {
          return -1;
        }
        return 1;
      } == null) {
      } else {
        // closure : <none>@31758
      }
      // sort@68
      selectionSorted.sort((s1: other, s2: other) -> {
        if (s1.inclusion.constructorIndex == 0) {
          return -1;
        }
        return 1;
      }.<none>);
      while (selectionSorted.length > 0) {
        if (selectionSorted.length <= 0) {
          var s = null;
        }
        s = selectionSorted.array[0];
        0++;
        switch (s.inclusion.constructorIndex) {
          case 0:
            if (s.passName == "all") {
              while (availablePasses.length > 0) {
                if (availablePasses.length <= 0) {
                  p = null;
                }
                p = availablePasses.array[0];
                0++;
                // push@64
              }
              break;
            }
            while (availablePasses.length > 0) {
              if (availablePasses.length <= 0) {
                p = null;
              }
              p = availablePasses.array[0];
              0++;
              if (p.name == s.passName) {
                // push@64
              }
            }
          case 1:
            while (passes.length > 0) {
              if (passes.length <= 0) {
                p = null;
              }
              p = passes.array[0];
              0++;
              if (p.pass.name == s.passName) {
                // remove@74
              }
            }
        }
      }
    }
    return passes;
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
    if (obj["blendModeEnabled"] != null) {
    }
    if (obj["blendModeEnabled"]) {
    }
    this.blendModeEnabled = false;
    if (obj["blendModesSelected"] == null) {
      // alloc_array@333
      // <none>@334
    } else {
      var _a = obj["blendModesSelected"];
      // alloc_array@333
      // <none>@334
      var target = <none>(alloc_array([missing expr], 0));
      // get_length@552
      // resize@83
      target.resize(_a.get_length());
      while (_a.get_length() > 0) {
        // get_length@552
        var _elem = _a.array(0);
        var idx = 0;
        idx++;
        if (target.length <= idx) {
          // __expand@84
          target.__expand(idx);
        }
        target.array[idx] = _elem;
      }
    }
    this.blendModesSelected = target;
    if (obj["selections"] == null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = {inclusion: [unknown enum variant], passName: "all"};
      // <none>@334
    } else {
      _a = obj["selections"];
      // alloc_array@333
      // <none>@334
      target = <none>(alloc_array([missing expr], 0));
      // get_length@552
      // resize@83
      target.resize(_a.get_length());
      while (_a.get_length() > 0) {
        // get_length@552
        _elem = _a.array(0);
        idx = 0;
        idx++;
        if (_elem != null) {
          // isOfType@387
          if (!isOfType(_elem["inclusion"], $String)) {
          }
          if (_elem["inclusion"] == null) {
            // enumOrNullByName@31754
          }
        }
        if (target.length <= idx) {
          // __expand@84
          target.__expand(idx);
        }
        target.array[idx] = null;
      }
    }
    this.selections = target;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4817
    this.copyFromOther(obj);
    obj = obj;
    this.blendModeEnabled = obj.blendModeEnabled;
    this.blendModesSelected = obj.blendModesSelected;
    this.selections = obj.selections;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4818
    obj = this.copyToDynamic(obj);
    if (this.blendModeEnabled != false) {
      obj["blendModeEnabled"] = this.blendModeEnabled;
    }
    if (this.blendModesSelected.length > 0) {
      if (this.blendModesSelected == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
      } else {
        var _a = this.blendModesSelected;
        // alloc_array@333
        // <none>@334
        // alloc@626
        var target = alloc(<none>(alloc_array([missing expr], 0)), true);
        // get_length@552
        // resize@561
        target.resize(_a.get_length());
        while (_a.get_length() > 0) {
          // get_length@552
          var _elem = _a.array(0);
          var idx = 0;
          idx++;
          target.allowReinterpret(idx, _elem);
        }
      }
      obj["blendModesSelected"] = target;
    }
    if (this.selections.length > 0) {
      if (this.selections == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
      } else {
        _a = this.selections;
        // alloc_array@333
        // <none>@334
        target = <none>(alloc_array([missing expr], 0));
        // get_length@552
        // resize@83
        target.resize(_a.get_length());
        while (_a.get_length() > 0) {
          // get_length@552
          _elem = _a.array(0);
          idx = 0;
          idx++;
          if (_elem != null) {
            // enumConstructor@16378
          }
          if (target.length <= idx) {
            // __expand@84
            target.__expand(idx);
          }
          target.array[idx] = null;
        }
      }
      obj["selections"] = target;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4819
    this.postCloneInit();
  }
}

static function <none>(o: other, _: h3d.scene.Object) {
  if (o.1.length <= 0) {
  }
  // concat@60
  if (o.1.length <= 0) {
    // __expand@84
    o.1.__expand(0);
  }
  o.1.array[0] = null.array[0].concat(reg1.children(null, false));
  while (reg1.children.length > 0) {
    if (reg1.children.length <= 0) {
      var c = null;
    }
    c = reg1.children.array[0];
    0++;
    if (!o.0(c)) {
      continue;
    }
    if (o.2.length <= 0) {
    }
    o.2.array[0](c);
  }
}

static function <none>(s1: other, s2: other): Int {
  if (s1.inclusion.constructorIndex == 0) {
    return -1;
  }
  return 1;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

