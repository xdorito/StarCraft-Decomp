// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.prim.HMDModel extends h3d.prim.MeshPrimitive {
  var model: hxd.fmt.hmd.Model;
  var lods: hl.types.ArrayObj;
  var dataPosition: Int;
  var indexCount: Int;
  var indexesTriPos: hl.types.ArrayBytes_Int;
  var lib: hxd.fmt.hmd.Library;
  var curMaterial: Int;
  var collider: h3d.col.Collider;
  var normalsRecomputed: <none>;
  var blendshape: h3d.prim.Blendshape;
  var lodConfig: hl.types.ArrayBytes_Float;
  var colliderData: h3d.prim.ColliderData;

  static function __constructor__(model: h3d.prim.HMDModel, dataPos: hxd.fmt.hmd.Model, lib: Int, lods: hxd.fmt.hmd.Library, _: hl.types.ArrayObj) {
    this.lodConfig = null;
    // __constructor__@4684
    __constructor__(this);
    this.model = model;
    // alloc_array@333
    if (lib.header.geometries.length <= model.geometry) {
    }
    alloc_array([missing expr], 1)[0] = lib.header.geometries.array[model.geometry];
    // <none>@334
    this.lods = <none>(alloc_array([missing expr], 1));
    if (lods != null) {
      while (lods.length > 0) {
        if (lods.length <= 0) {
          var lod = null;
        }
        lod = lods.array[0];
        0++;
        if (lib.header.geometries.length <= lod.geometry) {
        }
        // push@64
      }
    }
    this.dataPosition = dataPos;
    this.lib = lib;
    if (lib.header.shapes != null) {
      if (lib.header.shapes.length > 0) {
        this.blendshape = new h3d.prim.Blendshape@763(this);
      }
    }
    if (lib.header.colliders != null) {
      if (lib.header.colliders.length > 0) {
        // fromHmd@4737
        this.colliderData = fromHmd(this);
      }
    }
  }

  function get_data(): hxd.fmt.hmd.Geometry {
    if (this.lods.length <= 0) {
    }
    return this.lods.array[0];
  }

  function getPath(): <none> {
    return this.lib.resource.entry.<field10>();
  }

  function hasInput(_: <none>): Bool {
    // hasInput@4678
    if (!this.hasInput(name)) {
      // get_data@4685
      // hasInput@2700
    }
    if (!this.get_data().vertexFormat.hasInput(name, null)) {
    }
    return true;
  }

  function triCount(): Int {
    // get_data@4685
    // get_indexCount@4732
    return this.get_data().get_indexCount() / 3;
  }

  function vertexCount(): Int {
    // get_data@4685
    return this.get_data().vertexCount;
  }

  function getBounds(): h3d.col.Bounds {
    // get_data@4685
    return this.get_data().bounds;
  }

  function selectMaterial(lod: Int, _: Int) {
    // get_data@4685
    this.curMaterial = material + lod * this.get_data().indexCounts.length;
  }

  function getMaterialIndexStart(lod: Int, _: other): Int {
    lod = if (lod == null) {
      0;
    } else {
      lod;
    };
    // get_data@4685
    if (this.indexesTriPos.length <= material + lod * this.get_data().indexCounts.length) {
    }
    return this.indexesTriPos.bytes[0 << 2] * 3;
  }

  function getMaterialIndexCount(lod: Int, _: other): Int {
    lod = if (lod == null) {
      0;
    } else {
      lod;
    };
    if (this.lods.length <= lod) {
    }
    if (this.lods.array[lod].indexCounts.length <= material) {
    }
    return this.lods.array[lod].indexCounts.bytes[material << 2];
  }

  function getDataBuffers(defaults: hxd.BufferFormat, material: hl.types.ArrayObj, _: other): hxd.fmt.hmd.GeometryBuffer {
    // getLodBuffers@4695
    return getLodBuffers(this, fmt, 0, defaults, material);
  }

  function getLodBuffers(lodIdx: hxd.BufferFormat, defaults: Int, material: hl.types.ArrayObj, _: other): hxd.fmt.hmd.GeometryBuffer {
    if (this.lods.length <= lodIdx) {
    }
    // getBuffers@4742
    return getBuffers(this.lib, this.lods.array[lodIdx], fmt, defaults, material);
  }

  function loadSkin(_: h3d.anim.Skin) {
    // get_data@4685
    // loadSkin@4754
    this.lib.loadSkin(this.get_data(), skin, null);
  }

  function alloc(_: h3d.Engine) {
    // dispose@4682
    this.dispose();
    var vertexCount = 0;
    // get_data@4685
    var vertexFormat = this.get_data().vertexFormat;
    this.indexCount = 0;
    // alloc_bytes@14396
    // allocI32@53
    this.indexesTriPos = allocI32(alloc_bytes(0), 0);
    while (this.lods.length > 0) {
      if (this.lods.length <= 0) {
        var lod = null;
      }
      lod = this.lods.array[0];
      0++;
      vertexCount = vertexCount + lod.vertexCount;
      while (lod.indexCounts.length > 0) {
        if (lod.indexCounts.length <= 0) {
          var n = 0;
        }
        n = lod.indexCounts.bytes[0 << 2];
        0++;
        // push@302
        this.indexCount = this.indexCount + n;
      }
    }
    this.buffer = new h3d.Buffer@307(vertexCount, vertexFormat, null);
    var is32 = if (vertexCount > 65536) {
      true;
    } else {
      false;
    };
    // _hx_new@29645
    this.indexes = _hx_new(this.indexCount, is32);
    var indexStride = if (reg24) {
      4;
    } else {
      2;
    };
    var entry = this.lib.resource.entry;
    var curVertexCount = 0;
    var curIndexCount = 0;
    while (this.lods.length > 0) {
      if (this.lods.length <= 0) {
      }
      var i = 0;
      i++;
      lod = this.lods.array[0];
      if (lod.vertexFormat != vertexFormat) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        var error = "LOD" + i + " has a different vertex format, has ";
        var input = new haxe.iterators.ArrayIterator@8845(lod.vertexFormat.inputs);
        while (input.hasNext()) {
          input = input.next();
          // __add__@21
          // __add__@21
          error = error + input.name + " ";
        }
        // __add__@21
        error = error + ", wants ";
        input = new haxe.iterators.ArrayIterator@8845(vertexFormat.inputs);
        while (input.hasNext()) {
          input = input.next();
          // __add__@21
          // __add__@21
          error = error + input.name + " ";
        }
        // thrown@23
        throw thrown(error)
      }
      var size = lod.vertexCount * vertexFormat.strideBytes;
      // fetchBytes@3416
      var bytes = entry.fetchBytes(this.dataPosition + lod.vertexPosition, size);
      engine.driver.<field41>(this.buffer, curVertexCount, lod.vertexCount, bytes, 0);
      // get_indexCount@4732
      var indexCount = lod.get_indexCount();
      if (lod.vertexCount > 65536) {
        var lodIs32 = true;
      }
      lodIs32 = false;
      if (lodIs32) {
      }
      size = 2 * indexCount;
      // fetchBytes@3416
      var inBytes = entry.fetchBytes(this.dataPosition + lod.indexPosition, size);
      if (reg24 != lodIs32) {
        // alloc@350
        var outBytes = alloc(indexCount * indexStride);
      }
      outBytes = inBytes;
      if (reg24) {
        while (indexCount > 0) {
          i = 0;
          i++;
          if (lodIs32) {
            // getInt32@361
            // setInt32@363
            outBytes.setInt32(i << 2, outBytes.getInt32(i << 2) + curVertexCount);
          }
          if (outBytes.length <= i << 1 + 1) {
          }
          // setInt32@363
          outBytes.setInt32(i << 2, reg50 + curVertexCount);
        }
        break;
      }
      while (reg46 > 0) {
        i = 0;
        i++;
        if (lodIs32) {
          // getInt32@361
          if (outBytes.length <= i << 1 + 1) {
            // thrown@23
            throw thrown([unknown enum variant])
          }
        }
        if (outBytes.length <= i << 1 + 1) {
        }
        if (outBytes.length <= i << 1 + 1) {
          // thrown@23
          throw thrown([unknown enum variant])
        }
      }
      engine.driver.<field41>(this.indexes, curIndexCount, reg46, outBytes, 0);
      curVertexCount = curVertexCount + lod.vertexCount;
      curIndexCount = curIndexCount + reg46;
    }
    if (this.normalsRecomputed != null) {
      var name = this.normalsRecomputed;
      this.normalsRecomputed = null;
      // recomputeNormals@4698
      this.recomputeNormals(name);
    }
  }

  function recomputeNormals(_: <none>) {
    if (this.normalsRecomputed != null) {
      return;
    }
    if (name != null) {
      // get_data@4685
      // hasInput@2700
      if (this.get_data().vertexFormat.hasInput(name, null)) {
        return;
      }
    }
    if (name == null) {
      name = "normal";
    }
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_F32@34().length) {
        if (new hl.types.ArrayBytes_hl_F32@34().length <= 0 - 1) {
          // __expand@230
          new hl.types.ArrayBytes_hl_F32@34().__expand(0 - 1);
        }
        new hl.types.ArrayBytes_hl_F32@34().bytes[0 - 1 << 2] = 0;
      }
    }
    var v = new hl.types.ArrayBytes_hl_F32@34();
    while (this.lods.length > 0) {
      if (this.lods.length <= 0) {
        var lod = null;
      }
      lod = this.lods.array[0];
      0++;
      // getBuffers@4742
      var pos = getBuffers(this.lib, lod, get_POS3D(), null, null);
      var ids = new hl.types.ArrayBytes_Int@28();
      // alloc_array@333
      // <none>@334
      var pts = <none>(alloc_array([missing expr], 0));
      var mpts = new haxe.ds.IntMap@344();
      while (lod.vertexCount > 0) {
        var i = 0;
        i++;
        var added = false;
        if (pos.vertexes.length <= i * 3) {
          var px = 0;
        }
        px = pos.vertexes.bytes[i * 3 << 2];
        if (pos.vertexes.length <= i * 3 + 1) {
          var py = 0;
        }
        py = pos.vertexes.bytes[i * 3 + 1 << 2];
        if (pos.vertexes.length <= i * 3 + 2) {
          var pz = 0;
        }
        pz = pos.vertexes.bytes[i * 3 + 2 << 2];
        var pid = px + py + pz * 10.01;
        // get@2580
        var arr = mpts.get(pid);
        if (arr == null) {
          // alloc_bytes@14396
          // allocI32@53
          arr = allocI32(alloc_bytes(0), 0);
          // set@2579
          mpts.set(pid, arr);
          break;
        }
        while (arr.length > 0) {
          if (arr.length <= 0) {
            var idx = 0;
          }
          idx = arr.bytes[0 << 2];
          0++;
          if (pts.length <= idx) {
            var p = null;
          }
          p = pts.array[idx];
          if (p.x == px) {
            if (p.y == py) {
              if (p.z == pz) {
                // push@302
                added = true;
                break;
              }
            }
          }
        }
        if (!added) {
          // push@302
          // push@302
          // push@64
        }
      }
      if (0 > 0) {
        if (0 > new hl.types.ArrayBytes_hl_UI16@32().length) {
          if (new hl.types.ArrayBytes_hl_UI16@32().length <= 0 - 1) {
            // __expand@264
            new hl.types.ArrayBytes_hl_UI16@32().__expand(0 - 1);
          }
        }
      }
      idx = new hl.types.ArrayBytes_hl_UI16@32();
      while (pos.indexes.length > 0) {
        if (pos.indexes.length <= 0) {
          i = 0;
        }
        i = pos.indexes.bytes[0 << 2];
        0++;
        if (ids.length <= i) {
        }
        // push@234
      }
      var pol = new h3d.prim.Polygon@1556(pts, idx);
      pol.<field15>();
      var startOffset = v.length;
      if (lod.vertexCount * 3 > v.length) {
        if (v.length <= lod.vertexCount * 3 - 1) {
          // __expand@230
          v.__expand(lod.vertexCount * 3 - 1);
        }
        v.bytes[lod.vertexCount * 3 - 1 << 2] = 0;
      }
      var k = 0;
      while (lod.vertexCount > 0) {
        i = 0;
        i++;
        if (ids.length <= i) {
        }
        if (pol.normals.length <= ids.bytes[i << 2]) {
          var n = null;
        }
        n = pol.normals.array[ids.bytes[i << 2]];
        reg41++;
        if (v.length <= startOffset + k) {
          // __expand@230
          v.__expand(startOffset + k);
        }
        v.bytes[startOffset + k << 2] = n.x;
        reg41++;
        if (v.length <= startOffset + reg41) {
          // __expand@230
          v.__expand(startOffset + reg41);
        }
        v.bytes[startOffset + reg41 << 2] = n.y;
        reg41++;
        if (v.length <= startOffset + reg41) {
          // __expand@230
          v.__expand(startOffset + reg41);
        }
        v.bytes[startOffset + reg41 << 2] = n.z;
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = new hxd.BufferInput@16981(name, 3, 0);
    // <none>@334
    // make@2726
    // ofFloats@2744
    var buf = ofFloats(v, make(<none>(alloc_array([missing expr], 1))), null);
    // addBuffer@4681
    this.addBuffer(buf);
    this.normalsRecomputed = name;
  }

  function addTangents() {
    // hasInput@4687
    if (this.hasInput("tangent")) {
      return;
    }
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_F32@34().length) {
        if (new hl.types.ArrayBytes_hl_F32@34().length <= 0 - 1) {
          // __expand@230
          new hl.types.ArrayBytes_hl_F32@34().__expand(0 - 1);
        }
        new hl.types.ArrayBytes_hl_F32@34().bytes[0 - 1 << 2] = 0;
      }
    }
    var v = new hl.types.ArrayBytes_hl_F32@34();
    while (this.lods.length > 0) {
      if (this.lods.length <= 0) {
        var lod = null;
      }
      lod = this.lods.array[0];
      0++;
      // getBuffers@4742
      var pos = getBuffers(this.lib, lod, get_POS3D(), null, null);
      var ids = new hl.types.ArrayBytes_Int@28();
      // alloc_array@333
      // <none>@334
      var pts = <none>(alloc_array([missing expr], 0));
      while (lod.vertexCount > 0) {
        var i = 0;
        i++;
        var added = false;
        if (pos.vertexes.length <= i * 3) {
          var px = 0;
        }
        px = pos.vertexes.bytes[i * 3 << 2];
        if (pos.vertexes.length <= i * 3 + 1) {
          var py = 0;
        }
        py = pos.vertexes.bytes[i * 3 + 1 << 2];
        if (pos.vertexes.length <= i * 3 + 2) {
          var pz = 0;
        }
        pz = pos.vertexes.bytes[i * 3 + 2 << 2];
        while (pts.length > 0) {
          i = 0;
          i++;
          if (pts.length <= i) {
            var p = null;
          }
          p = pts.array[i];
          if (p.x == px) {
            if (p.y == py) {
              if (p.z == pz) {
                // push@302
                added = true;
                break;
              }
            }
          }
        }
        if (!added) {
          // push@302
          // push@64
        }
      }
      if (0 > 0) {
        if (0 > new hl.types.ArrayBytes_hl_UI16@32().length) {
          if (new hl.types.ArrayBytes_hl_UI16@32().length <= 0 - 1) {
            // __expand@264
            new hl.types.ArrayBytes_hl_UI16@32().__expand(0 - 1);
          }
        }
      }
      var idx = new hl.types.ArrayBytes_hl_UI16@32();
      while (pos.indexes.length > 0) {
        if (pos.indexes.length <= 0) {
          i = 0;
        }
        i = pos.indexes.bytes[0 << 2];
        0++;
        if (ids.length <= i) {
        }
        // push@234
      }
      var pol = new h3d.prim.Polygon@1556(pts, idx);
      pol.<field15>();
      // addTangents@9346
      pol.addTangents();
      var startOffset = v.length;
      if (lod.vertexCount * 3 > v.length) {
        if (v.length <= lod.vertexCount * 3 - 1) {
          // __expand@230
          v.__expand(lod.vertexCount * 3 - 1);
        }
        v.bytes[lod.vertexCount * 3 - 1 << 2] = 0;
      }
      var k = 0;
      while (lod.vertexCount > 0) {
        i = 0;
        i++;
        if (ids.length <= i) {
        }
        if (pol.tangents.length <= ids.bytes[i << 2]) {
          var t = null;
        }
        t = pol.tangents.array[ids.bytes[i << 2]];
        reg34++;
        if (v.length <= startOffset + k) {
          // __expand@230
          v.__expand(startOffset + k);
        }
        v.bytes[startOffset + k << 2] = t.x;
        reg34++;
        if (v.length <= startOffset + reg34) {
          // __expand@230
          v.__expand(startOffset + reg34);
        }
        v.bytes[startOffset + reg34 << 2] = t.y;
        reg34++;
        if (v.length <= startOffset + reg34) {
          // __expand@230
          v.__expand(startOffset + reg34);
        }
        v.bytes[startOffset + reg34 << 2] = t.z;
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = new hxd.BufferInput@16981("tangent", 3, 0);
    // <none>@334
    // make@2726
    // ofFloats@2744
    var buf = ofFloats(v, make(<none>(alloc_array([missing expr], 1))), null);
    // addBuffer@4681
    this.addBuffer(buf);
  }

  function render(_: h3d.Engine) {
    if (0 > this.curMaterial) {
      // render@4683
      this.render(engine);
      return;
    }
    // get_data@4685
    var materialCount = this.get_data().indexCounts.length;
    // get_data@4685
    var lodLevel = this.curMaterial / this.get_data().indexCounts.length;
    if (this.indexes != null) {
    }
    if (this.indexes.vbuf == null) {
      // alloc@4697
      this.alloc(engine);
    }
    if (this.buffers == null) {
      if (this.lods.length <= lodLevel) {
      }
      if (this.lods.array[lodLevel].indexCounts.length <= this.curMaterial % materialCount) {
      }
      if (this.indexesTriPos.length <= this.curMaterial) {
      }
      // renderIndexed@2537
      renderIndexed(engine, this.buffer, this.indexes, this.indexesTriPos.bytes[0 << 2], this.lods.array[lodLevel].indexCounts.bytes[0 << 2] / 3);
    } else {
      if (this.lods.length <= lodLevel) {
      }
      if (this.lods.array[lodLevel].indexCounts.length <= this.curMaterial % materialCount) {
      }
      if (this.indexesTriPos.length <= this.curMaterial) {
      }
      // renderMultiBuffers@2538
      renderMultiBuffers(engine, this.formats, this.buffers, this.indexes, this.indexesTriPos.bytes[0 << 2], this.lods.array[lodLevel].indexCounts.bytes[0 << 2] / 3);
    }
    this.curMaterial = -1;
  }

  function getCollider(): h3d.col.Collider {
    if (this.collider != null) {
      return this.collider;
    }
    if (this.colliderData == null) {
      var poly = new h3d.col.PolygonBuffer@1923();
      poly.source = {entry: this.lib.resource.entry, geometryName: null};
      while (this.lib.header.models.length > 0) {
        if (this.lib.header.models.length <= 0) {
          var h = null;
        }
        h = this.lib.header.models.array[0];
        0++;
        if (this.lib.header.geometries.length <= h.geometry) {
        }
        // get_data@4685
        if (this.lib.header.geometries.array[h.geometry] == this.get_data()) {
          poly.source.geometryName = h.name;
          break;
        }
      }
      // get_data@4685
      var b = this.get_data().bounds;
      // get_data@4685
      // getBuffers@4742
      var buf = getBuffers(this.lib, this.get_data(), get_POS3D(), null, null);
      if (this.model.skin != null) {
        if (this.model.skin.joints.length <= 0) {
        }
        // toMatrix@4721
        var defMat = this.model.skin.joints.array[0].position.toMatrix(null);
        // transform@4245
        b.transform(defMat);
        var _this.x = 0;
        var _this.y = 0;
        var _this.z = 0;
        var idx = 0;
        while (buf.vertexes.length > idx) {
          if (buf.vertexes.length <= idx) {
          }
          _this.x = buf.vertexes.bytes[idx << 2];
          if (buf.vertexes.length <= idx + 1) {
          }
          _this.y = buf.vertexes.bytes[idx + 1 << 2];
          if (buf.vertexes.length <= idx + 2) {
          }
          _this.z = buf.vertexes.bytes[idx + 2 << 2];
          _this.x = _this.x * defMat._11 + _this.y * defMat._21 + _this.z * defMat._31 + defMat._41;
          _this.y = _this.x * defMat._12 + _this.y * defMat._22 + _this.z * defMat._32 + defMat._42;
          _this.z = _this.x * defMat._13 + _this.y * defMat._23 + _this.z * defMat._33 + defMat._43;
          if (buf.vertexes.length <= idx) {
            // __expand@230
            buf.vertexes.__expand(idx);
          }
          buf.vertexes.bytes[idx << 2] = _this.x;
          if (buf.vertexes.length <= idx + 1) {
            // __expand@230
            buf.vertexes.__expand(idx + 1);
          }
          buf.vertexes.bytes[idx + 1 << 2] = _this.y;
          if (buf.vertexes.length <= idx + 2) {
            // __expand@230
            buf.vertexes.__expand(idx + 2);
          }
          buf.vertexes.bytes[idx + 2 << 2] = _this.z;
          idx = idx + 3;
        }
      }
      // setData@12115
      setData(poly, buf.vertexes, buf.indexes, null, null, null);
      if (this.collider == null) {
        if (b.xMin <= b.xMax) {
          if (b.yMin <= b.yMax) {
          }
        }
      } else {
        // math_sqrt@15808
      }
      this.collider = [missing expr];
    } else {
      this.collider = this.collider;
    }
    return this.collider;
  }

  function lodCount(): Int {
    return this.lods.length;
  }

  function screenRatioToLod(_: Float): Int {
    // lodCount@4702
    var lodCount = this.lodCount();
    if (lodCount == 1) {
      return 0;
    }
    // getLodConfig@4704
    var lodConfig = this.getLodConfig();
    if (lodConfig != null) {
      var lodConfigHasCulling = if (lodConfig.length > lodCount - 1) {
        true;
      } else {
        false;
      };
      if (lodConfigHasCulling) {
        if (lodConfig.length <= lodConfig.length - 1) {
        }
        return lodCount;
      }
      var lodLevel = 0;
      var maxIter = if (lodConfigHasCulling) {
        lodCount - 1;
      } else {
        lodConfig.length;
      };
      while (maxIter > 0) {
        var i = 0;
        i++;
        if (lodConfig.length <= i) {
        }
        if (lodConfig.bytes[i << 3] == 0) {
          return lodLevel;
        }
        if (lodConfig.length <= i) {
        }
        lodLevel++;
        break;
      }
      return lodLevel;
    }
    return 0;
  }

  function getLodConfig(): hl.types.ArrayBytes_Float {
    return this.lodConfig;
  }
}

class h3d.prim.$HMDModel extends hl.Class {

  dynamic function __constructor__(dataPos: hxd.fmt.hmd.Model, lib: Int, lods: hxd.fmt.hmd.Library, _: hl.types.ArrayObj) {
    this.lodConfig = null;
    // __constructor__@4684
    __constructor__(this);
    this.model = model;
    // alloc_array@333
    if (lib.header.geometries.length <= model.geometry) {
    }
    alloc_array([missing expr], 1)[0] = lib.header.geometries.array[model.geometry];
    // <none>@334
    this.lods = <none>(alloc_array([missing expr], 1));
    if (lods != null) {
      while (lods.length > 0) {
        if (lods.length <= 0) {
          var lod = null;
        }
        lod = lods.array[0];
        0++;
        if (lib.header.geometries.length <= lod.geometry) {
        }
        // push@64
      }
    }
    this.dataPosition = dataPos;
    this.lib = lib;
    if (lib.header.shapes != null) {
      if (lib.header.shapes.length > 0) {
        this.blendshape = new h3d.prim.Blendshape@763(this);
      }
    }
    if (lib.header.colliders != null) {
      if (lib.header.colliders.length > 0) {
        // fromHmd@4737
        this.colliderData = fromHmd(this);
      }
    }
  }
}

