// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fmt.fbx.$Geometry extends hl.Class {

  dynamic function __constructor__(root: hxd.fmt.fbx.BaseLibrary, _: other) {
    this.lib = l;
    this.root = root;
  }
}

class hxd.fmt.fbx.Geometry {
  var lib: hxd.fmt.fbx.BaseLibrary;
  var root: other;

  static function __constructor__(l: hxd.fmt.fbx.Geometry, root: hxd.fmt.fbx.BaseLibrary, _: other) {
    this.lib = l;
    this.root = root;
  }

  function getRoot(): other {
    return this.root;
  }

  function getVertices(): hl.types.ArrayBytes_Float {
    // get@36467
    // getFloats@36471
    return getFloats(get(this.root, "Vertices", null));
  }

  function getPolygons(): hl.types.ArrayBytes_Int {
    // get@36467
    // getInts@36491
    return getInts(get(this.root, "PolygonVertexIndex", null));
  }

  function getMaterials(): hl.types.ArrayBytes_Int {
    // get@36467
    var mats = get(this.root, "LayerElementMaterial", true);
    if (mats == null) {
      return null;
    }
    // get@36467
    // getInts@36491
    return getInts(get(mats, "Materials", null));
  }

  function getMaterialByTriangle(): hl.types.ArrayBytes_Int {
    // getMaterials@36478
    var mids = this.getMaterials();
    var pos = 0;
    var count = 0;
    // alloc_bytes@14396
    // allocI32@53
    var mats = allocI32(alloc_bytes(0), 0);
    // getPolygons@36477
    while (this.getPolygons().length > 0) {
      if (this.getPolygons().length <= 0) {
        var p = 0;
      }
      p = this.getPolygons().bytes[0 << 2];
      0++;
      count++;
      if (0 <= p) {
        continue;
      }
      reg9++;
      if (mids.length <= pos) {
        var m = 0;
      }
      m = mids.bytes[m << 2];
      var i = 0;
      while (count - 2 > i) {
        i++;
        // push@302
      }
      count = 0;
    }
    return mats;
  }

  function merge(materials: hxd.fmt.fbx.Geometry, _: hl.types.ArrayBytes_Int) {
    // getVertices@36476
    var vl = this.getVertices();
    var vcount = vl.length / 3;
    // getGeomMatrix@36487
    if (g.getGeomMatrix() == null) {
      // getGeomMatrix@36487
    }
    if (this.getGeomMatrix() != null) {
      // thrown@23
      throw thrown("Cannot merge models with geometric transform")
    }
    // getVertices@36476
    while (g.getVertices().length > 0) {
      if (g.getVertices().length <= 0) {
        var v = 0;
      }
      v = g.getVertices().bytes[0 << 3];
      0++;
      // push@166
    }
    // getPolygons@36477
    var poly = this.getPolygons();
    // getMaterials@36478
    var mats = this.getMaterials();
    if (mats.length == 1) {
      // get@36467
      if (get(this.root, "LayerElementMaterial.MappingInformationType", null).props.length <= 0) {
      }
      // toString@36469
      if (toString(get(this.root, "LayerElementMaterial.MappingInformationType", null).props.array[0]) == "AllSame") {
        var polyCount = 0;
        while (poly.length > 0) {
          if (poly.length <= 0) {
            var p = 0;
          }
          p = poly.bytes[0 << 2];
          0++;
          if (0 > p) {
            polyCount++;
          }
        }
        var m0 = if (mats.length <= 0) {
          0;
        } else {
          mats.bytes[m0 << 2];
        };
        var i = 1;
        while (polyCount > i) {
          i++;
          // push@302
        }
      }
    }
    polyCount = 0;
    // getPolygons@36477
    while (g.getPolygons().length > 0) {
      if (g.getPolygons().length <= 0) {
        p = 0;
      }
      p = g.getPolygons().bytes[0 << 2];
      0++;
      if (0 > p) {
        polyCount++;
        p = p - vcount;
      }
      p = p + vcount;
      // push@302
    }
    // getNormals@36483
    var normals = this.getNormals(null);
    // getNormals@36483
    while (g.getNormals(null).length > 0) {
      if (g.getNormals(null).length <= 0) {
        var n = 0;
      }
      n = g.getNormals(null).bytes[0 << 3];
      0++;
      // push@166
    }
    // getUVs@36486
    var uv = this.getUVs();
    // getUVs@36486
    var uv2 = g.getUVs();
    if (uv.length != uv2.length) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Different UV layer (" + uv2.length + " should be " + uv.length + ")" + "in file " + this.lib.fileName)
    }
    while (uv.length > 0) {
      i = 0;
      i++;
      if (uv.length <= i) {
        uv = null;
      }
      uv = uv.array[i];
      if (uv2.length <= i) {
        uv2 = null;
      }
      uv2 = uv2.array[i];
      var count = uv.values.length >> 1;
      while (uv2.values.length > 0) {
        if (uv2.values.length <= 0) {
          v = 0;
        }
        v = uv2.values.bytes[0 << 3];
        0++;
        // push@166
      }
      while (uv2.index.length > 0) {
        if (uv2.index.length <= 0) {
          i = 0;
        }
        i = uv2.index.bytes[0 << 2];
        0++;
        // push@302
      }
    }
    // getColors@36485
    var colors = this.getColors();
    // getColors@36485
    var colors2 = g.getColors();
    if (colors != null) {
      if (colors2 != null) {
        count = colors.values.length >> 2;
        while (colors2.values.length > 0) {
          if (colors2.values.length <= 0) {
            v = 0;
          }
          v = colors2.values.bytes[0 << 3];
          0++;
          // push@166
        }
        while (colors2.index.length > 0) {
          if (colors2.index.length <= 0) {
            i = 0;
          }
          i = colors2.index.bytes[0 << 2];
          0++;
          // push@302
        }
      } else {
        count = colors.values.length >> 2;
        // getNormals@36483
        var count2 = g.getNormals(null).length / 3;
        // push@166
        // push@166
        // push@166
        // push@166
        i = 0;
        while (count2 > i) {
          i++;
          // push@302
        }
      }
    } else {
      if (colors2 != null) {
      }
    }
    // getMaterials@36478
    var m2 = g.getMaterials();
    if (m2 == null) {
      var mid = if (materials.length <= 0) {
        0;
      } else {
        materials.bytes[mid << 2];
      };
      i = 0;
      while (polyCount > i) {
        i++;
        // push@302
      }
    } else {
      if (reg27 > 1) {
      }
      if (m2.length == 1) {
        var m = if (m2.length <= 0) {
          0;
        } else {
          m2.bytes[m << 2];
        };
        i = 0;
        while (reg27 > i) {
          i++;
          if (materials.length <= m) {
          }
          // push@302
        }
      } else {
        while (m2.length > 0) {
          if (m2.length <= 0) {
            m = 0;
          }
          m = m2.bytes[0 << 2];
          0++;
          if (materials.length <= m) {
          }
          // push@302
        }
      }
    }
  }

  function getIndexes(): other {
    var count = 0;
    var pos = 0;
    // getPolygons@36477
    var index = this.getPolygons();
    // alloc_bytes@14396
    // allocI32@53
    var vout = allocI32(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocI32@53
    var iout = allocI32(alloc_bytes(0), 0);
    while (index.length > 0) {
      if (index.length <= 0) {
        var i = 0;
      }
      i = index.bytes[0 << 2];
      0++;
      count++;
      if (0 > i) {
        if (index.length <= pos) {
          // __expand@332
          index.__expand(pos);
        }
        index.bytes[pos << 2] = -i - 1;
        var start = pos - count + 1;
        while (count > 0) {
          var n = 0;
          n++;
          if (index.length <= n + start) {
          }
          // push@302
        }
        while (reg12 - 2 > 0) {
          n = 0;
          n++;
          // push@302
          // push@302
          // push@302
        }
        if (index.length <= pos) {
          // __expand@332
          index.__expand(pos);
        }
        index.bytes[pos << 2] = i;
        count = 0;
      }
      pos++;
    }
    return {idx: iout, vidx: vout};
  }

  function getPoints(_: h3d.MatrixImpl): hl.types.ArrayObj {
    if (matrix == null) {
      // getGeomMatrix@36487
      matrix = this.getGeomMatrix();
    }
    if (matrix != null) {
      // isIdentity@4148
      if (matrix.isIdentity()) {
        matrix = null;
      }
    }
    // getVertices@36476
    var verts = this.getVertices();
    // alloc_array@333
    // <none>@334
    var points = <none>(alloc_array([missing expr], 0));
    var _this.x = 0;
    var _this.y = 0;
    var _this.z = 0;
    while (verts.length / 3 > 0) {
      var i = 0;
      i++;
      if (verts.length <= i * 3) {
        var x = 0;
      }
      x = verts.bytes[i * 3 << 3];
      if (verts.length <= i * 3 + 1) {
        var y = 0;
      }
      y = verts.bytes[i * 3 + 1 << 3];
      if (verts.length <= i * 3 + 2) {
        var z = 0;
      }
      z = verts.bytes[i * 3 + 2 << 3];
      if (matrix != null) {
        _this.x = x * matrix._11 + y * matrix._21 + z * matrix._31 + matrix._41;
        _this.y = x * matrix._12 + y * matrix._22 + z * matrix._32 + matrix._42;
        _this.z = x * matrix._13 + y * matrix._23 + z * matrix._33 + matrix._43;
        x = _this.x;
        y = _this.y;
        z = _this.z;
      }
      // push@64
    }
    return points;
  }

  function getNormals(_: h3d.MatrixImpl): hl.types.ArrayBytes_Float {
    if (matrix == null) {
      // getGeomMatrix@36487
      matrix = this.getGeomMatrix();
    }
    if (matrix != null) {
      // isIdentity@4148
      if (matrix.isIdentity()) {
        matrix = null;
      }
    }
    // processVectors@36484
    var normals = this.processVectors("LayerElementNormal", "Normals", null);
    var _this.x = 0;
    var _this.y = 0;
    var _this.z = 0;
    while (normals.length / 3 > 0) {
      var i = 0;
      i++;
      if (normals.length <= i * 3) {
        var x = 0;
      }
      x = normals.bytes[i * 3 << 3];
      if (normals.length <= i * 3 + 1) {
        var y = 0;
      }
      y = normals.bytes[i * 3 + 1 << 3];
      if (normals.length <= i * 3 + 2) {
        var z = 0;
      }
      z = normals.bytes[i * 3 + 2 << 3];
      if (matrix != null) {
        _this.x = x * matrix._11 + y * matrix._21 + z * matrix._31;
        _this.y = x * matrix._12 + y * matrix._22 + z * matrix._32;
        _this.z = x * matrix._13 + y * matrix._23 + z * matrix._33;
        // math_sqrt@15808
        _this.x = _this.x * 1 / math_sqrt(0);
        _this.y = _this.y * 1 / math_sqrt(0);
        _this.z = _this.z * 1 / math_sqrt(0);
        x = _this.x;
        y = _this.y;
        z = _this.z;
      }
      if (normals.length <= i * 3) {
        // __expand@196
        normals.__expand(i * 3);
      }
      normals.bytes[i * 3 << 3] = x;
      if (normals.length <= i * 3 + 1) {
        // __expand@196
        normals.__expand(i * 3 + 1);
      }
      normals.bytes[i * 3 + 1 << 3] = y;
      if (normals.length <= i * 3 + 2) {
        // __expand@196
        normals.__expand(i * 3 + 2);
      }
      normals.bytes[i * 3 + 2 << 3] = z;
    }
    return normals;
  }

  function processVectors(name: <none>, opt: <none>, _: other): hl.types.ArrayBytes_Float {
    opt = if (opt == null) {
      false;
    } else {
      opt;
    };
    // string@388
    // __add__@21
    // string@388
    // __add__@21
    // get@36467
    var vect = get(this.root, string(layer) + "." + string(name), opt);
    if (vect == null) {
      return null;
    }
    // getFloats@36471
    var nrm = getFloats(vect);
    // string@388
    // __add__@21
    // get@36467
    if (get(this.root, string(layer) + ".MappingInformationType", null).props.length <= 0) {
    }
    // toString@36469
    var mapping = toString(get(this.root, string(layer) + ".MappingInformationType", null).props.array[0]);
    // string@388
    // __add__@21
    // get@36467
    if (get(this.root, string(layer) + ".ReferenceInformationType", null).props.length <= 0) {
    }
    // toString@36469
    var refType = toString(get(this.root, string(layer) + ".ReferenceInformationType", null).props.array[0]);
    if (refType == "IndexToDirect") {
      // alloc_bytes@14396
      // allocF64@57
      var nout = allocF64(alloc_bytes(0), 0);
      // string@388
      // __add__@21
      // string@388
      // __add__@21
      // __add__@21
      // get@36467
      // getInts@36491
      var nrmIdx = getInts(get(this.root, string(layer) + "." + string(name) + "Index", null));
      while (nrmIdx.length > 0) {
        var i = 0;
        i++;
        if (nrmIdx.length <= i) {
        }
        if (nrm.length <= nrmIdx.bytes[i << 2] * 3) {
        }
        // push@166
        if (nrmIdx.length <= i) {
        }
        if (nrm.length <= nrmIdx.bytes[i << 2] * 3 + 1) {
        }
        // push@166
        if (nrmIdx.length <= i) {
        }
        if (nrm.length <= nrmIdx.bytes[i << 2] * 3 + 2) {
        }
        // push@166
      }
      nrm = nout;
    }
    if (mapping == "ByVertice") {
      // alloc_bytes@14396
      // allocF64@57
      nout = allocF64(alloc_bytes(0), 0);
      // getPolygons@36477
      while (this.getPolygons().length > 0) {
        if (this.getPolygons().length <= 0) {
          i = 0;
        }
        i = this.getPolygons().bytes[0 << 2];
        0++;
        var vid = i;
        if (0 > vid) {
          vid = -vid - 1;
        }
        if (nrm.length <= vid * 3) {
        }
        // push@166
        if (nrm.length <= vid * 3 + 1) {
        }
        // push@166
        if (nrm.length <= vid * 3 + 2) {
        }
        // push@166
      }
      nrm = nout;
    }
    return nrm;
  }

  function getColors(): other {
    // get@36467
    var color = get(this.root, "LayerElementColor", true);
    if (color == null) {
      return null;
    }
    // get@36467
    var index = get(color, "ColorIndex", true);
    if (index == null) {
      return null;
    }
    // get@36467
    // getFloats@36471
    // getInts@36491
    return {index: getInts(index), values: getFloats(get(color, "Colors", null))};
  }

  function getUVs(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var uvs = <none>(alloc_array([missing expr], 0));
    // getAll@36468
    while (getAll(this.root, "LayerElementUV").length > 0) {
      if (getAll(this.root, "LayerElementUV").length <= 0) {
        var v = null;
      }
      v = getAll(this.root, "LayerElementUV").array[0];
      0++;
      // get@36467
      var index = get(v, "UVIndex", true);
      // get@36467
      // getFloats@36471
      var values = getFloats(get(v, "UV", null));
      if (index == null) {
        // alloc_bytes@14396
        // allocI32@53
        index = allocI32(alloc_bytes(0), 0);
        // getPolygons@36477
        while (this.getPolygons().length > 0) {
          if (this.getPolygons().length <= 0) {
            var i = 0;
          }
          i = this.getPolygons().bytes[0 << 2];
          0++;
          if (0 > i) {
            // push@302
          }
          // push@302
        }
      }
      // getInts@36491
      index = getInts(index);
      // push@64
    }
    return uvs;
  }

  function getGeomMatrix(): h3d.MatrixImpl {
    var rot = null;
    var trans = null;
    // getParent@36440
    // getAll@36468
    while (getAll(this.lib.getParent(this.root, "Model", null), "Properties70.P").length > 0) {
      if (getAll(this.lib.getParent(this.root, "Model", null), "Properties70.P").length <= 0) {
        var p = null;
      }
      p = getAll(this.lib.getParent(this.root, "Model", null), "Properties70.P").array[0];
      0++;
      if (p.props.length <= 0) {
      }
      // toString@36469
      if (toString(p.props.array[0]) != null) {
        if (toString(p.props.array[0]).length == 17) {
          // string_compare@2484
        }
      }
      if (string_compare(toString(p.props.array[0]).bytes, "GeometricRotation", toString(p.props.array[0]).length) != 0) {
        if (toString(p.props.array[0]) != null) {
          if (toString(p.props.array[0]).length == 20) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(toString(p.props.array[0]).bytes, "GeometricTranslation", toString(p.props.array[0]).length) != 0) {
        if (p.props.length <= 4) {
        }
        if (p.props.length <= 5) {
        }
        if (p.props.length <= 6) {
        }
        if (this.lib.leftHand) {
        }
        rot = new h3d.VectorImpl@664([missing expr] * 3.141592653589793 / 180, 180 * 3.141592653589793 / 180, 180 * 3.141592653589793 / 180 * 1);
      }
      if (p.props.length <= 4) {
      }
      if (this.lib.leftHand) {
      }
      if (p.props.length <= 5) {
      }
      if (p.props.length <= 6) {
      }
      trans = new h3d.VectorImpl@664(1 * 1, 1, [missing expr]);
    }
    if (rot == null) {
      if (trans == null) {
        return null;
      }
    }
    var m = new h3d.MatrixImpl@649();
    if (rot == null) {
      // identity@4147
      m.identity();
    } else {
      // initRotation@4156
      m.initRotation(rot.x, rot.y, rot.z);
    }
    if (trans != null) {
      m._41 = m._41 + trans.x;
      m._42 = m._42 + trans.y;
      m._43 = m._43 + trans.z;
    }
    return m;
  }
}

