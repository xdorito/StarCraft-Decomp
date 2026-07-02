// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.$Spray extends hl.Class {
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // alloc_array@333
    // <none>@334
    this.sources = <none>(alloc_array([missing expr], 0));
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Spray.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "sources", type: PArray([unknown enum variant])};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 18)[11] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 18)[12] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 18)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$Spray.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return hrt.prefab.l3d.$Spray.serializablePropsFields;
  }

  dynamic function makePrimCircle(inner: other, rings: other): h3d.prim.Polygon {
    inner = if (inner == null) {
      0;
    } else {
      inner;
    };
    rings = if (rings == null) {
      0;
    } else {
      rings;
    };
    // alloc_array@333
    // <none>@334
    var points = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var uvs = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocI32@53
    var indices = allocI32(alloc_bytes(0), 0);
    segments++;
    var anglerad = 6.283185307179586;
    while (segments > 0) {
      var i = 0;
      i++;
      var t = i / reg15 - 1;
      var a = -anglerad / 2 + t * anglerad / 2 - -anglerad / 2;
      // math_cos@16700
      var ct = math_cos(a);
      // math_sin@16701
      var st = math_sin(a);
      while (rings + 2 > 0) {
        var r = 0;
        r++;
        var v = r / rings + 1;
        r = inner + v * 1 - inner;
        // push@64
        // push@64
      }
    }
    while (reg15 - 1 > 0) {
      i = 0;
      i++;
      while (rings + 1 > 0) {
        r = 0;
        r++;
        var idx = r + i * rings + 2;
        var nxt = r + i + 1 * rings + 2;
        // push@302
        // push@302
        // push@302
        // push@302
        // push@302
        // push@302
      }
    }
    // alloc_array@333
    // <none>@334
    while (points.length > 0) {
      if (points.length <= 0) {
        var p = null;
      }
      p = points.array[0];
      0++;
      // push@64
    }
    var verts = <none>(alloc_array([missing expr], 0));
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_UI16@32().length) {
        if (new hl.types.ArrayBytes_hl_UI16@32().length <= 0 - 1) {
          // __expand@264
          new hl.types.ArrayBytes_hl_UI16@32().__expand(0 - 1);
        }
      }
    }
    idx = new hl.types.ArrayBytes_hl_UI16@32();
    while (indices.length > 0) {
      if (indices.length <= 0) {
        i = 0;
      }
      i = indices.bytes[0 << 2];
      0++;
      // push@234
    }
    var primitive = new h3d.prim.Polygon@1556(verts, idx);
    // alloc_array@333
    // <none>@334
    while (points.length > 0) {
      if (points.length <= 0) {
        p = null;
      }
      p = points.array[0];
      0++;
      // push@64
    }
    primitive.normals = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    while (points.length > 0) {
      if (points.length <= 0) {
        p = null;
      }
      p = points.array[0];
      0++;
      // push@64
    }
    primitive.tangents = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    while (uvs.length > 0) {
      if (uvs.length <= 0) {
        var uv = null;
      }
      uv = uvs.array[0];
      0++;
      // push@64
    }
    primitive.uvs = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    while (points.length > 0) {
      if (points.length <= 0) {
        p = null;
      }
      p = points.array[0];
      0++;
      // push@64
    }
    primitive.colors = <none>(alloc_array([missing expr], 0));
    return primitive;
  }
}

class hrt.prefab.l3d.$SprayObject extends hl.Class {

  dynamic function __constructor__(parent: hrt.prefab.l3d.Spray, _: h3d.scene.Object) {
    this.spray = spray;
    // __constructor__@3962
    __constructor__(this, parent);
  }
}

class hrt.prefab.l3d.Spray extends hrt.prefab.Object3D {
  var sources: hl.types.ArrayObj;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.l3d.Spray, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // alloc_array@333
    // <none>@334
    this.sources = <none>(alloc_array([missing expr], 0));
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Spray.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "sources", type: PArray([unknown enum variant])};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 18)[11] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 18)[12] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 18)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$Spray.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return hrt.prefab.l3d.$Spray.serializablePropsFields;
  }

  static function makePrimCircle(segments: Int, inner: other, rings: other): h3d.prim.Polygon {
    inner = if (inner == null) {
      0;
    } else {
      inner;
    };
    rings = if (rings == null) {
      0;
    } else {
      rings;
    };
    // alloc_array@333
    // <none>@334
    var points = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var uvs = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocI32@53
    var indices = allocI32(alloc_bytes(0), 0);
    segments++;
    var anglerad = 6.283185307179586;
    while (segments > 0) {
      var i = 0;
      i++;
      var t = i / reg15 - 1;
      var a = -anglerad / 2 + t * anglerad / 2 - -anglerad / 2;
      // math_cos@16700
      var ct = math_cos(a);
      // math_sin@16701
      var st = math_sin(a);
      while (rings + 2 > 0) {
        var r = 0;
        r++;
        var v = r / rings + 1;
        r = inner + v * 1 - inner;
        // push@64
        // push@64
      }
    }
    while (reg15 - 1 > 0) {
      i = 0;
      i++;
      while (rings + 1 > 0) {
        r = 0;
        r++;
        var idx = r + i * rings + 2;
        var nxt = r + i + 1 * rings + 2;
        // push@302
        // push@302
        // push@302
        // push@302
        // push@302
        // push@302
      }
    }
    // alloc_array@333
    // <none>@334
    while (points.length > 0) {
      if (points.length <= 0) {
        var p = null;
      }
      p = points.array[0];
      0++;
      // push@64
    }
    var verts = <none>(alloc_array([missing expr], 0));
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_UI16@32().length) {
        if (new hl.types.ArrayBytes_hl_UI16@32().length <= 0 - 1) {
          // __expand@264
          new hl.types.ArrayBytes_hl_UI16@32().__expand(0 - 1);
        }
      }
    }
    idx = new hl.types.ArrayBytes_hl_UI16@32();
    while (indices.length > 0) {
      if (indices.length <= 0) {
        i = 0;
      }
      i = indices.bytes[0 << 2];
      0++;
      // push@234
    }
    var primitive = new h3d.prim.Polygon@1556(verts, idx);
    // alloc_array@333
    // <none>@334
    while (points.length > 0) {
      if (points.length <= 0) {
        p = null;
      }
      p = points.array[0];
      0++;
      // push@64
    }
    primitive.normals = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    while (points.length > 0) {
      if (points.length <= 0) {
        p = null;
      }
      p = points.array[0];
      0++;
      // push@64
    }
    primitive.tangents = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    while (uvs.length > 0) {
      if (uvs.length <= 0) {
        var uv = null;
      }
      uv = uvs.array[0];
      0++;
      // push@64
    }
    primitive.uvs = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    while (points.length > 0) {
      if (points.length <= 0) {
        p = null;
      }
      p = points.array[0];
      0++;
      // push@64
    }
    primitive.colors = <none>(alloc_array([missing expr], 0));
    return primitive;
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    return new hrt.prefab.l3d.SprayObject@27552(this, parent3d);
  }

  function makeInstance() {
    // makeInstance@4862
    this.makeInstance();
    if (this._children != null) {
      // closure : <none>@33417
      if ((c1: hrt.prefab.Prefab, c2: hrt.prefab.Prefab) -> {
        // isOfType@387
        if (isOfType(c1, hrt.prefab.$Object3D)) {
          return -1;
        }
        return 1;
      } == null) {
      } else {
        // closure : <none>@33418
      }
      // sort@68
      this._children.sort((c1: hrt.prefab.Prefab, c2: hrt.prefab.Prefab) -> {
        // isOfType@387
        if (isOfType(c1, hrt.prefab.$Object3D)) {
          return -1;
        }
        return 1;
      }.<none>);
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
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@4878
    this.copyFromDynamic(obj);
    if (obj["sources"] == null) {
      // alloc_array@333
      // <none>@334
    } else {
      var _a = obj["sources"];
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
    this.sources = target;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.sources = obj.sources;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.sources.length > 0) {
      if (this.sources == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
      } else {
        var _a = this.sources;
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
      obj["sources"] = target;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

static function <none>(c1: hrt.prefab.Prefab, c2: hrt.prefab.Prefab): Int {
  // isOfType@387
  if (isOfType(c1, hrt.prefab.$Object3D)) {
    return -1;
  }
  return 1;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

