// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class prefab.planet.PlanetGen extends hrt.prefab.Object3D {
  var select: hl.types.ArrayObj;
  var seed: Int;
  var gradient: <none>;
  var attribute: <none>;
  var poiPositions: <none>;
  static var MAP_GROUPS: hl.types.ArrayBytes_Int;
  static var AFFIX_GROUPS: hl.types.ArrayBytes_Int;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (prefab.planet.$PlanetGen.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 22)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "select", type: PArray([unknown enum variant])};
      alloc_array([missing expr], 22)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "seed", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "gradient", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "attribute", type: [unknown enum variant]};
      alloc_array([missing expr], 22)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "poiPositions", type: [unknown enum variant]};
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
      prefab.planet.$PlanetGen.serializablePropsFields = <none>(alloc_array([missing expr], 22));
    }
    return prefab.planet.$PlanetGen.serializablePropsFields;
  }

  static function __constructor__(parent: prefab.planet.PlanetGen, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // random@386
    this.seed = random(1048576);
    // alloc_array@333
    // <none>@334
    this.select = <none>(alloc_array([missing expr], 0));
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    initCDBData();
    if (this.local3d != null) {
      // closure : <none>@39429
      // find@3897
      var p = this.local3d.find((o: h3d.scene.Object) -> {
        // check@14
        if (prefab.planet.$PlanetObject.check(o)) {
        }
        return null;
      });
      if (p != null) {
        if (p != null) {
          if (p.parent != null) {
            // removeChild@3915
            p.parent.removeChild(p);
          }
        }
      }
    }
    if (this.attribute == null) {
      // alloc_array@333
      // <none>@334
    } else {
      // alloc_array@333
      new dynobj@10325()["attribute"] = this.attribute;
      alloc_array([missing expr], 1)[0] = new dynobj@10325();
      // <none>@334
    }
    new dynobj@10325()["id"] = null;
    new dynobj@10325()["attributes"] = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    // <none>@334
    new dynobj@10325()["resources"] = <none>(alloc_array([missing expr], 0));
    new dynobj@10325()["props"] = new dynobj@10325();
    // generate@22513
    var data = generate(new dynobj@10325(), new h3d.VectorImpl@664(1, 0, 0), this, null);
    // makePrefab@37280
    var planetPrefab = makePrefab(data, this.shared);
    planetPrefab.name = "$planet";
    var prevCurrent3d = this.shared.current3d;
    this.shared.current3d = this.local3d;
    // make@7745
    this.shared.current3d = prevCurrent3d;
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
    if (obj["select"] == null) {
      // alloc_array@333
      // <none>@334
    } else {
      var _a = obj["select"];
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
        if (_elem != null) {
        }
        if (target.length <= idx) {
          // __expand@84
          target.__expand(idx);
        }
        target.array[idx] = null;
      }
    }
    this.select = target;
    if (obj["seed"] != null) {
    } else {
      // random@386
    }
    this.seed = random(1048576);
    this.gradient = obj["gradient"];
    this.attribute = obj["attribute"];
    this.poiPositions = obj["poiPositions"];
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.select = obj.select;
    this.seed = obj.seed;
    this.gradient = obj.gradient;
    this.attribute = obj.attribute;
    this.poiPositions = obj.poiPositions;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.select.length > 0) {
      if (this.select == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
      } else {
        var _a = this.select;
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
          if (_elem != null) {
          }
          if (target.length <= idx) {
            // __expand@84
            target.__expand(idx);
          }
          target.array[idx] = null;
        }
      }
      obj["select"] = target;
    }
    // random@386
    if (this.seed != random(1048576)) {
      obj["seed"] = this.seed;
    }
    if (this.gradient != null) {
      obj["gradient"] = this.gradient;
    }
    if (this.attribute != null) {
      obj["attribute"] = this.attribute;
    }
    if (this.poiPositions != null) {
      obj["poiPositions"] = this.poiPositions;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

static function <none>(o: h3d.scene.Object): prefab.planet.PlanetObject {
  // check@14
  if (prefab.planet.$PlanetObject.check(o)) {
  }
  return null;
}

