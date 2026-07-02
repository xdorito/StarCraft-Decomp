// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.animgraph.$BlendSpacePoint extends hl.Class {

  dynamic function __constructor__(y: other, speed: other, animPath: other, keepSync: <none>, _: other) {
    this.keepSync = true;
    this.animPath = null;
    this.speed = 1;
    this.y = 0;
    this.x = 0;
    if (x != null) {
      this.x = x;
    }
    if (y != null) {
      this.y = y;
    }
    if (speed != null) {
      this.speed = speed;
    }
    if (animPath != null) {
      this.animPath = animPath;
    }
    if (keepSync != null) {
      this.keepSync = keepSync;
    }
  }
}

class hrt.animgraph.$BlendSpace2D extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.scaleSpeedOutOfBound = false;
    this.smoothY = 0;
    this.maxY = 1;
    this.minY = -1;
    this.smoothX = 0;
    this.maxX = 1;
    this.minX = -1;
    this.animFolder = null;
    // alloc_array@333
    // <none>@334
    this.points = <none>(alloc_array([missing expr], 0));
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.animgraph.$BlendSpace2D.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 16)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "points", type: PArray([unknown enum variant])};
      alloc_array([missing expr], 16)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "animFolder", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[2] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "minX", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "maxX", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "smoothX", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[5] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "minY", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "maxY", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "smoothY", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "scaleSpeedOutOfBound", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 16)[9] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 16)[10] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[11] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 16)[15] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.animgraph.$BlendSpace2D.serializablePropsFields = <none>(alloc_array([missing expr], 16));
    }
    return hrt.animgraph.$BlendSpace2D.serializablePropsFields;
  }
}

class hrt.animgraph.BlendSpace2D extends hrt.prefab.Prefab {
  var points: hl.types.ArrayObj;
  var animFolder: <none>;
  var minX: Float;
  var maxX: Float;
  var smoothX: Float;
  var minY: Float;
  var maxY: Float;
  var smoothY: Float;
  var scaleSpeedOutOfBound: Bool;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.animgraph.BlendSpace2D, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.scaleSpeedOutOfBound = false;
    this.smoothY = 0;
    this.maxY = 1;
    this.minY = -1;
    this.smoothX = 0;
    this.maxX = 1;
    this.minX = -1;
    this.animFolder = null;
    // alloc_array@333
    // <none>@334
    this.points = <none>(alloc_array([missing expr], 0));
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.animgraph.$BlendSpace2D.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 16)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "points", type: PArray([unknown enum variant])};
      alloc_array([missing expr], 16)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "animFolder", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[2] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "minX", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "maxX", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "smoothX", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[5] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "minY", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "maxY", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "smoothY", type: [unknown enum variant]};
      alloc_array([missing expr], 16)[8] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "scaleSpeedOutOfBound", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 16)[9] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 16)[10] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[11] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[12] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[13] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 16)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 16)[15] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.animgraph.$BlendSpace2D.serializablePropsFields = <none>(alloc_array([missing expr], 16));
    }
    return hrt.animgraph.$BlendSpace2D.serializablePropsFields;
  }

  function makeAnimation(animCache: haxe.ds.StringMap, _: h3d.prim.ModelCache): h3d.anim.BlendSpace2D {
    if (animSet != null) {
    }
    animSet = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    var instPoints = <none>(alloc_array([missing expr], 0));
    while (this.points.length > 0) {
      if (this.points.length <= 0) {
        var point = null;
      }
      point = this.points.array[0];
      0++;
      var path = point.animPath;
      // get@532
      if (animSet.get(path) != null) {
        path = animSet.get(path);
      }
      if (path != "") {
      }
      if (path == null) {
        continue;
      }
      // load@11797
      // toModel@11784
      // loadAnimation@13677
      var anim = animCache.loadAnimation(hxd.res.$Loader.currentInstance.load(path).toModel(), null, null);
      anim.speed = point.speed;
    }
    var blendSpace = new h3d.anim.BlendSpace2D@1154(this.name, instPoints);
    return blendSpace;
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
    if (obj["points"] == null) {
      // alloc_array@333
      // <none>@334
    } else {
      var _a = obj["points"];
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
          // createEmptyInstance@16346
          var tmp = createEmptyInstance(hrt.animgraph.$BlendSpacePoint);
          // copyFromDynamic@31384
          tmp.copyFromDynamic(_elem);
        }
        if (target.length <= idx) {
          // __expand@84
          target.__expand(idx);
        }
        target.array[idx] = null;
      }
    }
    this.points = target;
    this.animFolder = obj["animFolder"];
    if (obj["minX"] != null) {
    }
    this.minX = -1;
    if (obj["maxX"] != null) {
    }
    this.maxX = 1;
    if (obj["smoothX"] != null) {
    }
    this.smoothX = 0;
    if (obj["minY"] != null) {
    }
    this.minY = -1;
    if (obj["maxY"] != null) {
    }
    this.maxY = 1;
    if (obj["smoothY"] != null) {
    }
    this.smoothY = 0;
    if (obj["scaleSpeedOutOfBound"] != null) {
    }
    if (obj["scaleSpeedOutOfBound"]) {
    }
    this.scaleSpeedOutOfBound = false;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4817
    this.copyFromOther(obj);
    obj = obj;
    this.points = obj.points;
    this.animFolder = obj.animFolder;
    this.minX = obj.minX;
    this.maxX = obj.maxX;
    this.smoothX = obj.smoothX;
    this.minY = obj.minY;
    this.maxY = obj.maxY;
    this.smoothY = obj.smoothY;
    this.scaleSpeedOutOfBound = obj.scaleSpeedOutOfBound;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4818
    obj = this.copyToDynamic(obj);
    if (this.points.length > 0) {
      if (this.points == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
      } else {
        var _a = this.points;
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
          if (_elem != null) {
          }
          target.allowReinterpret(idx, null);
        }
      }
      obj["points"] = target;
    }
    if (this.animFolder != null) {
      obj["animFolder"] = this.animFolder;
    }
    if (this.minX != -1) {
      obj["minX"] = this.minX;
    }
    if (this.maxX != 1) {
      obj["maxX"] = this.maxX;
    }
    if (this.smoothX != 0) {
      obj["smoothX"] = this.smoothX;
    }
    if (this.minY != -1) {
      obj["minY"] = this.minY;
    }
    if (this.maxY != 1) {
      obj["maxY"] = this.maxY;
    }
    if (this.smoothY != 0) {
      obj["smoothY"] = this.smoothY;
    }
    if (this.scaleSpeedOutOfBound != false) {
      obj["scaleSpeedOutOfBound"] = this.scaleSpeedOutOfBound;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4819
    this.postCloneInit();
  }
}

