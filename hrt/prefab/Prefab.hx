// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.$Prefab extends hl.Class {
  var emptyNameReplacement: <none>;
  var ignoreEditorOnly: Bool;
  var registry: haxe.ds.StringMap;
  var reverseRegistry: haxe.ds.StringMap;
  var extensionRegistry: haxe.ds.StringMap;
  var NULL_CHILDREN: hl.types.ArrayObj;
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function editorCopyToNewClass(newClass: hl.Class): hrt.prefab.Prefab {
    // alloc_array@333
    // getClass@15771
    alloc_array([missing expr], 2)[0] = getClass(prefab);
    alloc_array([missing expr], 2)[1] = newClass;
    // <none>@334
    // getCommonClass@24682
    var commonClass = getCommonClass(<none>(alloc_array([missing expr], 2)), hrt.prefab.$Prefab);
    // createEmptyInstance@16346
    var common = createEmptyInstance(commonClass);
    common.<field21>(prefab);
    // createEmptyInstance@16346
    var newPrefab = createEmptyInstance(newClass);
    newPrefab.<field20>(common.<field22>());
    return newPrefab;
  }

  dynamic function createFromDynamic(parent: hrt.prefab.Prefab, contextShared: hrt.prefab.ContextShared): hrt.prefab.Prefab {
    var type = data["type"];
    var cl = hrt.prefab.$Unknown;
    if (type != null) {
      // get@532
      var classEntry = hrt.prefab.$Prefab.registry.get(type);
      if (classEntry != null) {
        cl = classEntry.prefabClass;
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = parent;
    alloc_array([missing expr], 2)[1] = contextShared;
    // <none>@334
    // alloc@626
    // createInstance@16368
    var prefabInstance = createInstance(cl, alloc(<none>(alloc_array([missing expr], 2)), true));
    prefabInstance.<field20>(data);
    // field@15987
    var children = field(data, "children");
    if (children != null) {
      while (children.get_length() > 0) {
        // get_length@552
        var child = children.array(0);
        0++;
        // createFromDynamic@4844
      }
    }
    return prefabInstance;
  }

  dynamic function getClassTypeName(): <none> {
    // getClassName@15770
    // get@532
    return hrt.prefab.$Prefab.reverseRegistry.get(getClassName(cl));
  }

  dynamic function isOfType(parent: hl.Class): Bool {
    var c = original;
    while (c != null) {
      if (c == parent) {
        return true;
      }
      // getSuperClass@16364
      c = getSuperClass(c);
    }
    return false;
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.$Prefab.serializablePropsFields == null) {
      // alloc_array@333
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 7)[0] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 7)[1] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 7)[2] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 7)[3] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 7)[4] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 7)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 7)[6] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.$Prefab.serializablePropsFields = <none>(alloc_array([missing expr], 7));
    }
    return hrt.prefab.$Prefab.serializablePropsFields;
  }

  dynamic function getPrefabType(): <none> {
    // split@7
    // pop@63
    // toLowerCase@1
    var extension = path.split(".").pop().toLowerCase();
    // get@532
    return hrt.prefab.$Prefab.extensionRegistry.get(extension);
  }

  dynamic function getPrefabInfoByName(): other {
    // get@532
    return hrt.prefab.$Prefab.registry.get(name);
  }

  dynamic function handleParenting(oldParent: hrt.prefab.Prefab, newParent: hrt.prefab.Prefab, indexPos: Int) {
    if (oldParent != null) {
      if (oldParent._children != null) {
        // indexOf@75
        var oldPos = oldParent._children.indexOf(child, null);
        if (oldPos != -1) {
          // splice@69
          if (oldParent == newParent) {
            if (indexPos > oldPos) {
              indexPos--;
            }
          }
        }
        if (oldParent._children.length == 0) {
          oldParent._children = null;
        }
      }
    }
    child._parent = newParent;
    if (newParent != null) {
      if (newParent._children == null) {
        // alloc_array@333
        // <none>@334
        newParent._children = <none>(alloc_array([missing expr], 0));
      }
      // setSharedRec@4804
      child.setSharedRec(newParent.shared);
      // insert@72
      newParent._children.insert(indexPos, child);
    } else {
      var sh = new hrt.prefab.ContextShared@775(null, null, null, false);
    }
  }

  dynamic function register(prefabClass: hl.Class, extension: <none>): Bool {
    // getClassName@15770
    // set@533
    hrt.prefab.$Prefab.reverseRegistry.set(getClassName(prefabClass), typeName);
    // set@533
    hrt.prefab.$Prefab.registry.set(typeName, {extension: extension, prefabClass: prefabClass});
    if (extension != null) {
      // set@533
      hrt.prefab.$Prefab.extensionRegistry.set(extension, typeName);
    }
    return true;
  }

  dynamic function getChildrenRoots(p: hrt.prefab.Prefab, out: hl.types.ArrayObj): hl.types.ArrayObj {
    if (p._children != null) {
    }
    while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
      if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
        var c = null;
      }
      c = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
      0++;
      // check@14
      if (hrt.prefab.$Object3D.check(c)) {
      }
      if (null != null) {
        var local3d = null.local3d;
      }
      local3d = null;
      if (local3d == base) {
        // getChildrenRoots@4845
      }
      // push@64
    }
    return out;
  }

  dynamic function getSerializablePropsForClass(): Dynamic {
    return cl["getSerializablePropsStatic"]();
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.props = null;
    this.locked = false;
    this.inGameOnly = false;
    this.editorOnly = false;
    this.enabled = true;
    this._children = null;
    this.name = "";
    this.__newInit(parent, contextShared);
  }
}

// <failed to decompile class hrt.prefab.Prefab>

class hrt.prefab._Prefab.$ContextMake_Impl_ extends hl.Class {

  dynamic function fromObject3D(): hrt.prefab.ContextShared {
    return new hrt.prefab.ContextShared@775(null, null, parent, true);
  }

  dynamic function fromObject2D(): hrt.prefab.ContextShared {
    return new hrt.prefab.ContextShared@775(null, parent, null, true);
  }
}

static function <none>(p: hrt.prefab.Object2D): Bool {
  if (p.local2d != null) {
  }
  return false;
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

static function <none>(p: hrt.prefab.Object3D): Bool {
  if (p.local3d != null) {
  }
  return false;
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

