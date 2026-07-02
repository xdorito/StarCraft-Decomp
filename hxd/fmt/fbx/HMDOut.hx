// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fmt.fbx.$HMDOut extends hl.Class {

  dynamic function writeFloat(f: Float) {
    if (f == 0) {
    }
    // writeFloat@468
    d.writeFloat(f);
  }

  dynamic function writePrec(v: Float, p: Int): Float {
    switch (p) {
      case 0:
        if (v == 0) {
        }
        // writeFloat@468
        d.writeFloat(v);
        return reg5;
        // float32to16@2727
        var tmp = float32to16(reg5, true);
        // writeUInt16@471
        d.writeUInt16(tmp);
        // float16to32@2728
        return float16to32(tmp);
        // float32toU8@2731
        tmp = float32toU8(reg5);
        // writeByte@16674
        d.writeByte(tmp);
        return tmp && 255 / 255;
        // float32toS8@2729
        tmp = float32toS8(reg5);
        // writeByte@16674
        d.writeByte(tmp);
        // floatS8to32@2730
        return floatS8to32(tmp);
    }
    return 0;
  }

  dynamic function precisionSize(): Int {
    switch (p) {
      case 0:
        return 4;
        return 2;
        return 1;
    }
    return 0;
  }

  dynamic function remapPrecision(): <none> {
    if (inputName == "tangent") {
      return "normal";
    }
    // indexOf@5
    if (inputName.indexOf("uv", null) == 0) {
      return "uv";
    }
    return inputName;
  }

  dynamic function flushPrec(p: Int, count: Int) {
    switch (reg4) {
      case 0:
      case 1:
      case 2:
    }
    var b = count * 1 && 3;
    switch (b) {
      case 0:
      case 1:
        // writeUInt16@471
        d.writeUInt16(0);
        // writeByte@16674
        d.writeByte(0);
      case 2:
        // writeUInt16@471
        d.writeUInt16(0);
      case 3:
        // writeByte@16674
        d.writeByte(0);
    }
  }

  dynamic function __constructor__(_: <none>) {
    this.noColor = false;
    this.maxUVs = 0;
    this.ignoreCollidesCache = new haxe.ds.IntMap@344();
    this.modelCollides = new haxe.ds.StringMap@137();
    this.generateTangents = false;
    this.generateNormals = false;
    this.optimizeMesh = false;
    this.optimizeSkin = true;
    // alloc@350
    this.tmp = alloc(4);
    // __constructor__@36424
    __constructor__(this, fileName);
  }
}

class hxd.fmt.fbx.HMDOut extends hxd.fmt.fbx.BaseLibrary {
  var d: hxd.fmt.hmd.Data;
  var dataOut: haxe.io.BytesOutput;
  var filePath: <none>;
  var tmp: haxe.io.Bytes;
  var midsSortRemap: haxe.ds.IntMap;
  var absoluteTexturePath: Bool;
  var optimizeSkin: Bool;
  var optimizeMesh: Bool;
  var generateNormals: Bool;
  var generateTangents: Bool;
  var generateCollides: other;
  var modelCollides: haxe.ds.StringMap;
  var ignoreCollides: hl.types.ArrayObj;
  var ignoreCollidesCache: haxe.ds.IntMap;
  var collisionThresholdHeight: Float;
  var collisionUseLowLod: Bool;
  var noCollision: Bool;
  var lowPrecConfig: haxe.ds.StringMap;
  var lodsDecimation: hl.types.ArrayBytes_Float;
  var maxUVs: Int;
  var noColor: Bool;

  static function writeFloat(d: haxe.io.BytesOutput, f: Float) {
    if (f == 0) {
    }
    // writeFloat@468
    d.writeFloat(f);
  }

  static function writePrec(d: haxe.io.BytesOutput, v: Float, p: Int): Float {
    switch (p) {
      case 0:
        if (v == 0) {
        }
        // writeFloat@468
        d.writeFloat(v);
        return reg5;
        // float32to16@2727
        var tmp = float32to16(reg5, true);
        // writeUInt16@471
        d.writeUInt16(tmp);
        // float16to32@2728
        return float16to32(tmp);
        // float32toU8@2731
        tmp = float32toU8(reg5);
        // writeByte@16674
        d.writeByte(tmp);
        return tmp && 255 / 255;
        // float32toS8@2729
        tmp = float32toS8(reg5);
        // writeByte@16674
        d.writeByte(tmp);
        // floatS8to32@2730
        return floatS8to32(tmp);
    }
    return 0;
  }

  static function precisionSize(p: Int): Int {
    switch (p) {
      case 0:
        return 4;
        return 2;
        return 1;
    }
    return 0;
  }

  static function remapPrecision(inputName: <none>): <none> {
    if (inputName == "tangent") {
      return "normal";
    }
    // indexOf@5
    if (inputName.indexOf("uv", null) == 0) {
      return "uv";
    }
    return inputName;
  }

  static function flushPrec(d: haxe.io.BytesOutput, p: Int, count: Int) {
    switch (reg4) {
      case 0:
      case 1:
      case 2:
    }
    var b = count * 1 && 3;
    switch (b) {
      case 0:
      case 1:
        // writeUInt16@471
        d.writeUInt16(0);
        // writeByte@16674
        d.writeByte(0);
      case 2:
        // writeUInt16@471
        d.writeUInt16(0);
      case 3:
        // writeByte@16674
        d.writeByte(0);
    }
  }

  static function __constructor__(fileName: hxd.fmt.fbx.HMDOut, _: <none>) {
    this.noColor = false;
    this.maxUVs = 0;
    this.ignoreCollidesCache = new haxe.ds.IntMap@344();
    this.modelCollides = new haxe.ds.StringMap@137();
    this.generateTangents = false;
    this.generateNormals = false;
    this.optimizeMesh = false;
    this.optimizeSkin = true;
    // alloc@350
    this.tmp = alloc(4);
    // __constructor__@36424
    __constructor__(this, fileName);
  }

  function int32tof(_: Int): Float {
    // set@352
    this.tmp.set(0, v && 255);
    // set@352
    this.tmp.set(1, v >> 8 && 255);
    // set@352
    this.tmp.set(2, v >> 16 && 255);
    // set@352
    this.tmp.set(3, v >> 24);
    // getFloat@358
    return this.tmp.getFloat(0);
  }

  function keepJoint(_: h3d.anim.Joint): Bool {
    if (!this.optimizeSkin) {
      return true;
    }
    // match@607
    if (!new EReg@256("^Bip00[0-9] ", "").match(j.name)) {
      // match@607
    }
    if (new EReg@256("^Bone[0-9][0-9][0-9]$", "").match(j.name)) {
      return false;
    }
    return true;
  }

  function tmpFile(_: <none>): <none> {
    // getEnv@457
    var tmp = getEnv("TMPDIR");
    if (tmp == null) {
      // getEnv@457
      tmp = getEnv("TMP");
    }
    if (tmp == null) {
      // getEnv@457
      tmp = getEnv("TEMP");
    }
    if (tmp == null) {
      tmp = ".";
    }
    // __add__@21
    // __add__@21
    // getTime@418
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // random@386
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    return tmp + "/" + name + __alloc__(ftos(now().getTime(), [missing expr]), [missing expr]) + "_" + random(16777216) + ".bin";
  }

  function buildTangents(_: hxd.fmt.fbx.Geometry): hl.Bytes {
    // getVertices@36476
    var verts = geom.getVertices();
    // getNormals@36483
    var normals = geom.getNormals(null);
    // getUVs@36486
    var uvs = geom.getUVs();
    // getIndexes@36481
    var index = geom.getIndexes();
    if (index.vidx.length > 0) {
      if (uvs.length <= 0) {
      }
      if (uvs.array[0] == null) {
        if (geom.lib != null) {
          // __add__@21
        }
        // __add__@21
        // thrown@23
        throw thrown("Need UVs to build tangents" + "")
      }
    }
    var m = new hxd.tools.Mikktspace@30745();
    // alloc_bytes@25
    m.buffer = alloc_bytes(32 * index.vidx.length);
    m.stride = 8;
    m.xPos = 0;
    m.normalPos = 3;
    m.uvPos = 6;
    // alloc_bytes@25
    m.indexes = alloc_bytes(4 * index.vidx.length);
    m.indices = index.vidx.length;
    // alloc_bytes@25
    m.tangents = alloc_bytes(16 * index.vidx.length);
    // bytes_fill@340
    bytes_fill(m.tangents, 0, 16 * index.vidx.length, 0);
    m.tangentStride = 4;
    m.tangentPos = 0;
    var out = 0;
    while (index.vidx.length > 0) {
      var i = 0;
      i++;
      if (index.vidx.length <= i) {
        var vidx = 0;
      }
      vidx = index.vidx.bytes[i << 2];
      reg23++;
      if (verts.length <= vidx * 3) {
      }
      m.buffer[out << 2] = verts.bytes[vidx * 3 << 3];
      reg23++;
      if (verts.length <= vidx * 3 + 1) {
      }
      m.buffer[reg23 << 2] = verts.bytes[vidx * 3 + 1 << 3];
      reg23++;
      if (verts.length <= vidx * 3 + 2) {
      }
      m.buffer[reg23 << 2] = verts.bytes[vidx * 3 + 2 << 3];
      reg23++;
      if (normals.length <= i * 3) {
      }
      m.buffer[reg23 << 2] = normals.bytes[i * 3 << 3];
      reg23++;
      if (normals.length <= i * 3 + 1) {
      }
      m.buffer[reg23 << 2] = normals.bytes[i * 3 + 1 << 3];
      reg23++;
      if (normals.length <= i * 3 + 2) {
      }
      m.buffer[reg23 << 2] = normals.bytes[i * 3 + 2 << 3];
      if (uvs.length <= 0) {
      }
      if (uvs.array[0].index.length <= i) {
        var uidx = 0;
      }
      uidx = uvs.array[0].index.bytes[i << 2];
      reg25++;
      if (uvs.length <= 0) {
      }
      if (uvs.array[0].values.length <= uidx * 2) {
      }
      m.buffer[reg23 << 2] = uvs.array[0].values.bytes[uidx * 2 << 3];
      reg25++;
      if (uvs.length <= 0) {
      }
      if (uvs.array[0].values.length <= uidx * 2 + 1) {
      }
      m.buffer[reg25 << 2] = uvs.array[0].values.bytes[uidx * 2 + 1 << 3];
      m.tangents[i << 2 << 2] = 1;
      m.indexes[i << 2] = i;
    }
    // compute@36523
    m.compute(null);
    return m.tangents;
  }

  function updateNormals(vbuf: hxd.fmt.hmd.Geometry, idx: hl.types.ArrayBytes_hl_F32, _: hl.types.ArrayObj) {
    var stride = g.vertexFormat.stride;
    var normalPos = 0;
    var f = new haxe.iterators.ArrayIterator@8845(g.vertexFormat.inputs);
    while (f.hasNext()) {
      f = f.next();
      if (f.name == "logicNormal") {
        break;
      }
      if (f.type == 9) {
      }
      normalPos = normalPos + f.type;
    }
    // alloc_array@333
    // <none>@334
    var points = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)).length <= 1023) {
      // __expand@84
      <none>(alloc_array([missing expr], 0)).__expand(1023);
    }
    <none>(alloc_array([missing expr], 0)).array[1023] = null;
    var psearch = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocI32@53
    var pmap = allocI32(alloc_bytes(0), 0);
    while (g.vertexCount > 0) {
      var vid = 0;
      vid++;
      if (vbuf.length <= vid * stride) {
        var x = 0;
      }
      x = vbuf.bytes[vid * stride << 2];
      if (vbuf.length <= vid * stride + 1) {
        var y = 0;
      }
      y = vbuf.bytes[vid * stride + 1 << 2];
      if (vbuf.length <= vid * stride + 2) {
        var z = 0;
      }
      z = vbuf.bytes[vid * stride + 2 << 2];
      var pid = x + y + z * 100 % 1024 && 1023;
      if (psearch.length <= pid) {
        var indexes = null;
      }
      indexes = psearch.array[pid];
      var found = false;
      if (indexes == null) {
        // alloc_bytes@14396
        // allocI32@53
        indexes = allocI32(alloc_bytes(0), 0);
        if (psearch.length <= pid) {
          // __expand@84
          psearch.__expand(pid);
        }
        psearch.array[pid] = indexes;
      }
      while (indexes.length > 0) {
        if (indexes.length <= 0) {
          idx = 0;
        }
        idx = indexes.bytes[0 << 2];
        0++;
        if (points.length <= idx) {
          var p = null;
        }
        p = points.array[idx];
        if (p.x == x) {
          if (p.y == y) {
            if (p.z == z) {
              if (pmap.length <= vid) {
                // __expand@332
                pmap.__expand(vid);
              }
              pmap.bytes[vid << 2] = idx;
              found = true;
              break;
            }
          }
        }
      }
      if (!found) {
        idx = points.length;
        if (pmap.length <= vid) {
          // __expand@332
          pmap.__expand(vid);
        }
        pmap.bytes[vid << 2] = idx;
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
    var realIdx = new hl.types.ArrayBytes_hl_UI16@32();
    while (idx.length > 0) {
      if (idx.length <= 0) {
        idx = null;
      }
      idx = idx.array[0];
      0++;
      if (idx == null) {
        continue;
      }
      while (idx.length > 0) {
        if (idx.length <= 0) {
          var i = 0;
        }
        i = idx.bytes[0 << 2];
        0++;
        if (pmap.length <= i) {
        }
        // push@234
      }
    }
    var poly = new h3d.prim.Polygon@1556(points, realIdx);
    poly.<field15>();
    while (g.vertexCount > 0) {
      vid = 0;
      vid++;
      if (pmap.length <= vid) {
        var nid = 0;
      }
      nid = pmap.bytes[vid << 2];
      if (poly.normals.length <= nid) {
      }
      if (vbuf.length <= vid * stride + normalPos) {
        // __expand@230
        vbuf.__expand(vid * stride + normalPos);
      }
      vbuf.bytes[vid * stride + normalPos << 2] = poly.normals.array[nid].x;
      if (poly.normals.length <= nid) {
      }
      if (vbuf.length <= vid * stride + normalPos + 1) {
        // __expand@230
        vbuf.__expand(vid * stride + normalPos + 1);
      }
      vbuf.bytes[vid * stride + normalPos + 1 << 2] = poly.normals.array[nid].y;
      if (poly.normals.length <= nid) {
      }
      if (vbuf.length <= vid * stride + normalPos + 2) {
        // __expand@230
        vbuf.__expand(vid * stride + normalPos + 2);
      }
      vbuf.bytes[vid * stride + normalPos + 2 << 2] = poly.normals.array[nid].z;
    }
  }

  function optimize(vertexFormat: hl.types.ArrayBytes_hl_F32, ibuf: hxd.BufferFormat, startIndex: hl.types.ArrayBytes_Int, decimationFactor: Int, _: Float): hl.types.ArrayBytes_hl_F32 {
    decimationFactor = 0;
    decimationFactor = 1;
    var vertexSize = vertexFormat.stride << 2;
    var vertexCount = vbuf.length / vertexFormat.stride;
    // alloc_bytes@25
    var vertices = alloc_bytes(vertexCount * vertexSize);
    while (vbuf.length > 0) {
      var i = 0;
      i++;
      if (vbuf.length <= i) {
      }
      vertices[i << 2] = vbuf.bytes[i << 2];
    }
    var indexCount = ibuf.length;
    // alloc_bytes@25
    var indices = alloc_bytes(indexCount * 4);
    while (ibuf.length > 0) {
      if (ibuf.length <= 0) {
        var idx = 0;
      }
      idx = ibuf.bytes[0 << 2];
      i = 0;
      i++;
      indices[i << 2] = idx;
    }
    // alloc_bytes@25
    var remap = alloc_bytes(vertexCount * 4);
    // generate_vertex_remap@36525
    var uniqueVertexCount = generate_vertex_remap(remap, indices, indexCount, vertices, vertexCount, vertexSize);
    // remap_index_buffer@36526
    remap_index_buffer(indices, indices, indexCount, remap);
    // remap_vertex_buffer@36527
    remap_vertex_buffer(vertices, vertices, vertexCount, vertexSize, remap);
    var options = 1 || 8;
    // simplify@36528
    indexCount = simplify(indices, indices, indexCount, vertices, uniqueVertexCount, vertexSize, indexCount * 1 - decimationFactor, decimationFactor, options, null);
    // optimize_vertex_cache@36529
    optimize_vertex_cache(indices, indices, indexCount, uniqueVertexCount);
    // optimize_overdraw@36530
    optimize_overdraw(indices, indices, indexCount, vertices, uniqueVertexCount, vertexSize, 1.05);
    // optimize_vertex_fetch@36531
    vertexCount = optimize_vertex_fetch(vertices, indices, indexCount, vertices, uniqueVertexCount, vertexSize);
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_F32@34().length) {
        if (new hl.types.ArrayBytes_hl_F32@34().length <= 0 - 1) {
          // __expand@230
          new hl.types.ArrayBytes_hl_F32@34().__expand(0 - 1);
        }
        new hl.types.ArrayBytes_hl_F32@34().bytes[0 - 1 << 2] = 0;
      }
    }
    var optimizedVbuf = new hl.types.ArrayBytes_hl_F32@34();
    if (optimizedVbuf.length > vertexCount * vertexFormat.stride) {
      // splice@206
    } else {
      if (vertexCount * vertexFormat.stride > optimizedVbuf.length) {
        if (optimizedVbuf.length <= vertexCount * vertexFormat.stride - 1) {
          // __expand@230
          optimizedVbuf.__expand(vertexCount * vertexFormat.stride - 1);
        }
        optimizedVbuf.bytes[vertexCount * vertexFormat.stride - 1 << 2] = 0;
      }
    }
    while (vertexCount * vertexFormat.stride > 0) {
      i = 0;
      i++;
      if (optimizedVbuf.length <= i) {
        // __expand@230
        optimizedVbuf.__expand(i);
      }
      optimizedVbuf.bytes[i << 2] = vertices[i << 2];
    }
    // resize@321
    reg22.resize(indexCount);
    while (indexCount > 0) {
      i = 0;
      i++;
      if (reg22.length <= i) {
        // __expand@332
        reg22.__expand(i);
      }
      reg22.bytes[i << 2] = indices[i << 2] + startIndex;
    }
    return optimizedVbuf;
  }

  function buildGeom(skin: hxd.fmt.fbx.Geometry, dataOut: h3d.anim.Skin, genTangents: haxe.io.BytesOutput, decimationFactor: Bool, _: other): other {
    decimationFactor = if (decimationFactor == null) {
      0;
    } else {
      decimationFactor;
    };
    var g = new hxd.fmt.hmd.Geometry@16985();
    // getVertices@36476
    var verts = geom.getVertices();
    // getNormals@36483
    var normals = geom.getNormals(null);
    // getUVs@36486
    var uvs = geom.getUVs();
    if (this.maxUVs > 0) {
      if (uvs.length > this.maxUVs) {
        // slice@67
        uvs = uvs.slice(0, this.maxUVs);
      }
    }
    var colors = if (this.noColor) {
      null;
    } else {
      // getColors@36485
      geom.getColors();
    };
    // getMaterials@36478
    var mats = geom.getMaterials();
    // getPolygons@36477
    var index = geom.getPolygons();
    if (colors != null) {
      var hasData = false;
      while (colors.values.length > 0) {
        if (colors.values.length <= 0) {
          var v = 0;
        }
        v = colors.values.bytes[0 << 3];
        0++;
        hasData = true;
        break;
      }
      if (!hasData) {
        colors = null;
      }
    }
    var tangents = if (genTangents) {
      // buildTangents@36508
      reg7.buildTangents(geom);
    } else {
      null;
    };
    if (this.lowPrecConfig == null) {
    } else {
      // get@532
    }
    if (this.lowPrecConfig.get("position") == null) {
    }
    var ppos = 0;
    if (this.lowPrecConfig == null) {
    } else {
      // get@532
    }
    if (this.lowPrecConfig.get("normal") == null) {
    }
    var pnormal = 0;
    if (this.lowPrecConfig == null) {
    } else {
      // get@532
    }
    if (this.lowPrecConfig.get("color") == null) {
    }
    var pcolor = 0;
    if (this.lowPrecConfig == null) {
    } else {
      // get@532
    }
    if (this.lowPrecConfig.get("uv") == null) {
    }
    var puv = 0;
    if (this.lowPrecConfig == null) {
    } else {
      // get@532
    }
    if (this.lowPrecConfig.get("weights") == null) {
    }
    var pweight = 0;
    // alloc_array@333
    // <none>@334
    var format = <none>(alloc_array([missing expr], 0));
    // push@64
    if (normals != null) {
      // push@64
    }
    if (tangents != null) {
      // push@64
    }
    while (uvs.length > 0) {
      var i = 0;
      i++;
      if (i == 0) {
      }
      // push@64
    }
    if (colors != null) {
      // push@64
    }
    if (skin != null) {
      if (this.fourBonesByVertex) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = [unknown enum variant];
        // <none>@334
        g.props = <none>(alloc_array([missing expr], 1));
      }
      // push@64
      // push@64
    }
    if (this.generateNormals) {
      // push@64
    }
    // make@2726
    g.vertexFormat = make(format);
    g.vertexCount = 0;
    // getGeomMatrix@36487
    var gm = geom.getGeomMatrix();
    if (0 > 0) {
      if (0 > new hl.types.ArrayBytes_hl_F32@34().length) {
        if (new hl.types.ArrayBytes_hl_F32@34().length <= 0 - 1) {
          // __expand@230
          new hl.types.ArrayBytes_hl_F32@34().__expand(0 - 1);
        }
        new hl.types.ArrayBytes_hl_F32@34().bytes[0 - 1 << 2] = 0;
      }
    }
    var vbuf = new hl.types.ArrayBytes_hl_F32@34();
    // alloc_array@333
    // <none>@334
    var ibufs = <none>(alloc_array([missing expr], 0));
    if (skin != null) {
      if (skin.splitJoints != null) {
        while (skin.splitJoints.length > 0) {
          if (skin.splitJoints.length <= 0) {
            var _ = null;
          }
          _ = skin.splitJoints.array[0];
          0++;
          // alloc_bytes@14396
          // allocI32@53
          // push@64
        }
      }
    }
    // getRoot@36475
    // getAll@36468
    var shapes = getAll(geom.getRoot(), "Shape");
    // alloc_array@333
    // <none>@334
    var shapeIndexes = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var remappedShapes = <none>(alloc_array([missing expr], 0));
    while (shapes.length > 0) {
      if (shapes.length <= 0) {
        var s = null;
      }
      s = shapes.array[0];
      var sIdx = 0;
      sIdx++;
      // get@36467
      // getInts@36491
      // push@64
      // alloc_array@333
      // <none>@334
      // push@64
      i = 0;
      if (shapeIndexes.length <= sIdx) {
      }
      while (shapeIndexes.array[sIdx].length > i) {
        i++;
        if (remappedShapes.length <= remappedShapes.length - 1) {
        }
        // alloc_array@333
        // <none>@334
        // push@64
      }
    }
    g.bounds = new h3d.col.Bounds@672();
    var stride = g.vertexFormat.stride;
    // alloc_bytes@14396
    // allocF32@56
    if (stride > 0) {
      if (allocF32(alloc_bytes(0), 0).length <= stride - 1) {
        // __expand@230
        allocF32(alloc_bytes(0), 0).__expand(stride - 1);
      }
      allocF32(alloc_bytes(0), 0).bytes[stride - 1 << 2] = null;
    }
    var tmpBuf = allocF32(alloc_bytes(0), 0);
    var vertexRemap = new hl.types.ArrayBytes_Int@28();
    var count = 0;
    var matPos = 0;
    var stri = 0;
    var lookup = new haxe.ds.IntMap@344();
    var _this.x = 0;
    var _this.y = 0;
    var _this.z = 0;
    while (index.length > 0) {
      var pos = 0;
      pos++;
      if (index.length <= pos) {
        i = 0;
      }
      i = index.bytes[pos << 2];
      count++;
      if (0 <= i) {
        continue;
      }
      if (index.length <= pos) {
        // __expand@332
        index.__expand(pos);
      }
      index.bytes[pos << 2] = -i - 1;
      var start = pos - count + 1;
      while (count > 0) {
        var n = 0;
        n++;
        var k = n + start;
        if (index.length <= k) {
          var vidx = 0;
        }
        vidx = index.bytes[k << 2];
        var p = 0;
        if (verts.length <= vidx * 3) {
          var x = 0;
        }
        x = verts.bytes[vidx * 3 << 3];
        if (verts.length <= vidx * 3 + 1) {
          var y = 0;
        }
        y = verts.bytes[vidx * 3 + 1 << 3];
        if (verts.length <= vidx * 3 + 2) {
          var z = 0;
        }
        z = verts.bytes[vidx * 3 + 2 << 3];
        if (gm != null) {
          _this.x = x * gm._11 + y * gm._21 + z * gm._31 + gm._41;
          _this.y = x * gm._12 + y * gm._22 + z * gm._32 + gm._42;
          _this.z = x * gm._13 + y * gm._23 + z * gm._33 + gm._43;
          x = _this.x;
          y = _this.y;
          z = reg110;
        }
        reg102++;
        if (tmpBuf.length <= p) {
          // __expand@230
          tmpBuf.__expand(p);
        }
        tmpBuf.bytes[p << 2] = x;
        reg102++;
        if (tmpBuf.length <= reg102) {
          // __expand@230
          tmpBuf.__expand(reg102);
        }
        tmpBuf.bytes[reg102 << 2] = y;
        reg102++;
        if (tmpBuf.length <= reg102) {
          // __expand@230
          tmpBuf.__expand(reg102);
        }
        tmpBuf.bytes[reg102 << 2] = z;
        g.bounds.xMin = x;
        g.bounds.xMax = x;
        g.bounds.yMin = y;
        g.bounds.yMax = y;
        g.bounds.zMin = z;
        g.bounds.zMax = z;
        if (normals != null) {
          if (normals.length <= k * 3) {
            var nx = 0;
          }
          nx = normals.bytes[k * 3 << 3];
          if (normals.length <= k * 3 + 1) {
            var ny = 0;
          }
          ny = normals.bytes[k * 3 + 1 << 3];
          if (normals.length <= k * 3 + 2) {
            var nz = 0;
          }
          nz = normals.bytes[k * 3 + 2 << 3];
          reg102++;
          if (tmpBuf.length <= reg102) {
            // __expand@230
            tmpBuf.__expand(reg102);
          }
          tmpBuf.bytes[reg102 << 2] = nx;
          reg102++;
          if (tmpBuf.length <= reg102) {
            // __expand@230
            tmpBuf.__expand(reg102);
          }
          tmpBuf.bytes[reg102 << 2] = ny;
          reg102++;
          if (tmpBuf.length <= reg102) {
            // __expand@230
            tmpBuf.__expand(reg102);
          }
          tmpBuf.bytes[reg102 << 2] = reg110;
        }
        if (tangents != null) {
          reg102++;
          // round@36462
          if (tmpBuf.length <= reg102) {
            // __expand@230
            tmpBuf.__expand(reg102);
          }
          tmpBuf.bytes[reg102 << 2] = reg7.round(tangents[k * 4 << 2]);
          reg102++;
          // round@36462
          if (tmpBuf.length <= reg102) {
            // __expand@230
            tmpBuf.__expand(reg102);
          }
          tmpBuf.bytes[reg102 << 2] = reg7.round(tangents[k * 4 + 1 << 2]);
          reg102++;
          // round@36462
          if (tmpBuf.length <= reg102) {
            // __expand@230
            tmpBuf.__expand(reg102);
          }
          tmpBuf.bytes[reg102 << 2] = reg7.round(tangents[k * 4 + 2 << 2]);
          if (tmpBuf.length <= reg102 - 3) {
            // __expand@230
            tmpBuf.__expand(reg102 - 3);
          }
          tmpBuf.bytes[reg102 - 3 << 2] = tmpBuf.bytes[reg102 - 3 << 2] * 0.5;
          if (tmpBuf.length <= reg102 - 2) {
            // __expand@230
            tmpBuf.__expand(reg102 - 2);
          }
          tmpBuf.bytes[reg102 - 2 << 2] = tmpBuf.bytes[reg102 - 2 << 2] * 0.5;
          if (tmpBuf.length <= reg102 - 1) {
            // __expand@230
            tmpBuf.__expand(reg102 - 1);
          }
          tmpBuf.bytes[reg102 - 1 << 2] = tmpBuf.bytes[reg102 - 1 << 2] * 0.5;
        }
        while (uvs.length > 0) {
          if (uvs.length <= 0) {
            var tuvs = null;
          }
          tuvs = uvs.array[0];
          0++;
          if (tuvs.index.length <= k) {
            var iuv = 0;
          }
          iuv = tuvs.index.bytes[k << 2];
          reg113++;
          if (tuvs.values.length <= iuv * 2) {
          }
          if (tmpBuf.length <= reg102) {
            // __expand@230
            tmpBuf.__expand(reg102);
          }
          tmpBuf.bytes[reg102 << 2] = tuvs.values.bytes[iuv * 2 << 3];
          reg113++;
          if (tuvs.values.length <= iuv * 2 + 1) {
          }
          if (tmpBuf.length <= reg113) {
            // __expand@230
            tmpBuf.__expand(reg113);
          }
          tmpBuf.bytes[reg113 << 2] = 1 - tuvs.values.bytes[iuv * 2 + 1 << 3];
        }
        if (colors != null) {
          if (colors.index.length <= k) {
            var icol = 0;
          }
          icol = colors.index.bytes[k << 2];
          reg103++;
          if (colors.values.length <= icol * 4) {
          }
          if (tmpBuf.length <= reg113) {
            // __expand@230
            tmpBuf.__expand(reg113);
          }
          tmpBuf.bytes[reg113 << 2] = colors.values.bytes[icol * 4 << 3];
          reg103++;
          if (colors.values.length <= icol * 4 + 1) {
          }
          if (tmpBuf.length <= reg103) {
            // __expand@230
            tmpBuf.__expand(reg103);
          }
          tmpBuf.bytes[reg103 << 2] = colors.values.bytes[icol * 4 + 1 << 3];
          reg103++;
          if (colors.values.length <= icol * 4 + 2) {
          }
          if (tmpBuf.length <= reg103) {
            // __expand@230
            tmpBuf.__expand(reg103);
          }
          tmpBuf.bytes[reg103 << 2] = colors.values.bytes[icol * 4 + 2 << 3];
        }
        if (skin != null) {
          k = vidx * skin.bonesPerVertex;
          var idx = 0;
          if (skin.bonesPerVertex != 3) {
            if (skin.bonesPerVertex != 4) {
              // thrown@23
              throw thrown("assert")
            }
          }
          reg113++;
          if (skin.vertexWeights.length <= k) {
          }
          if (tmpBuf.length <= reg103) {
            // __expand@230
            tmpBuf.__expand(reg103);
          }
          tmpBuf.bytes[reg103 << 2] = skin.vertexWeights.bytes[k << 3];
          reg113++;
          if (skin.vertexWeights.length <= k + 1) {
          }
          if (tmpBuf.length <= reg113) {
            // __expand@230
            tmpBuf.__expand(reg113);
          }
          tmpBuf.bytes[reg113 << 2] = skin.vertexWeights.bytes[k + 1 << 3];
          reg113++;
          if (skin.vertexWeights.length <= k + 2) {
          }
          if (tmpBuf.length <= reg113) {
            // __expand@230
            tmpBuf.__expand(reg113);
          }
          tmpBuf.bytes[reg113 << 2] = skin.vertexWeights.bytes[k + 2 << 3];
          while (skin.bonesPerVertex > 0) {
            i = 0;
            i++;
            if (skin.vertexJoints.length <= k + i) {
            }
            idx = skin.vertexJoints.bytes[0 << 2] << 8 * i || idx;
          }
          reg113++;
          // int32tof@36505
          if (tmpBuf.length <= reg113) {
            // __expand@230
            tmpBuf.__expand(reg113);
          }
          tmpBuf.bytes[reg113 << 2] = reg7.int32tof(idx);
        }
        if (this.generateNormals) {
          reg102++;
          if (tmpBuf.length <= reg113) {
            // __expand@230
            tmpBuf.__expand(reg113);
          }
          tmpBuf.bytes[reg113 << 2] = 0;
          reg102++;
          if (tmpBuf.length <= reg102) {
            // __expand@230
            tmpBuf.__expand(reg102);
          }
          tmpBuf.bytes[reg102 << 2] = 0;
          reg102++;
          if (tmpBuf.length <= reg102) {
            // __expand@230
            tmpBuf.__expand(reg102);
          }
          tmpBuf.bytes[reg102 << 2] = 0;
        }
        var total = 0;
        while (stride > 0) {
          i = 0;
          i++;
          if (tmpBuf.length <= i) {
          }
          total = total + tmpBuf.bytes[i << 2];
        }
        var itotal = total * 100 % 268435455;
        var found = null;
        // get@2580
        var vids = lookup.get(itotal);
        if (vids == null) {
          // alloc_bytes@14396
          // allocI32@53
          vids = allocI32(alloc_bytes(0), 0);
          // set@2579
          lookup.set(itotal, vids);
        }
        var inBlendShape = false;
        while (shapeIndexes.length > 0) {
          if (shapeIndexes.length <= 0) {
            s = null;
          }
          s = shapeIndexes.array[0];
          0++;
          // contains@312
          if (s.contains(vidx)) {
            inBlendShape = true;
            break;
          }
        }
        if (!inBlendShape) {
          while (vids.length > 0) {
            if (vids.length <= 0) {
              var vid = 0;
            }
            vid = vids.bytes[0 << 2];
            0++;
            var same = true;
            p = vid * reg103;
            while (reg103 > 0) {
              i = 0;
              i++;
              reg120++;
              if (vbuf.length <= p) {
              }
              if (tmpBuf.length <= i) {
              }
              if (vbuf.bytes[p << 2] != tmpBuf.bytes[i << 2]) {
                same = false;
                break;
              }
            }
            if (same) {
              found = vid;
              break;
            }
          }
        }
        if (found == null) {
          found = g.vertexCount;
          g.vertexCount++;
          g.vertexCount = g.vertexCount;
          while (reg118 > 0) {
            i = 0;
            i++;
            if (tmpBuf.length <= i) {
            }
            // push@200
          }
          // push@302
        }
        // push@302
        while (shapeIndexes.length > 0) {
          s = 0;
          s++;
          if (shapeIndexes.length <= s) {
          }
          while (shapeIndexes.array[s].length > 0) {
            idx = 0;
            idx++;
            if (shapeIndexes.length <= s) {
            }
            if (shapeIndexes.array[s].length <= idx) {
            }
            if (shapeIndexes.array[s].bytes[idx << 2] == vidx) {
              if (remappedShapes.length <= s) {
              }
              if (remappedShapes.array[s].length <= idx) {
              }
              // push@64
            }
          }
        }
      }
      if (skin != null) {
        if (skin.splitJoints != null) {
          while (reg97 - 2 > 0) {
            n = 0;
            n++;
            reg99++;
            if (skin.triangleGroups.length <= stri) {
            }
            if (ibufs.length <= skin.triangleGroups.bytes[0 << 2]) {
              idx = null;
            }
            idx = ibufs.array[skin.triangleGroups.bytes[0 << 2]];
            if (vertexRemap.length <= start + n) {
            }
            // push@302
            if (vertexRemap.length <= start + reg97 - 1) {
            }
            // push@302
            if (vertexRemap.length <= start + n + 1) {
            }
            // push@302
          }
          break;
        }
      }
      if (mats == null) {
        var mid = 0;
      }
      if (this.midsSortRemap != null) {
        if (mats.length <= matPos) {
        }
        // get@2580
      }
      if (mats.length <= matPos) {
      }
      mid = mats.bytes[matPos << 2];
      if (mats.length > 1) {
        matPos++;
      }
      if (ibufs.length <= mid) {
        idx = null;
      }
      idx = ibufs.array[mid];
      if (idx == null) {
        // alloc_bytes@14396
        // allocI32@53
        idx = allocI32(alloc_bytes(0), 0);
        if (ibufs.length <= mid) {
          // __expand@84
          ibufs.__expand(mid);
        }
        ibufs.array[mid] = idx;
      }
      while (reg97 - 2 > 0) {
        n = 0;
        n++;
        if (vertexRemap.length <= start + n) {
        }
        // push@302
        if (vertexRemap.length <= start + reg97 - 1) {
        }
        // push@302
        if (vertexRemap.length <= start + n + 1) {
        }
        // push@302
      }
      if (index.length <= pos) {
        // __expand@332
        index.__expand(pos);
      }
      index.bytes[pos << 2] = i;
      count = 0;
    }
    if (this.generateNormals) {
      // updateNormals@36509
      reg7.updateNormals(g, vbuf, ibufs);
    }
    if (!this.optimizeMesh) {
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
    var optimizedVbuf = new hl.types.ArrayBytes_hl_F32@34();
    while (ibufs.length > 0) {
      if (ibufs.length <= 0) {
        idx = null;
      }
      idx = ibufs.array[0];
      0++;
      if (idx == null) {
        continue;
      }
      start = optimizedVbuf.length;
      // optimize@36510
      var buf = optimize(reg7, vbuf, g.vertexFormat, idx, start / g.vertexFormat.stride, decimationFactor);
      var length = buf.length;
      if (optimizedVbuf.length > start + length) {
        // splice@206
      }
      if (start + length > optimizedVbuf.length) {
        if (optimizedVbuf.length <= start + length - 1) {
          // __expand@230
          optimizedVbuf.__expand(start + length - 1);
        }
        optimizedVbuf.bytes[start + length - 1 << 2] = 0;
      }
      while (length > 0) {
        i = 0;
        i++;
        if (buf.length <= i) {
        }
        if (optimizedVbuf.length <= start + i) {
          // __expand@230
          optimizedVbuf.__expand(start + i);
        }
        optimizedVbuf.bytes[start + i << 2] = buf.bytes[i << 2];
      }
    }
    vbuf = optimizedVbuf;
    g.vertexCount = vbuf.length / g.vertexFormat.stride;
    if (g.vertexCount == 0) {
      return null;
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
    var colVBuf = new hl.types.ArrayBytes_hl_F32@34();
    g.vertexPosition = dataOut.b.pos;
    if (this.lowPrecConfig == null) {
      while (vbuf.length / reg113 > 0) {
        index = 0;
        index++;
        i = index * reg113;
        while (reg113 > 0) {
          var si = 0;
          si++;
          if (3 > si) {
            if (vbuf.length <= i + si) {
            }
            // push@200
          }
          if (vbuf.length <= i + si) {
          }
          if (vbuf.bytes[i + si << 2] == 0) {
          }
          // writeFloat@468
          dataOut.writeFloat(vbuf.bytes[i + si << 2]);
        }
      }
    } else {
      while (vbuf.length / reg97 > 0) {
        index = 0;
        index++;
        i = index * reg97;
        reg96++;
        if (vbuf.length <= i) {
        }
        switch (ppos) {
          case 0:
            if (vbuf.bytes[i << 2] == 0) {
            }
            // writeFloat@468
            dataOut.writeFloat(vbuf.bytes[i << 2]);
            x = reg106;
          case 1:
            // float32to16@2727
            // writeUInt16@471
            dataOut.writeUInt16(float32to16(x, true));
            // float16to32@2728
            x = float16to32(float32to16(x, true));
          case 2:
            // float32toU8@2731
            // writeByte@16674
            dataOut.writeByte(float32toU8(x));
            x = float32toU8(x) && 255 / 255;
          case 3:
            // float32toS8@2729
            // writeByte@16674
            dataOut.writeByte(float32toS8(x));
            // floatS8to32@2730
            x = floatS8to32(float32toS8(x));
        }
        reg96++;
        if (vbuf.length <= reg96) {
        }
        switch (ppos) {
          case 0:
            if (vbuf.bytes[reg96 << 2] == 0) {
            }
            // writeFloat@468
            dataOut.writeFloat(vbuf.bytes[reg96 << 2]);
            y = reg108;
          case 1:
            // float32to16@2727
            // writeUInt16@471
            dataOut.writeUInt16(float32to16(y, true));
            // float16to32@2728
            y = float16to32(float32to16(y, true));
          case 2:
            // float32toU8@2731
            // writeByte@16674
            dataOut.writeByte(float32toU8(y));
            y = float32toU8(y) && 255 / 255;
          case 3:
            // float32toS8@2729
            // writeByte@16674
            dataOut.writeByte(float32toS8(y));
            // floatS8to32@2730
            y = floatS8to32(float32toS8(y));
        }
        reg96++;
        if (vbuf.length <= reg96) {
        }
        switch (ppos) {
          case 0:
            if (vbuf.bytes[reg96 << 2] == 0) {
            }
            // writeFloat@468
            dataOut.writeFloat(vbuf.bytes[reg96 << 2]);
            z = reg110;
          case 1:
            // float32to16@2727
            // writeUInt16@471
            dataOut.writeUInt16(float32to16(z, true));
            // float16to32@2728
            z = float16to32(float32to16(z, true));
          case 2:
            // float32toU8@2731
            // writeByte@16674
            dataOut.writeByte(float32toU8(z));
            z = float32toU8(z) && 255 / 255;
          case 3:
            // float32toS8@2729
            // writeByte@16674
            dataOut.writeByte(float32toS8(z));
            // floatS8to32@2730
            z = floatS8to32(float32toS8(z));
        }
        // push@200
        // push@200
        // push@200
        switch (ppos) {
          case 0:
          case 1:
          case 2:
        }
        switch (3 * 1 && 3) {
          case 0:
          case 1:
            // writeUInt16@471
            dataOut.writeUInt16(0);
            // writeByte@16674
            dataOut.writeByte(0);
          case 2:
            // writeUInt16@471
            dataOut.writeUInt16(0);
          case 3:
            // writeByte@16674
            dataOut.writeByte(0);
        }
        if (normals != null) {
          reg96++;
          if (vbuf.length <= reg96) {
          }
          switch (pnormal) {
            case 0:
              if (vbuf.bytes[reg96 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg96 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg132, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg132));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg132));
              // floatS8to32@2730
          }
          reg96++;
          if (vbuf.length <= reg96) {
          }
          switch (pnormal) {
            case 0:
              if (vbuf.bytes[reg96 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg96 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg132, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg132));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg132));
              // floatS8to32@2730
          }
          reg96++;
          if (vbuf.length <= reg96) {
          }
          switch (pnormal) {
            case 0:
              if (vbuf.bytes[reg96 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg96 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg132, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg132));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg132));
              // floatS8to32@2730
          }
          switch (pnormal) {
            case 0:
            case 1:
            case 2:
          }
          switch (3 * 1 && 3) {
            case 0:
            case 1:
              // writeUInt16@471
              dataOut.writeUInt16(0);
              // writeByte@16674
              dataOut.writeByte(0);
            case 2:
              // writeUInt16@471
              dataOut.writeUInt16(0);
            case 3:
              // writeByte@16674
              dataOut.writeByte(0);
          }
        }
        if (tangents != null) {
          reg96++;
          if (vbuf.length <= reg96) {
          }
          switch (pnormal) {
            case 0:
              if (vbuf.bytes[reg96 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg96 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg132, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg132));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg132));
              // floatS8to32@2730
          }
          reg96++;
          if (vbuf.length <= reg96) {
          }
          switch (pnormal) {
            case 0:
              if (vbuf.bytes[reg96 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg96 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg132, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg132));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg132));
              // floatS8to32@2730
          }
          reg96++;
          if (vbuf.length <= reg96) {
          }
          switch (pnormal) {
            case 0:
              if (vbuf.bytes[reg96 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg96 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg132, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg132));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg132));
              // floatS8to32@2730
          }
          switch (pnormal) {
            case 0:
            case 1:
            case 2:
          }
          switch (3 * 1 && 3) {
            case 0:
            case 1:
              // writeUInt16@471
              dataOut.writeUInt16(0);
              // writeByte@16674
              dataOut.writeByte(0);
            case 2:
              // writeUInt16@471
              dataOut.writeUInt16(0);
            case 3:
              // writeByte@16674
              dataOut.writeByte(0);
          }
        }
        k = 0;
        while (uvs.length > k) {
          k++;
          reg99++;
          if (vbuf.length <= reg96) {
          }
          switch (puv) {
            case 0:
              if (vbuf.bytes[reg96 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg96 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg132, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg132));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg132));
              // floatS8to32@2730
          }
          reg99++;
          if (vbuf.length <= reg99) {
          }
          switch (puv) {
            case 0:
              if (vbuf.bytes[reg99 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg99 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg132, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg132));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg132));
              // floatS8to32@2730
          }
          switch (puv) {
            case 0:
            case 1:
            case 2:
          }
          switch (2 * 1 && 3) {
            case 0:
            case 1:
              // writeUInt16@471
              dataOut.writeUInt16(0);
              // writeByte@16674
              dataOut.writeByte(0);
            case 2:
              // writeUInt16@471
              dataOut.writeUInt16(0);
            case 3:
              // writeByte@16674
              dataOut.writeByte(0);
          }
        }
        if (colors != null) {
          reg96++;
          if (vbuf.length <= reg99) {
          }
          switch (pcolor) {
            case 0:
              if (vbuf.bytes[reg99 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg99 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg132, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg132));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg132));
              // floatS8to32@2730
          }
          reg96++;
          if (vbuf.length <= reg96) {
          }
          switch (pcolor) {
            case 0:
              if (vbuf.bytes[reg96 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg96 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg132, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg132));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg132));
              // floatS8to32@2730
          }
          reg96++;
          if (vbuf.length <= reg96) {
          }
          switch (pcolor) {
            case 0:
              if (vbuf.bytes[reg96 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg96 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg132, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg132));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg132));
              // floatS8to32@2730
          }
          switch (pcolor) {
            case 0:
            case 1:
            case 2:
          }
          switch (3 * 1 && 3) {
            case 0:
            case 1:
              // writeUInt16@471
              dataOut.writeUInt16(0);
              // writeByte@16674
              dataOut.writeByte(0);
            case 2:
              // writeUInt16@471
              dataOut.writeUInt16(0);
            case 3:
              // writeByte@16674
              dataOut.writeByte(0);
          }
        }
        if (skin != null) {
          reg96++;
          if (vbuf.length <= reg96) {
          }
          switch (pweight) {
            case 0:
              if (vbuf.bytes[reg96 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg96 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg132, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg132));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg132));
              // floatS8to32@2730
          }
          reg96++;
          if (vbuf.length <= reg96) {
          }
          switch (pweight) {
            case 0:
              if (vbuf.bytes[reg96 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg96 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg132, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg132));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg132));
              // floatS8to32@2730
          }
          reg96++;
          if (vbuf.length <= reg96) {
          }
          switch (pweight) {
            case 0:
              if (vbuf.bytes[reg96 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg96 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg132, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg132));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg132));
              // floatS8to32@2730
          }
          switch (pweight) {
            case 0:
            case 1:
            case 2:
          }
          switch (3 * 1 && 3) {
            case 0:
            case 1:
              // writeUInt16@471
              dataOut.writeUInt16(0);
              // writeByte@16674
              dataOut.writeByte(0);
            case 2:
              // writeUInt16@471
              dataOut.writeUInt16(0);
            case 3:
              // writeByte@16674
              dataOut.writeByte(0);
          }
          reg96++;
          if (vbuf.length <= reg96) {
          }
          if (vbuf.bytes[reg96 << 2] == 0) {
          }
          // writeFloat@468
          dataOut.writeFloat(vbuf.bytes[reg96 << 2]);
        }
        if (this.generateNormals) {
          reg96++;
          if (vbuf.length <= reg96) {
          }
          switch (pnormal) {
            case 0:
              if (vbuf.bytes[reg96 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg96 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg132, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg132));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg132));
              // floatS8to32@2730
          }
          reg96++;
          if (vbuf.length <= reg96) {
          }
          switch (pnormal) {
            case 0:
              if (vbuf.bytes[reg96 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg96 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg132, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg132));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg132));
              // floatS8to32@2730
          }
          reg96++;
          if (vbuf.length <= reg96) {
          }
          switch (pnormal) {
            case 0:
              if (vbuf.bytes[reg96 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg96 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg132, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg132));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg132));
              // floatS8to32@2730
          }
          switch (pnormal) {
            case 0:
            case 1:
            case 2:
          }
          switch (3 * 1 && 3) {
            case 0:
            case 1:
              // writeUInt16@471
              dataOut.writeUInt16(0);
              // writeByte@16674
              dataOut.writeByte(0);
            case 2:
              // writeUInt16@471
              dataOut.writeUInt16(0);
            case 3:
              // writeByte@16674
              dataOut.writeByte(0);
          }
        }
        if (reg96 != index + 1 * reg97) {
          // thrown@23
          throw thrown("assert")
        }
      }
    }
    g.indexPosition = dataOut.b.pos;
    // alloc_bytes@14396
    // allocI32@53
    g.indexCounts = allocI32(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocI32@53
    var matMap = allocI32(alloc_bytes(0), 0);
    var matCount = 0;
    var is32 = if (g.vertexCount > 65536) {
      true;
    } else {
      false;
    };
    while (ibufs.length > 0) {
      if (ibufs.length <= 0) {
        idx = null;
      }
      idx = ibufs.array[0];
      0++;
      if (idx == null) {
        matCount++;
        continue;
      }
      reg88++;
      // push@302
      // push@302
      if (is32) {
        while (idx.length > 0) {
          if (idx.length <= 0) {
            i = 0;
          }
          i = idx.bytes[0 << 2];
          0++;
          // writeInt32@473
          dataOut.writeInt32(i);
        }
        break;
      }
      while (idx.length > 0) {
        if (idx.length <= 0) {
          i = 0;
        }
        i = idx.bytes[0 << 2];
        0++;
        // writeUInt16@471
        dataOut.writeUInt16(i);
      }
    }
    if (skin != null) {
      if (skin.splitJoints != null) {
        matMap = null;
      }
    }
    while (reg77.length > 0) {
      i = 0;
      i++;
      if (remappedShapes.length <= i) {
        var remapped = null;
      }
      remapped = remappedShapes.array[i];
      if (reg77.length <= i) {
        s = null;
      }
      s = reg77.array[i];
      var shape = new hxd.fmt.hmd.BlendShape@17045();
      if (s.props != null) {
        if (s.props.length > 0) {
          if (s.props.length <= 0) {
          }
          // toString@36469
        }
      }
      shape.name = s.name;
      shape.geom = -1;
      // get@36467
      // getFloats@36471
      var indexes = getFloats(get(s, "Indexes", null));
      // get@36467
      // getFloats@36471
      verts = getFloats(get(s, "Vertices", null));
      // get@36467
      // getFloats@36471
      normals = getFloats(get(s, "Normals", null));
      // get@36467
      if (get(s, "UVs", true) != null) {
        // getFloats@36471
        uvs = getFloats(get(s, "UVs", true));
      }
      uvs = null;
      // get@36467
      if (get(s, "Colors", true) != null) {
        // getFloats@36471
        colors = getFloats(get(s, "Colors", true));
      }
      colors = null;
      // alloc_array@333
      // <none>@334
      format = <none>(alloc_array([missing expr], 0));
      // push@64
      if (normals != null) {
        // push@64
      }
      if (tangents != null) {
        // push@64
      }
      if (uvs != null) {
        // push@64
      }
      if (colors != null) {
        // push@64
      }
      shape.indexCount = remapped.length;
      shape.vertexCount = indexes.length;
      // make@2726
      shape.vertexFormat = make(format);
      shape.vertexPosition = dataOut.b.pos;
      if (0 > 0) {
        if (0 > new hl.types.ArrayBytes_hl_F32@34().length) {
          if (new hl.types.ArrayBytes_hl_F32@34().length <= 0 - 1) {
            // __expand@230
            new hl.types.ArrayBytes_hl_F32@34().__expand(0 - 1);
          }
          new hl.types.ArrayBytes_hl_F32@34().bytes[0 - 1 << 2] = 0;
        }
      }
      vbuf = new hl.types.ArrayBytes_hl_F32@34();
      while (shape.vertexCount > 0) {
        i = 0;
        i++;
        if (verts.length <= i * 3) {
        }
        // push@200
        if (verts.length <= i * 3 + 1) {
        }
        // push@200
        if (verts.length <= i * 3 + 2) {
        }
        // push@200
        if (normals != null) {
          if (normals.length <= i * 3) {
          }
          // push@200
          if (normals.length <= i * 3 + 1) {
          }
          // push@200
          if (normals.length <= i * 3 + 2) {
          }
          // push@200
        }
        if (uvs != null) {
          if (uvs.length <= i * 2) {
          }
          // push@200
          if (uvs.length <= i * 2 + 1) {
          }
          // push@200
        }
        if (colors != null) {
          if (colors.length <= i * 3) {
          }
          // push@200
          if (colors.length <= i * 3 + 1) {
          }
          // push@200
          if (colors.length <= i * 3 + 1) {
          }
          // push@200
        }
      }
      if (this.lowPrecConfig == null) {
        while (vbuf.length > 0) {
          i = 0;
          i++;
          if (vbuf.length <= i) {
          }
          if (vbuf.bytes[i << 2] == 0) {
          }
          // writeFloat@468
          dataOut.writeFloat(vbuf.bytes[i << 2]);
        }
        break;
      }
      while (vbuf.length / reg97 > 0) {
        index = 0;
        index++;
        i = index * reg97;
        reg117++;
        if (vbuf.length <= i) {
        }
        switch (ppos) {
          case 0:
            if (vbuf.bytes[i << 2] == 0) {
            }
            // writeFloat@468
            dataOut.writeFloat(vbuf.bytes[i << 2]);
          case 1:
            // float32to16@2727
            // writeUInt16@471
            dataOut.writeUInt16(float32to16(reg106, true));
            // float16to32@2728
          case 2:
            // float32toU8@2731
            // writeByte@16674
            dataOut.writeByte(float32toU8(reg106));
          case 3:
            // float32toS8@2729
            // writeByte@16674
            dataOut.writeByte(float32toS8(reg106));
            // floatS8to32@2730
        }
        reg117++;
        if (vbuf.length <= reg117) {
        }
        switch (ppos) {
          case 0:
            if (vbuf.bytes[reg117 << 2] == 0) {
            }
            // writeFloat@468
            dataOut.writeFloat(vbuf.bytes[reg117 << 2]);
          case 1:
            // float32to16@2727
            // writeUInt16@471
            dataOut.writeUInt16(float32to16(reg106, true));
            // float16to32@2728
          case 2:
            // float32toU8@2731
            // writeByte@16674
            dataOut.writeByte(float32toU8(reg106));
          case 3:
            // float32toS8@2729
            // writeByte@16674
            dataOut.writeByte(float32toS8(reg106));
            // floatS8to32@2730
        }
        reg117++;
        if (vbuf.length <= reg117) {
        }
        switch (ppos) {
          case 0:
            if (vbuf.bytes[reg117 << 2] == 0) {
            }
            // writeFloat@468
            dataOut.writeFloat(vbuf.bytes[reg117 << 2]);
          case 1:
            // float32to16@2727
            // writeUInt16@471
            dataOut.writeUInt16(float32to16(reg106, true));
            // float16to32@2728
          case 2:
            // float32toU8@2731
            // writeByte@16674
            dataOut.writeByte(float32toU8(reg106));
          case 3:
            // float32toS8@2729
            // writeByte@16674
            dataOut.writeByte(float32toS8(reg106));
            // floatS8to32@2730
        }
        switch (ppos) {
          case 0:
          case 1:
          case 2:
        }
        switch (3 * 1 && 3) {
          case 0:
          case 1:
            // writeUInt16@471
            dataOut.writeUInt16(0);
            // writeByte@16674
            dataOut.writeByte(0);
          case 2:
            // writeUInt16@471
            dataOut.writeUInt16(0);
          case 3:
            // writeByte@16674
            dataOut.writeByte(0);
        }
        if (normals != null) {
          reg117++;
          if (vbuf.length <= reg117) {
          }
          switch (pnormal) {
            case 0:
              if (vbuf.bytes[reg117 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg117 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg106, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg106));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg106));
              // floatS8to32@2730
          }
          reg117++;
          if (vbuf.length <= reg117) {
          }
          switch (pnormal) {
            case 0:
              if (vbuf.bytes[reg117 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg117 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg106, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg106));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg106));
              // floatS8to32@2730
          }
          reg117++;
          if (vbuf.length <= reg117) {
          }
          switch (pnormal) {
            case 0:
              if (vbuf.bytes[reg117 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg117 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg106, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg106));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg106));
              // floatS8to32@2730
          }
          switch (pnormal) {
            case 0:
            case 1:
            case 2:
          }
          switch (3 * 1 && 3) {
            case 0:
            case 1:
              // writeUInt16@471
              dataOut.writeUInt16(0);
              // writeByte@16674
              dataOut.writeByte(0);
            case 2:
              // writeUInt16@471
              dataOut.writeUInt16(0);
            case 3:
              // writeByte@16674
              dataOut.writeByte(0);
          }
        }
        if (tangents != null) {
          reg117++;
          if (vbuf.length <= reg117) {
          }
          switch (pnormal) {
            case 0:
              if (vbuf.bytes[reg117 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg117 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg106, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg106));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg106));
              // floatS8to32@2730
          }
          reg117++;
          if (vbuf.length <= reg117) {
          }
          switch (pnormal) {
            case 0:
              if (vbuf.bytes[reg117 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg117 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg106, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg106));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg106));
              // floatS8to32@2730
          }
          reg117++;
          if (vbuf.length <= reg117) {
          }
          switch (pnormal) {
            case 0:
              if (vbuf.bytes[reg117 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg117 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg106, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg106));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg106));
              // floatS8to32@2730
          }
          switch (pnormal) {
            case 0:
            case 1:
            case 2:
          }
          switch (3 * 1 && 3) {
            case 0:
            case 1:
              // writeUInt16@471
              dataOut.writeUInt16(0);
              // writeByte@16674
              dataOut.writeByte(0);
            case 2:
              // writeUInt16@471
              dataOut.writeUInt16(0);
            case 3:
              // writeByte@16674
              dataOut.writeByte(0);
          }
        }
        k = 0;
        while (uvs.length > k) {
          k++;
          reg120++;
          if (vbuf.length <= reg117) {
          }
          switch (puv) {
            case 0:
              if (vbuf.bytes[reg117 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg117 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg106, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg106));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg106));
              // floatS8to32@2730
          }
          reg120++;
          if (vbuf.length <= reg120) {
          }
          switch (puv) {
            case 0:
              if (vbuf.bytes[reg120 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg120 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg106, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg106));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg106));
              // floatS8to32@2730
          }
          switch (puv) {
            case 0:
            case 1:
            case 2:
          }
          switch (2 * 1 && 3) {
            case 0:
            case 1:
              // writeUInt16@471
              dataOut.writeUInt16(0);
              // writeByte@16674
              dataOut.writeByte(0);
            case 2:
              // writeUInt16@471
              dataOut.writeUInt16(0);
            case 3:
              // writeByte@16674
              dataOut.writeByte(0);
          }
        }
        if (colors != null) {
          reg117++;
          if (vbuf.length <= reg120) {
          }
          switch (pcolor) {
            case 0:
              if (vbuf.bytes[reg120 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg120 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg106, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg106));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg106));
              // floatS8to32@2730
          }
          reg117++;
          if (vbuf.length <= reg117) {
          }
          switch (pcolor) {
            case 0:
              if (vbuf.bytes[reg117 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg117 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg106, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg106));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg106));
              // floatS8to32@2730
          }
          reg117++;
          if (vbuf.length <= reg117) {
          }
          switch (pcolor) {
            case 0:
              if (vbuf.bytes[reg117 << 2] == 0) {
              }
              // writeFloat@468
              dataOut.writeFloat(vbuf.bytes[reg117 << 2]);
            case 1:
              // float32to16@2727
              // writeUInt16@471
              dataOut.writeUInt16(float32to16(reg106, true));
              // float16to32@2728
            case 2:
              // float32toU8@2731
              // writeByte@16674
              dataOut.writeByte(float32toU8(reg106));
            case 3:
              // float32toS8@2729
              // writeByte@16674
              dataOut.writeByte(float32toS8(reg106));
              // floatS8to32@2730
          }
          switch (pcolor) {
            case 0:
            case 1:
            case 2:
          }
          switch (3 * 1 && 3) {
            case 0:
            case 1:
              // writeUInt16@471
              dataOut.writeUInt16(0);
              // writeByte@16674
              dataOut.writeByte(0);
            case 2:
              // writeUInt16@471
              dataOut.writeUInt16(0);
            case 3:
              // writeByte@16674
              dataOut.writeByte(0);
          }
        }
        if (reg117 != index + 1 * reg97) {
          // thrown@23
          throw thrown("assert")
        }
      }
      shape.remapPosition = dataOut.b.pos;
      while (remapped.length > 0) {
        i = 0;
        i++;
        if (remapped.length <= i) {
        }
        while (remapped.array[i].length > 0) {
          var j = 0;
          j++;
          if (remapped.length <= i) {
          }
          if (remapped.array[i].length <= j) {
            var toWrite = null;
          }
          toWrite = remapped.array[i].array[j];
          if (toWrite != null) {
            // math_pow@620
            // thrown@23
            throw thrown("Not supported, too much vertex")
          }
          if (remapped.length <= i) {
          }
          if (j == remapped.array[i].length - 1) {
            toWrite = toWrite || -2147483648;
          }
          // writeInt32@473
          dataOut.writeInt32(toWrite);
        }
      }
      // push@64
    }
    return {g: g, ibufs: ibufs, materials: matMap, vbuf: colVBuf};
  }

  function getLODInfos(_: <none>): other {
    var keyword = "LOD";
    if (modelName != null) {
    }
    if (modelName.length <= keyword.length) {
      return {lodLevel: -1, modelName: null};
    }
    // substr@8
    if (modelName.substr(0, keyword.length) == keyword) {
      // charAt@2
      // parseInt@389
      var parsedInt = parseInt(modelName.charAt(keyword.length));
      if (parsedInt != null) {
        // charAt@2
        // parseInt@389
        if (parseInt(modelName.charAt(keyword.length + 1)) != null) {
          // __add__@21
          // thrown@23
          throw thrown("Did not expect a second number after LOD in " + modelName)
        }
        // substr@8
        return {lodLevel: parsedInt, modelName: modelName.substr(keyword.length, null)};
      }
    }
    var maxCursor = modelName.length - keyword.length - 1;
    // substr@8
    if (modelName.substr(maxCursor, keyword.length) == keyword) {
      // charAt@2
      // parseInt@389
      parsedInt = parseInt(modelName.charAt(modelName.length - 1));
      if (parsedInt != null) {
        // substr@8
        return {lodLevel: parsedInt, modelName: modelName.substr(0, maxCursor)};
      }
    }
    return {lodLevel: -1, modelName: null};
  }

  function buildGeomCollider(colliderModel: hxd.fmt.hmd.Model, vbuf: hxd.fmt.hmd.Model, ibufs: hl.types.ArrayBytes_hl_F32, dataOut: hl.types.ArrayObj, _: haxe.io.BytesOutput): hxd.fmt.hmd.MeshCollider {
    var vertexCount = vbuf.length / 3;
    var indexCount = 0;
    while (ibufs.length > 0) {
      if (ibufs.length <= 0) {
        var idx = null;
      }
      idx = ibufs.array[0];
      0++;
      if (idx == null) {
      }
      indexCount = indexCount + idx.length;
    }
    // closure capture
    <construct0>().0 = vbuf;
    // closure capture
    <construct0>().1 = vertexCount;
    // closure : <none>@36532
    var iterVertex = (cb: other, _: Function) -> {
      while (cb.1 > 0) {
        var i = 0;
        i++;
        if (cb.0.length <= i * 3) {
          var x = 0;
        }
        x = cb.0.bytes[i * 3 << 2];
        if (cb.0.length <= i * 3 + 1) {
          var y = 0;
        }
        y = cb.0.bytes[i * 3 + 1 << 2];
        if (cb.0.length <= i * 3 + 2) {
          var z = 0;
        }
        z = cb.0.bytes[i * 3 + 2 << 2];
        reg1(x, y, z);
      }
    };
    var collider = new hxd.fmt.hmd.MeshCollider@23208();
    collider.vertexPosition = dataOut.b.pos;
    collider.vertexCount = vertexCount;
    collider.indexCount = indexCount;
    if (this.legacySkinImport) {
      if (colliderModel.skin != null) {
      }
      if (colliderModel.skin.joints.length > 0) {
        if (colliderModel.skin.joints.length <= 0) {
        }
        // toMatrix@4721
      } else {
        // toMatrix@4721
      }
      var mat = colliderModel.position.toMatrix(null);
    } else {
      // toMatrix@4721
      mat = colliderModel.position.toMatrix(null);
      if (colliderModel.skin != null) {
        if (colliderModel.skin.joints.length <= 0) {
        }
        // toMatrix@4721
        // multiply@4170
        mat.multiply(mat, colliderModel.skin.joints.array[0].position.toMatrix(null));
      }
    }
    // toMatrix@4721
    // getInverse@4173
    var invTargetModelMat = targetModel.position.toMatrix(null).getInverse(null);
    // multiply@4170
    mat.multiply(mat, invTargetModelMat);
    // alloc_bytes@14396
    // allocF64@57
    var _this.z = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    var _this.y = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocF64@57
    var _this.x = allocF64(alloc_bytes(0), 0);
    if (_this.x.length <= 0) {
      // __expand@196
      _this.x.__expand(0);
    }
    _this.x.bytes[0 << 3] = 0;
    if (_this.y.length <= 0) {
      // __expand@196
      _this.y.__expand(0);
    }
    _this.y.bytes[0 << 3] = 0;
    if (_this.z.length <= 0) {
      // __expand@196
      _this.z.__expand(0);
    }
    _this.z.bytes[0 << 3] = 0;
    // closure capture
    <construct0>().0 = dataOut;
    // closure capture
    <construct0>().1 = mat;
    // closure capture
    <construct0>().2 = _this.x;
    // closure capture
    <construct0>().3 = _this.y;
    // closure capture
    <construct0>().4 = _this.z;
    // closure : <none>@36533
    iterVertex((x: other, y: Float, z: Float, _: Float) -> {
      if (x.2.length <= 0) {
        // __expand@196
        x.2.__expand(0);
      }
      x.2.bytes[0 << 3] = y;
      if (x.3.length <= 0) {
        // __expand@196
        x.3.__expand(0);
      }
      x.3.bytes[0 << 3] = z;
      if (x.4.length <= 0) {
        // __expand@196
        x.4.__expand(0);
      }
      x.4.bytes[0 << 3] = reg3;
      if (x.2.length <= 0) {
      }
      if (x.3.length <= 0) {
      }
      if (x.4.length <= 0) {
      }
      if (x.2.length <= 0) {
      }
      if (x.3.length <= 0) {
      }
      if (x.4.length <= 0) {
      }
      if (x.2.length <= 0) {
      }
      if (x.3.length <= 0) {
      }
      if (x.4.length <= 0) {
      }
      if (x.2.length <= 0) {
        // __expand@196
        x.2.__expand(0);
      }
      x.2.bytes[0 << 3] = x.2.bytes[0 << 3] * x.1._11 + x.3.bytes[0 << 3] * x.1._21 + x.4.bytes[0 << 3] * x.1._31 + x.1._41;
      if (x.3.length <= 0) {
        // __expand@196
        x.3.__expand(0);
      }
      x.3.bytes[0 << 3] = x.2.bytes[0 << 3] * x.1._12 + x.3.bytes[0 << 3] * x.1._22 + x.4.bytes[0 << 3] * x.1._32 + x.1._42;
      if (x.4.length <= 0) {
        // __expand@196
        x.4.__expand(0);
      }
      x.4.bytes[0 << 3] = x.2.bytes[0 << 3] * x.1._13 + x.3.bytes[0 << 3] * x.1._23 + x.4.bytes[0 << 3] * x.1._33 + x.1._43;
      if (x.2.length <= 0) {
      }
      // writeFloat@468
      x.0.writeFloat(x.2.bytes[0 << 3]);
      if (x.3.length <= 0) {
      }
      // writeFloat@468
      x.0.writeFloat(x.3.bytes[0 << 3]);
      if (x.4.length <= 0) {
      }
      // writeFloat@468
      x.0.writeFloat(x.4.bytes[0 << 3]);
    });
    var is32 = if (vertexCount > 65536) {
      true;
    } else {
      false;
    };
    collider.indexPosition = dataOut.b.pos;
    while (ibufs.length > 0) {
      if (ibufs.length <= 0) {
      }
      var i = 0;
      i++;
      idx = ibufs.array[0];
      if (idx == null) {
        continue;
      }
      if (is32) {
        while (idx.length > 0) {
          if (idx.length <= 0) {
            i = 0;
          }
          i = idx.bytes[0 << 2];
          0++;
          // writeInt32@473
          dataOut.writeInt32(i);
        }
        break;
      }
      while (idx.length > 0) {
        if (idx.length <= 0) {
          i = 0;
        }
        i = idx.bytes[0 << 2];
        0++;
        // writeUInt16@471
        dataOut.writeUInt16(i);
      }
    }
    return collider;
  }

  function buildAutoColliders(colliderModel: hxd.fmt.hmd.Model, d: hxd.fmt.hmd.Model, vbuf: hxd.fmt.hmd.Data, ibufs: hl.types.ArrayBytes_hl_F32, mids: hl.types.ArrayObj, bounds: hl.types.ArrayBytes_Int, generateCollides: h3d.col.Bounds, dataOut: other, _: haxe.io.BytesOutput): hxd.fmt.hmd.ConvexHullsCollider {
    // alloc_bytes@14396
    // allocF64@57
    var vertices = allocF64(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocI32@53
    var indexes = allocI32(alloc_bytes(0), 0);
    var vertexCount = vbuf.length / 3;
    var indexCount = 0;
    while (ibufs.length > 0) {
      if (ibufs.length <= 0) {
        var idx = null;
      }
      idx = ibufs.array[0];
      0++;
      if (idx == null) {
      }
      indexCount = indexCount + idx.length;
    }
    // toMatrix@4721
    var mat = colliderModel.position.toMatrix(null);
    if (!this.legacySkinImport) {
      if (colliderModel.skin != null) {
        if (colliderModel.skin.joints.length <= 0) {
        }
        // toMatrix@4721
        // multiply@4170
        mat.multiply(mat, colliderModel.skin.joints.array[0].position.toMatrix(null));
      }
    }
    // toMatrix@4721
    // getInverse@4173
    var invTargetModelMat = targetModel.position.toMatrix(null).getInverse(null);
    // multiply@4170
    mat.multiply(mat, invTargetModelMat);
    var _this.x = 0;
    var _this.y = 0;
    var _this.z = 0;
    while (vertexCount > 0) {
      var i = 0;
      i++;
      if (vbuf.length <= i * 3) {
        var x = 0;
      }
      x = vbuf.bytes[i * 3 << 2];
      if (vbuf.length <= i * 3 + 1) {
        var y = 0;
      }
      y = vbuf.bytes[i * 3 + 1 << 2];
      if (vbuf.length <= i * 3 + 2) {
        var z = 0;
      }
      z = vbuf.bytes[i * 3 + 2 << 2];
      _this.x = x;
      _this.y = y;
      _this.z = z;
      _this.x = _this.x * mat._11 + _this.y * mat._21 + _this.z * mat._31 + mat._41;
      _this.y = _this.x * mat._12 + _this.y * mat._22 + _this.z * mat._32 + mat._42;
      _this.z = _this.x * mat._13 + _this.y * mat._23 + _this.z * mat._33 + mat._43;
      // push@166
      // push@166
      // push@166
    }
    while (ibufs.length > 0) {
      if (ibufs.length <= 0) {
      }
      idx = 0;
      idx++;
      var ibuf = ibufs.array[0];
      if (ibuf == null) {
        continue;
      }
      if (this.ignoreCollides != null) {
        if (mids.length > idx) {
          if (mids.length <= idx) {
            mat = 0;
          }
          mat = mids.bytes[idx << 2];
          // get@2580
          var b = this.ignoreCollidesCache.get(mat);
          if (b == null) {
            if (d.materials.length <= mat) {
            }
            // contains@73
            b = this.ignoreCollides.contains(d.materials.array[mat].name);
            // set@2579
            this.ignoreCollidesCache.set(mat, b);
          }
          if (b != null) {
            if (b == true) {
              continue;
            }
          }
        }
      }
      while (ibuf.length > 0) {
        if (ibuf.length <= 0) {
          idx = 0;
        }
        idx = ibuf.bytes[0 << 2];
        0++;
        // push@302
      }
    }
    var dim = bounds.yMax - bounds.yMin;
    dim = bounds.xMax - bounds.xMin;
    var prec = generateCollides.precision;
    prec = dim;
    // math_ceil@621
    var subdiv = math_ceil(prec / prec);
    if (subdiv > generateCollides.maxSubdiv) {
      subdiv = generateCollides.maxSubdiv;
    }
    var params = {maxConvexHulls: generateCollides.maxConvexHulls, maxResolution: subdiv * subdiv * subdiv};
    // buildConvexHulls@30427
    var convexHulls = buildConvexHulls(vertices, indexes, params);
    var collider = new hxd.fmt.hmd.ConvexHullsCollider@23206();
    // alloc_bytes@14396
    // allocI32@53
    collider.vertexCounts = allocI32(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocI32@53
    collider.indexCounts = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    var is32 = <none>(alloc_array([missing expr], 0));
    collider.vertexPosition = dataOut.b.pos;
    while (convexHulls.length > 0) {
      i = 0;
      i++;
      if (convexHulls.length <= i) {
      }
      vertices = convexHulls.array[i].vertices;
      if (convexHulls.length <= i) {
      }
      indexes = convexHulls.array[i].indexes;
      while (vertices.length > 0) {
        if (vertices.length <= 0) {
          var v = 0;
        }
        v = vertices.bytes[0 << 3];
        0++;
        // writeFloat@468
        dataOut.writeFloat(v);
      }
      var vCount = vertices.length / 3;
      // push@302
      // push@302
      if (vCount > 65536) {
      }
      // push@64
    }
    collider.indexPosition = dataOut.b.pos;
    while (convexHulls.length > 0) {
      i = 0;
      i++;
      if (is32.length <= i) {
        is32 = false;
      }
      is32 = is32.array[i];
      if (is32) {
        if (convexHulls.length <= i) {
        }
        while (convexHulls.array[i].indexes.length > 0) {
          if (convexHulls.array[i].indexes.length <= 0) {
            idx = 0;
          }
          idx = convexHulls.array[i].indexes.bytes[0 << 2];
          0++;
          // writeInt32@473
          dataOut.writeInt32(idx);
        }
        break;
      }
      if (convexHulls.length <= i) {
      }
      while (convexHulls.array[i].indexes.length > 0) {
        if (convexHulls.array[i].indexes.length <= 0) {
          idx = 0;
        }
        idx = convexHulls.array[i].indexes.bytes[0 << 2];
        0++;
        // writeUInt16@471
        dataOut.writeUInt16(idx);
      }
    }
    return collider;
  }

  function buildShapeColliders(_: hl.types.ArrayObj): hxd.fmt.hmd.GroupCollider {
    var group = new hxd.fmt.hmd.GroupCollider@23209();
    // alloc_array@333
    // <none>@334
    group.colliders = <none>(alloc_array([missing expr], 0));
    // closure : <none>@36534
    var makeVector = (dyn: other) -> {
      var x = dyn.x;
      var y = dyn.y;
      var z = dyn.z;
      return new h3d.VectorImpl@664(x, y, z);
    };
    while (shapes.length > 0) {
      if (shapes.length <= 0) {
        var cp = null;
      }
      cp = shapes.array[0];
      0++;
      if (cp.type != null) {
        if (cp.type.length == 3) {
          // string_compare@2484
        }
      }
      if (string_compare(cp.type.bytes, "Box", cp.type.length) != 0) {
        if (cp.type != null) {
          if (cp.type.length == 7) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(cp.type.bytes, "Capsule", cp.type.length) != 0) {
        if (cp.type != null) {
          if (cp.type.length == 8) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(cp.type.bytes, "Cylinder", cp.type.length) != 0) {
        if (cp.type != null) {
          if (cp.type.length == 6) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(cp.type.bytes, "Sphere", cp.type.length) != 0) {
        var c = new hxd.fmt.hmd.BoxCollider@23211();
        if (cp.position != null) {
        }
        if (cp.halfExtent == null) {
          // thrown@23
          throw thrown("Invalid BoxCollider params")
        }
        c.position = makeVector(cp.position);
        c.halfExtent = makeVector(cp.halfExtent);
        c.rotation = makeVector(cp.rotation);
        // push@64
        c = new hxd.fmt.hmd.CapsuleCollider@23212();
        if (cp.position != null) {
        }
        if (cp.halfExtent == null) {
          // thrown@23
          throw thrown("Invalid CapsuleCollider params")
        }
        c.position = makeVector(cp.position);
        c.halfExtent = makeVector(cp.halfExtent);
        c.radius = cp.radius;
        // push@64
        c = new hxd.fmt.hmd.CylinderCollider@23213();
        if (cp.position != null) {
        }
        if (cp.halfExtent == null) {
          // thrown@23
          throw thrown("Invalid CapsuleCollider params")
        }
        c.position = makeVector(cp.position);
        c.halfExtent = makeVector(cp.halfExtent);
        c.radius = cp.radius;
        // push@64
      }
      c = new hxd.fmt.hmd.SphereCollider@23210();
      if (cp.position == null) {
        // thrown@23
        throw thrown("Invalid SphereCollider params")
      }
      c.position = makeVector(cp.position);
      c.radius = cp.radius;
      // push@64
    }
    return group;
  }

  function addModels(_: Bool) {
    // buildHierarchy@36447
    var root = reg2.buildHierarchy().root;
    // alloc_array@333
    // alloc_array@333
    // <none>@334
    alloc_array([missing expr], 1)[0] = <none>(alloc_array([missing expr], 0));
    // <none>@334
    var objects = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    // <none>@334
    var joints = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var skins = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var foundSkin = <none>(alloc_array([missing expr], 1));
    var uid = 0;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var indexRec = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = objects;
    // closure capture
    <construct0>().1 = joints;
    // closure capture
    <construct0>().2 = skins;
    // closure capture
    <construct0>().3 = foundSkin;
    // closure capture
    <construct0>().4 = indexRec;
    // closure : <none>@36535
    if (indexRec.length <= 0) {
      // __expand@84
      indexRec.__expand(0);
    }
    indexRec.array[0] = (t: other, _: hxd.fmt.fbx.TmpObject) -> {
      if (reg1.isJoint) {
        // push@64
      } else {
        var isSkin = false;
        if (t.3.length <= 0) {
        }
        if (null.array[0] == null) {
          while (reg1.childs.length > 0) {
            if (reg1.childs.length <= 0) {
              var c = null;
            }
            c = reg1.childs.array[0];
            0++;
            if (c.isJoint) {
              isSkin = true;
              break;
            }
          }
        } else {
          if (t.3.length <= 0) {
          }
          // indexOf@75
          if (0 <= null.array[0].indexOf(reg1, null)) {
          }
          isSkin = false;
        }
        if (isSkin) {
          // push@64
        } else {
          if (t.0.length <= 0) {
          }
          // push@64
        }
      }
      while (reg1.childs.length > 0) {
        if (reg1.childs.length <= 0) {
          c = null;
        }
        c = reg1.childs.array[0];
        0++;
        if (t.4.length <= 0) {
        }
        t.4.array[0](c);
      }
    };
    if (indexRec.length <= 0) {
    }
    indexRec.array[0](root);
    while (joints.length > 0) {
      if (joints.length <= 0) {
        var o = null;
      }
      o = joints.array[0];
      0++;
      if (o.isMesh) {
        // thrown@23
        throw thrown("assert")
      }
      var j = new h3d.anim.Joint@17002();
      // getDefaultMatrixes@36464
      // getId@36474
      j.index = getId(o.model);
      // getName@36472
      j.name = getName(o.model);
      o.joint = j;
      if (o.parent != null) {
        j.parent = o.parent.joint;
        if (o.parent.isJoint) {
          // push@64
        }
      }
    }
    // alloc_array@333
    // <none>@334
    if (foundSkin.length <= 0) {
      // __expand@84
      foundSkin.__expand(0);
    }
    foundSkin.array[0] = <none>(alloc_array([missing expr], 0));
    while (skins.length > 0) {
      if (skins.length <= 0) {
        o = null;
      }
      o = skins.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var loopRec = <none>(alloc_array([missing expr], 1));
      // closure capture
      <construct0>().0 = loopRec;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@36536
      if (loopRec.length <= 0) {
        // __expand@84
        loopRec.__expand(0);
      }
      loopRec.array[0] = (o: other, _: hxd.fmt.fbx.TmpObject) -> {
        while (reg1.childs.length > 0) {
          if (reg1.childs.length <= 0) {
            var j = null;
          }
          j = reg1.childs.array[0];
          0++;
          if (!j.isJoint) {
            continue;
          }
          // getParent@36440
          var s = o.1.getParent(j.model, "Deformer", true);
          if (s != null) {
            return s;
          }
          if (o.0.length <= 0) {
          }
          s = o.0.array[0](j);
          if (s != null) {
            return s;
          }
        }
        return null;
      };
      if (loopRec.length <= 0) {
      }
      var subDef = loopRec.array[0](o);
      if (subDef == null) {
        continue;
      }
      // getParent@36440
      var def = reg2.getParent(subDef, "Deformer", null);
      // getParents@36444
      var geoms = reg2.getParents(def, "Geometry");
      if (geoms.length == 0) {
        continue;
      }
      if (geoms.length > 1) {
        // thrown@23
        throw thrown("Single skin applied to multiple geometries not supported")
      }
      if (geoms.length <= 0) {
      }
      // getParents@36444
      var models = reg2.getParents(geoms.array[0], "Model");
      if (models.length == 0) {
        continue;
      }
      if (models.length > 1) {
        // thrown@23
        throw thrown("Single skin applied to multiple models not supported")
      }
      if (models.length <= 0) {
        var m = null;
      }
      m = models.array[0];
      while (objects.array[0].length > 0) {
        if (objects.length <= 0) {
        }
        if (objects.length <= 0) {
        }
        if (objects.array[0].length <= 0) {
          var o2 = null;
        }
        o2 = objects.array[0].array[0];
        0++;
        if (o2.model == m) {
          if (this.legacySkinImport) {
            if (foundSkin.length <= 0) {
            }
            // push@64
            o2.skin = o;
            if (o.model == null) {
              o.model = m;
            }
            // getId@36474
            // ignoreMissingObject@36446
            reg2.ignoreMissingObject(getId(m));
            var p = o.parent;
            if (p != o2) {
              // remove@74
              o2.parent = p;
              if (p != null) {
                // push@64
              }
              root = o2;
            }
            if (p != null) {
              // remove@74
            }
            // copy@78
            while (o.childs.copy().length > 0) {
              if (o.childs.copy().length <= 0) {
                var c = null;
              }
              c = o.childs.copy().array[0];
              0++;
              if (!c.isJoint) {
                // remove@74
                // push@64
                c.parent = root;
              }
            }
            break;
          }
          while (o.childs.length > 0) {
            if (o.childs.length <= 0) {
              c = null;
            }
            c = o.childs.array[0];
            0++;
            if (c.isJoint) {
              if (root.rootJoints == null) {
                // alloc_array@333
                // <none>@334
                root.rootJoints = <none>(alloc_array([missing expr], 0));
              }
              // push@64
              // getDefaultMatrixes@36464
              var jDef = reg2.getDefaultMatrixes(c.model);
              // getDefaultMatrixes@36464
              var modelDef = reg2.getDefaultMatrixes(m);
              var newDef = new hxd.fmt.fbx.DefaultMatrixes@30661();
              // toMatrix@36420
              // toMatrix@36420
              // getInverse@4173
              // multiply@4170
              new h3d.MatrixImpl@649().multiply(modelDef.toMatrix(false), jDef.toMatrix(false).getInverse(null));
              // fromMatrix@36419
              newDef.fromMatrix(new h3d.MatrixImpl@649());
              // getId@36474
              // set@2579
              this.defaultModelMatrixes.set(getId(m), newDef);
            }
          }
          break;
        }
      }
    }
    if (!includeGeometry) {
      return;
    }
    // alloc_array@333
    // <none>@334
    if (objects.length <= 0) {
      // __expand@84
      objects.__expand(0);
    }
    objects.array[0] = <none>(alloc_array([missing expr], 0));
    if (root.childs.length <= 1) {
      if (root.model == null) {
        if (root.childs.length <= 0) {
        }
        root = root.childs.array[0];
        root.parent = null;
      }
    }
    if (root != null) {
      if (indexRec.length <= 0) {
      }
      indexRec.array[0](root);
    }
    var hskins = new haxe.ds.IntMap@344();
    var tmpGeom = new haxe.ds.IntMap@344();
    // getAll@36468
    while (getAll(this.root, "Objects.Geometry").length > 0) {
      if (getAll(this.root, "Objects.Geometry").length <= 0) {
        var g = null;
      }
      g = getAll(this.root, "Objects.Geometry").array[0];
      0++;
      // getId@36474
      // closure : <none>@36537
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = g;
      // closure : <none>@36538
      // set@2579
      tmpGeom.set(getId(g), {setSkin: (_: h3d.anim.Skin) -> {
      }, vertexCount: (_: other) -> {
        // getVertices@36476
        return new hxd.fmt.fbx.Geometry@30686(reg0.0, reg0.1).getVertices().length / 3;
      }});
    }
    if (objects.length <= 0) {
    }
    // closure : <none>@36539
    if ((a: hxd.fmt.fbx.TmpObject, b: hxd.fmt.fbx.TmpObject) -> {
      var aName = if (a.model == null) {
        null;
      } else {
        // getName@36472
        getName(a.model);
      };
      if (aName == null) {
        return 0;
      }
      // lastIndexOf@6
      var aIndexOf = aName.lastIndexOf("_LOD", null);
      // substr@8
      // parseInt@389
      var aLodLevel = parseInt(aName.substr(aIndexOf + 4, null));
      // substring@9
      aName = aName.substring(0, aIndexOf);
      var bName = if (b.model == null) {
        null;
      } else {
        // getName@36472
        getName(b.model);
      };
      if (bName == null) {
        return 0;
      }
      // lastIndexOf@6
      var bIndexOf = bName.lastIndexOf("_LOD", null);
      // substr@8
      // parseInt@389
      var bLodLevel = parseInt(bName.substr(bIndexOf + 4, null));
      // substring@9
      bName = bName.substring(0, bIndexOf);
      if (aName == bName) {
        if (aLodLevel != null) {
          if (bLodLevel != null) {
            if (aLodLevel != null) {
              if (bLodLevel != null) {
                if (aLodLevel > bLodLevel) {
                  return 1;
                }
              }
            }
            return -1;
          }
        }
      }
      return 0;
    } == null) {
    } else {
      // closure : <none>@36540
    }
    // sort@24926
    sort(objects.array[0], (a: hxd.fmt.fbx.TmpObject, b: hxd.fmt.fbx.TmpObject) -> {
      var aName = if (a.model == null) {
        null;
      } else {
        // getName@36472
        getName(a.model);
      };
      if (aName == null) {
        return 0;
      }
      // lastIndexOf@6
      var aIndexOf = aName.lastIndexOf("_LOD", null);
      // substr@8
      // parseInt@389
      var aLodLevel = parseInt(aName.substr(aIndexOf + 4, null));
      // substring@9
      aName = aName.substring(0, aIndexOf);
      var bName = if (b.model == null) {
        null;
      } else {
        // getName@36472
        getName(b.model);
      };
      if (bName == null) {
        return 0;
      }
      // lastIndexOf@6
      var bIndexOf = bName.lastIndexOf("_LOD", null);
      // substr@8
      // parseInt@389
      var bLodLevel = parseInt(bName.substr(bIndexOf + 4, null));
      // substring@9
      bName = bName.substring(0, bIndexOf);
      if (aName == bName) {
        if (aLodLevel != null) {
          if (bLodLevel != null) {
            if (aLodLevel != null) {
              if (bLodLevel != null) {
                if (aLodLevel > bLodLevel) {
                  return 1;
                }
              }
            }
            return -1;
          }
        }
      }
      return 0;
    }.<none>);
    var hgeom = new haxe.ds.IntMap@344();
    var hgeomCol = new haxe.ds.IntMap@344();
    var hmat = new haxe.ds.IntMap@344();
    var hlods = new haxe.ds.StringMap@137();
    var lods0Mids = new haxe.ds.StringMap@137();
    var index = 0;
    while (objects.array[0].length > 0) {
      if (objects.length <= 0) {
      }
      if (objects.length <= 0) {
      }
      if (objects.array[0].length <= 0) {
        o = null;
      }
      o = objects.array[0].array[0];
      0++;
      reg24++;
      o.index = index;
      var model = new hxd.fmt.hmd.Model@747();
      if (o.model == null) {
      }
      // getName@36472
      model.name = getName(o.model);
      if (o.parent != null) {
      }
      if (o.parent.isJoint) {
      }
      model.parent = o.parent.index;
      if (o.parent != null) {
        if (o.parent.isJoint) {
          // getName@36472
        }
      }
      model.follow = null;
      if (this.legacySkinImport) {
        if (o.skin == null) {
          var ref = o;
        }
        ref = ref.skin;
        if (ref.model == null) {
        }
        // getDefaultMatrixes@36464
        m = reg2.getDefaultMatrixes(ref.model);
      }
      if (ref.model == null) {
      }
      // getDefaultMatrixes@36464
      m = reg2.getDefaultMatrixes(ref.model);
      p = new hxd.fmt.hmd.Position@748();
      if (m.trans == null) {
      }
      p.x = -m.trans.x;
      if (m.trans == null) {
      }
      p.y = m.trans.y;
      if (m.trans == null) {
      }
      p.z = m.trans.z;
      if (m.scale == null) {
      }
      p.sx = m.scale.x;
      if (m.scale == null) {
      }
      p.sy = m.scale.y;
      if (m.scale == null) {
      }
      p.sz = m.scale.z;
      if (ref.model != null) {
        // getType@36489
        if (getType(ref.model) == "Camera") {
          // getChild@36441
          var props = reg2.getChild(ref.model, "NodeAttribute", null);
          var fov = 45;
          var ratio = 1.7777777777777777;
          // getAll@36468
          while (getAll(props, "Properties70.P").length > 0) {
            if (getAll(props, "Properties70.P").length <= 0) {
              p = null;
            }
            p = getAll(props, "Properties70.P").array[0];
            0++;
            if (p.props.length <= 0) {
            }
            // toString@36469
            if (toString(p.props.array[0]) != null) {
              if (toString(p.props.array[0]).length == 11) {
                // string_compare@2484
              }
            }
            if (string_compare(toString(p.props.array[0]).bytes, "FieldOfView", toString(p.props.array[0]).length) != 0) {
              if (toString(p.props.array[0]) != null) {
                if (toString(p.props.array[0]).length == 15) {
                  // string_compare@2484
                }
              }
            }
            if (string_compare(toString(p.props.array[0]).bytes, "FilmAspectRatio", toString(p.props.array[0]).length) != 0) {
              if (p.props.length <= 4) {
              }
              // toFloat@36473
              fov = toFloat(p.props.array[4]);
            }
            if (p.props.length <= 4) {
            }
            // toFloat@36473
            ratio = toFloat(p.props.array[4]);
          }
          // math_tan@16703
          // math_atan@16704
          var fovY = 2 * math_atan(math_tan(fov * 0.5 * 3.141592653589793 / 180) / ratio) * 180 / 3.141592653589793;
          if (model.props == null) {
            // alloc_array@333
            // <none>@334
            model.props = <none>(alloc_array([missing expr], 0));
          }
          // push@64
        }
      }
      // toQuaternion@36421
      var q = m.toQuaternion(true);
      // normalize@4350
      q.normalize();
      q.x = -q.x;
      q.y = -q.y;
      q.z = -q.z;
      q.w = -q.w;
      p.qx = q.x;
      p.qy = q.y;
      p.qz = q.z;
      model.position = p;
      model.geometry = -1;
      // push@64
      if (!ref.isMesh) {
        continue;
      }
      // alloc_bytes@14396
      // allocI32@53
      var mids = allocI32(alloc_bytes(0), 0);
      var hasNormalMap = false;
      // getChilds@36443
      while (reg2.getChilds(ref.model, "Material").length > 0) {
        if (reg2.getChilds(ref.model, "Material").length <= 0) {
          m = null;
        }
        m = reg2.getChilds(ref.model, "Material").array[0];
        0++;
        // getId@36474
        // get@2580
        var mid = hmat.get(getId(m));
        if (mid != null) {
          // push@302
          if (this.d.materials.length <= mid) {
            m = null;
          }
          m = this.d.materials.array[mid];
          if (m.normalMap != null) {
          }
          hasNormalMap = false;
          continue;
        }
        var mat = new hxd.fmt.hmd.Material@6532();
        mid = this.d.materials.length;
        // push@302
        // getId@36474
        // set@2579
        hmat.set(getId(m), mid);
        // push@64
        // getName@36472
        mat.name = getName(m);
        mat.blendMode = null;
        // getAll@36468
        while (getAll(m, "Properties70.P").length > 0) {
          if (getAll(m, "Properties70.P").length <= 0) {
            p = null;
          }
          p = getAll(m, "Properties70.P").array[0];
          0++;
          if (p.props.length <= 4) {
            var pval = null;
          }
          pval = p.props.array[4];
          if (p.props.length <= 0) {
          }
          // toString@36469
          if (toString(p.props.array[0]) == "Opacity") {
            // toFloat@36473
            var v = toFloat(pval);
            if (mat.blendMode == null) {
              mat.blendMode = [unknown enum variant];
            }
          }
        }
        // getSpecChild@36442
        var texture = reg2.getSpecChild(m, "DiffuseColor");
        if (texture != null) {
          // makeTexturePath@36517
          var path = reg2.makeTexturePath(texture);
          if (path != null) {
            mat.diffuseTexture = path;
          }
        }
        // getSpecChild@36442
        // makeTexturePath@36517
        mat.normalMap = reg2.makeTexturePath(reg2.getSpecChild(m, "NormalMap"));
        if (mat.normalMap != null) {
          hasNormalMap = true;
        }
        // getSpecChild@36442
        var spec = reg2.getSpecChild(m, "SpecularFactor");
        if (spec == null) {
          // getSpecChild@36442
          spec = reg2.getSpecChild(m, "SpecularColor");
        }
        // makeTexturePath@36517
        mat.specularTexture = reg2.makeTexturePath(spec);
        if (mat.normalMap == null) {
        }
        if (mat.specularTexture != null) {
          if (mat.props == null) {
            // alloc_array@333
            // <none>@334
            mat.props = <none>(alloc_array([missing expr], 0));
          }
          // push@64
        }
        // getSpecChild@36442
        var transp = reg2.getSpecChild(m, "TransparentColor");
        if (transp != null) {
          // get@36467
          if (get(transp, "FileName", null).props.length <= 0) {
          }
          // toString@36469
          path = toString(get(transp, "FileName", null).props.array[0]);
          if (path != "") {
            // toLowerCase@1
            path = path.toLowerCase();
            // split@7
            // pop@63
            var ext = path.split(".").pop();
            if (texture != null) {
              // get@36467
              if (get(texture, "FileName", null).props.length <= 0) {
              }
              // toString@36469
              // toLowerCase@1
              if (path == toString(get(texture, "FileName", null).props.array[0]).toLowerCase()) {
                if (mat.blendMode == null) {
                  if (ext != "jpg") {
                    if (ext != "jpeg") {
                      mat.blendMode = [unknown enum variant];
                    }
                  }
                }
              }
            }
            // thrown@23
            throw thrown("Alpha texture that is different from diffuse is not supported in HMD")
          }
        }
        if (mat.blendMode == null) {
          mat.blendMode = [unknown enum variant];
        }
      }
      // getChild@36441
      g = reg2.getChild(ref.model, "Geometry", null);
      var skin = null;
      if (this.legacySkinImport) {
        if (ref.skin != null) {
          // alloc_array@333
          // <none>@334
          var rootJoints = <none>(alloc_array([missing expr], 0));
          while (ref.skin.childs.length > 0) {
            if (ref.skin.childs.length <= 0) {
              c = null;
            }
            c = ref.skin.childs.array[0];
            0++;
            if (c.isJoint) {
              // push@64
            }
          }
          // createSkin@36461
          skin = reg2.createSkin(hskins, tmpGeom, rootJoints);
          if (skin.boundJoints.length > this.maxBonesPerSkin) {
            g = new hxd.fmt.fbx.Geometry@30686(reg2, g);
            // getIndexes@36481
            var idx = g.getIndexes();
            // alloc_bytes@14396
            // allocI32@53
            while (idx.idx.length > 0) {
              if (idx.idx.length <= 0) {
                var i = 0;
              }
              i = idx.idx.bytes[0 << 2];
              0++;
              if (idx.vidx.length <= i) {
              }
              // push@302
            }
            if (mids.length > 1) {
              // getMaterialByTriangle@36479
            }
            // split@4549
          }
          // makeSkin@36518
          model.skin = reg2.makeSkin(skin);
        }
      }
      if (ref.rootJoints != null) {
        // alloc_array@333
        // <none>@334
        while (ref.rootJoints.length > 0) {
          if (ref.rootJoints.length <= 0) {
            j = null;
          }
          j = ref.rootJoints.array[0];
          0++;
          // push@64
        }
        // createSkin@36461
        skin = reg2.createSkin(hskins, tmpGeom, <none>(alloc_array([missing expr], 0)));
        if (skin.boundJoints.length > this.maxBonesPerSkin) {
          g = new hxd.fmt.fbx.Geometry@30686(reg2, g);
          // getIndexes@36481
          idx = g.getIndexes();
          // alloc_bytes@14396
          // allocI32@53
          while (idx.idx.length > 0) {
            if (idx.idx.length <= 0) {
              i = 0;
            }
            i = idx.idx.bytes[0 << 2];
            0++;
            if (idx.vidx.length <= i) {
            }
            // push@302
          }
          if (mids.length > 1) {
            // getMaterialByTriangle@36479
          }
          // split@4549
        }
        // makeSkin@36518
        model.skin = reg2.makeSkin(skin);
      }
      // getLODInfos@36512
      var lodsInfos = reg2.getLODInfos(model.name);
      if (lodsInfos.lodLevel == 0) {
        // set@533
        lods0Mids.set(lodsInfos.modelName, mids);
      }
      if (lodsInfos.lodLevel != -1) {
        this.midsSortRemap = new haxe.ds.IntMap@344();
        while (mids.length > 0) {
          idx = 0;
          idx++;
          // get@532
          var lod0Mids = lods0Mids.get(lodsInfos.modelName);
          while (lod0Mids.length > 0) {
            var idx2 = 0;
            idx2++;
            if (mids.length <= idx) {
            }
            if (lod0Mids.length <= idx2) {
            }
            if (mids.bytes[idx << 2] == lod0Mids.bytes[idx2 << 2]) {
              if (lod0Mids.length <= idx2) {
              }
              if (mids.length <= idx) {
                // __expand@332
                mids.__expand(idx);
              }
              mids.bytes[idx << 2] = lod0Mids.bytes[idx2 << 2];
              // set@2579
              this.midsSortRemap.set(idx, idx2);
              break;
            }
          }
        }
      }
      // getId@36474
      // get@2580
      var gdata = hgeom.get(getId(g));
      if (gdata == null) {
        var geomData = new hxd.fmt.fbx.Geometry@30686(reg2, g);
        if (!hasNormalMap) {
          if (!this.generateTangents) {
          }
        }
        // buildGeom@36511
        var geom = buildGeom(reg2, geomData, skin, this.dataOut, true, null);
        gdata = {gid: this.d.geometries.length, materials: geom.materials};
        var gdataCol = {gid: this.d.geometries.length, ibufs: geom.ibufs, mids: mids, vbuf: geom.vbuf};
        // push@64
        // getId@36474
        // set@2579
        hgeom.set(getId(g), gdata);
        // set@2579
        hgeomCol.set(gdataCol.gid, gdataCol);
        while (this.d.shapes.length > 0) {
          if (this.d.shapes.length <= 0) {
            var s = null;
          }
          s = this.d.shapes.array[0];
          0++;
          if (s.geom == -1) {
            s.geom = gdata.gid;
          }
        }
      }
      model.geometry = gdata.gid;
      if (mids.length == 0) {
        mat = new hxd.fmt.hmd.Material@6532();
        mat.blendMode = [unknown enum variant];
        mat.name = "default";
        mid = this.d.materials.length;
        // push@64
        // alloc_bytes@14396
        alloc_bytes(4)[0 << 2] = mid;
        0++;
        // allocI32@53
        mids = allocI32(alloc_bytes(4), 1);
      }
      if (gdata.materials == null) {
        model.materials = mids;
      }
      if (lodsInfos.lodLevel > 0) {
        // get@532
        lod0Mids = lods0Mids.get(lodsInfos.modelName);
        // alloc_bytes@14396
        // allocI32@53
        while (gdata.materials.length > 0) {
          if (gdata.materials.length <= 0) {
            var id = 0;
          }
          id = gdata.materials.bytes[0 << 2];
          0++;
          if (lod0Mids.length <= id) {
          }
          // push@302
        }
        model.materials = allocI32(alloc_bytes(0), 0);
      }
      // alloc_bytes@14396
      // allocI32@53
      while (gdata.materials.length > 0) {
        if (gdata.materials.length <= 0) {
          id = 0;
        }
        id = gdata.materials.bytes[0 << 2];
        0++;
        if (mids.length <= id) {
        }
        // push@302
      }
      model.materials = allocI32(alloc_bytes(0), 0);
      // getLODInfos@36512
      lodsInfos = reg2.getLODInfos(model.name);
      var lodIndex = lodsInfos.lodLevel;
      var key = lodsInfos.modelName;
      if (0 <= lodIndex) {
        // get@532
        var lods = hlods.get(key);
        if (lods == null) {
          // alloc_bytes@14396
          // allocI32@53
          lods = allocI32(alloc_bytes(0), 0);
          // set@533
          hlods.set(key, lods);
        }
        if (lodIndex > 0) {
          if (lods.length <= lodIndex - 1) {
            // __expand@332
            lods.__expand(lodIndex - 1);
          }
          lods.bytes[lodIndex - 1 << 2] = this.d.models.length - 1;
          // alloc_bytes@14396
          // allocI32@53
          model.lods = allocI32(alloc_bytes(0), 0);
        }
        model.lods = lods;
        if (model.props == null) {
          // alloc_array@333
          // <none>@334
          model.props = <none>(alloc_array([missing expr], 0));
        }
        // push@64
        break;
      }
      if (this.lodsDecimation != null) {
        if (model.skin == null) {
          // isCollider@4716
          if (!model.isCollider()) {
            var modelName = model.name;
            // toLODName@4714
            model.name = model.toLODName(0);
            if (model.props == null) {
              // alloc_array@333
              // <none>@334
              model.props = <none>(alloc_array([missing expr], 0));
            }
            // push@64
            // alloc_bytes@14396
            // allocI32@53
            model.lods = allocI32(alloc_bytes(0), 0);
            while (this.lodsDecimation.length > 0) {
              if (this.lodsDecimation.length <= 0) {
                lods = 0;
              }
              lods = this.lodsDecimation.bytes[0 << 3];
              i = 0;
              i++;
              if (!hasNormalMap) {
                if (!this.generateTangents) {
                }
              }
              // buildGeom@36511
              geom = buildGeom(reg2, new hxd.fmt.fbx.Geometry@30686(reg2, g), skin, this.dataOut, true, lods);
              if (geom == null) {
                continue;
              }
              gdataCol = {gid: this.d.geometries.length, ibufs: geom.ibufs, mids: mids, vbuf: geom.vbuf};
              // set@2579
              hgeomCol.set(gdataCol.gid, gdataCol);
              var lodModel = new hxd.fmt.hmd.Model@747();
              // itos@24
              // __alloc__@16
              // __add__@21
              // __add__@21
              lodModel.name = modelName + "LOD" + i + 1;
              if (model.props != null) {
                // copy@78
              }
              lodModel.props = null;
              if (lodModel.props != null) {
                // remove@74
                if (lodModel.props.length == 0) {
                  // alloc_array@333
                  // <none>@334
                  lodModel.props = <none>(alloc_array([missing expr], 0));
                }
              }
              lodModel.parent = model.parent;
              lodModel.follow = model.follow;
              lodModel.position = model.position;
              lodModel.materials = model.materials;
              lodModel.skin = model.skin;
              // alloc_bytes@14396
              // allocI32@53
              lodModel.lods = allocI32(alloc_bytes(0), 0);
              lodModel.geometry = this.d.geometries.length;
              // push@64
              // push@302
              // push@64
            }
          }
        }
      }
    }
    var rootIndex = -1;
    while (this.d.models.length > 0) {
      if (this.d.models.length <= 0) {
        m = null;
      }
      m = this.d.models.array[0];
      i = 0;
      i++;
      if (m.parent == -1) {
        if (m.geometry == -1) {
          if (m.name == null) {
            if (m.position.x == 0) {
              if (m.position.y == 0) {
                if (m.position.z == 0) {
                  if (m.position.qx == 0) {
                    if (m.position.qy == 0) {
                      if (m.position.qz == 0) {
                        if (m.position.sx == 1) {
                          if (m.position.sy == 1) {
                            if (m.position.sz == 1) {
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
      if (false) {
        rootIndex = i;
        break;
      }
    }
    if (rootIndex != -1) {
      var objectCount = 0;
      while (this.d.models.length > 0) {
        if (this.d.models.length <= 0) {
          m = null;
        }
        m = this.d.models.array[0];
        0++;
        // isLOD@4712
        if (!m.isLOD()) {
          // isCollider@4716
          if (!m.isCollider()) {
            if (m.parent == rootIndex) {
              objectCount++;
            }
          }
        }
        if (objectCount > 1) {
          break;
        }
      }
      if (objectCount == 1) {
        if (this.d.models.length <= rootIndex) {
        }
        // remove@74
        while (this.d.models.length > 0) {
          if (this.d.models.length <= 0) {
            m = null;
          }
          m = this.d.models.array[0];
          0++;
          if (m.parent == rootIndex) {
            m.parent = -1;
          }
          if (m.parent > rootIndex) {
            m.parent--;
            m.parent = m.parent;
          }
          if (m.lods != null) {
            while (m.lods.length > 0) {
              i = 0;
              i++;
              if (m.lods.length <= i) {
                lodIndex = 0;
              }
              lodIndex = m.lods.bytes[i << 2];
              if (lodIndex > rootIndex) {
                if (m.lods.length <= i) {
                  // __expand@332
                  m.lods.__expand(i);
                }
                m.lods.bytes[i << 2] = lodIndex - 1;
              }
            }
          }
        }
      }
    }
    // alloc_array@333
    // <none>@334
    this.d.colliders = <none>(alloc_array([missing expr], 0));
    while (this.d.models.length > 0) {
      if (this.d.models.length <= 0) {
        model = null;
      }
      model = this.d.models.array[0];
      0++;
      if (0 <= model.geometry) {
        // isLOD@4712
        if (!model.isLOD()) {
          // isCollider@4716
        }
      }
      if (model.isCollider()) {
        continue;
      }
      if (model.props == null) {
        // alloc_array@333
        // <none>@334
        model.props = <none>(alloc_array([missing expr], 0));
      }
      // closure : <none>@36541
      var findMeshModel = this.<none>;
      // getObjectName@4711
      var mname = model.getObjectName();
      // exists@534
      if (this.modelCollides.exists(mname)) {
        // get@532
        var mcs = this.modelCollides.get(mname);
      }
      // alloc_array@333
      new dynobj@10325()["useDefault"] = true;
      alloc_array([missing expr], 1)[0] = new dynobj@10325();
      // <none>@334
      mcs = <none>(alloc_array([missing expr], 1));
      if (mcs != null) {
      }
      if (mcs.length == 0) {
        var collider = new hxd.fmt.hmd.EmptyCollider@30784();
        var colliderId = this.d.colliders.length;
        if (this.d.props == null) {
          // alloc_array@333
          // <none>@334
          this.d.props = <none>(alloc_array([missing expr], 0));
        }
        // contains@73
        if (!this.d.props.contains([unknown enum variant])) {
          // push@64
        }
        // push@64
        model.collider = colliderId;
        // push@64
        continue;
      }
      while (mcs.length > 0) {
        if (mcs.length <= 0) {
          var mc = null;
        }
        mc = mcs.array[0];
        idx = 0;
        idx++;
        if (mc != null) {
          if (mc.useDefault) {
            var isDefaultParams = true;
          }
        }
        isDefaultParams = false;
        if (isDefaultParams) {
          var params = this.generateCollides;
        }
        params = mc;
        // resolveColliderType@4709
        var colliderType = resolveColliderType(this.d, model, params, isDefaultParams, this.collisionThresholdHeight, this.collisionUseLowLod, this.noCollision);
        if (colliderType == null) {
          collider = null;
        }
        switch (colliderType.constructorIndex) {
          case 0:
            collider = new hxd.fmt.hmd.EmptyCollider@30784();
          case 1:
            var colliderModel = colliderType.0;
            // get@2580
            gdataCol = hgeomCol.get(colliderModel.geometry);
            // buildGeomCollider@36513
            collider = buildGeomCollider(reg2, model, colliderModel, gdataCol.vbuf, gdataCol.ibufs, this.dataOut);
          case 2:
            colliderModel = colliderType.0;
            // get@2580
            gdataCol = hgeomCol.get(colliderModel.geometry);
            if (this.d.geometries.length <= model.geometry) {
            }
            // buildAutoColliders@36514
            collider = buildAutoColliders(reg2, model, colliderModel, this.d, gdataCol.vbuf, gdataCol.ibufs, gdataCol.mids, this.d.geometries.array[model.geometry].bounds, params, this.dataOut);
          case 3:
            // buildShapeColliders@36515
            collider = reg2.buildShapeColliders(params.shapes);
        }
        if (collider != null) {
          colliderId = this.d.colliders.length;
          if (collider.type != 0) {
            if (this.d.props == null) {
              // alloc_array@333
              // <none>@334
              this.d.props = <none>(alloc_array([missing expr], 0));
            }
            // contains@73
            if (!this.d.props.contains([unknown enum variant])) {
              // push@64
            }
          }
          // push@64
          if (idx == 0) {
            model.collider = colliderId;
            // push@64
          }
          if (model.colliders == null) {
            // alloc_bytes@14396
            alloc_bytes(4)[0 << 2] = model.collider;
            0++;
            // allocI32@53
            model.colliders = allocI32(alloc_bytes(4), 1);
            // push@64
          }
          if (model.colliders.length <= idx) {
            // __expand@332
            model.colliders.__expand(idx);
          }
          model.colliders.bytes[idx << 2] = colliderId;
        }
      }
    }
  }

  function makeTexturePath(_: other): <none> {
    if (tex == null) {
      return null;
    }
    // get@36467
    if (get(tex, "FileName", null).props.length <= 0) {
    }
    // toString@36469
    var path = toString(get(tex, "FileName", null).props.array[0]);
    if (path == "") {
      return null;
    }
    // split@7
    // join@61
    path = path.split("\").join("/");
    if (!this.absoluteTexturePath) {
      if (this.filePath != null) {
        // toLowerCase@1
        // startsWith@15800
      }
      if (startsWith(path.toLowerCase(), this.filePath)) {
        // substr@8
        path = path.substr(this.filePath.length, null);
      } else {
        // split@7
        var k = path.split("/res/");
        if (k.length > 1) {
          // shift@66
          // join@61
          path = k.join("/res/");
        }
      }
    }
    return path;
  }

  function makeSkin(_: h3d.anim.Skin): hxd.fmt.hmd.Skin {
    var s = new hxd.fmt.hmd.Skin@749();
    s.name = "Skin";
    // alloc_array@333
    // <none>@334
    s.joints = <none>(alloc_array([missing expr], 0));
    while (skin.allJoints.length > 0) {
      if (skin.allJoints.length <= 0) {
        var jo = null;
      }
      jo = skin.allJoints.array[0];
      0++;
      var j = new hxd.fmt.hmd.SkinJoint@17000();
      j.name = jo.name;
      if (jo.parent == null) {
      }
      j.parent = jo.parent.index;
      j.bind = jo.bindIndex;
      // makePosition@36519
      j.position = this.makePosition(jo.defMat);
      if (jo.transPos != null) {
        // makePosition@36519
        j.transpos = this.makePosition(jo.transPos);
        if (j.transpos.sx == 1) {
          if (j.transpos.sy == 1) {
          }
        }
        if (j.transpos.sz != 1) {
          // clone@4182
          var tmp = jo.transPos.clone();
          // transpose@4181
          tmp.transpose();
          var s.x = 0;
          var s.y = 0;
          var s.z = 0;
          // math_sqrt@15808
          s.x = math_sqrt(tmp._11 * tmp._11 + tmp._12 * tmp._12 + tmp._13 * tmp._13);
          // math_sqrt@15808
          s.y = math_sqrt(tmp._21 * tmp._21 + tmp._22 * tmp._22 + tmp._23 * tmp._23);
          // math_sqrt@15808
          s.z = math_sqrt(tmp._31 * tmp._31 + tmp._32 * tmp._32 + tmp._33 * tmp._33);
          s.x = s.x * -1;
          s.y = s.y * -1;
          s.z = s.z * -1;
          // prependScale@4167
          tmp.prependScale(1 / s.x, 1 / s.y, 1 / s.z);
          // transpose@4181
          tmp.transpose();
          // makePosition@36519
          j.transpos = this.makePosition(tmp);
          // round@36462
          j.transpos.sx = this.round(s.x);
          // round@36462
          j.transpos.sy = this.round(s.y);
          // round@36462
          j.transpos.sz = this.round(s.z);
        }
      }
      // push@64
    }
    if (skin.splitJoints != null) {
      // alloc_array@333
      // <none>@334
      s.split = <none>(alloc_array([missing expr], 0));
      while (skin.splitJoints.length > 0) {
        if (skin.splitJoints.length <= 0) {
          var sp = null;
        }
        sp = skin.splitJoints.array[0];
        0++;
        var ss = new hxd.fmt.hmd.SkinSplit@17004();
        ss.materialIndex = sp.material;
        // alloc_bytes@14396
        // allocI32@53
        while (sp.joints.length > 0) {
          if (sp.joints.length <= 0) {
            j = null;
          }
          j = sp.joints.array[0];
          0++;
          // push@302
        }
        ss.joints = allocI32(alloc_bytes(0), 0);
        // push@64
      }
    }
    return s;
  }

  function makePosition(_: h3d.MatrixImpl): hxd.fmt.hmd.Position {
    var p = new hxd.fmt.hmd.Position@748();
    var s.x = 0;
    var s.y = 0;
    var s.z = 0;
    // math_sqrt@15808
    s.x = math_sqrt(m._11 * m._11 + m._12 * m._12 + m._13 * m._13);
    // math_sqrt@15808
    s.y = math_sqrt(m._21 * m._21 + m._22 * m._22 + m._23 * m._23);
    // math_sqrt@15808
    s.z = math_sqrt(m._31 * m._31 + m._32 * m._32 + m._33 * m._33);
    s.x = s.x * -1;
    s.y = s.y * -1;
    s.z = s.z * -1;
    // getEulerAngles@4187
    var angles = m.getEulerAngles();
    // R@22614
    var r = R(angles.x, angles.y, angles.z);
    var q = new h3d.Quat@656(null, null, null, null);
    q = new h3d.Quat@656(r);
    // math_isnan@622
    if (math_isnan(q.x)) {
      q.x = 0;
    }
    // math_isnan@622
    if (math_isnan(q.y)) {
      q.y = 0;
    }
    // math_isnan@622
    if (math_isnan(q.z)) {
      q.z = 0;
    }
    q.x = -q.x;
    q.y = -q.y;
    q.z = -q.z;
    q.w = -q.w;
    // round@36462
    p.sx = this.round(s.x);
    // round@36462
    p.sy = this.round(s.y);
    // round@36462
    p.sz = this.round(s.z);
    // round@36462
    p.qx = this.round(q.x);
    // round@36462
    p.qy = this.round(q.y);
    // round@36462
    p.qz = this.round(q.z);
    // round@36462
    p.x = this.round(m._41);
    // round@36462
    p.y = this.round(m._42);
    // round@36462
    p.z = this.round(m._43);
    return p;
  }

  function writeFrame(fid: h3d.anim.LinearObject, _: Int) {
    if (3 > this.d.version) {
      return;
    }
    if (o.frames != null) {
      var f = if (o.frames.length <= fid) {
        null;
      } else {
        o.frames.array[fid];
      };
      if (o.hasPosition) {
        if (f.tx == 0) {
        }
        // writeFloat@468
        this.dataOut.writeFloat(f.tx);
        if (f.ty == 0) {
        }
        // writeFloat@468
        this.dataOut.writeFloat(f.ty);
        if (f.tz == 0) {
        }
        // writeFloat@468
        this.dataOut.writeFloat(f.tz);
      }
      if (o.hasRotation) {
        // math_sqrt@15808
        var ql = math_sqrt(f.qx * f.qx + f.qy * f.qy + f.qz * f.qz + f.qw * f.qw);
        ql = -ql;
        // round@36462
        if (this.round(f.qx / ql) == 0) {
        }
        // writeFloat@468
        this.dataOut.writeFloat(this.round(f.qx / ql));
        // round@36462
        if (this.round(f.qy / ql) == 0) {
        }
        // writeFloat@468
        this.dataOut.writeFloat(this.round(f.qy / ql));
        // round@36462
        if (this.round(f.qz / ql) == 0) {
        }
        // writeFloat@468
        this.dataOut.writeFloat(this.round(f.qz / ql));
      }
      if (o.hasScale) {
        if (f.sx == 0) {
        }
        // writeFloat@468
        this.dataOut.writeFloat(f.sx);
        if (f.sy == 0) {
        }
        // writeFloat@468
        this.dataOut.writeFloat(f.sy);
        if (f.sz == 0) {
        }
        // writeFloat@468
        this.dataOut.writeFloat(f.sz);
      }
    }
    if (o.uvs != null) {
      if (o.uvs.length <= fid << 1) {
      }
      if (o.uvs.bytes[fid << 1 << 3] == 0) {
      }
      // writeFloat@468
      this.dataOut.writeFloat(o.uvs.bytes[fid << 1 << 3]);
      if (o.uvs.length <= fid << 1 + 1) {
      }
      if (o.uvs.bytes[fid << 1 + 1 << 3] == 0) {
      }
      // writeFloat@468
      this.dataOut.writeFloat(o.uvs.bytes[fid << 1 + 1 << 3]);
    }
    if (o.alphas != null) {
      if (o.alphas.length <= fid) {
      }
      if (o.alphas.bytes[fid << 3] == 0) {
      }
      // writeFloat@468
      this.dataOut.writeFloat(o.alphas.bytes[fid << 3]);
    }
    if (o.propValues != null) {
      if (o.propValues.length <= fid) {
      }
      if (o.propValues.bytes[fid << 3] == 0) {
      }
      // writeFloat@468
      this.dataOut.writeFloat(o.propValues.bytes[fid << 3]);
    }
  }

  function makeAnimation(_: h3d.anim.Animation): hxd.fmt.hmd.Animation {
    var a = new hxd.fmt.hmd.Animation@17014();
    a.name = anim.name;
    a.loop = true;
    a.speed = 1;
    a.sampling = anim.sampling;
    a.frames = anim.frameCount;
    // alloc_array@333
    // <none>@334
    a.objects = <none>(alloc_array([missing expr], 0));
    a.dataPosition = this.dataOut.b.pos;
    if (this.animationEvents != null) {
      // alloc_array@333
      // <none>@334
      while (this.animationEvents.length > 0) {
        if (this.animationEvents.length <= 0) {
          a = null;
        }
        a = this.animationEvents.array[0];
        0++;
        var e = new hxd.fmt.hmd.AnimationEvent@17019();
        e.frame = a.frame;
        e.data = a.data;
        // push@64
      }
      a.events = <none>(alloc_array([missing expr], 0));
    }
    var objects = anim.objects;
    // closure : <none>@36543
    if ((o1: h3d.anim.LinearObject, o2: h3d.anim.LinearObject) -> {
      // dyn_compare@16406
      return dyn_compare(o1.objectName, o2.objectName);
    } == null) {
    } else {
      // closure : <none>@29678
    }
    // sort@68
    objects.sort((o1: h3d.anim.LinearObject, o2: h3d.anim.LinearObject) -> {
      // dyn_compare@16406
      return dyn_compare(o1.objectName, o2.objectName);
    }.<none>);
    // alloc_array@333
    // <none>@334
    var animatedObjects = <none>(alloc_array([missing expr], 0));
    while (objects.length > 0) {
      if (objects.length <= 0) {
        var obj = null;
      }
      obj = objects.array[0];
      0++;
      var o = new hxd.fmt.hmd.AnimationObject@17024();
      var count = 0;
      o.name = obj.objectName;
      o.flags = 0;
      // alloc_array@333
      // <none>@334
      o.props = <none>(alloc_array([missing expr], 0));
      if (obj.frames != null) {
        count = obj.frames.length;
        if (!obj.hasPosition) {
        }
        if (3 > this.d.version) {
          o.flags = o.flags || 1;
        }
        if (obj.hasRotation) {
          o.flags = o.flags || 2;
        }
        if (obj.hasScale) {
          o.flags = o.flags || 4;
        }
        if (3 > this.d.version) {
          while (obj.frames.length > 0) {
            if (obj.frames.length <= 0) {
              var f = null;
            }
            f = obj.frames.array[0];
            0++;
            if (o.flags && 1 != 0) {
              if (f.tx == 0) {
              }
              // writeFloat@468
              this.dataOut.writeFloat(f.tx);
              if (f.ty == 0) {
              }
              // writeFloat@468
              this.dataOut.writeFloat(f.ty);
              if (f.tz == 0) {
              }
              // writeFloat@468
              this.dataOut.writeFloat(f.tz);
            }
            if (o.flags && 2 != 0) {
              // math_sqrt@15808
              var ql = math_sqrt(f.qx * f.qx + f.qy * f.qy + f.qz * f.qz + f.qw * f.qw);
              ql = -ql;
              // round@36462
              if (this.round(f.qx / ql) == 0) {
              }
              // writeFloat@468
              this.dataOut.writeFloat(this.round(f.qx / ql));
              // round@36462
              if (this.round(f.qy / ql) == 0) {
              }
              // writeFloat@468
              this.dataOut.writeFloat(this.round(f.qy / ql));
              // round@36462
              if (this.round(f.qz / ql) == 0) {
              }
              // writeFloat@468
              this.dataOut.writeFloat(this.round(f.qz / ql));
            }
            if (o.flags && 4 != 0) {
              if (f.sx == 0) {
              }
              // writeFloat@468
              this.dataOut.writeFloat(f.sx);
              if (f.sy == 0) {
              }
              // writeFloat@468
              this.dataOut.writeFloat(f.sy);
              if (f.sz == 0) {
              }
              // writeFloat@468
              this.dataOut.writeFloat(f.sz);
            }
          }
        }
      }
      if (obj.uvs != null) {
        o.flags = o.flags || 8;
        if (count == 0) {
          count = obj.uvs.length >> 1;
        }
        if (count != obj.uvs.length >> 1) {
          // thrown@23
          throw thrown("assert")
        }
        if (3 > this.d.version) {
          while (obj.uvs.length > 0) {
            if (obj.uvs.length <= 0) {
              f = 0;
            }
            f = obj.uvs.bytes[0 << 3];
            0++;
            if (f == 0) {
            }
            // writeFloat@468
            this.dataOut.writeFloat(f);
          }
        }
      }
      if (obj.alphas != null) {
        o.flags = o.flags || 16;
        if (count == 0) {
          count = obj.alphas.length;
        }
        if (count != obj.alphas.length) {
          // thrown@23
          throw thrown("assert")
        }
        if (3 > this.d.version) {
          while (obj.alphas.length > 0) {
            if (obj.alphas.length <= 0) {
              f = 0;
            }
            f = obj.alphas.bytes[0 << 3];
            0++;
            if (f == 0) {
            }
            // writeFloat@468
            this.dataOut.writeFloat(f);
          }
        }
      }
      if (obj.propValues != null) {
        o.flags = o.flags || 64;
        // push@64
        if (count == 0) {
          count = obj.propValues.length;
        }
        if (count != obj.propValues.length) {
          // thrown@23
          throw thrown("assert")
        }
        if (3 > this.d.version) {
          while (obj.propValues.length > 0) {
            if (obj.propValues.length <= 0) {
              f = 0;
            }
            f = obj.propValues.bytes[0 << 3];
            0++;
            if (f == 0) {
            }
            // writeFloat@468
            this.dataOut.writeFloat(f);
          }
        }
      }
      if (count == 0) {
        // thrown@23
        throw thrown("assert")
      }
      if (count == 1) {
        o.flags = o.flags || 32;
        // writeFrame@36520
        this.writeFrame(obj, 0);
      }
      if (count != anim.frameCount) {
        // thrown@23
        throw thrown("assert")
      }
      // push@64
      // push@64
    }
    while (anim.frameCount > 0) {
      var i = 0;
      i++;
      while (animatedObjects.length > 0) {
        if (animatedObjects.length <= 0) {
          obj = null;
        }
        obj = animatedObjects.array[0];
        0++;
        // writeFrame@36520
        this.writeFrame(obj, i);
      }
    }
    return a;
  }

  function toHMD(includeGeometry: <none>, _: Bool): hxd.fmt.hmd.Data {
    if (!includeGeometry) {
      this.optimizeSkin = false;
    }
    // leftHandConvert@36437
    this.leftHandConvert();
    // autoMerge@36459
    this.autoMerge();
    if (filePath != null) {
      // split@7
      // join@61
      // toLowerCase@1
      filePath = filePath.split("\").join("/").toLowerCase();
      // endsWith@16270
      if (!endsWith(filePath, "/")) {
        // __add__@21
        filePath = filePath + "/";
      }
    }
    this.filePath = filePath;
    this.d = new hxd.fmt.hmd.Data@753();
    this.d.version = 6;
    // alloc_array@333
    // <none>@334
    this.d.geometries = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.d.materials = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.d.models = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.d.animations = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.d.shapes = <none>(alloc_array([missing expr], 0));
    this.dataOut = new haxe.io.BytesOutput@6880();
    // addModels@36516
    this.addModels(includeGeometry);
    // getAnimationNames@36454
    var names = this.getAnimationNames();
    while (names.length > 0) {
      if (names.length <= 0) {
        var animName = null;
      }
      animName = names.array[0];
      0++;
      // loadAnimation@36455
      var anim = this.loadAnimation(animName, null, null);
      if (anim != null) {
        // makeAnimation@36521
        // push@64
      }
    }
    // getBytes@16676
    this.d.data = this.dataOut.getBytes();
    return this.d;
  }
}

static function <none>(cb: other, _: Function) {
  while (cb.1 > 0) {
    var i = 0;
    i++;
    if (cb.0.length <= i * 3) {
      var x = 0;
    }
    x = cb.0.bytes[i * 3 << 2];
    if (cb.0.length <= i * 3 + 1) {
      var y = 0;
    }
    y = cb.0.bytes[i * 3 + 1 << 2];
    if (cb.0.length <= i * 3 + 2) {
      var z = 0;
    }
    z = cb.0.bytes[i * 3 + 2 << 2];
    reg1(x, y, z);
  }
}

static function <none>(x: other, y: Float, z: Float, _: Float) {
  if (x.2.length <= 0) {
    // __expand@196
    x.2.__expand(0);
  }
  x.2.bytes[0 << 3] = y;
  if (x.3.length <= 0) {
    // __expand@196
    x.3.__expand(0);
  }
  x.3.bytes[0 << 3] = z;
  if (x.4.length <= 0) {
    // __expand@196
    x.4.__expand(0);
  }
  x.4.bytes[0 << 3] = reg3;
  if (x.2.length <= 0) {
  }
  if (x.3.length <= 0) {
  }
  if (x.4.length <= 0) {
  }
  if (x.2.length <= 0) {
  }
  if (x.3.length <= 0) {
  }
  if (x.4.length <= 0) {
  }
  if (x.2.length <= 0) {
  }
  if (x.3.length <= 0) {
  }
  if (x.4.length <= 0) {
  }
  if (x.2.length <= 0) {
    // __expand@196
    x.2.__expand(0);
  }
  x.2.bytes[0 << 3] = x.2.bytes[0 << 3] * x.1._11 + x.3.bytes[0 << 3] * x.1._21 + x.4.bytes[0 << 3] * x.1._31 + x.1._41;
  if (x.3.length <= 0) {
    // __expand@196
    x.3.__expand(0);
  }
  x.3.bytes[0 << 3] = x.2.bytes[0 << 3] * x.1._12 + x.3.bytes[0 << 3] * x.1._22 + x.4.bytes[0 << 3] * x.1._32 + x.1._42;
  if (x.4.length <= 0) {
    // __expand@196
    x.4.__expand(0);
  }
  x.4.bytes[0 << 3] = x.2.bytes[0 << 3] * x.1._13 + x.3.bytes[0 << 3] * x.1._23 + x.4.bytes[0 << 3] * x.1._33 + x.1._43;
  if (x.2.length <= 0) {
  }
  // writeFloat@468
  x.0.writeFloat(x.2.bytes[0 << 3]);
  if (x.3.length <= 0) {
  }
  // writeFloat@468
  x.0.writeFloat(x.3.bytes[0 << 3]);
  if (x.4.length <= 0) {
  }
  // writeFloat@468
  x.0.writeFloat(x.4.bytes[0 << 3]);
}

static function <none>(dyn: other): h3d.VectorImpl {
  var x = dyn.x;
  var y = dyn.y;
  var z = dyn.z;
  return new h3d.VectorImpl@664(x, y, z);
}

static function <none>(t: other, _: hxd.fmt.fbx.TmpObject) {
  if (reg1.isJoint) {
    // push@64
  } else {
    var isSkin = false;
    if (t.3.length <= 0) {
    }
    if (null.array[0] == null) {
      while (reg1.childs.length > 0) {
        if (reg1.childs.length <= 0) {
          var c = null;
        }
        c = reg1.childs.array[0];
        0++;
        if (c.isJoint) {
          isSkin = true;
          break;
        }
      }
    } else {
      if (t.3.length <= 0) {
      }
      // indexOf@75
      if (0 <= null.array[0].indexOf(reg1, null)) {
      }
      isSkin = false;
    }
    if (isSkin) {
      // push@64
    } else {
      if (t.0.length <= 0) {
      }
      // push@64
    }
  }
  while (reg1.childs.length > 0) {
    if (reg1.childs.length <= 0) {
      c = null;
    }
    c = reg1.childs.array[0];
    0++;
    if (t.4.length <= 0) {
    }
    t.4.array[0](c);
  }
}

static function <none>(o: other, _: hxd.fmt.fbx.TmpObject): other {
  while (reg1.childs.length > 0) {
    if (reg1.childs.length <= 0) {
      var j = null;
    }
    j = reg1.childs.array[0];
    0++;
    if (!j.isJoint) {
      continue;
    }
    // getParent@36440
    var s = o.1.getParent(j.model, "Deformer", true);
    if (s != null) {
      return s;
    }
    if (o.0.length <= 0) {
    }
    s = o.0.array[0](j);
    if (s != null) {
      return s;
    }
  }
  return null;
}

static function <none>(_: h3d.anim.Skin) {}

static function <none>(_: other): Int {
  // getVertices@36476
  return new hxd.fmt.fbx.Geometry@30686(reg0.0, reg0.1).getVertices().length / 3;
}

static function <none>(a: hxd.fmt.fbx.TmpObject, b: hxd.fmt.fbx.TmpObject): Int {
  var aName = if (a.model == null) {
    null;
  } else {
    // getName@36472
    getName(a.model);
  };
  if (aName == null) {
    return 0;
  }
  // lastIndexOf@6
  var aIndexOf = aName.lastIndexOf("_LOD", null);
  // substr@8
  // parseInt@389
  var aLodLevel = parseInt(aName.substr(aIndexOf + 4, null));
  // substring@9
  aName = aName.substring(0, aIndexOf);
  var bName = if (b.model == null) {
    null;
  } else {
    // getName@36472
    getName(b.model);
  };
  if (bName == null) {
    return 0;
  }
  // lastIndexOf@6
  var bIndexOf = bName.lastIndexOf("_LOD", null);
  // substr@8
  // parseInt@389
  var bLodLevel = parseInt(bName.substr(bIndexOf + 4, null));
  // substring@9
  bName = bName.substring(0, bIndexOf);
  if (aName == bName) {
    if (aLodLevel != null) {
      if (bLodLevel != null) {
        if (aLodLevel != null) {
          if (bLodLevel != null) {
            if (aLodLevel > bLodLevel) {
              return 1;
            }
          }
        }
        return -1;
      }
    }
  }
  return 0;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(name: hxd.fmt.fbx.HMDOut, _: <none>): hxd.fmt.hmd.Model {
  if (reg1 == null) {
    return null;
  }
  while (name.d.models.length > 0) {
    if (name.d.models.length <= 0) {
      var model = null;
    }
    model = name.d.models.array[0];
    0++;
    if (0 <= model.geometry) {
      if (model.name == reg1) {
        return model;
      }
    }
  }
  return null;
}

static function <none>(o1: h3d.anim.LinearObject, o2: h3d.anim.LinearObject): Int {
  // dyn_compare@16406
  return dyn_compare(o1.objectName, o2.objectName);
}

