// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.$SubPart extends hl.Class {

  dynamic function __constructor__() {
    this.matIndex = 0;
  }
}

class h3d.scene.$SubMesh extends hl.Class {

  dynamic function __constructor__() {}
}

class h3d.scene.$BatchData extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.buffers = <none>(alloc_array([missing expr], 0));
  }
}

class h3d.scene.$MeshBatch extends hl.Class {
  var modelViewID: Int;
  var modelViewInverseID: Int;
  var previousModelViewID: Int;
  var BATCH_START_FMT: hxd.BufferFormat;
  var MAX_BUFFER_ELEMENTS: Int;
  var MAX_STORAGE_BUFFER_ELEMENTS: Int;
  var DEFAULT_EMIT_COUNT_TIP: Int;

  dynamic function __constructor__(material: h3d.prim.MeshPrimitive, parent: h3d.mat.Material, _: h3d.scene.Object) {
    this.curLod = -1;
    this.calcBounds = true;
    this.curSubMesh = -1;
    this.instanceCount = 0;
    this.shadersChanged = true;
    this.needUpload = false;
    this.instanced = new h3d.prim.Instanced@2303();
    this.instanced.commands = new h3d.impl.InstanceBuffer@2304();
    // setMesh@6353
    this.instanced.setMesh(primitive);
    this.flags = this.flags || 1024;
    if (material == null) {
    } else {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = material;
      // <none>@334
    }
    // __constructor__@4420
    __constructor__(this, this.instanced, <none>(alloc_array([missing expr], 1)), parent);
    // getPasses@4558
    while (this.material.getPasses().length > 0) {
      if (this.material.getPasses().length <= 0) {
        var p = null;
      }
      p = this.material.getPasses().array[0];
      0++;
      // set_batchMode@3493
    }
  }
}

class h3d.scene.MeshBatch extends h3d.scene.MultiMaterial {
  var instanced: h3d.prim.Instanced;
  var dataPasses: h3d.scene.BatchData;
  var needUpload: Bool;
  var instancedParams: hxsl.BatchInstanceParams;
  var meshBatchFlags: Int;
  var shadersChanged: Bool;
  var instanceCount: Int;
  var worldPosition: h3d.MatrixImpl;
  var primitiveSubMeshes: hl.types.ArrayObj;
  var curSubMesh: Int;
  var cpuIndirectCallBuffers: hl.types.ArrayObj;
  var gpuIndirectCallBuffers: hl.types.ArrayObj;
  var calcBounds: Bool;
  var curLod: Int;
  static var modelViewID: Int;
  static var modelViewInverseID: Int;
  static var previousModelViewID: Int;
  static var BATCH_START_FMT: hxd.BufferFormat;
  static var MAX_BUFFER_ELEMENTS: Int;
  static var MAX_STORAGE_BUFFER_ELEMENTS: Int;
  static var DEFAULT_EMIT_COUNT_TIP: Int;

  static function __constructor__(primitive: h3d.scene.MeshBatch, material: h3d.prim.MeshPrimitive, parent: h3d.mat.Material, _: h3d.scene.Object) {
    this.curLod = -1;
    this.calcBounds = true;
    this.curSubMesh = -1;
    this.instanceCount = 0;
    this.shadersChanged = true;
    this.needUpload = false;
    this.instanced = new h3d.prim.Instanced@2303();
    this.instanced.commands = new h3d.impl.InstanceBuffer@2304();
    // setMesh@6353
    this.instanced.setMesh(primitive);
    this.flags = this.flags || 1024;
    if (material == null) {
    } else {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = material;
      // <none>@334
    }
    // __constructor__@4420
    __constructor__(this, this.instanced, <none>(alloc_array([missing expr], 1)), parent);
    // getPasses@4558
    while (this.material.getPasses().length > 0) {
      if (this.material.getPasses().length <= 0) {
        var p = null;
      }
      p = this.material.getPasses().array[0];
      0++;
      // set_batchMode@3493
    }
  }

  function enableStorageBuffer() {
    this.meshBatchFlags = this.meshBatchFlags || 4;
  }

  function enableGpuUpdate() {
    this.meshBatchFlags = this.meshBatchFlags || 2;
    this.meshBatchFlags = this.meshBatchFlags || 4;
  }

  function forceGpuUpdate() {
    this.meshBatchFlags = this.meshBatchFlags || 2;
    this.meshBatchFlags = this.meshBatchFlags || 4;
    this.meshBatchFlags = this.meshBatchFlags || 32;
  }

  function enableSubMesh() {
    this.meshBatchFlags = this.meshBatchFlags || 64;
    if (this.materials.length > 1) {
      this.meshBatchFlags = this.meshBatchFlags || 4;
    }
  }

  function enablePerInstanceTexture() {
    this.meshBatchFlags = this.meshBatchFlags || 128;
  }

  function enableCpuLod() {
    // getPrimitive@6313
    var prim = this.getPrimitive();
    var lodCount = prim.<field12>();
    if (lodCount <= 1) {
      return;
    }
    // partsFromPrimitive@6342
    if (this.partsFromPrimitive(prim)) {
      this.meshBatchFlags = this.meshBatchFlags || 16;
      this.meshBatchFlags = this.meshBatchFlags || 4;
    }
  }

  function getPrimitive(): h3d.prim.MeshPrimitive {
    return this.instanced.primitive;
  }

  function storageBufferEnabled(): Bool {
    if (this.meshBatchFlags && 4 != 0) {
    }
    return false;
  }

  function gpuUpdateEnabled(): Bool {
    if (this.meshBatchFlags && 2 != 0) {
    }
    return false;
  }

  function gpuUpdateForced(): Bool {
    if (this.meshBatchFlags && 32 != 0) {
    }
    return false;
  }

  function getMaxElements(): Int {
    // storageBufferEnabled@6314
    if (this.storageBufferEnabled()) {
      return 33554432;
    }
    return 4096;
  }

  function hasPrimitiveOffset(): Bool {
    if (this.meshBatchFlags && 8 != 0) {
    }
    return false;
  }

  function hasSubMeshes(): Bool {
    if (this.meshBatchFlags && 64 != 0) {
    }
    return false;
  }

  function cpuLodEnabled(): Bool {
    if (this.meshBatchFlags && 16 != 0) {
    }
    return false;
  }

  function shouldResizeDown(minSize: Int, _: Int): Bool {
    if (this.meshBatchFlags && 1 != 0) {
    }
    if (currentSize > minSize << 1) {
    }
    return false;
  }

  function begin(_: other): Int {
    emitCountTip = if (emitCountTip == null) {
      -1;
    } else {
      emitCountTip;
    };
    this.instanceCount = 0;
    if (0 > emitCountTip) {
      emitCountTip = 128;
    }
    if (this.primitiveSubMeshes != null) {
      // enableSubMesh@6310
      this.enableSubMesh();
    }
    // initBounds@6354
    this.instanced.initBounds();
    if (this.shadersChanged) {
      // initShadersMapping@6325
      this.initShadersMapping();
      this.shadersChanged = false;
    }
    var p = this.dataPasses;
    var alloc = get();
    while (p != null) {
      var size = emitCountTip * p.paramsCount * 4;
      if (p.data != null) {
        if (size <= p.data.length) {
        }
      }
      if (this.meshBatchFlags && 1 != 0) {
        if (p.data.length > size << 1) {
          if (p.data != null) {
            // disposeFloats@4511
            alloc.disposeFloats(p.data);
          }
          // allocFloats@4510
          p.data = alloc.allocFloats(size);
        }
      }
      p = p.next;
    }
    // hasSubMeshes@6319
    if (this.hasSubMeshes()) {
      this.initSubMeshResources(emitCountTip);
    }
    return emitCountTip;
  }

  function initSubMeshResources(_: Int) {
    this.instanced.commands = null;
    if (this.cpuIndirectCallBuffers == null) {
      var instanceSize = emitCountTip * h3d.impl.$InstanceBuffer.ELEMENT_SIZE;
      // alloc_array@333
      // <none>@334
      var _ = 0;
      while (this.materials.length > _) {
        _++;
        // alloc@350
        // push@64
      }
      this.cpuIndirectCallBuffers = <none>(alloc_array([missing expr], 0));
    } else {
      while (this.cpuIndirectCallBuffers.length > 0) {
        if (this.cpuIndirectCallBuffers.length <= 0) {
          var cpuIndirectCallBuffer = null;
        }
        cpuIndirectCallBuffer = this.cpuIndirectCallBuffers.array[0];
        0++;
        cpuIndirectCallBuffer.count = 0;
      }
    }
  }

  function initPerInstanceTexture() {
    var shaderVisited = new haxe.ds.StringMap@137();
    if (this.instancedParams == null) {
      this.instancedParams = new hxsl.BatchInstanceParams@2307([missing expr]);
    }
    while (this.materials.length > 0) {
      if (this.materials.length <= 0) {
        var m = null;
      }
      m = this.materials.array[0];
      0++;
      // getPasses@4558
      while (m.getPasses().length > 0) {
        if (m.getPasses().length <= 0) {
          var p = null;
        }
        p = m.getPasses().array[0];
        0++;
        while (p.shaders != p.parentShaders) {
          var s = p.shaders.s;
          var ss = s.shader;
          var name = ss.data.name;
          // exists@534
          if (shaderVisited.exists(name)) {
            continue;
          }
          // set@533
          shaderVisited.set(name, true);
          var params = null;
          while (ss.data.vars.length > 0) {
            if (ss.data.vars.length <= 0) {
              var v = null;
            }
            v = ss.data.vars.array[0];
            0++;
            if (v.kind == [unknown enum variant]) {
            }
            if (v.type.constructorIndex != 10) {
              continue;
            }
            if (params == null) {
              while (this.instancedParams.forcedPerInstance.length > 0) {
                if (this.instancedParams.forcedPerInstance.length <= 0) {
                }
                0++;
                if (this.instancedParams.forcedPerInstance.array[0].shader == name) {
                  break;
                }
              }
              if (this.instancedParams.forcedPerInstance.array[0].params == null) {
                // alloc_array@333
                // <none>@334
                // push@64
              }
              params = <none>(alloc_array([missing expr], 0));
            }
            // indexOf@75
            if (0 > params.indexOf(v.name, null)) {
              // push@64
            }
          }
        }
      }
    }
  }

  function initShadersMapping() {
    // getScene@3918
    var scene = this.getScene();
    if (scene == null) {
      return;
    }
    this.cleanPasses();
    this.updateHasPrimitiveOffset();
    if (this.meshBatchFlags && 128 != 0) {
      if (scene.ctx.engine.driver.shaderCache([unknown enum variant])) {
        if (this.instancedParams == null) {
          this.instancedParams = new hxsl.BatchInstanceParams@2307([missing expr]);
        }
        while (this.materials.length > 0) {
          if (this.materials.length <= 0) {
          }
          0++;
          // getPasses@4558
          while (this.materials.array[0].getPasses().length > 0) {
            if (this.materials.array[0].getPasses().length <= 0) {
            }
            0++;
            while (this.materials.array[0].getPasses().array[0].shaders != this.materials.array[0].getPasses().array[0].parentShaders) {
              // exists@534
              if (new haxe.ds.StringMap@137().exists(this.materials.array[0].getPasses().array[0].shaders.s.shader.data.name)) {
                continue;
              }
              // set@533
              new haxe.ds.StringMap@137().set(this.materials.array[0].getPasses().array[0].shaders.s.shader.data.name, true);
              while (this.materials.array[0].getPasses().array[0].shaders.s.shader.data.vars.length > 0) {
                if (this.materials.array[0].getPasses().array[0].shaders.s.shader.data.vars.length <= 0) {
                }
                0++;
                if (this.materials.array[0].getPasses().array[0].shaders.s.shader.data.vars.array[0].kind == [unknown enum variant]) {
                }
                if (this.materials.array[0].getPasses().array[0].shaders.s.shader.data.vars.array[0].type.constructorIndex != 10) {
                  continue;
                }
                if (null == null) {
                  while (this.instancedParams.forcedPerInstance.length > 0) {
                    if (this.instancedParams.forcedPerInstance.length <= 0) {
                    }
                    0++;
                    if (this.instancedParams.forcedPerInstance.array[0].shader == this.materials.array[0].getPasses().array[0].shaders.s.shader.data.name) {
                      break;
                    }
                  }
                  if (this.instancedParams.forcedPerInstance.array[0].params == null) {
                    // alloc_array@333
                    // <none>@334
                    // push@64
                  }
                }
                // indexOf@75
                if (0 > <none>(alloc_array([missing expr], 0)).indexOf(this.materials.array[0].getPasses().array[0].shaders.s.shader.data.vars.array[0].name, null)) {
                  // push@64
                }
              }
            }
          }
        }
      }
    }
    while (this.materials.length > 0) {
      var index = 0;
      index++;
      if (this.materials.length <= index) {
        var mat = null;
      }
      mat = this.materials.array[index];
      if (mat == null) {
        continue;
      }
      // getPasses@4558
      while (mat.getPasses().length > 0) {
        if (mat.getPasses().length <= 0) {
          var p = null;
        }
        p = mat.getPasses().array[0];
        0++;
        var ctx = scene.renderer.emptyPasses(p.name);
        if (ctx == null) {
          continue;
        }
        var output = ctx.output;
        // getShadersRec@3486
        var shaders = p.getShadersRec();
        // compileShaders@3571
        var rt = output.compileShaders(scene.ctx.globals, shaders, [unknown enum variant]);
        // makeBatchShader@3580
        var shader = output.shaderCache.makeBatchShader(rt, shaders, this.instancedParams);
        // createBatchData@6327
        var b = reg11.createBatchData();
        b.paramsCount = shader.paramsSize;
        // getMaxElements@6317
        b.maxInstance = reg11.getMaxElements() / b.paramsCount;
        b.bufferFormat = get_VEC4_DATA();
        if (b.maxInstance <= 0) {
          // thrown@23
          throw thrown("Mesh batch shaders needs at least one perInstance parameter")
        }
        b.params = shader.params;
        b.shader = shader;
        b.pass = p;
        b.matIndex = index;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = null;
        // <none>@334
        b.shaders = <none>(alloc_array([missing expr], 1));
        // set_dynamicParameters@3490
        // set_batchMode@3493
        // gpuUpdateEnabled@6315
        if (reg11.gpuUpdateEnabled()) {
          // calcBufferFormat@6328
          reg11.calcBufferFormat(b);
        }
        b.next = this.dataPasses;
        this.dataPasses = b;
        var sl = shaders;
        while (sl != null) {
          // push@64
          sl = sl.next;
        }
        // storageBufferEnabled@6314
        shader.constModified = true;
        shader.Batch_UseStorage__ = reg11.storageBufferEnabled();
        // storageBufferEnabled@6314
        if (reg11.storageBufferEnabled()) {
        }
        shader.constModified = true;
        shader.Batch_Count__ = b.maxInstance * b.paramsCount;
        // hasPrimitiveOffset@6318
        shader.constModified = true;
        shader.Batch_HasOffset__ = reg11.hasPrimitiveOffset();
        if (shader.Batch_UseStorage__) {
        }
        if (shader.Batch_HasOffset__) {
        }
        shader.constBits = shader.Batch_Count__ << 2 || 0 || 0;
        // updateConstants@5965
        shader.updateConstants(null);
        // addSelfShader@3473
      }
    }
  }

  function updateHasPrimitiveOffset() {
    // hasSubMeshes@6319
    if (this.hasSubMeshes()) {
      this.meshBatchFlags = this.meshBatchFlags || 1 << [unknown enum variant].constructorIndex;
    } else {
      this.meshBatchFlags = this.meshBatchFlags && -1 - 1 << [unknown enum variant].constructorIndex;
    }
  }

  function createBatchData(): h3d.scene.BatchData {
    return new h3d.scene.BatchData@2305();
  }

  function calcBufferFormat(_: h3d.scene.BatchData) {
    // alloc_array@333
    // <none>@334
    var pl = <none>(alloc_array([missing expr], 0));
    var p = b.params;
    while (p != null) {
      // push@64
      p = p.next;
    }
    // closure : <none>@30480
    if ((p1: hxsl.AllocParam, p2: hxsl.AllocParam) -> {
      return p1.pos - p2.pos;
    } == null) {
    } else {
      // closure : <none>@24999
    }
    // sort@68
    pl.sort((p1: hxsl.AllocParam, p2: hxsl.AllocParam) -> {
      return p1.pos - p2.pos;
    }.<none>);
    // alloc_array@333
    // <none>@334
    var fmt = <none>(alloc_array([missing expr], 0));
    var curPos = 0;
    var paddingIndex = 0;
    while (pl.length > 0) {
      if (pl.length <= 0) {
        p = null;
      }
      p = pl.array[0];
      0++;
      var paddingSize = p.pos - curPos;
      if (paddingSize > 0) {
        switch (paddingSize) {
          default:
            // thrown@23
            throw thrown("Buffer has padding")
            var paddingType = [unknown enum variant];
          case 2:
            paddingType = TVec(paddingSize, [unknown enum variant]);
        }
        // fromHXSL@29909
        var t = fromHXSL(paddingType);
        // push@64
        reg19++;
        curPos = p.pos;
      }
      var name = p.name;
      var prev = fmt.length;
      switch (p.type.constructorIndex) {
        default:
          // fromHXSL@29909
          t = fromHXSL(p.type);
          // push@64
        case 6:
          // push@64
          // push@64
          // push@64
        case 7:
          // push@64
          // push@64
          // push@64
          // push@64
        case 8:
          // push@64
          // push@64
          // push@64
      }
      while (fmt.length > prev) {
        var i = prev;
        i++;
        if (fmt.length <= i) {
        }
        if (fmt.array[i].type == 9) {
        }
        if (hxd._BufferFormat.$Precision_Impl_.SIZES.length <= fmt.array[i].precision) {
        }
        curPos = curPos + fmt.array[i].type * hxd._BufferFormat.$Precision_Impl_.SIZES.bytes[0 << 2] >> 2;
      }
    }
    if (curPos && 3 != 0) {
      paddingSize = 4 - curPos && 3;
      switch (paddingSize) {
        default:
          // thrown@23
          throw thrown("Buffer has padding")
          paddingType = [unknown enum variant];
        case 2:
          paddingType = TVec(paddingSize, [unknown enum variant]);
      }
      // fromHXSL@29909
      t = fromHXSL(paddingType);
      // push@64
    }
    // make@2726
    b.bufferFormat = make(fmt);
  }

  function emitInstance() {
    // hasSubMeshes@6319
    if (this.hasSubMeshes()) {
      this.emitSubMesh(this.curSubMesh);
    }
    // gpuUpdateForced@6316
    if (!this.gpuUpdateForced()) {
      // hasSubMeshes@6319
      if (!this.hasSubMeshes()) {
        if (this.calcBounds) {
          if (this.worldPosition == null) {
          }
          // load@4260
          this.instanced.tmpBounds.load(this.instanced.baseBounds);
          // transform@4245
          this.instanced.tmpBounds.transform(this.worldPosition);
          this.instanced.bounds.xMin = this.instanced.tmpBounds.xMin;
          this.instanced.bounds.xMax = this.instanced.tmpBounds.xMax;
          this.instanced.bounds.yMin = this.instanced.tmpBounds.yMin;
          this.instanced.bounds.yMax = this.instanced.tmpBounds.yMax;
          this.instanced.bounds.zMin = this.instanced.tmpBounds.zMin;
          this.instanced.bounds.zMax = this.instanced.tmpBounds.zMax;
        }
      }
      // syncData@6337
      this.syncData();
    }
    this.instanceCount++;
    this.instanceCount = this.instanceCount;
  }

  function getSubMesh(_: Int): h3d.scene.SubMesh {
    if (this.primitiveSubMeshes.length <= subMeshIndex) {
    }
    return this.primitiveSubMeshes.array[subMeshIndex];
  }

  function emitSubMesh(_: Int) {
    if (this.cpuIndirectCallBuffers == null) {
      // thrown@23
      throw thrown("Something went wrong during the initialization")
    }
    if (0 <= subMeshIndex) {
    }
    if (this.primitiveSubMeshes.length <= subMeshIndex) {
      // thrown@23
      throw thrown("Invalid subMeshIndex")
    }
    // getSubMesh@6330
    var subMesh = this.getSubMesh(subMeshIndex);
    var subParts = subMesh.subParts;
    if (this.calcBounds) {
      // load@4260
      this.instanced.tmpBounds.load(subMesh.bounds);
      if (this.worldPosition == null) {
      }
      // transform@4245
      this.instanced.tmpBounds.transform(this.worldPosition);
      this.instanced.bounds.xMin = this.instanced.tmpBounds.xMin;
      this.instanced.bounds.xMax = this.instanced.tmpBounds.xMax;
      this.instanced.bounds.yMin = this.instanced.tmpBounds.yMin;
      this.instanced.bounds.yMax = this.instanced.tmpBounds.yMax;
      this.instanced.bounds.zMin = this.instanced.tmpBounds.zMin;
      this.instanced.bounds.zMax = this.instanced.tmpBounds.zMax;
    }
    var instanceSize = h3d.impl.$InstanceBuffer.ELEMENT_SIZE;
    while (subParts.length > 0) {
      if (subParts.length <= 0) {
        var subPart = null;
      }
      subPart = subParts.array[0];
      0++;
      var indexCount = subPart.indexCount;
      var indexStart = subPart.indexStart;
      if (0 <= this.curLod) {
        // cpuLodEnabled@6320
        if (this.cpuLodEnabled()) {
          if (subPart.lodIndexStart.length <= this.curLod) {
          }
          indexStart = subPart.lodIndexStart.bytes[0 << 2];
          if (subPart.lodIndexCount.length <= this.curLod) {
          }
          indexCount = subPart.lodIndexCount.bytes[0 << 2];
        }
      }
      if (indexCount == 0) {
        // storageBufferEnabled@6314
        if (this.storageBufferEnabled()) {
          continue;
        }
      }
      var matIndex = subPart.matIndex;
      if (this.cpuIndirectCallBuffers.length <= matIndex) {
        var indirectCallBuffer = null;
      }
      indirectCallBuffer = this.cpuIndirectCallBuffers.array[matIndex];
      var count = indirectCallBuffer.count;
      count++;
      indirectCallBuffer.count = count;
      var pos = count * instanceSize;
      var minIndirectCallBufferSize = pos + instanceSize;
      if (minIndirectCallBufferSize > indirectCallBuffer.bytes.length) {
        // alloc@350
        var next = alloc(indirectCallBuffer.bytes.length * 3 / 2);
        // blit@353
        blit(next, 0, indirectCallBuffer.bytes, 0, pos);
        indirectCallBuffer.bytes = next;
      }
      var bytes = indirectCallBuffer.bytes;
      // setInt32@363
      bytes.setInt32(pos, indexCount);
      // setInt32@363
      bytes.setInt32(pos + 4, 1);
      // setInt32@363
      bytes.setInt32(pos + 8, indexStart);
      // setInt32@363
      bytes.setInt32(pos + 12, 0);
      // setInt32@363
      bytes.setInt32(pos + 16, this.instanceCount);
      if (this.cpuIndirectCallBuffers.length <= matIndex) {
        // __expand@84
        this.cpuIndirectCallBuffers.__expand(matIndex);
      }
      this.cpuIndirectCallBuffers.array[matIndex] = indirectCallBuffer;
    }
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@3931
    this.sync(ctx);
    if (this.instanceCount == 0) {
      return;
    }
    this.flush();
  }

  function flushSubMeshResources() {
    // storageBufferEnabled@6314
    if (!this.storageBufferEnabled()) {
      // thrown@23
      throw thrown("Storage buffer must be set to use per material indirect call buffers")
    }
    if (this.gpuIndirectCallBuffers == null) {
      // alloc_array@333
      // <none>@334
      var i = 0;
      while (this.materials.length > i) {
        i++;
        // push@64
      }
      this.gpuIndirectCallBuffers = <none>(alloc_array([missing expr], 0));
    }
    while (this.materials.length > 0) {
      var matIndex = 0;
      matIndex++;
      if (this.cpuIndirectCallBuffers.length <= matIndex) {
        var cpuIndirectCallBuffer = null;
      }
      cpuIndirectCallBuffer = this.cpuIndirectCallBuffers.array[matIndex];
      if (this.gpuIndirectCallBuffers.length <= matIndex) {
        var gpuIndirectCallBuffer = null;
      }
      gpuIndirectCallBuffer = this.gpuIndirectCallBuffers.array[matIndex];
      var count = cpuIndirectCallBuffer.count;
      if (!this.needUpload) {
      }
      if (gpuIndirectCallBuffer.commandCount != count) {
        var bytes = cpuIndirectCallBuffer.bytes;
        if (count == 0) {
          count = 1;
          // setInt32@363
          bytes.setInt32(0, 0);
          // setInt32@363
          bytes.setInt32(4, 0);
          // setInt32@363
          bytes.setInt32(8, 0);
          // setInt32@363
          bytes.setInt32(12, 0);
          // setInt32@363
          bytes.setInt32(16, 0);
        }
        var gpuIndirectCallMaxCount = gpuIndirectCallBuffer.maxCommandCount;
        if (this.meshBatchFlags && 1 != 0) {
        }
        if (gpuIndirectCallMaxCount <= count << 1) {
        }
        if (count > gpuIndirectCallMaxCount) {
          // allocFromBytes@5949
          gpuIndirectCallBuffer.allocFromBytes(count, bytes, null);
        }
        // uploadBytes@5948
        gpuIndirectCallBuffer.uploadBytes(count, bytes, null);
      }
    }
  }

  function flush() {
    var p = this.dataPasses;
    var alloc = get();
    // getPrimitive@6313
    var prim = this.getPrimitive();
    var instanceSize = h3d.impl.$InstanceBuffer.ELEMENT_SIZE;
    // hasSubMeshes@6319
    if (this.hasSubMeshes()) {
      // storageBufferEnabled@6314
      if (this.storageBufferEnabled()) {
        this.flushSubMeshResources();
      }
    }
    while (p != null) {
      var index = 0;
      var start = 0;
      while (this.instanceCount > start) {
        var upload = this.needUpload;
        if (p.buffers.length <= index) {
          var buf = null;
        }
        buf = p.buffers.array[index];
        if (this.instanceCount > p.maxInstance) {
          // storageBufferEnabled@6314
          if (this.storageBufferEnabled()) {
            // thrown@23
            throw thrown("Maximum instance count reached")
          }
        }
        if (this.instanceCount - start > p.maxInstance) {
          var count = p.maxInstance;
        }
        count = this.instanceCount - start;
        // gpuUpdateEnabled@6315
        if (this.gpuUpdateEnabled()) {
          var maxVertexCount = p.maxInstance;
        }
        // getMaxElements@6317
        maxVertexCount = this.getMaxElements();
        var vertexCount = count * 4 * p.paramsCount / p.bufferFormat.stride;
        vertexCount--;
        vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 || vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 >> 4 || vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 || vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 >> 4 >> 8 || vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 || vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 >> 4 || vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 || vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 >> 4 >> 8 >> 16++;
        if (vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 || vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 >> 4 || vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 || vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 >> 4 >> 8 || vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 || vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 >> 4 || vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 || vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 >> 4 >> 8 >> 16 > maxVertexCount) {
          var vertexCountAllocated = maxVertexCount;
        }
        vertexCountAllocated = vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 || vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 >> 4 || vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 || vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 >> 4 >> 8 || vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 || vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 >> 4 || vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 || vertexCount || vertexCount >> 1 || vertexCount || vertexCount >> 1 >> 2 >> 4 >> 8 >> 16;
        if (buf != null) {
          if (buf.vbuf != null) {
          }
        }
        if (vertexCountAllocated > buf.vertices) {
          // storageBufferEnabled@6314
          if (this.storageBufferEnabled()) {
            var bufferFlags = 3;
          }
          bufferFlags = 2;
          if (buf != null) {
            alloc.<field1>(buf);
          }
          buf = alloc.<field0>(vertexCountAllocated, p.bufferFormat, bufferFlags);
          if (p.buffers.length <= index) {
            // __expand@84
            p.buffers.__expand(index);
          }
          p.buffers.array[index] = buf;
          upload = true;
        }
        if (upload) {
          // gpuUpdateForced@6316
          if (!this.gpuUpdateForced()) {
            // uploadFloats@2692
            uploadFloats(buf, p.data, start * p.paramsCount * 4, reg24, null);
          }
        }
        // hasSubMeshes@6319
        if (this.hasSubMeshes()) {
          // storageBufferEnabled@6314
          if (!this.storageBufferEnabled()) {
            if (p.indirectCallBuffers == null) {
              // alloc_array@333
              // <none>@334
              p.indirectCallBuffers = <none>(alloc_array([missing expr], 0));
            }
            if (p.indirectCallBuffers.length <= index) {
              var indirectCallBuffer = null;
            }
            indirectCallBuffer = p.indirectCallBuffers.array[index];
            if (indirectCallBuffer == null) {
              indirectCallBuffer = new h3d.impl.InstanceBuffer@2304();
            }
            if (!this.needUpload) {
              if (indirectCallBuffer.commandCount == count) {
                upload = false;
              }
            }
            upload = true;
            if (upload) {
              if (this.cpuIndirectCallBuffers.length <= p.matIndex) {
              }
              var bytes = this.cpuIndirectCallBuffers.array[p.matIndex].bytes;
              if (start > 0) {
                if (this.instanceCount > count) {
                  // sub@355
                  bytes = bytes.sub(start * instanceSize, count * instanceSize);
                  while (count > 0) {
                    var i = 0;
                    i++;
                    // setInt32@363
                    bytes.setInt32(i * instanceSize + 16, i);
                  }
                }
              }
              var maxCommandCount = indirectCallBuffer.maxCommandCount;
              if (this.meshBatchFlags && 1 != 0) {
              }
              if (maxCommandCount <= reg32 << 1) {
              }
              if (reg32 > maxCommandCount) {
                // allocFromBytes@5949
                indirectCallBuffer.allocFromBytes(reg32, bytes, null);
              }
              // uploadBytes@5948
              indirectCallBuffer.uploadBytes(reg32, bytes, null);
              if (p.indirectCallBuffers.length <= index) {
                // __expand@84
                p.indirectCallBuffers.__expand(index);
              }
              p.indirectCallBuffers.array[index] = indirectCallBuffer;
            }
          }
        }
        // onFlushBuffer@6335
        this.onFlushBuffer(p, index, reg32);
        start = start + reg32;
        index++;
      }
      // onFlushPass@6336
      this.onFlushPass(p);
      while (p.buffers.length > index) {
        // pop@63
        alloc.<field1>(p.buffers.pop());
      }
      p = p.next;
    }
    // hasPrimitiveOffset@6318
    if (this.hasPrimitiveOffset()) {
      // resolveBuffer@4679
      var offsets = prim.resolveBuffer("Batch_Start");
      if (offsets != null) {
        if (this.instanceCount <= offsets.vertices) {
        }
      }
      if (offsets.vbuf == null) {
        if (offsets != null) {
          // dispose@2691
          offsets.dispose();
          // removeBuffer@4680
          prim.removeBuffer(offsets);
        }
        // alloc@350
        var tmp = alloc(4 * this.instanceCount);
        while (this.instanceCount > 0) {
          i = 0;
          i++;
          // setFloat@360
          tmp.setFloat(i << 2, i);
        }
        offsets = new h3d.Buffer@307(this.instanceCount, h3d.scene.$MeshBatch.BATCH_START_FMT, null);
        // uploadBytes@2693
        uploadBytes(offsets, tmp, 0, this.instanceCount, null);
        // addBuffer@4681
        prim.addBuffer(offsets);
      }
    }
    this.needUpload = false;
  }

  function onFlushBuffer(index: h3d.scene.BatchData, count: Int, _: Int) {}

  function onFlushPass(_: h3d.scene.BatchData) {}

  function syncData() {
    var batch = this.dataPasses;
    var invWorldPosition = null;
    var worldPosition = if (this.worldPosition != null) {
      this.worldPosition;
    } else {
      // getAbsPos@3919
      this.getAbsPos();
    };
    while (batch != null) {
      var startPos = batch.paramsCount * this.instanceCount << 2;
      if (startPos + batch.paramsCount << 2 > batch.data.length) {
        if (batch.data.length << 1 > batch.data.length) {
          if (batch.data.length <= batch.data.length << 1 - 1) {
            // __expand@230
            batch.data.__expand(batch.data.length << 1 - 1);
          }
          batch.data.bytes[batch.data.length << 1 - 1 << 2] = 0;
        }
      }
      var p = batch.params;
      var buf = batch.data;
      var shaders = batch.shaders;
      while (p != null) {
        var bufLoader.pos = startPos + p.pos;
        if (p.perObjectGlobal != null) {
          if (p.perObjectGlobal.gid == h3d.scene.$MeshBatch.modelViewID) {
            reg9++;
            if (buf.length <= bufLoader.pos) {
              // __expand@230
              buf.__expand(bufLoader.pos);
            }
            buf.bytes[bufLoader.pos << 2] = worldPosition._11;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._21;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._31;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._41;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._12;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._22;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._32;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._42;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._13;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._23;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._33;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._43;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._14;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._24;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._34;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._44;
          }
          if (p.perObjectGlobal.gid == h3d.scene.$MeshBatch.modelViewInverseID) {
            if (invWorldPosition == null) {
              if (worldPosition == null) {
                // getInvPos@3902
              }
              // getInverse@4173
              invWorldPosition = worldPosition.getInverse(null);
            }
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = invWorldPosition._11;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = invWorldPosition._21;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = invWorldPosition._31;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = invWorldPosition._41;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = invWorldPosition._12;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = invWorldPosition._22;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = invWorldPosition._32;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = invWorldPosition._42;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = invWorldPosition._13;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = invWorldPosition._23;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = invWorldPosition._33;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = invWorldPosition._43;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = invWorldPosition._14;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = invWorldPosition._24;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = invWorldPosition._34;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = invWorldPosition._44;
          }
          if (p.perObjectGlobal.gid == h3d.scene.$MeshBatch.previousModelViewID) {
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._11;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._21;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._31;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._41;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._12;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._22;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._32;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._42;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._13;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._23;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._33;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._43;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._14;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._24;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._34;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = worldPosition._44;
          }
          // __add__@21
          // thrown@23
          throw thrown("Unsupported global param " + p.perObjectGlobal.path)
          p = p.next;
          continue;
        }
        if (shaders.length <= p.instance) {
          var curShader = null;
        }
        curShader = shaders.array[p.instance];
        switch (p.type.constructorIndex) {
          default:
            // string@388
            // __add__@21
            // thrown@23
            throw thrown("Unsupported batch type " + string(p.type))
            reg9++;
            // i32ToFloat@22700
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = i32ToFloat(curShader.shader(p.index));
          case 3:
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = curShader.shader(p.index);
          case 5:
            var size = p.type.0;
            switch (size) {
              case 2:
                var v = curShader.priority(p.index);
                reg10++;
                if (buf.length <= reg9) {
                  // __expand@230
                  buf.__expand(reg9);
                }
                buf.bytes[reg9 << 2] = v.x;
                reg10++;
                if (buf.length <= reg10) {
                  // __expand@230
                  buf.__expand(reg10);
                }
                buf.bytes[reg10 << 2] = v.y;
              case 3:
                v = curShader.priority(p.index);
                reg10++;
                if (buf.length <= reg10) {
                  // __expand@230
                  buf.__expand(reg10);
                }
                buf.bytes[reg10 << 2] = v.x;
                reg10++;
                if (buf.length <= reg10) {
                  // __expand@230
                  buf.__expand(reg10);
                }
                buf.bytes[reg10 << 2] = v.y;
                reg10++;
                if (buf.length <= reg10) {
                  // __expand@230
                  buf.__expand(reg10);
                }
                buf.bytes[reg10 << 2] = v.z;
              case 4:
                v = curShader.priority(p.index);
                reg10++;
                if (buf.length <= reg10) {
                  // __expand@230
                  buf.__expand(reg10);
                }
                buf.bytes[reg10 << 2] = v.x;
                reg10++;
                if (buf.length <= reg10) {
                  // __expand@230
                  buf.__expand(reg10);
                }
                buf.bytes[reg10 << 2] = v.y;
                reg10++;
                if (buf.length <= reg10) {
                  // __expand@230
                  buf.__expand(reg10);
                }
                buf.bytes[reg10 << 2] = v.z;
                reg10++;
                if (buf.length <= reg10) {
                  // __expand@230
                  buf.__expand(reg10);
                }
                buf.bytes[reg10 << 2] = v.w;
            }
          case 7:
            var m = curShader.priority(p.index);
            reg9++;
            if (buf.length <= reg10) {
              // __expand@230
              buf.__expand(reg10);
            }
            buf.bytes[reg10 << 2] = m._11;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = m._21;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = m._31;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = m._41;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = m._12;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = m._22;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = m._32;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = m._42;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = m._13;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = m._23;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = m._33;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = m._43;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = m._14;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = m._24;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = m._34;
            reg9++;
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = m._44;
          case 10:
            if (batch.textureHandles == null) {
              // alloc_array@333
              // <none>@334
              batch.textureHandles = <none>(alloc_array([missing expr], 0));
            }
            v = curShader.priority(p.index);
            // getHandle@2620
            var h = v.getHandle();
            // push@64
            reg9++;
            // i32ToFloat@22700
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = i32ToFloat(h.handle);
            reg9++;
            // i32ToFloat@22700
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = i32ToFloat(h.handle >> 32);
          case 18:
            if (batch.textureHandles == null) {
              // alloc_array@333
              // <none>@334
              batch.textureHandles = <none>(alloc_array([missing expr], 0));
            }
            v = curShader.priority(p.index);
            // push@64
            reg9++;
            // i32ToFloat@22700
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = i32ToFloat(v.handle);
            reg9++;
            // i32ToFloat@22700
            if (buf.length <= reg9) {
              // __expand@230
              buf.__expand(reg9);
            }
            buf.bytes[reg9 << 2] = i32ToFloat(v.handle >> 32);
        }
        p = p.next;
      }
      batch = batch.next;
    }
    this.needUpload = true;
  }

  function emit(_: h3d.scene.RenderContext) {
    if (this.instanceCount == 0) {
      return;
    }
    var p = this.dataPasses;
    while (p != null) {
      var pass = p.pass;
      if (this.materials.length <= p.matIndex) {
        var material = null;
      }
      material = this.materials.array[p.matIndex];
      if (material != null) {
        // getPass@4559
        if (material.getPass(pass.name) != null) {
          this.emitPass(ctx, p);
        }
      }
      p = p.next;
    }
  }

  function emitPass(p: h3d.scene.RenderContext, _: h3d.scene.BatchData) {
    while (p.buffers.length > 0) {
      var i = 0;
      i++;
      // emitPass@4033
      ctx.emitPass(p.pass, this).index = i || p.matIndex << 16;
    }
  }

  function draw(_: h3d.scene.RenderContext) {
    var p = this.dataPasses;
    while (true) {
      if (p.pass == ctx.drawPass.pass) {
        var bufferIndex = ctx.drawPass.index && 65535;
        // storageBufferEnabled@6314
        if (this.storageBufferEnabled()) {
          if (p.buffers.length <= bufferIndex) {
          }
          p.shader.Batch_StorageBuffer__ = p.buffers.array[bufferIndex];
        }
        if (p.buffers.length <= bufferIndex) {
        }
        p.shader.Batch_Buffer__ = p.buffers.array[bufferIndex];
        if (this.cpuIndirectCallBuffers == null) {
          this.setPassCommand(p, bufferIndex);
        }
        // storageBufferEnabled@6314
        if (this.storageBufferEnabled()) {
          if (this.gpuIndirectCallBuffers.length <= p.matIndex) {
          }
        }
        if (p.indirectCallBuffers.length <= bufferIndex) {
        }
        this.instanced.commands = p.indirectCallBuffers.array[bufferIndex];
        break;
      }
      p = p.next;
    }
    // uploadParams@4043
    ctx.uploadParams();
    if (p.textureHandles != null) {
      // selectTextureHandles@4041
      ctx.selectTextureHandles(p.textureHandles);
    }
    var prev = ctx.drawPass.index;
    ctx.drawPass.index = ctx.drawPass.index >> 16;
    // draw@4419
    this.draw(ctx);
    ctx.drawPass.index = prev;
  }

  function setPassCommand(bufferIndex: h3d.scene.BatchData, _: Int) {
    var count = if (this.instanceCount - p.maxInstance * bufferIndex > p.maxInstance) {
      p.maxInstance;
    } else {
      this.instanceCount - p.maxInstance * bufferIndex;
    };
    if (0 <= this.curLod) {
    }
    // setCommand@6361
    this.instanced.setCommand(p.matIndex, 0, count);
  }

  function partsFromPrimitive(_: h3d.prim.MeshPrimitive): Bool {
    // check@14
    var hmd = if (h3d.prim.$HMDModel.check(prim)) {
      prim;
    } else {
      null;
    };
    if (hmd == null) {
      return false;
    }
    if (this.primitiveSubMeshes == null) {
      var subMesh = new h3d.scene.SubMesh@23477();
      // lodCount@4702
      var lodCount = hmd.lodCount();
      // getBounds@4690
      subMesh.bounds = hmd.getBounds();
      subMesh.lodCount = lodCount;
      // getLodConfig@4704
      subMesh.lodConfig = hmd.getLodConfig();
      // alloc_array@333
      // <none>@334
      var subParts = <none>(alloc_array([missing expr], 0));
      while (this.materials.length > 0) {
        var m = 0;
        m++;
        var primitiveSubPart = new h3d.scene.SubPart@23479();
        // getMaterialIndexStart@4692
        primitiveSubPart.indexStart = hmd.getMaterialIndexStart(m, 0);
        // getMaterialIndexCount@4693
        primitiveSubPart.indexCount = hmd.getMaterialIndexCount(m, 0);
        // alloc_bytes@14396
        // allocI32@53
        while (lodCount > 0) {
          var i = 0;
          i++;
          // getMaterialIndexStart@4692
          // push@302
        }
        primitiveSubPart.lodIndexStart = allocI32(alloc_bytes(0), 0);
        // alloc_bytes@14396
        // allocI32@53
        while (reg25 > 0) {
          i = 0;
          i++;
          // getMaterialIndexCount@4693
          // push@302
        }
        primitiveSubPart.lodIndexCount = allocI32(alloc_bytes(0), 0);
        primitiveSubPart.matIndex = m;
        // push@64
      }
      subMesh.subParts = subParts;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = subMesh;
      // <none>@334
      this.primitiveSubMeshes = <none>(alloc_array([missing expr], 1));
      this.curSubMesh = 0;
    }
    return true;
  }

  function addBoundsRec(relativeTo: h3d.col.Bounds, _: h3d.MatrixImpl) {
    var old = this.primitive;
    // set_primitive@4405
    // addBoundsRec@4395
    this.addBoundsRec(b, relativeTo);
    // set_primitive@4405
    if (this.primitive != null) {
    }
    if (this.flags && 512 != 0) {
      return;
    }
    var bounds = this.primitive.<field3>();
    if (relativeTo == null) {
      b.xMin = bounds.xMin;
      b.xMax = bounds.xMax;
      b.yMin = bounds.yMin;
      b.yMax = bounds.yMax;
      b.zMin = bounds.zMin;
      b.zMax = bounds.zMax;
    } else {
      new h3d.col.Bounds@672().xMin = bounds.xMin;
      new h3d.col.Bounds@672().xMax = bounds.xMax;
      new h3d.col.Bounds@672().yMin = bounds.yMin;
      new h3d.col.Bounds@672().yMax = bounds.yMax;
      new h3d.col.Bounds@672().zMin = bounds.zMin;
      new h3d.col.Bounds@672().zMax = bounds.zMax;
      // transform@4245
      new h3d.col.Bounds@672().transform(relativeTo);
      b.xMin = new h3d.col.Bounds@672().xMin;
      b.xMax = new h3d.col.Bounds@672().xMax;
      b.yMin = new h3d.col.Bounds@672().yMin;
      b.yMax = new h3d.col.Bounds@672().yMax;
      b.zMin = new h3d.col.Bounds@672().zMin;
      b.zMax = new h3d.col.Bounds@672().zMax;
    }
  }

  function onRemove() {
    // onRemove@4404
    this.onRemove();
    this.cleanPasses();
  }

  function disposeBuffers() {
    if (this.instanceCount == 0) {
      return;
    }
    var p = this.dataPasses;
    var alloc = get();
    while (p != null) {
      while (p.buffers.length > 0) {
        if (p.buffers.length <= 0) {
          var b = null;
        }
        b = p.buffers.array[0];
        0++;
        alloc.<field1>(b);
      }
      // resize@83
      p.buffers.resize(0);
      p = p.next;
    }
  }

  function cleanPasses() {
    while (this.dataPasses != null) {
      // clean@6351
      this.dataPasses.clean();
      this.dataPasses = this.dataPasses.next;
    }
    if (this.instanced.commands != null) {
      // dispose@5950
      this.instanced.commands.dispose();
    }
    this.cpuIndirectCallBuffers = null;
    if (this.gpuIndirectCallBuffers != null) {
      while (this.gpuIndirectCallBuffers.length > 0) {
        if (this.gpuIndirectCallBuffers.length <= 0) {
          var gpuIndirectCallBuffer = null;
        }
        gpuIndirectCallBuffer = this.gpuIndirectCallBuffers.array[0];
        0++;
        // dispose@5950
        gpuIndirectCallBuffer.dispose();
      }
      this.gpuIndirectCallBuffers = null;
    }
    this.shadersChanged = true;
  }
}

class h3d.scene.BatchData {
  var paramsCount: Int;
  var maxInstance: Int;
  var matIndex: Int;
  var indirectCallBuffers: hl.types.ArrayObj;
  var buffers: hl.types.ArrayObj;
  var bufferFormat: hxd.BufferFormat;
  var textureHandles: hl.types.ArrayObj;
  var data: hl.types.ArrayBytes_hl_F32;
  var params: hxsl.AllocParam;
  var shader: hxsl.BatchShader;
  var shaders: hl.types.ArrayObj;
  var pass: h3d.mat.Pass;
  var next: h3d.scene.BatchData;

  static function __constructor__(_: h3d.scene.BatchData) {
    // alloc_array@333
    // <none>@334
    this.buffers = <none>(alloc_array([missing expr], 0));
  }

  function clean() {
    var alloc = get();
    // removeShader@3476
    while (this.buffers.length > 0) {
      if (this.buffers.length <= 0) {
        var b = null;
      }
      b = this.buffers.array[0];
      0++;
      alloc.<field1>(b);
    }
    // resize@83
    this.buffers.resize(0);
    if (this.indirectCallBuffers != null) {
      while (this.indirectCallBuffers.length > 0) {
        if (this.indirectCallBuffers.length <= 0) {
          b = null;
        }
        b = this.indirectCallBuffers.array[0];
        0++;
        // dispose@5950
        b.dispose();
      }
    }
    // disposeFloats@4511
    alloc.disposeFloats(this.data);
  }
}

static function <none>(p1: hxsl.AllocParam, p2: hxsl.AllocParam): Int {
  return p1.pos - p2.pos;
}

