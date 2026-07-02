// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.$Shape extends hl.Enum {
  var Box: other;
  var Custom: other;

  dynamic function Sphere(_: Int): other {
    return Sphere(reg0, reg1);
  }

  dynamic function Disc(_: Float, _: Float, _: Int): other {
    return Disc(reg0, reg1, reg2, reg3);
  }

  dynamic function Capsule(_: Int, _: Int): other {
    return Capsule(reg0, reg1, reg2);
  }

  dynamic function Quad(): other {
    return Quad(reg0);
  }
}

class hrt.prefab.l3d.$Polygon extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.color = -1;
    this.shape = Quad(0);
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getPrimCache(): haxe.ds.EnumValueMap {
    var engine = h3d.$Engine.CURRENT;
    // get@2568
    var cache = engine.resCache.get(hrt.prefab.l3d.$Polygon);
    if (cache == null) {
      cache = new haxe.ds.EnumValueMap@2251();
      // set@2567
      engine.resCache.set(hrt.prefab.l3d.$Polygon, cache);
    }
    return cache;
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Polygon.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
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
      hrt.prefab.l3d.$Polygon.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return hrt.prefab.l3d.$Polygon.serializablePropsFields;
  }

  dynamic function createPrimitive(): h3d.prim.Polygon {
    var uvs = null;
    var points = null;
    var indices = null;
    switch (shape.constructorIndex) {
      case 0:
        var subdivision = shape.0;
        var size = subdivision + 1;
        var cellCount = size * size;
        // alloc_array@333
        // <none>@334
        points = <none>(alloc_array([missing expr], 0));
        while (size + 1 > 0) {
          var y = 0;
          y++;
          while (size + 1 > 0) {
            var x = 0;
            x++;
            // push@64
          }
        }
        // alloc_bytes@14396
        // allocI32@53
        indices = allocI32(alloc_bytes(0), 0);
        while (size > 0) {
          y = 0;
          y++;
          while (reg9 > 0) {
            x = 0;
            x++;
            var i = x + y * reg16 + 1;
            if (i % 2 == 0) {
              // push@302
              // push@302
              // push@302
              // push@302
              // push@302
              // push@302
            }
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
            var v = null;
          }
          v = points.array[0];
          0++;
          // push@64
        }
        uvs = <none>(alloc_array([missing expr], 0));
      case 1:
        var segments = shape.0;
        var angle = shape.1;
        var inner = shape.2;
        var rings = shape.3;
        // alloc_array@333
        // <none>@334
        points = <none>(alloc_array([missing expr], 0));
        // alloc_array@333
        // <none>@334
        uvs = <none>(alloc_array([missing expr], 0));
        // alloc_bytes@14396
        // allocI32@53
        indices = allocI32(alloc_bytes(0), 0);
        angle = 360;
        segments++;
        var anglerad = angle * 3.141592653589793 / 180;
        while (segments > 0) {
          i = 0;
          i++;
          var t = i / reg8 - 1;
          var a = -anglerad / 2 + t * anglerad / 2 - -anglerad / 2;
          // math_cos@16700
          var ct = math_cos(a);
          // math_sin@16701
          var st = math_sin(a);
          while (rings + 2 > 0) {
            var r = 0;
            r++;
            v = r / rings + 1;
            r = inner + v * 1 - inner;
            // push@64
            // push@64
          }
        }
        while (reg8 - 1 > 0) {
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
      case 3:
        var sw = shape.0;
        var sh = shape.1;
        var sp = new h3d.prim.Sphere@4977(1, sw, sh, null);
        sp = new h3d.prim.Sphere@4977();
        // addNormals@23884
        sp.addNormals();
        // addTangents@9346
        sp.addTangents();
        return sp;
        sw = shape.0;
        sh = shape.1;
        var axis = shape.2;
        var cp = new h3d.prim.Capsule@6049(1, 1, sw, axis);
        return cp;
        var bp = new h3d.prim.Cube@4362(null, null, null, true);
        bp = new h3d.prim.Cube@4362();
        return bp;
    }
    while (points.length > 0) {
      if (points.length <= 0) {
        var p = null;
      }
      p = points.array[0];
      0++;
    }
    var verts = uvs;
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_UI16@32().length) {
        if (new hl.types.ArrayBytes_hl_UI16@32().length <= 0 - 1) {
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
    }
    var primitive = new h3d.prim.Polygon@1556(verts, idx);
    while (points.length > 0) {
      if (points.length <= 0) {
        p = null;
      }
      p = points.array[0];
      0++;
    }
    while (points.length > 0) {
      if (points.length <= 0) {
        p = null;
      }
      p = points.array[0];
      0++;
    }
    while (uvs.length > 0) {
      if (uvs.length <= 0) {
        var uv = null;
      }
      uv = uvs.array[0];
      0++;
    }
    while (points.length > 0) {
      if (points.length <= 0) {
        p = null;
      }
      p = points.array[0];
      0++;
    }
    return primitive;
  }
}

class hrt.prefab.l3d.$GenSDF extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.len__ = 0;
    this.points__ = new hl.types.ArrayObj@45();
    // __constructor__@3459
    __constructor__(this);
  }
}

class hrt.prefab.l3d.$WorldProjectedCollider extends hl.Class {

  dynamic function __constructor__(groundCollide: hrt.prefab.l3d.Polygon, _: Function) {
    this.polygon = polygon;
    this.groundCollide = groundCollide;
  }
}

class hrt.prefab.l3d.$ProjectedDisplay extends hl.Class {

  dynamic function __constructor__(parent: hrt.prefab.l3d.Polygon, _: h3d.scene.Object) {
    this.dirty = false;
    this.texWidth = 128;
    // __constructor__@3962
    __constructor__(this, parent);
    this.polygon = polygon;
    var decalPrefab = new hrt.prefab.l3d.Decal@27070(null, null);
    decalPrefab.renderMode = "Terrain";
    decalPrefab.blendMode = [unknown enum variant];
    var r = null;
    if (false) {
    }
    this.decal = null;
    var e = h3d.$Engine.CURRENT;
    this.sdf = new hrt.shader.SDF@27630();
    [missing expr][0] = [unknown enum variant];
    this.texture = new h3d.mat.Texture@340(this.texWidth, this.texWidth, [missing expr], [unknown enum variant]);
    // closure capture
    <construct0>().0 = e;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@33487
    var shader = [missing expr];
  }
}

class hrt.prefab.l3d.Polygon extends hrt.prefab.Object3D {
  var shape: other;
  var points: hl.types.ArrayObj;
  var color: Int;
  var cachedCollider: h3d.col.Collider;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.l3d.Polygon, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.color = -1;
    this.shape = Quad(0);
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getPrimCache(): haxe.ds.EnumValueMap {
    var engine = h3d.$Engine.CURRENT;
    // get@2568
    var cache = engine.resCache.get(hrt.prefab.l3d.$Polygon);
    if (cache == null) {
      cache = new haxe.ds.EnumValueMap@2251();
      // set@2567
      engine.resCache.set(hrt.prefab.l3d.$Polygon, cache);
    }
    return cache;
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$Polygon.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: -1, hasSetter: false, meta: new dynobj@10325(), name: "color", type: [unknown enum variant]};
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
      hrt.prefab.l3d.$Polygon.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return hrt.prefab.l3d.$Polygon.serializablePropsFields;
  }

  static function createPrimitive(shape: other): h3d.prim.Polygon {
    var uvs = null;
    var points = null;
    var indices = null;
    switch (shape.constructorIndex) {
      case 0:
        var subdivision = shape.0;
        var size = subdivision + 1;
        var cellCount = size * size;
        // alloc_array@333
        // <none>@334
        points = <none>(alloc_array([missing expr], 0));
        while (size + 1 > 0) {
          var y = 0;
          y++;
          while (size + 1 > 0) {
            var x = 0;
            x++;
            // push@64
          }
        }
        // alloc_bytes@14396
        // allocI32@53
        indices = allocI32(alloc_bytes(0), 0);
        while (size > 0) {
          y = 0;
          y++;
          while (reg9 > 0) {
            x = 0;
            x++;
            var i = x + y * reg16 + 1;
            if (i % 2 == 0) {
              // push@302
              // push@302
              // push@302
              // push@302
              // push@302
              // push@302
            }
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
            var v = null;
          }
          v = points.array[0];
          0++;
          // push@64
        }
        uvs = <none>(alloc_array([missing expr], 0));
      case 1:
        var segments = shape.0;
        var angle = shape.1;
        var inner = shape.2;
        var rings = shape.3;
        // alloc_array@333
        // <none>@334
        points = <none>(alloc_array([missing expr], 0));
        // alloc_array@333
        // <none>@334
        uvs = <none>(alloc_array([missing expr], 0));
        // alloc_bytes@14396
        // allocI32@53
        indices = allocI32(alloc_bytes(0), 0);
        angle = 360;
        segments++;
        var anglerad = angle * 3.141592653589793 / 180;
        while (segments > 0) {
          i = 0;
          i++;
          var t = i / reg8 - 1;
          var a = -anglerad / 2 + t * anglerad / 2 - -anglerad / 2;
          // math_cos@16700
          var ct = math_cos(a);
          // math_sin@16701
          var st = math_sin(a);
          while (rings + 2 > 0) {
            var r = 0;
            r++;
            v = r / rings + 1;
            r = inner + v * 1 - inner;
            // push@64
            // push@64
          }
        }
        while (reg8 - 1 > 0) {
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
      case 3:
        var sw = shape.0;
        var sh = shape.1;
        var sp = new h3d.prim.Sphere@4977(1, sw, sh, null);
        sp = new h3d.prim.Sphere@4977();
        // addNormals@23884
        sp.addNormals();
        // addTangents@9346
        sp.addTangents();
        return sp;
        sw = shape.0;
        sh = shape.1;
        var axis = shape.2;
        var cp = new h3d.prim.Capsule@6049(1, 1, sw, axis);
        return cp;
        var bp = new h3d.prim.Cube@4362(null, null, null, true);
        bp = new h3d.prim.Cube@4362();
        return bp;
    }
    while (points.length > 0) {
      if (points.length <= 0) {
        var p = null;
      }
      p = points.array[0];
      0++;
    }
    var verts = uvs;
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_UI16@32().length) {
        if (new hl.types.ArrayBytes_hl_UI16@32().length <= 0 - 1) {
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
    }
    var primitive = new h3d.prim.Polygon@1556(verts, idx);
    while (points.length > 0) {
      if (points.length <= 0) {
        p = null;
      }
      p = points.array[0];
      0++;
    }
    while (points.length > 0) {
      if (points.length <= 0) {
        p = null;
      }
      p = points.array[0];
      0++;
    }
    while (uvs.length > 0) {
      if (uvs.length <= 0) {
        var uv = null;
      }
      uv = uvs.array[0];
      0++;
    }
    while (points.length > 0) {
      if (points.length <= 0) {
        p = null;
      }
      p = points.array[0];
      0++;
    }
    return primitive;
  }

  function save(): Dynamic {
    // save@4811
    var data = this.save();
    data.kind = this.shape.constructorIndex;
    switch (this.shape.constructorIndex) {
      case 0:
        // enumParameters@16381
        data.args = enumParameters(this.shape);
      case 1:
        // enumParameters@16381
        data.args = enumParameters(this.shape);
      case 2:
        // alloc_array@333
        // <none>@334
        while (this.points.length > 0) {
          reg12++;
          if (this.points.length <= 0) {
            var p = null;
          }
          p = this.points.array[0];
          // push@64
        }
        data.points = <none>(alloc_array([missing expr], 0));
      case 3:
        // enumParameters@16381
        data.args = enumParameters(this.shape);
      case 4:
        // enumParameters@16381
        data.args = enumParameters(this.shape);
      case 5:
        // enumParameters@16381
        data.args = enumParameters(this.shape);
    }
    return data;
  }

  function load(_: Dynamic) {
    // load@4809
    this.load(obj);
    switch (obj["kind"]) {
      case 2:
        this.shape = [unknown enum variant];
        var list = obj["points"];
        // alloc_array@333
        // <none>@334
        while (list.get_length() > 0) {
          // get_length@552
          var pt = list.array(0);
          0++;
          // push@64
        }
        this.points = <none>(alloc_array([missing expr], 0));
      case 4:
        var params = obj["args"];
        if (params == null) {
          // alloc_array@333
          alloc_array([missing expr], 3)[0] = 0;
          alloc_array([missing expr], 3)[1] = 0;
          alloc_array([missing expr], 3)[2] = 0;
          // <none>@334
          // alloc@626
          params = alloc(<none>(alloc_array([missing expr], 3)), true);
        }
        // get_length@552
        if (params.get_length() == 2) {
          // push@559
        }
        // createEnumIndex@16371
        this.shape = createEnumIndex(hrt.prefab.l3d.$Shape, obj["kind"], params);
      case 0:
        if (obj["args"] == null) {
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = 0;
          // <none>@334
          // alloc@626
        }
        // createEnumIndex@16371
        this.shape = createEnumIndex(hrt.prefab.l3d.$Shape, obj["kind"], obj["args"]);
    }
  }

  function copy(_: hrt.prefab.Prefab) {
    // copy@4810
    this.copy(obj);
    var p = obj;
    this.shape = p.shape;
    this.points = p.points;
  }

  function setShape(_: other) {
    this.shape = newShape;
    // alloc_array@333
    // <none>@334
    this.points = <none>(alloc_array([missing expr], 0));
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    var mesh = this.local3d;
    if (mesh != null) {
      // makePrimitive@20973
      // set_primitive@4405
    }
    mesh.material.mshader.color__.x = this.color >> 16 && 255 / 255;
    mesh.material.mshader.color__.y = this.color >> 8 && 255 / 255;
    mesh.material.mshader.color__.z = this.color && 255 / 255;
    mesh.material.mshader.color__.w = this.color >> 24 / 255;
  }

  function makePrimitive(): h3d.prim.Polygon {
    this.cachedCollider = null;
    if (this.shape == [unknown enum variant]) {
      // generateCustomPolygon@20977
      return this.generateCustomPolygon();
    }
    var cache = getPrimCache();
    // get@13570
    var primitive = cache.get(this.shape);
    if (primitive != null) {
      return primitive;
    }
    // createPrimitive@20961
    primitive = createPrimitive(this.shape);
    // incref@4471
    primitive.incref();
    // set@13569
    cache.set(this.shape, primitive);
    return primitive;
  }

  function localRayIntersection(_: h3d.col.Ray): Float {
    if (this.cachedCollider == null) {
      // makePrimitive@20973
      var prim = this.makePrimitive();
      this.cachedCollider = prim.refCount();
    }
    return this.cachedCollider.<field0>(ray, true);
  }

  function getPolygonBounds(): hl.types.ArrayObj {
    switch (this.shape.constructorIndex) {
      case 0:
        var subdivision = this.shape.0;
        // alloc_array@333
        alloc_array([missing expr], 4)[0] = new h2d.col.PointImpl@447(-0.5, -0.5);
        alloc_array([missing expr], 4)[1] = new h2d.col.PointImpl@447(0.5, -0.5);
        alloc_array([missing expr], 4)[2] = new h2d.col.PointImpl@447(0.5, 0.5);
        alloc_array([missing expr], 4)[3] = new h2d.col.PointImpl@447(-0.5, 0.5);
        // <none>@334
        return <none>(alloc_array([missing expr], 4));
        var segments = this.shape.0;
        var angle = this.shape.1;
        angle = 360;
        segments++;
        var anglerad = angle * 3.141592653589793 / 180;
        // alloc_array@333
        // <none>@334
        while (segments > 0) {
          var i = 0;
          i++;
          var t = i / reg24 - 1;
          var a = -anglerad / 2 + t * anglerad / 2 - -anglerad / 2;
          // math_cos@16700
          var ct = math_cos(a);
          // math_sin@16701
          var st = math_sin(a);
          // push@64
        }
        return <none>(alloc_array([missing expr], 0));
        // alloc_array@333
        // <none>@334
        while (this.points.length > 0) {
          reg24++;
          if (this.points.length <= 0) {
            var p = null;
          }
          p = this.points.array[0];
          // push@64
        }
        return <none>(alloc_array([missing expr], 0));
        return null;
        return null;
        return null;
    }
    return null;
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    // makePrimitive@20973
    var primitive = this.makePrimitive();
    var mesh = new h3d.scene.Mesh@794(primitive, null, parent3d);
    // set_props@4298
    // set_culling@3494
    return mesh;
  }

  function generateCustomPolygon(): h3d.prim.Polygon {
    var polyPrim = null;
    if (this.points != null) {
      // fastTriangulate@29498
      var indexes = fastTriangulate(this.points);
      if (0 > 0) {
        if (0 > new hl.types.ArrayBytes_hl_UI16@32().length) {
          if (new hl.types.ArrayBytes_hl_UI16@32().length <= 0 - 1) {
            // __expand@264
            new hl.types.ArrayBytes_hl_UI16@32().__expand(0 - 1);
          }
        }
      }
      var idx = new hl.types.ArrayBytes_hl_UI16@32();
      while (indexes.length > 0) {
        if (indexes.length <= 0) {
          var i = 0;
        }
        i = indexes.bytes[0 << 2];
        0++;
        // push@234
      }
      // alloc_array@333
      // <none>@334
      var pts = <none>(alloc_array([missing expr], 0));
      while (this.points.length > 0) {
        reg11++;
        if (this.points.length <= 0) {
          var p = null;
        }
        p = this.points.array[0];
        // push@64
      }
      polyPrim = new h3d.prim.Polygon@1556(pts, idx);
      polyPrim.<field15>();
      polyPrim.<field16>();
      // addTangents@9346
      polyPrim.addTangents();
    }
    return polyPrim;
  }

  function getPrimitive(): h3d.prim.Polygon {
    var mesh = this.local3d;
    // check@14
    if (h3d.prim.$Polygon.check(mesh.primitive)) {
    }
    return null;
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
    if (obj["color"] != null) {
    }
    this.color = -1;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.shape = obj.shape;
    this.points = obj.points;
    this.color = obj.color;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.color != -1) {
      obj["color"] = this.color;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
  }
}

class hrt.prefab.l3d.WorldProjectedCollider extends h3d.col.Collider {
  var polygon: hrt.prefab.l3d.Polygon;
  var groundCollide: Function;

  static function __constructor__(polygon: hrt.prefab.l3d.WorldProjectedCollider, groundCollide: hrt.prefab.l3d.Polygon, _: Function) {
    this.polygon = polygon;
    this.groundCollide = groundCollide;
  }

  function rayIntersection(bestMatch: h3d.col.Ray, _: Bool): Float {
    var groundCollision = this.groundCollide(ray);
    return -1;
    var pos = new h3d.VectorImpl@664(ray.px + groundCollision * ray.lx, ray.py + groundCollision * ray.ly, ray.pz + groundCollision * ray.lz);
    // contains@33460
    if (this.contains(pos)) {
      return groundCollision - 0.01;
    }
    return -1;
  }

  function contains(_: h3d.VectorImpl): Bool {
    // getInvPos@3902
    var inv = this.polygon.local3d.getInvPos();
    pos = new h3d.VectorImpl@664(pos.x * inv._11 + pos.y * inv._21 + pos.z * inv._31 + inv._41, pos.x * inv._12 + pos.y * inv._22 + pos.z * inv._32 + inv._42, pos.x * inv._13 + pos.y * inv._23 + pos.z * inv._33 + inv._43);
    // contains@29516
    return contains(this.polygon.points, new h2d.col.PointImpl@447(pos.x, pos.y), null);
  }

  function inFrustum(localMatrix: h3d.col.Frustum, _: h3d.MatrixImpl): Bool {
    // thrown@23
    throw thrown("implement")
  }

  function inSphere(_: h3d.col.Sphere): Bool {
    // thrown@23
    throw thrown("implement")
  }

  function dimension(): Float {
    // check@14
    if (hrt.prefab.l3d.$ProjectedDisplay.check(this.polygon.local3d)) {
    }
    return null.decal.scaleX;
  }

  function closestPoint(_: h3d.VectorImpl): h3d.VectorImpl {
    // thrown@23
    throw thrown("implement")
  }

  function makeDebugObj(): h3d.scene.Object {
    return null;
  }
}

class hrt.prefab.l3d.ProjectedDisplay extends h3d.scene.Object {
  var polygon: hrt.prefab.l3d.Polygon;
  var texture: h3d.mat.Texture;
  var decal: h3d.scene.pbr.Decal;
  var sdf: hrt.shader.SDF;
  var texWidth: Int;
  var dirty: Bool;

  static function __constructor__(polygon: hrt.prefab.l3d.ProjectedDisplay, parent: hrt.prefab.l3d.Polygon, _: h3d.scene.Object) {
    this.dirty = false;
    this.texWidth = 128;
    // __constructor__@3962
    __constructor__(this, parent);
    this.polygon = polygon;
    var decalPrefab = new hrt.prefab.l3d.Decal@27070(null, null);
    decalPrefab.renderMode = "Terrain";
    decalPrefab.blendMode = [unknown enum variant];
    var r = null;
    if (false) {
    }
    this.decal = null;
    var e = h3d.$Engine.CURRENT;
    this.sdf = new hrt.shader.SDF@27630();
    [missing expr][0] = [unknown enum variant];
    this.texture = new h3d.mat.Texture@340(this.texWidth, this.texWidth, [missing expr], [unknown enum variant]);
    // closure capture
    <construct0>().0 = e;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@33487
    var shader = [missing expr];
  }

  function sync(_: h3d.scene.RenderContext) {
    if (this.dirty) {
      // regenerateImpl@33468
      this.regenerateImpl();
    }
    // sync@3931
    this.sync(ctx);
  }

  function regenerate() {
    this.dirty = true;
  }

  function regenerateImpl() {
    this.dirty = false;
    var points = this.polygon.points;
    if (points == null) {
      return;
    }
    this.sdf.bgColor__.x = this.polygon.color >> 16 && 255 / 255;
    this.sdf.bgColor__.y = this.polygon.color >> 8 && 255 / 255;
    this.sdf.bgColor__.z = this.polygon.color && 255 / 255;
    this.sdf.bgColor__.w = this.polygon.color >> 24 / 255;
    this.sdf.bgColor__.w = 0;
    this.sdf.fgColor__.x = this.polygon.color >> 16 && 255 / 255;
    this.sdf.fgColor__.y = this.polygon.color >> 8 && 255 / 255;
    this.sdf.fgColor__.z = this.polygon.color && 255 / 255;
    this.sdf.fgColor__.w = this.polygon.color >> 24 / 255;
    this.sdf.fgColor__.w = this.sdf.fgColor__.w * 0.5;
    var bounds.xMin = 100000000000000000000;
    var bounds.yMin = 100000000000000000000;
    var bounds.xMax = -100000000000000000000;
    var bounds.yMax = -100000000000000000000;
    while (points.length > 0) {
      if (points.length <= 0) {
        var point = null;
      }
      point = points.array[0];
      0++;
      bounds.xMin = point.x;
      bounds.xMax = point.x;
      bounds.yMin = point.y;
      bounds.yMax = point.y;
    }
    var min = bounds.xMin;
    var max = bounds.xMax;
    min = bounds.yMin;
    max = bounds.yMax;
    if (this.decal.scaleX != max - min) {
      if (true) {
        this.decal.flags = this.decal.flags || 1;
      } else {
        this.decal.flags = this.decal.flags && 1 ^ -1;
      }
      if (true) {
        if (this.decal.flags && 131072 != 0) {
          this.decal.flags = this.decal.flags || 262144;
        }
      }
    }
    this.decal.scaleX = max - min;
    if (this.decal.scaleY != max - min) {
      if (true) {
        this.decal.flags = this.decal.flags || 1;
      } else {
        this.decal.flags = this.decal.flags && 1 ^ -1;
      }
      if (true) {
        if (this.decal.flags && 131072 != 0) {
          this.decal.flags = this.decal.flags || 262144;
        }
      }
    }
    this.decal.scaleY = max - min;
    if (this.decal.scaleZ != 100) {
      if (true) {
        this.decal.flags = this.decal.flags || 1;
      } else {
        this.decal.flags = this.decal.flags && 1 ^ -1;
      }
      if (true) {
        if (this.decal.flags && 131072 != 0) {
          this.decal.flags = this.decal.flags || 262144;
        }
      }
    }
    this.decal.scaleZ = 100;
    var center.x = min + max * 0.5;
    var center.y = min + max * 0.5;
    if (this.decal.x != center.x) {
      if (true) {
        this.decal.flags = this.decal.flags || 1;
      } else {
        this.decal.flags = this.decal.flags && 1 ^ -1;
      }
      if (true) {
        if (this.decal.flags && 131072 != 0) {
          this.decal.flags = this.decal.flags || 262144;
        }
      }
    }
    this.decal.x = center.x;
    if (this.decal.y != center.y) {
      if (true) {
        this.decal.flags = this.decal.flags || 1;
      } else {
        this.decal.flags = this.decal.flags && 1 ^ -1;
      }
      if (true) {
        if (this.decal.flags && 131072 != 0) {
          this.decal.flags = this.decal.flags || 262144;
        }
      }
    }
    this.decal.y = center.y;
    if (this.decal.z != 0) {
      if (true) {
        this.decal.flags = this.decal.flags || 1;
      } else {
        this.decal.flags = this.decal.flags && 1 ^ -1;
      }
      if (true) {
        if (this.decal.flags && 131072 != 0) {
          this.decal.flags = this.decal.flags || 262144;
        }
      }
    }
    this.decal.z = 0;
    center.x = min + max * 0.5;
    center.y = min + max * 0.5;
    // closure capture
    <construct0>().0 = min;
    // closure capture
    <construct0>().1 = max;
    // closure capture
    <construct0>().2 = center.x;
    // closure capture
    <construct0>().3 = center.y;
    // closure : <none>@33488
    var localToTexCoord = (point: other, _: h2d.col.PointImpl) -> {
      point = new h2d.col.PointImpl@447(reg1.x, reg1.y);
      point = new h2d.col.PointImpl@447(point.x - point.2, point.y - point.3);
      var scale = 1 / point.1 - point.0;
      point.x = point.x * scale;
      point.y = point.y * scale;
      point.x = point.x + 0.5;
      point.y = point.y + 0.5;
      return point;
    };
    var shader = new hrt.prefab.l3d.GenSDF@27609();
    while (256 > 0) {
      var i = 0;
      i++;
      var pt = new h3d.Vector4Impl@323(0, 0, 0, 1);
      if (shader.points__.length <= i) {
      }
      shader.points__.array[i] = pt;
      if (points.length > i) {
        if (points.length <= i) {
        }
        var local = localToTexCoord(points.array[i]);
      }
    }
    var bitmap = new h2d.Bitmap@1107([missing expr], null);
  }

  function onRemove() {
    if (this.texture != null) {
      // dispose@2617
      this.texture.dispose();
    }
    // onRemove@3914
    this.onRemove();
  }
}

static function <none>(_: other) {
  h3d.$Engine.CURRENT = reg0.0;
  // setCurrent@2996
  reg0.0.window.setCurrent();
  // regenerate@33467
  reg0.1.regenerate();
}

static function <none>(point: other, _: h2d.col.PointImpl): h2d.col.PointImpl {
  point = new h2d.col.PointImpl@447(reg1.x, reg1.y);
  point = new h2d.col.PointImpl@447(point.x - point.2, point.y - point.3);
  var scale = 1 / point.1 - point.0;
  point.x = point.x * scale;
  point.y = point.y * scale;
  point.x = point.x + 0.5;
  point.y = point.y + 0.5;
  return point;
}

