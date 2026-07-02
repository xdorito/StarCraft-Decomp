// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.$GPUMeshBatch extends hl.Class {
  var INDIRECT_DRAW_ARGUMENTS_FMT: hxd.BufferFormat;
  var INSTANCES_INFOS_FMT: hxd.BufferFormat;
  var INSTANCES_INFOS_ELEMENT_COUNT: Int;
  var SUB_MESHES_INFOS_ELEMENT_COUNT: Int;
  var SUB_PARTS_INFOS_ELEMENT_COUNT: Int;

  dynamic function __constructor__(material: h3d.prim.MeshPrimitive, parent: h3d.mat.Material, _: h3d.scene.Object) {
    this.maxDistance = -1;
    this.manualDispatch = false;
    this.subPartsEmitted = 0;
    // __constructor__@6364
    __constructor__(this, primitive, material, parent);
    // enableGpuUpdate@6308
    this.enableGpuUpdate();
  }
}

class h3d.scene.GPUMeshBatch extends h3d.scene.MeshBatch {
  var cpuInstancesInfos: haxe.io.Bytes;
  var gpuInstancesInfos: h3d.Buffer;
  var subPartsEmitted: Int;
  var materialsEmitted: hl.types.ArrayBytes_Float;
  var subMeshesInfos: h3d.Buffer;
  var subPartsInfos: h3d.Buffer;
  var computePass: h3d.mat.Pass;
  var commandBuffer: h3d.Buffer;
  var gpuCounter: h3d.GPUCounter;
  var gpuLodEnabled: Bool;
  var gpuCullingEnabled: Bool;
  var manualDispatch: Bool;
  var maxDistance: Float;
  static var INDIRECT_DRAW_ARGUMENTS_FMT: hxd.BufferFormat;
  static var INSTANCES_INFOS_FMT: hxd.BufferFormat;
  static var INSTANCES_INFOS_ELEMENT_COUNT: Int;
  static var SUB_MESHES_INFOS_ELEMENT_COUNT: Int;
  static var SUB_PARTS_INFOS_ELEMENT_COUNT: Int;

  static function __constructor__(primitive: h3d.scene.GPUMeshBatch, material: h3d.prim.MeshPrimitive, parent: h3d.mat.Material, _: h3d.scene.Object) {
    this.maxDistance = -1;
    this.manualDispatch = false;
    this.subPartsEmitted = 0;
    // __constructor__@6364
    __constructor__(this, primitive, material, parent);
    // enableGpuUpdate@6308
    this.enableGpuUpdate();
  }

  function enableGpuLod(): Bool {
    if (this.primitiveSubMeshes == null) {
      // getPrimitive@6313
    }
    if (this.getPrimitive().<field12>() <= 1) {
    }
    this.gpuLodEnabled = true;
    return this.gpuLodEnabled;
  }

  function enableGpuCulling() {
    this.gpuCullingEnabled = true;
  }

  function enableManualDispatch() {
    this.manualDispatch = true;
  }

  function getLodCount(): Int {
    if (this.gpuLodEnabled) {
      // getPrimitive@6313
      return this.getPrimitive().<field12>();
    }
    return 1;
  }

  function updateHasPrimitiveOffset() {
    this.meshBatchFlags = this.meshBatchFlags || 8;
  }

  function begin(_: other): Int {
    emitCountTip = if (emitCountTip == null) {
      -1;
    } else {
      emitCountTip;
    };
    if (!this.gpuLodEnabled) {
      if (!this.gpuCullingEnabled) {
        // thrown@23
        throw thrown("No need to create a GPUMeshBatch without gpu lod nor gpu culling, create a regular MeshBatch instead")
      }
    }
    this.subPartsEmitted = 0;
    // alloc_bytes@14396
    // allocF64@57
    var _ = 0;
    while (this.materials.length > _) {
      _++;
      // push@166
    }
    this.materialsEmitted = allocF64(alloc_bytes(0), 0);
    // begin@6322
    return this.begin(emitCountTip);
  }

  function initSubMeshResources(_: Int) {
    if (this.cpuInstancesInfos == null) {
      var instanceInfosByteSize = 4;
      // alloc@350
      this.cpuInstancesInfos = alloc(emitCountTip * instanceInfosByteSize);
    }
  }

  function emitSubMesh(_: Int) {
    // getSubMesh@6330
    var subMesh = this.getSubMesh(subMeshIndex);
    var instanceInfosByteSize = 4;
    var minInstanceInfosSize = this.instanceCount + 1 * instanceInfosByteSize;
    if (minInstanceInfosSize > this.cpuInstancesInfos.length) {
      // alloc@350
      var next = alloc(this.cpuInstancesInfos.length * 3 / 2);
      // blit@353
      blit(next, 0, this.cpuInstancesInfos, 0, this.cpuInstancesInfos.length);
      this.cpuInstancesInfos = next;
    }
    this.subPartsEmitted = this.subPartsEmitted + subMesh.subParts.length;
    while (subMesh.subParts.length > 0) {
      if (subMesh.subParts.length <= 0) {
        var subPart = null;
      }
      subPart = subMesh.subParts.array[0];
      0++;
      if (this.materialsEmitted.length <= subPart.matIndex) {
        // __expand@196
        this.materialsEmitted.__expand(subPart.matIndex);
      }
      this.materialsEmitted.bytes[subPart.matIndex << 3] = this.materialsEmitted.bytes[subPart.matIndex << 3] + 1;
    }
    // setInt32@363
    this.cpuInstancesInfos.setInt32(this.instanceCount << 2, subMeshIndex);
  }

  function flushSubMeshResources() {
    var alloc = get();
    var upload = this.needUpload;
    var instancesInfosElementCount = this.instanceCount;
    if (this.gpuInstancesInfos != null) {
      if (this.gpuInstancesInfos.vbuf != null) {
      }
    }
    if (instancesInfosElementCount > this.gpuInstancesInfos.vertices) {
      if (this.gpuInstancesInfos != null) {
        alloc.<field1>(this.gpuInstancesInfos);
      }
      this.gpuInstancesInfos = alloc.<field0>(instancesInfosElementCount, h3d.scene.$GPUMeshBatch.INSTANCES_INFOS_FMT, 3);
      upload = true;
    }
    if (upload) {
      // uploadBytes@2693
      uploadBytes(this.gpuInstancesInfos, this.cpuInstancesInfos, 0, instancesInfosElementCount, null);
    }
    if (this.subMeshesInfos == null) {
      // allocFloats@4510
      var tmpSubMeshesInfos = alloc.allocFloats(4 * this.primitiveSubMeshes.length);
      var pos = 0;
      var subPartsCount = 0;
      var subPartsStart = 0;
      while (this.primitiveSubMeshes.length > 0) {
        if (this.primitiveSubMeshes.length <= 0) {
          var subMesh = null;
        }
        subMesh = this.primitiveSubMeshes.array[0];
        0++;
        reg19++;
        if (subMesh.bounds.xMin <= subMesh.bounds.xMax) {
          if (subMesh.bounds.yMin <= subMesh.bounds.yMax) {
          }
        }
        // math_sqrt@15808
        // math_sqrt@15808
        if (tmpSubMeshesInfos.length <= pos) {
          // __expand@230
          tmpSubMeshesInfos.__expand(pos);
        }
        tmpSubMeshesInfos.bytes[pos << 2] = math_sqrt(subMesh.bounds.xMax - subMesh.bounds.xMin * subMesh.bounds.xMax - subMesh.bounds.xMin + subMesh.bounds.yMax - subMesh.bounds.yMin * subMesh.bounds.yMax - subMesh.bounds.yMin + subMesh.bounds.zMax - subMesh.bounds.zMin * subMesh.bounds.zMax - subMesh.bounds.zMin) * 0.5 + math_sqrt(subMesh.bounds.xMin + subMesh.bounds.xMax * 0.5 * subMesh.bounds.xMin + subMesh.bounds.xMax * 0.5 + subMesh.bounds.yMin + subMesh.bounds.yMax * 0.5 * subMesh.bounds.yMin + subMesh.bounds.yMax * 0.5 + subMesh.bounds.zMin + subMesh.bounds.zMax * 0.5 * subMesh.bounds.zMin + subMesh.bounds.zMax * 0.5);
        reg19++;
        if (tmpSubMeshesInfos.length <= reg19) {
          // __expand@230
          tmpSubMeshesInfos.__expand(reg19);
        }
        tmpSubMeshesInfos.bytes[reg19 << 2] = subMesh.lodCount;
        reg19++;
        if (tmpSubMeshesInfos.length <= reg19) {
          // __expand@230
          tmpSubMeshesInfos.__expand(reg19);
        }
        tmpSubMeshesInfos.bytes[reg19 << 2] = subPartsStart;
        reg19++;
        if (tmpSubMeshesInfos.length <= reg19) {
          // __expand@230
          tmpSubMeshesInfos.__expand(reg19);
        }
        tmpSubMeshesInfos.bytes[reg19 << 2] = subMesh.subParts.length;
        subPartsCount = subPartsCount + subMesh.subParts.length;
        subPartsStart = subPartsStart + subMesh.subParts.length * subMesh.lodCount;
      }
      // ofFloats@4503
      this.subMeshesInfos = alloc.ofFloats(tmpSubMeshesInfos, get_VEC4_DATA(), 4);
      // disposeFloats@4511
      alloc.disposeFloats(tmpSubMeshesInfos);
      pos = 0;
      // allocFloats@4510
      var tmpSubPartsInfos = alloc.allocFloats(4 * subPartsCount);
      while (this.primitiveSubMeshes.length > 0) {
        if (this.primitiveSubMeshes.length <= 0) {
          subMesh = null;
        }
        subMesh = this.primitiveSubMeshes.array[0];
        0++;
        var lodCount = subMesh.lodCount;
        var lodConfig = subMesh.lodConfig;
        if (lodConfig.length > lodCount - 1) {
          var lodConfigHasCulling = true;
        }
        lodConfigHasCulling = false;
        if (lodConfigHasCulling) {
          if (lodConfig.length <= lodConfig.length - 1) {
            var minScreenRatioCulling = 0;
          }
          minScreenRatioCulling = lodConfig.bytes[lodConfig.length - 1 << 3];
        }
        minScreenRatioCulling = 0;
        while (subMesh.subParts.length > 0) {
          if (subMesh.subParts.length <= 0) {
            var subPart = null;
          }
          subPart = subMesh.subParts.array[0];
          0++;
          reg41++;
          if (tmpSubPartsInfos.length <= pos) {
            // __expand@230
            tmpSubPartsInfos.__expand(pos);
          }
          tmpSubPartsInfos.bytes[pos << 2] = subPart.indexCount;
          reg41++;
          if (tmpSubPartsInfos.length <= reg41) {
            // __expand@230
            tmpSubPartsInfos.__expand(reg41);
          }
          tmpSubPartsInfos.bytes[reg41 << 2] = subPart.indexStart;
          reg41++;
          if (lodConfig.length > 0) {
            if (lodConfig.length <= 0) {
            }
          }
          if (tmpSubPartsInfos.length <= reg41) {
            // __expand@230
            tmpSubPartsInfos.__expand(reg41);
          }
          tmpSubPartsInfos.bytes[reg41 << 2] = 0;
          reg41++;
          if (tmpSubPartsInfos.length <= reg41) {
            // __expand@230
            tmpSubPartsInfos.__expand(reg41);
          }
          tmpSubPartsInfos.bytes[reg41 << 2] = subPart.matIndex;
          while (lodCount > 1) {
            var i = 1;
            i++;
            reg46++;
            if (subPart.lodIndexCount.length <= i - 1) {
            }
            if (tmpSubPartsInfos.length <= reg41) {
              // __expand@230
              tmpSubPartsInfos.__expand(reg41);
            }
            tmpSubPartsInfos.bytes[reg41 << 2] = subPart.lodIndexCount.bytes[0 << 2];
            reg46++;
            if (subPart.lodIndexStart.length <= i - 1) {
            }
            if (tmpSubPartsInfos.length <= reg46) {
              // __expand@230
              tmpSubPartsInfos.__expand(reg46);
            }
            tmpSubPartsInfos.bytes[reg46 << 2] = subPart.lodIndexStart.bytes[0 << 2];
            reg46++;
            if (lodConfig.length > i) {
              if (lodConfig.length <= i) {
              }
            }
            if (tmpSubPartsInfos.length <= reg46) {
              // __expand@230
              tmpSubPartsInfos.__expand(reg46);
            }
            tmpSubPartsInfos.bytes[reg46 << 2] = 0;
            reg46++;
            if (tmpSubPartsInfos.length <= reg46) {
              // __expand@230
              tmpSubPartsInfos.__expand(reg46);
            }
            tmpSubPartsInfos.bytes[reg46 << 2] = subPart.matIndex;
          }
          if (tmpSubPartsInfos.length <= reg46 - 2) {
            // __expand@230
            tmpSubPartsInfos.__expand(reg46 - 2);
          }
          tmpSubPartsInfos.bytes[reg46 - 2 << 2] = minScreenRatioCulling;
        }
      }
      // ofFloats@4503
      this.subPartsInfos = alloc.ofFloats(tmpSubPartsInfos, get_VEC4_DATA(), 4);
      // disposeFloats@4511
      alloc.disposeFloats(tmpSubPartsInfos);
    }
  }

  function flush() {
    var alloc = get();
    var materialCount = this.materials.length;
    // hasSubMeshes@6319
    if (!this.hasSubMeshes()) {
      // getPrimitive@6313
      var prim = this.getPrimitive();
      if (this.gpuLodEnabled) {
        // getLodCount@19007
        var lodCount = this.getLodCount();
        // allocFloats@4510
        var tmpSubPartsInfos = alloc.allocFloats(4 * materialCount * lodCount);
        // check@14
        var hmd = if (h3d.prim.$HMDModel.check(prim)) {
          prim;
        } else {
          null;
        };
        // getLodConfig@4704
        var lodConfig = hmd.getLodConfig();
        var lodConfigHasCulling = if (lodConfig.length > lodCount - 1) {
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
        var pos = 0;
        while (materialCount > 0) {
          var matIndex = 0;
          matIndex++;
          while (lodCount > 0) {
            var lodIndex = 0;
            lodIndex++;
            reg22++;
            // getMaterialIndexCount@4693
            if (tmpSubPartsInfos.length <= pos) {
              // __expand@230
              tmpSubPartsInfos.__expand(pos);
            }
            tmpSubPartsInfos.bytes[pos << 2] = hmd.getMaterialIndexCount(matIndex, lodIndex);
            reg22++;
            // getMaterialIndexStart@4692
            if (tmpSubPartsInfos.length <= reg22) {
              // __expand@230
              tmpSubPartsInfos.__expand(reg22);
            }
            tmpSubPartsInfos.bytes[reg22 << 2] = hmd.getMaterialIndexStart(matIndex, reg24);
            reg22++;
            if (lodConfig.length > reg27) {
              if (lodConfig.length <= reg27) {
              }
            }
            if (tmpSubPartsInfos.length <= reg22) {
              // __expand@230
              tmpSubPartsInfos.__expand(reg22);
            }
            tmpSubPartsInfos.bytes[reg22 << 2] = 0;
            reg22++;
            if (tmpSubPartsInfos.length <= reg22) {
              // __expand@230
              tmpSubPartsInfos.__expand(reg22);
            }
            tmpSubPartsInfos.bytes[reg22 << 2] = matIndex;
          }
          if (tmpSubPartsInfos.length <= reg22 - 2) {
            // __expand@230
            tmpSubPartsInfos.__expand(reg22 - 2);
          }
          tmpSubPartsInfos.bytes[reg22 - 2 << 2] = minScreenRatioCulling;
        }
        // ofFloats@4503
        this.subPartsInfos = alloc.ofFloats(tmpSubPartsInfos, get_VEC4_DATA(), 4);
        // disposeFloats@4511
        alloc.disposeFloats(tmpSubPartsInfos);
      } else {
        // allocFloats@4510
        tmpSubPartsInfos = alloc.allocFloats(4 * reg15);
        pos = 0;
        while (this.materials.length > 0) {
          var i = 0;
          i++;
          reg19++;
          if (tmpSubPartsInfos.length <= pos) {
            // __expand@230
            tmpSubPartsInfos.__expand(pos);
          }
          tmpSubPartsInfos.bytes[pos << 2] = prim.<field9>(i, null);
          reg19++;
          if (tmpSubPartsInfos.length <= reg19) {
            // __expand@230
            tmpSubPartsInfos.__expand(reg19);
          }
          tmpSubPartsInfos.bytes[reg19 << 2] = prim.<field8>(i, null);
          reg19++;
          if (tmpSubPartsInfos.length <= reg19) {
            // __expand@230
            tmpSubPartsInfos.__expand(reg19);
          }
          tmpSubPartsInfos.bytes[reg19 << 2] = 0;
          reg19++;
          if (tmpSubPartsInfos.length <= reg19) {
            // __expand@230
            tmpSubPartsInfos.__expand(reg19);
          }
          tmpSubPartsInfos.bytes[reg19 << 2] = i;
        }
        // ofFloats@4503
        this.subPartsInfos = alloc.ofFloats(tmpSubPartsInfos, get_VEC4_DATA(), 4);
        // disposeFloats@4511
        alloc.disposeFloats(tmpSubPartsInfos);
      }
    }
    // flush@6334
    this.flush();
    if (this.computePass == null) {
      // hasSubMeshes@6319
      if (this.hasSubMeshes()) {
      }
      var computeShader = new h3d.shader.InstanceIndirect@23496();
      this.computePass = new h3d.mat.Pass@687("batchUpdate", null, null);
      // addShader@3472
      // addComputeShaders@19014
      this.addComputeShaders(this.computePass);
    } else {
      // getShader@3478
      computeShader = this.computePass.getShader(h3d.shader.$InstanceIndirectBase);
    }
    computeShader.constModified = true;
    computeShader.ENABLE_LOD__ = this.gpuLodEnabled;
    computeShader.constModified = true;
    computeShader.ENABLE_CULLING__ = this.gpuCullingEnabled;
    computeShader.constModified = true;
    computeShader.ENABLE_DISTANCE_CLIPPING__ = false;
    computeShader.maxDistance__ = this.maxDistance;
    computeShader.subPartsInfos__ = this.subPartsInfos;
    computeShader.instanceCount__ = this.instanceCount;
    // hasSubMeshes@6319
    if (this.hasSubMeshes()) {
      var commandCountNeeded = this.subPartsEmitted;
      computeShader = computeShader;
      computeShader.constModified = true;
      computeShader.MATERIAL_COUNT__ = reg15;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = new h3d.Vector4Impl@323(0, 0, 0, 1);
      while (reg15 > 1) {
        i = 1;
        i++;
        if (this.materialsEmitted.length <= i - 1) {
        }
      }
    } else {
      commandCountNeeded = reg18 * this.instanceCount;
      computeShader = computeShader;
      if (prim.buffers().xMin <= prim.buffers().xMax) {
        if (prim.buffers().yMin <= prim.buffers().yMax) {
        }
      }
    }
    alloc = get();
    commandCountNeeded--;
    commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 >> 4 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 >> 4 >> 8 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 >> 4 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 >> 4 >> 8 >> 16++;
    if (this.commandBuffer == null) {
      this.commandBuffer = alloc.<field0>(commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 >> 4 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 >> 4 >> 8 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 >> 4 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 >> 4 >> 8 >> 16, h3d.scene.$GPUMeshBatch.INDIRECT_DRAW_ARGUMENTS_FMT, 3);
      this.gpuCounter = new h3d.GPUCounter@11723(reg18);
    } else {
      if (commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 >> 4 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 >> 4 >> 8 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 >> 4 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 >> 4 >> 8 >> 16 > this.commandBuffer.vertices) {
        alloc.<field1>(this.commandBuffer);
        this.commandBuffer = alloc.<field0>(commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 >> 4 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 >> 4 >> 8 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 >> 4 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 || commandCountNeeded || commandCountNeeded >> 1 || commandCountNeeded || commandCountNeeded >> 1 >> 2 >> 4 >> 8 >> 16, h3d.scene.$GPUMeshBatch.INDIRECT_DRAW_ARGUMENTS_FMT, 3);
      }
    }
  }

  function addComputeShaders(_: h3d.mat.Pass) {}

  function emit(_: h3d.scene.RenderContext) {
    if (this.instanceCount != 0) {
    }
    if (this.cullingCollider != null) {
      if (!this.cullingCollider.<field2>(ctx.camera.frustum, null)) {
        return;
      }
    }
    // emit@6338
    this.emit(ctx);
    if (!this.manualDispatch) {
      // dispatch@19016
      this.dispatch(ctx);
    }
  }

  function dispatch(_: h3d.scene.RenderContext) {
    if (this.commandBuffer != null) {
      // getShader@3478
      var computeShader = this.computePass.getShader(h3d.shader.$InstanceIndirectBase);
      if (this.gpuCullingEnabled) {
        // getCameraFrustumBuffer@4039
        computeShader.frustum__ = ctx.getCameraFrustumBuffer();
      }
      computeShader.meshLodScale__ = ctx.meshLodScale;
      if (this.dataPasses.buffers.length <= 0) {
      }
      computeShader.constModified = true;
      computeShader.instanceData__ = this.dataPasses.buffers.array[0];
      computeShader.commandBuffer__ = this.commandBuffer;
      // reset@5944
      this.gpuCounter.reset();
      computeShader.countBuffer__ = this.gpuCounter.buffer;
      computeShader.constModified = true;
      computeShader.ENABLE_COUNT_BUFFER__ = true;
      // computeList@4035
      ctx.computeList(this.computePass.shaders);
      // math_ceil@621
      // computeDispatch@4037
      computeDispatch(ctx, null, math_ceil(this.instanceCount / 64), null, null, null);
    }
  }

  function emitPass(p: h3d.scene.RenderContext, _: h3d.scene.BatchData) {
    // emitPass@4033
    ctx.emitPass(p.pass, this).index = p.matIndex << 16;
  }

  function setPassCommand(bufferIndex: h3d.scene.BatchData, _: Int) {
    // setPassCommand@6341
    this.setPassCommand(p, bufferIndex);
    if (this.commandBuffer != null) {
      this.instanced.commands.data = this.commandBuffer.vbuf;
      this.instanced.commands.countBuffer = this.gpuCounter.buffer.vbuf;
      this.instanced.commands.offset = p.matIndex * this.instanceCount;
      this.instanced.commands.countOffset = p.matIndex;
    }
  }

  function isCountBufferAllowed(): Bool {
    return true;
  }

  function cleanPasses() {
    if (this.instanced.commands != null) {
      this.instanced.commands.data = null;
    }
    // cleanPasses@6346
    this.cleanPasses();
    var alloc = get();
    if (this.subPartsInfos != null) {
      alloc.<field1>(this.subPartsInfos);
      this.subPartsInfos = null;
    }
    if (this.subMeshesInfos != null) {
      alloc.<field1>(this.subMeshesInfos);
      this.subMeshesInfos = null;
    }
    if (this.gpuInstancesInfos != null) {
      alloc.<field1>(this.gpuInstancesInfos);
      this.gpuInstancesInfos = null;
    }
    this.cpuInstancesInfos = null;
    if (this.commandBuffer != null) {
      alloc.<field1>(this.commandBuffer);
    }
    if (this.gpuCounter != null) {
      // dispose@5940
      this.gpuCounter.dispose();
    }
  }
}

