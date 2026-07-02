// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.prim.$BytesArray extends hl.Class {

  dynamic function __constructor__(maxSize: Int, _: Int) {
    if (bSize > maxSize) {
      if (maxSize > 0) {
        // thrown@23
        throw thrown("assert")
      }
    }
    this.maxSize = maxSize;
    // alloc_array@333
    // alloc@350
    alloc_array([missing expr], 1)[0] = alloc(bSize);
    // <none>@334
    this.bytes = <none>(alloc_array([missing expr], 1));
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    this.pos = allocI32(alloc_bytes(4), 1);
  }
}

class h3d.prim.$SubPart extends hl.Class {

  dynamic function __constructor__() {}
}

class h3d.prim.$SubMesh extends hl.Class {

  dynamic function __constructor__() {}
}

class h3d.prim.$BatchPrimitive extends hl.Class {
  var SUBMESH_INFOS_FMT: hxd.BufferFormat;
  var SUBPART_INFOS_FMT: hxd.BufferFormat;
  var LOD_INFOS_FMT: hxd.BufferFormat;

  dynamic function __constructor__(isDynamic: hxd.BufferFormat, maxByteSize: other, _: other) {
    isDynamic = if (isDynamic == null) {
      true;
    } else {
      isDynamic;
    };
    maxByteSize = if (maxByteSize == null) {
      -1;
    } else {
      maxByteSize;
    };
    this.hasLogicNormal = false;
    this.totalLodCount = 0;
    this.subPartCount = 0;
    this.subMeshCount = 0;
    this.maxByteSize = -1;
    this.isDynamic = true;
    this.bounds = new h3d.col.Bounds@672();
    // alloc_array@333
    // <none>@334
    this.models = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.subMeshes = <none>(alloc_array([missing expr], 0));
    // __constructor__@4684
    __constructor__(this);
    this.vertexFormat = format;
    this.maxByteSize = maxByteSize;
    this.isDynamic = isDynamic;
  }
}

class h3d.prim.BytesArray {
  var bytes: hl.types.ArrayObj;
  var pos: hl.types.ArrayBytes_Int;
  var totalSize: Int;
  var maxSize: Int;

  static function __constructor__(bSize: h3d.prim.BytesArray, maxSize: Int, _: Int) {
    if (bSize > maxSize) {
      if (maxSize > 0) {
        // thrown@23
        throw thrown("assert")
      }
    }
    this.maxSize = maxSize;
    // alloc_array@333
    // alloc@350
    alloc_array([missing expr], 1)[0] = alloc(bSize);
    // <none>@334
    this.bytes = <none>(alloc_array([missing expr], 1));
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    this.pos = allocI32(alloc_bytes(4), 1);
  }

  function alloc(_: Int): other {
    if (bSize > this.maxSize) {
      if (this.maxSize > 0) {
        // thrown@23
        throw thrown("assert")
      }
    }
    this.totalSize = this.totalSize + bSize;
    var bIdx = this.bytes.length - 1;
    var b = if (this.bytes.length <= bIdx) {
      null;
    } else {
      this.bytes.array[bIdx];
    };
    var bStart = if (this.pos.length <= bIdx) {
      0;
    } else {
      this.pos.bytes[bIdx << 2];
    };
    var bNeeded = bStart + bSize;
    if (bNeeded > b.length) {
      if (this.maxSize <= bNeeded) {
      }
      if (0 > this.maxSize) {
        var oldB = b;
        // alloc@350
        if (this.bytes.length <= bIdx) {
          // __expand@84
          this.bytes.__expand(bIdx);
        }
        this.bytes.array[bIdx] = alloc(bNeeded >> 1 * 3);
        b = alloc(bNeeded >> 1 * 3);
        // blit@353
        blit(b, 0, oldB, 0, bStart);
      } else {
        bIdx++;
        // alloc@350
        if (this.bytes.length <= bIdx) {
          // __expand@84
          this.bytes.__expand(bIdx);
        }
        this.bytes.array[bIdx] = alloc(bSize);
        b = alloc(bSize);
        bNeeded = bSize;
        bStart = 0;
      }
    }
    if (this.pos.length <= bIdx) {
      // __expand@332
      this.pos.__expand(bIdx);
    }
    this.pos.bytes[bIdx << 2] = bNeeded;
    return {b: b, pos: bStart};
  }

  function upload(vStart: h3d.Buffer, _: other) {
    vStart = if (vStart == null) {
      0;
    } else {
      vStart;
    };
    while (this.bytes.length > 0) {
      if (this.bytes.length <= 0) {
        var b = null;
      }
      b = this.bytes.array[0];
      var i = 0;
      i++;
      if (this.pos.length <= i) {
      }
      var vCount = this.pos.bytes[i << 2] / buffer.format.strideBytes;
      // uploadBytes@2693
      uploadBytes(buffer, b, 0, vCount, vStart);
      vStart = reg19 + vCount;
    }
  }
}

class h3d.prim.BatchPrimitive extends h3d.prim.MeshPrimitive {
  var vertexFormat: hxd.BufferFormat;
  var subMeshes: hl.types.ArrayObj;
  var models: hl.types.ArrayObj;
  var bounds: h3d.col.Bounds;
  var isDynamic: Bool;
  var vBytes: h3d.prim.BytesArray;
  var iBytes: h3d.prim.BytesArray;
  var maxByteSize: Int;
  var subMeshCount: Int;
  var cpuSubMeshInfos: haxe.io.Bytes;
  var gpuSubMeshInfos: h3d.Buffer;
  var subPartCount: Int;
  var cpuSubPartInfos: haxe.io.Bytes;
  var gpuSubPartInfos: h3d.Buffer;
  var totalLodCount: Int;
  var cpuLodInfos: hl.types.ArrayBytes_hl_F32;
  var gpuLodInfos: h3d.Buffer;
  var hasLogicNormal: Bool;
  var logicNormals: hl.types.ArrayBytes_hl_F32;
  static var SUBMESH_INFOS_FMT: hxd.BufferFormat;
  static var SUBPART_INFOS_FMT: hxd.BufferFormat;
  static var LOD_INFOS_FMT: hxd.BufferFormat;

  static function __constructor__(format: h3d.prim.BatchPrimitive, isDynamic: hxd.BufferFormat, maxByteSize: other, _: other) {
    isDynamic = if (isDynamic == null) {
      true;
    } else {
      isDynamic;
    };
    maxByteSize = if (maxByteSize == null) {
      -1;
    } else {
      maxByteSize;
    };
    this.hasLogicNormal = false;
    this.totalLodCount = 0;
    this.subPartCount = 0;
    this.subMeshCount = 0;
    this.maxByteSize = -1;
    this.isDynamic = true;
    this.bounds = new h3d.col.Bounds@672();
    // alloc_array@333
    // <none>@334
    this.models = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.subMeshes = <none>(alloc_array([missing expr], 0));
    // __constructor__@4684
    __constructor__(this);
    this.vertexFormat = format;
    this.maxByteSize = maxByteSize;
    this.isDynamic = isDynamic;
  }

  function addModel(_: h3d.prim.HMDModel): Int {
    // get_data@4685
    if (model.get_data().vertexFormat != this.vertexFormat) {
      // thrown@23
      throw thrown("assert")
    }
    // indexOf@75
    var subMeshID = this.models.indexOf(model, null);
    if (0 <= subMeshID) {
      return subMeshID;
    }
    if (this.buffer != null) {
      // dispose@5854
      this.dispose();
      if (!this.isDynamic) {
        // rebuildModels@5850
        this.rebuildModels();
      }
    }
    subMeshID = this.models.length;
    // push@64
    // fillModel@5851
    this.fillModel(model);
    return subMeshID;
  }

  function addLogicNormal() {
    if (this.hasLogicNormal) {
      return;
    }
    this.hasLogicNormal = true;
    if (this.buffer != null) {
      if (0 > 0) {
        if (0 > new hl.types.ArrayBytes_hl_F32@34().length) {
          if (new hl.types.ArrayBytes_hl_F32@34().length <= 0 - 1) {
            // __expand@230
            new hl.types.ArrayBytes_hl_F32@34().__expand(0 - 1);
          }
          new hl.types.ArrayBytes_hl_F32@34().bytes[0 - 1 << 2] = 0;
        }
      }
      this.logicNormals = new hl.types.ArrayBytes_hl_F32@34();
      while (this.models.length > 0) {
        if (this.models.length <= 0) {
          var m = null;
        }
        m = this.models.array[0];
        0++;
        // fillLogicNormal@5853
        this.fillLogicNormal(m);
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = new hxd.BufferInput@16981("logicNormal", 3, 0);
      // <none>@334
      // make@2726
      // ofFloats@2744
      // addBuffer@4681
      this.addBuffer(ofFloats(this.logicNormals, make(<none>(alloc_array([missing expr], 1))), null));
      if (!this.isDynamic) {
        this.logicNormals = null;
      }
    }
  }

  function getSubMeshID(_: h3d.prim.HMDModel): Int {
    // indexOf@75
    return this.models.indexOf(model, null);
  }

  function rebuildModels() {
    // alloc_array@333
    // <none>@334
    this.subMeshes = <none>(alloc_array([missing expr], 0));
    this.bounds.xMin = 100000000000000000000;
    this.bounds.xMax = -100000000000000000000;
    this.bounds.yMin = 100000000000000000000;
    this.bounds.yMax = -100000000000000000000;
    this.bounds.zMin = 100000000000000000000;
    this.bounds.zMax = -100000000000000000000;
    this.totalLodCount = 0;
    this.subPartCount = 0;
    this.subMeshCount = 0;
    while (this.models.length > 0) {
      if (this.models.length <= 0) {
        var m = null;
      }
      m = this.models.array[0];
      0++;
      // fillModel@5851
      this.fillModel(m);
    }
  }

  function fillModel(_: h3d.prim.HMDModel) {
    var subMesh = new h3d.prim.SubMesh@23156();
    // getBounds@4690
    subMesh.bounds = model.getBounds();
    this.bounds.xMin = subMesh.bounds.xMin;
    this.bounds.xMax = subMesh.bounds.xMax;
    this.bounds.yMin = subMesh.bounds.yMin;
    this.bounds.yMax = subMesh.bounds.yMax;
    this.bounds.zMin = subMesh.bounds.zMin;
    this.bounds.zMax = subMesh.bounds.zMax;
    var lodCount = model.lods.length;
    subMesh.lodCount = lodCount;
    subMesh.lodConfig = model.lodConfig;
    // alloc_array@333
    // <none>@334
    subMesh.subParts = <none>(alloc_array([missing expr], 0));
    subMesh.subPartStart = this.subPartCount;
    var dataPosition = model.dataPosition;
    var entry = model.lib.resource.entry;
    // alloc_bytes@14396
    // allocI32@53
    var indexStarts = allocI32(alloc_bytes(0), 0);
    // get_data@4685
    var matCount = model.get_data().indexCounts.length;
    while (model.lods.length > 0) {
      if (model.lods.length <= 0) {
        var lod = null;
      }
      lod = model.lods.array[0];
      0++;
      var vByteSize = lod.vertexCount * this.vertexFormat.strideBytes;
      if (this.vBytes == null) {
        this.vBytes = new h3d.prim.BytesArray@23151(vByteSize, this.maxByteSize);
      }
      var vStart = this.vBytes.totalSize / this.vertexFormat.strideBytes;
      // alloc@5857
      var vAlloc = this.vBytes.alloc(vByteSize);
      var vbuf = vAlloc.b;
      var vByteStart = vAlloc.pos;
      // fetchBytes@3416
      var vertices = entry.fetchBytes(dataPosition + lod.vertexPosition, vByteSize);
      // blit@353
      blit(vbuf, vByteStart, vertices, 0, vByteSize);
      // get_indexCount@4732
      var iCount = lod.get_indexCount();
      var iByteSize = iCount * 4;
      if (this.iBytes == null) {
        this.iBytes = new h3d.prim.BytesArray@23151(iByteSize, this.maxByteSize);
      }
      var iStart = this.iBytes.totalSize >> 2;
      while (lod.indexCounts.length > 0) {
        if (lod.indexCounts.length <= 0) {
          var count = 0;
        }
        count = lod.indexCounts.bytes[0 << 2];
        0++;
        // push@302
        iStart = iStart + count;
      }
      // alloc@5857
      var iAlloc = this.iBytes.alloc(iByteSize);
      var ibuf = iAlloc.b;
      var iByteStart = iAlloc.pos;
      if (lod.vertexCount > 65536) {
        var lodIs32 = true;
      }
      lodIs32 = false;
      if (lodIs32) {
      }
      var iLodByteSize = 2 * iCount;
      // fetchBytes@3416
      var indices = entry.fetchBytes(dataPosition + lod.indexPosition, iLodByteSize);
      while (iCount > 0) {
        var i = 0;
        i++;
        if (lodIs32) {
          // getInt32@361
          // setInt32@363
          ibuf.setInt32(iByteStart + i << 2, indices.getInt32(i << 2) + vStart);
        }
        if (indices.length <= i << 1 + 1) {
        }
        // setInt32@363
        ibuf.setInt32(iByteStart + i << 2, reg48 + vStart);
      }
    }
    while (matCount > 0) {
      var matIdx = 0;
      matIdx++;
      var subPart = new h3d.prim.SubPart@23158();
      // alloc_bytes@14396
      // allocI32@53
      subPart.indexStarts = allocI32(alloc_bytes(0), 0);
      // alloc_bytes@14396
      // allocI32@53
      subPart.indexCounts = allocI32(alloc_bytes(0), 0);
      while (model.lods.length > 0) {
        if (model.lods.length <= 0) {
          lod = null;
        }
        lod = model.lods.array[0];
        var lodIdx = 0;
        lodIdx++;
        if (indexStarts.length <= lodIdx * reg24 + matIdx) {
        }
        // push@302
        if (lod.indexCounts.length <= matIdx) {
        }
        // push@302
      }
      // push@64
    }
    // push@64
    // fillSubMeshInfos@5852
    this.fillSubMeshInfos(subMesh);
  }

  function fillSubMeshInfos(_: h3d.prim.SubMesh) {
    reg3++;
    this.subMeshCount = reg3;
    var subMeshID = this.subMeshCount;
    var subMeshNeeded = this.subMeshCount * h3d.prim.$BatchPrimitive.SUBMESH_INFOS_FMT.strideBytes;
    if (this.cpuSubMeshInfos == null) {
      // alloc@350
      this.cpuSubMeshInfos = alloc(subMeshNeeded);
    }
    if (subMeshNeeded > this.cpuSubMeshInfos.length) {
      var old = this.cpuSubMeshInfos;
      if (subMeshNeeded > old.length >> 1 * 3) {
      }
      // alloc@350
      this.cpuSubMeshInfos = alloc(old.length >> 1 * 3);
      // blit@353
      blit(this.cpuSubMeshInfos, 0, old, 0, old.length);
    }
    var lodCount = subMesh.lodCount;
    var lodConfig = if (subMesh.lodConfig != null) {
      subMesh.lodConfig;
    } else {
      // alloc_bytes@14396
      alloc_bytes(8)[0 << 3] = 0;
      0++;
      // allocF64@57
      allocF64(alloc_bytes(8), 1);
    };
    var subMeshStart = subMeshID * h3d.prim.$BatchPrimitive.SUBMESH_INFOS_FMT.strideBytes;
    var lodStart = this.totalLodCount * h3d.prim.$BatchPrimitive.LOD_INFOS_FMT.stride;
    // setInt32@363
    this.cpuSubMeshInfos.setInt32(subMeshStart, lodStart);
    // setInt32@363
    this.cpuSubMeshInfos.setInt32(subMeshStart + 4, lodCount);
    if (subMesh.bounds.xMin <= subMesh.bounds.xMax) {
      if (subMesh.bounds.yMin <= subMesh.bounds.yMax) {
      }
    }
    // math_sqrt@15808
    // math_sqrt@15808
    // setFloat@360
    this.cpuSubMeshInfos.setFloat(subMeshStart + 8, math_sqrt(subMesh.bounds.xMax - subMesh.bounds.xMin * subMesh.bounds.xMax - subMesh.bounds.xMin + subMesh.bounds.yMax - subMesh.bounds.yMin * subMesh.bounds.yMax - subMesh.bounds.yMin + subMesh.bounds.zMax - subMesh.bounds.zMin * subMesh.bounds.zMax - subMesh.bounds.zMin) * 0.5 + math_sqrt(subMesh.bounds.xMin + subMesh.bounds.xMax * 0.5 * subMesh.bounds.xMin + subMesh.bounds.xMax * 0.5 + subMesh.bounds.yMin + subMesh.bounds.yMax * 0.5 * subMesh.bounds.yMin + subMesh.bounds.yMax * 0.5 + subMesh.bounds.zMin + subMesh.bounds.zMax * 0.5 * subMesh.bounds.zMin + subMesh.bounds.zMax * 0.5));
    this.totalLodCount = this.totalLodCount + lodCount;
    var lodNeeded = this.totalLodCount * h3d.prim.$BatchPrimitive.LOD_INFOS_FMT.stride;
    if (this.cpuLodInfos == null) {
      if (lodNeeded > 0) {
        if (lodNeeded > new hl.types.ArrayBytes_hl_F32@34().length) {
          if (new hl.types.ArrayBytes_hl_F32@34().length <= lodNeeded - 1) {
            // __expand@230
            new hl.types.ArrayBytes_hl_F32@34().__expand(lodNeeded - 1);
          }
          new hl.types.ArrayBytes_hl_F32@34().bytes[lodNeeded - 1 << 2] = 0;
        }
      }
      this.cpuLodInfos = new hl.types.ArrayBytes_hl_F32@34();
    }
    if (lodNeeded > this.cpuLodInfos.length) {
      if (lodNeeded > this.cpuLodInfos.length >> 1 * 3) {
      }
      if (this.cpuLodInfos.length >> 1 * 3 > this.cpuLodInfos.length) {
        if (this.cpuLodInfos.length <= this.cpuLodInfos.length >> 1 * 3 - 1) {
          // __expand@230
          this.cpuLodInfos.__expand(this.cpuLodInfos.length >> 1 * 3 - 1);
        }
        this.cpuLodInfos.bytes[this.cpuLodInfos.length >> 1 * 3 - 1 << 2] = 0;
      }
    }
    if (lodConfig.length > lodCount - 1) {
    }
    var lodConfigHasCulling = if (lodCount > 1) {
      true;
    } else {
      false;
    };
    var minScreenRatioCulling = if (lodConfigHasCulling) {
      if (lodConfig.length <= lodConfig.length - 1) {
        0;
      } else {
        lodConfig.bytes[lodConfig.length - 1 << 3];
      };
    } else {
      0;
    };
    while (lodCount > 0) {
      var lodIndex = 0;
      lodIndex++;
      if (lodConfig.length > lodIndex) {
        if (lodConfig.length <= lodIndex) {
        }
      }
      if (this.cpuLodInfos.length <= lodStart + lodIndex) {
        // __expand@230
        this.cpuLodInfos.__expand(lodStart + lodIndex);
      }
      this.cpuLodInfos.bytes[lodStart + lodIndex << 2] = 0;
    }
    if (this.cpuLodInfos.length <= this.totalLodCount - 1) {
      // __expand@230
      this.cpuLodInfos.__expand(this.totalLodCount - 1);
    }
    this.cpuLodInfos.bytes[this.totalLodCount - 1 << 2] = minScreenRatioCulling;
    var subParts = subMesh.subParts;
    var subPartNeeded = this.subPartCount + subParts.length * reg31 * h3d.prim.$BatchPrimitive.SUBPART_INFOS_FMT.strideBytes;
    if (this.cpuSubPartInfos == null) {
      // alloc@350
      this.cpuSubPartInfos = alloc(subPartNeeded);
    }
    if (subPartNeeded > this.cpuSubPartInfos.length) {
      old = this.cpuSubPartInfos;
      if (subPartNeeded > this.cpuSubPartInfos.length >> 1 * 3) {
      }
      // alloc@350
      this.cpuSubPartInfos = alloc(this.cpuSubPartInfos.length >> 1 * 3);
      // blit@353
      blit(this.cpuSubPartInfos, 0, old, 0, old.length);
    }
    var subPartStart = this.subPartCount * h3d.prim.$BatchPrimitive.SUBPART_INFOS_FMT.strideBytes;
    while (subParts.length > 0) {
      if (subParts.length <= 0) {
        var subPart = null;
      }
      subPart = subParts.array[0];
      0++;
      while (reg31 > 0) {
        lodIndex = 0;
        lodIndex++;
        if (subPart.indexCounts.length <= lodIndex) {
        }
        // setInt32@363
        this.cpuSubPartInfos.setInt32(subPartStart, subPart.indexCounts.bytes[lodIndex << 2]);
        if (subPart.indexStarts.length <= lodIndex) {
        }
        // setInt32@363
        this.cpuSubPartInfos.setInt32(subPartStart + 4, subPart.indexStarts.bytes[lodIndex << 2]);
        subPartStart = subPartStart + h3d.prim.$BatchPrimitive.SUBPART_INFOS_FMT.strideBytes;
      }
    }
    this.subPartCount = this.subPartCount + subParts.length * reg37;
  }

  function fillLogicNormal(_: h3d.prim.HMDModel) {
    var lods = model.lods;
    while (lods.length > 0) {
      if (lods.length <= 0) {
        var lod = null;
      }
      lod = lods.array[0];
      0++;
      // getBuffers@4742
      var pos = getBuffers(model.lib, lod, get_POS3D(), null, null);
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
      var startOffset = this.logicNormals.length;
      if (lod.vertexCount * 3 > this.logicNormals.length) {
        if (this.logicNormals.length <= lod.vertexCount * 3 - 1) {
          // __expand@230
          this.logicNormals.__expand(lod.vertexCount * 3 - 1);
        }
        this.logicNormals.bytes[lod.vertexCount * 3 - 1 << 2] = 0;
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
        reg37++;
        if (this.logicNormals.length <= startOffset + k) {
          // __expand@230
          this.logicNormals.__expand(startOffset + k);
        }
        this.logicNormals.bytes[startOffset + k << 2] = n.x;
        reg37++;
        if (this.logicNormals.length <= startOffset + reg37) {
          // __expand@230
          this.logicNormals.__expand(startOffset + reg37);
        }
        this.logicNormals.bytes[startOffset + reg37 << 2] = n.y;
        reg37++;
        if (this.logicNormals.length <= startOffset + reg37) {
          // __expand@230
          this.logicNormals.__expand(startOffset + reg37);
        }
        this.logicNormals.bytes[startOffset + reg37 << 2] = n.z;
      }
    }
  }

  function dispose() {
    // dispose@4682
    this.dispose();
    if (this.gpuSubMeshInfos != null) {
      // dispose@2691
      this.gpuSubMeshInfos.dispose();
    }
    if (this.gpuSubPartInfos != null) {
      // dispose@2691
      this.gpuSubPartInfos.dispose();
    }
    if (this.gpuLodInfos != null) {
      // dispose@2691
      this.gpuLodInfos.dispose();
    }
  }

  function alloc(_: h3d.Engine) {
    // dispose@5854
    this.dispose();
    var vCount = this.vBytes.totalSize / this.vertexFormat.strideBytes;
    this.buffer = new h3d.Buffer@307(vCount, this.vertexFormat, null);
    // upload@5858
    this.vBytes.upload(this.buffer, null);
    var iCount = this.iBytes.totalSize >> 2;
    // _hx_new@29645
    this.indexes = _hx_new(iCount, true);
    // upload@5858
    this.iBytes.upload(this.indexes, null);
    if (this.hasLogicNormal) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = new hxd.BufferInput@16981("logicNormal", 3, 0);
      // <none>@334
      // make@2726
      // ofFloats@2744
      // addBuffer@4681
      this.addBuffer(ofFloats(this.logicNormals, make(<none>(alloc_array([missing expr], 1))), null));
    }
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    this.gpuSubMeshInfos = new h3d.Buffer@307(this.subMeshCount, h3d.prim.$BatchPrimitive.SUBMESH_INFOS_FMT, null);
    // uploadBytes@2693
    uploadBytes(this.gpuSubMeshInfos, this.cpuSubMeshInfos, 0, this.subMeshCount, 0);
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    this.gpuSubPartInfos = new h3d.Buffer@307(this.subPartCount, h3d.prim.$BatchPrimitive.SUBPART_INFOS_FMT, null);
    // uploadBytes@2693
    uploadBytes(this.gpuSubPartInfos, this.cpuSubPartInfos, 0, this.subPartCount, 0);
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    this.gpuLodInfos = new h3d.Buffer@307(this.totalLodCount, h3d.prim.$BatchPrimitive.LOD_INFOS_FMT, null);
    // uploadFloats@2692
    uploadFloats(this.gpuLodInfos, this.cpuLodInfos, 0, this.totalLodCount, 0);
    if (!this.isDynamic) {
      this.vBytes = null;
      this.logicNormals = null;
      this.cpuSubMeshInfos = null;
      this.cpuSubPartInfos = null;
      this.cpuLodInfos = null;
      this.iBytes = null;
    }
  }

  function getBounds(): h3d.col.Bounds {
    return this.bounds;
  }
}

