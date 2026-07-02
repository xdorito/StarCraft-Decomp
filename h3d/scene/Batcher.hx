// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.BatchGroup {
  var batcher: h3d.scene.Batcher;
  var groupID: Int;

  static function __constructor__(b: h3d.scene.BatchGroup, groupID: h3d.scene.Batcher, _: Int) {
    this.batcher = b;
    this.groupID = groupID;
  }

  function emitInstance(worldPosition: h3d.scene.ObjectInstance, syncID: h3d.MatrixImpl, _: other) {
    syncID = if (syncID == null) {
      0;
    } else {
      syncID;
    };
    this.batcher.name(obj, worldPosition, syncID, this.groupID);
  }

  function remove() {
    if (this.batcher != null) {
      // removeGroup@5835
      this.batcher.removeGroup(this);
      this.batcher = null;
    }
  }
}

class h3d.scene.Batcher extends h3d.scene.Object {
  var shadowMaxDistance: Float;
  var shadowCameraFrustumCulling: Bool;
  var shadowCullingOffset: Float;
  var hzbCulling: Bool;
  var isRelative: Bool;
  var batchFlags: Int;
  var syncShader: other;
  var followShader: h3d.scene._Batcher.FollowShader;
  var highestGroupID: Int;
  var freeGroupIDs: hl.types.ArrayBytes_Int;
  var groups: hl.types.ArrayObj;
  var batches: hl.types.ArrayObj;
  var primToBatch: haxe.ds.ObjectMap;
  var library: h3d.scene.BatchLibrary;
  var shouldDisposeLibrary: Bool;
  var renderer: h3d.scene.Renderer;
  var tmpMat: h3d.MatrixImpl;

  static function __constructor__(parent: h3d.scene.Batcher, renderer: h3d.scene.Object, library: h3d.scene.Renderer, batchFlags: h3d.scene.BatchLibrary, _: other) {
    this.tmpMat = new h3d.MatrixImpl@649();
    this.shouldDisposeLibrary = false;
    this.primToBatch = new haxe.ds.ObjectMap@347();
    // alloc_array@333
    // <none>@334
    this.batches = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.groups = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocI32@53
    this.freeGroupIDs = allocI32(alloc_bytes(0), 0);
    this.highestGroupID = 1;
    this.batchFlags = 0;
    this.isRelative = false;
    this.hzbCulling = false;
    this.shadowCullingOffset = 100;
    this.shadowCameraFrustumCulling = false;
    this.shadowMaxDistance = -1;
    if (!h3d.$Engine.CURRENT.driver.shaderCache([unknown enum variant])) {
      // thrown@23
      throw thrown("h3d.scene.Batcher requires Bindless support.")
    }
    // __constructor__@3962
    __constructor__(this, parent);
    if (batchFlags != null) {
      this.batchFlags = batchFlags;
    }
    if (library == null) {
    }
    this.shouldDisposeLibrary = false;
    if (this.shouldDisposeLibrary) {
    }
    this.library = library;
    this.renderer = renderer;
    this.flags = this.flags || 1024;
  }

  function hasSyncIDs(): Bool {
    if (this.syncShader != null) {
    }
    if (this.syncShader.hasSyncIDs()) {
    }
    return false;
  }

  function addShader(_: hxsl.Shader) {
    while (this.batches.length > 0) {
      if (this.batches.length <= 0) {
        var b = null;
      }
      b = this.batches.array[0];
      0++;
      while (b.passes.length > 0) {
        if (b.passes.length <= 0) {
          var p = null;
        }
        p = b.passes.array[0];
        0++;
        // removeShader@3476
        // addShader@3472
      }
    }
  }

  function getBatchID(_: h3d.prim.HMDModel): other {
    // get_data@4685
    var format = hmd.get_data().vertexFormat;
    // getPrimitive@5843
    var prim = this.library.getPrimitive(format);
    // get@2568
    var batchID = this.primToBatch.get(prim);
    if (batchID != null) {
      return batchID;
    }
    batchID = this.batches.length;
    // push@64
    // set@2567
    this.primToBatch.set(prim, batchID);
    return batchID;
  }

  function addInstance(recChildren: h3d.scene.Object, _: other): h3d.scene.ObjectInstance {
    recChildren = if (recChildren == null) {
      true;
    } else {
      recChildren;
    };
    // alloc_array@333
    // <none>@334
    var meshes = <none>(alloc_array([missing expr], 0));
    // getInvPos@3902
    var invPos = obj.getInvPos();
    if (recChildren) {
      // getMeshes@3905
      while (obj.getMeshes(null).length > 0) {
        if (obj.getMeshes(null).length <= 0) {
          var m = null;
        }
        m = obj.getMeshes(null).array[0];
        0++;
        // check@14
        if (h3d.prim.$HMDModel.check(m.primitive)) {
        }
        if (null != null) {
          // getBatchID@5832
          if (this.batches.length <= this.getBatchID(null)) {
          }
          // addModel@5864
          // alloc_array@333
          // <none>@334
          while (m.name().length > 0) {
            if (m.name().length <= 0) {
            }
            0++;
            // addMaterial@5866
            // push@64
          }
          // getAbsPos@3919
          // multiply@4170
          new h3d.MatrixImpl@649().multiply(m.getAbsPos(), invPos);
        }
      }
    } else {
      m = if (h3d.prim.$HMDModel.check(m.primitive)) {
        obj;
      } else {
        null;
      };
      if (m != null) {
        if (h3d.prim.$HMDModel.check(m.primitive)) {
        }
        if (null != null) {
          if (reg4.batches.length <= this.getBatchID(null)) {
          }
          while (m.name().length > 0) {
            if (m.name().length <= 0) {
            }
            0++;
          }
        }
      }
    }
    return new h3d.scene.ObjectInstance@14834(meshes);
  }

  function createGroup(): h3d.scene.BatchGroup {
    var groupID = if (this.freeGroupIDs.length > 0) {
      // pop@301
      this.freeGroupIDs.pop();
    } else {
      reg4++;
      this.highestGroupID = reg4;
      this.highestGroupID;
    };
    var group = new h3d.scene.BatchGroup@1189(this, groupID);
    // push@64
    return group;
  }

  function removeGroup(_: h3d.scene.BatchGroup) {
    var groupID = group.groupID;
    // remove@74
    // push@302
    while (this.batches.length > 0) {
      if (this.batches.length <= 0) {
        var b = null;
      }
      b = this.batches.array[0];
      0++;
      // disposeGroup@5869
      b.disposeGroup(groupID);
    }
  }

  function emitInstance(worldPosition: h3d.scene.ObjectInstance, syncID: h3d.MatrixImpl, groupID: other, _: other) {
    syncID = if (syncID == null) {
      0;
    } else {
      syncID;
    };
    groupID = if (groupID == null) {
      0;
    } else {
      groupID;
    };
    while (instance.meshes.length > 0) {
      if (instance.meshes.length <= 0) {
        var mesh = null;
      }
      mesh = instance.meshes.array[0];
      0++;
      if (this.batches.length <= mesh.batchID) {
        var batch = null;
      }
      batch = this.batches.array[mesh.batchID];
      // multiply3x4@4168
      this.tmpMat.multiply3x4(mesh.relPos, worldPosition);
      // emitMesh@5867
      emitMesh(batch, mesh, this.tmpMat, syncID, groupID);
    }
  }

  function syncGPU(_: h3d.scene.RenderContext) {
    if (this.batchFlags && 1 == 0) {
      // thrown@23
      throw thrown("Can't call syncGPU without flag ManualEmitGPU")
    }
    while (this.batches.length > 0) {
      if (this.batches.length <= 0) {
        var b = null;
      }
      b = this.batches.array[0];
      0++;
      // syncGPU@5870
      b.syncGPU(ctx);
    }
    // memoryBarrier@4036
    ctx.memoryBarrier();
  }

  function emitGPU(_: h3d.scene.RenderContext) {
    if (this.batchFlags && 1 == 0) {
      // thrown@23
      throw thrown("Can't call emitGPU without flag ManualEmitGPU")
    }
    while (this.batches.length > 0) {
      if (this.batches.length <= 0) {
        var b = null;
      }
      b = this.batches.array[0];
      0++;
      // emitGPU@5871
      b.emitGPU(ctx);
    }
    // memoryBarrier@4036
    ctx.memoryBarrier();
  }

  function emit(_: h3d.scene.RenderContext) {
    var maxInstanceCount = 0;
    while (this.batches.length > 0) {
      if (this.batches.length <= 0) {
        var b = null;
      }
      b = this.batches.array[0];
      0++;
      // uploadPrimitive@5868
      b.uploadPrimitive(ctx);
      if (b.totalInstanceCount == 0) {
        continue;
      }
      if (maxInstanceCount <= b.totalInstanceCount) {
        maxInstanceCount = b.totalInstanceCount;
      }
    }
    if (maxInstanceCount == 0) {
      return;
    }
    if (this.isRelative) {
      if (this.followShader == null) {
        this.followShader = new h3d.scene._Batcher.FollowShader@1195();
        this.followShader.followMatrix__ = new h3d.MatrixImpl@649();
        this.followShader.prevFollowMatrix__ = new h3d.MatrixImpl@649();
      }
      // getAbsPos@3919
      var absPos = this.getAbsPos();
      // load@4183
      this.followShader.followMatrix__.load(absPos);
      if (this.prevAbsPos != null) {
      }
      // load@4183
      this.followShader.prevFollowMatrix__.load(absPos);
    }
    var doDispatch = if (this.batchFlags && 1 == 0) {
      true;
    } else {
      false;
    };
    while (this.batches.length > 0) {
      if (this.batches.length <= 0) {
        b = null;
      }
      b = this.batches.array[0];
      var batchID = 0;
      batchID++;
      // emit@5872
      b.emit(ctx, batchID, doDispatch);
    }
    if (doDispatch) {
      // memoryBarrier@4036
      ctx.memoryBarrier();
    }
  }

  function draw(_: h3d.scene.RenderContext) {
    if (this.batches.length <= ctx.drawPass.index && 65535) {
    }
    // draw@5873
    this.batches.array[ctx.drawPass.index && 65535].draw(ctx);
  }

  function dump(_: <none>) {
    if (path == null) {
    }
    var sb = new StringBuf@3665();
    // alloc_array@333
    // <none>@334
    var primLines = <none>(alloc_array([missing expr], 0));
    var primitives = this.library.primitives;
    while (primitives.length > 0) {
      if (primitives.length <= 0) {
        var p = null;
      }
      p = primitives.array[0];
      var i = 0;
      i++;
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // toString@2706
      // __add__@21
      // __add__@21
      var format = "	" + i + ") " + p.vertexFormat.toString() + "
";
      // alloc_array@333
      // <none>@334
      var hmds = <none>(alloc_array([missing expr], 0));
      while (p.models.length > 0) {
        if (p.models.length <= 0) {
          var m = null;
        }
        m = p.models.array[0];
        0++;
        // __add__@21
        // __add__@21
        // getObjectName@4711
        // __add__@21
        // __add__@21
        // push@64
      }
      // push@64
    }
    // add@377
    sb.add("Primitives:
");
    while (primLines.length > 0) {
      if (primLines.length <= 0) {
        var l = null;
      }
      l = primLines.array[0];
      0++;
      // add@377
      sb.add(l.format);
      while (l.hmds.length > 0) {
        if (l.hmds.length <= 0) {
          var hmd = null;
        }
        hmd = l.hmds.array[0];
        0++;
        // add@377
        sb.add(hmd);
      }
    }
    // alloc_array@333
    // <none>@334
    var lines = <none>(alloc_array([missing expr], 0));
    while (this.batches.length > 0) {
      if (this.batches.length <= 0) {
        var b = null;
      }
      b = this.batches.array[0];
      0++;
      // indexOf@75
      var primId = reg12.indexOf(b.primitive, null);
      while (b.passes.length > 0) {
        if (b.passes.length <= 0) {
          var bp = null;
        }
        bp = b.passes.array[0];
        0++;
        // alloc_array@333
        // <none>@334
        while (bp.shaders.length > 0) {
          if (bp.shaders.length <= 0) {
            var s = null;
          }
          s = bp.shaders.array[0];
          0++;
          // getClass@15771
          // getClassName@15770
          // split@7
          // pop@63
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // push@64
        }
        // join@61
        var shaderNames = <none>(alloc_array([missing expr], 0)).join("+");
        // push@64
      }
    }
    // closure : <none>@30455
    if ((a: other, b: other) -> {
      return b.count - a.count;
    } == null) {
    } else {
      // closure : <none>@30456
    }
    // sort@68
    lines.sort((a: other, b: other) -> {
      return b.count - a.count;
    }.<none>);
    // add@377
    sb.add("
COUNT	PASS	PRIMITIVE	SHADERS
");
    while (lines.length > 0) {
      if (lines.length <= 0) {
        l = null;
      }
      l = lines.array[0];
      0++;
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // add@377
      sb.add("" + l.count + "	" + l.pass + "	" + l.prim + "	" + l.shaders + "
");
    }
    // toString@380
    // saveContent@15991
    saveContent("batcher_dump.txt", sb.toString());
  }

  function onRemove() {
    while (this.batches.length > 0) {
      if (this.batches.length <= 0) {
        var b = null;
      }
      b = this.batches.array[0];
      0++;
      // dispose@5874
      b.dispose();
    }
    if (this.shouldDisposeLibrary) {
      // dispose@5845
      this.library.dispose();
    }
    // resize@83
    this.groups.resize(0);
    // resize@83
    this.batches.resize(0);
    // resize@321
    this.freeGroupIDs.resize(0);
    // clear@2576
    this.primToBatch.clear();
    this.highestGroupID = 1;
  }
}

class h3d.scene.BatchLibrary {
  var primitives: hl.types.ArrayObj;
  var instancesOffset: h3d.Buffer;
  var maxUploadSize: Int;
  var isDynamic: Bool;
  static var BATCH_START_FMT: hxd.BufferFormat;

  static function __constructor__(isDynamic: h3d.scene.BatchLibrary, maxUploadSize: other, _: other) {
    isDynamic = if (isDynamic == null) {
      true;
    } else {
      isDynamic;
    };
    maxUploadSize = if (maxUploadSize == null) {
      -1;
    } else {
      maxUploadSize;
    };
    this.isDynamic = true;
    // alloc_array@333
    // <none>@334
    this.primitives = <none>(alloc_array([missing expr], 0));
    this.maxUploadSize = maxUploadSize;
    this.isDynamic = isDynamic;
  }

  function getPrimitive(_: hxd.BufferFormat): h3d.prim.BatchPrimitive {
    while (this.primitives.length > 0) {
      if (this.primitives.length <= 0) {
        var p = null;
      }
      p = this.primitives.array[0];
      0++;
      if (p.vertexFormat == format) {
        return p;
      }
    }
    p = new h3d.prim.BatchPrimitive@23165(format, this.isDynamic, this.maxUploadSize);
    // push@64
    return p;
  }

  function addModel(_: h3d.prim.HMDModel) {
    // get_data@4685
    // getPrimitive@5843
    var prim = this.getPrimitive(m.get_data().vertexFormat);
    // addModel@5847
  }

  function dispose() {
    while (this.primitives.length > 0) {
      if (this.primitives.length <= 0) {
        var p = null;
      }
      p = this.primitives.array[0];
      0++;
      // dispose@5854
      p.dispose();
    }
    // resize@83
    this.primitives.resize(0);
    if (this.instancesOffset != null) {
      // dispose@2691
      this.instancesOffset.dispose();
    }
  }

  function checkOffsetBuffer(_: Int) {
    if (this.instancesOffset != null) {
      if (instanceCount <= this.instancesOffset.vertices) {
      }
    }
    if (this.instancesOffset.vbuf == null) {
      if (this.instancesOffset != null) {
        // dispose@2691
        this.instancesOffset.dispose();
        while (this.primitives.length > 0) {
          if (this.primitives.length <= 0) {
            var p = null;
          }
          p = this.primitives.array[0];
          0++;
          // removeBuffer@4680
          p.removeBuffer(this.instancesOffset);
        }
      }
      // alloc@350
      var tmp = alloc(4 * instanceCount);
      while (instanceCount > 0) {
        var i = 0;
        i++;
        // setFloat@360
        tmp.setFloat(i << 2, i);
      }
      this.instancesOffset = new h3d.Buffer@307(reg5, h3d.scene.$BatchLibrary.BATCH_START_FMT, null);
      // uploadBytes@2693
      uploadBytes(this.instancesOffset, tmp, 0, reg5, null);
      while (this.primitives.length > 0) {
        if (this.primitives.length <= 0) {
          p = null;
        }
        p = this.primitives.array[0];
        0++;
        // addBuffer@4681
        p.addBuffer(this.instancesOffset);
      }
    }
  }
}

class h3d.scene.$BatchLibrary extends hl.Class {
  var BATCH_START_FMT: hxd.BufferFormat;

  dynamic function __constructor__(maxUploadSize: other, _: other) {
    isDynamic = if (isDynamic == null) {
      true;
    } else {
      isDynamic;
    };
    maxUploadSize = if (maxUploadSize == null) {
      -1;
    } else {
      maxUploadSize;
    };
    this.isDynamic = true;
    // alloc_array@333
    // <none>@334
    this.primitives = <none>(alloc_array([missing expr], 0));
    this.maxUploadSize = maxUploadSize;
    this.isDynamic = isDynamic;
  }
}

class h3d.scene._Batcher.$GroupData extends hl.Class {

  dynamic function __constructor__(_: h3d.scene._Batcher.Batch) {
    this.instanceCount = 0;
    this.passToEmitData = new haxe.ds.ObjectMap@347();
    this.batch = b;
  }
}

class h3d.scene._Batcher.$BatchCommandBuilder extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.hzbSize__ = new h3d.VectorImpl@664(0, 0, 0);
    this.lightOBBMax__ = new h3d.VectorImpl@664(0, 0, 0);
    this.lightOBBMin__ = new h3d.VectorImpl@664(0, 0, 0);
    this.lightMatrix__ = new h3d.MatrixImpl@649();
    this.meshLodScale__ = 1;
    this.maxDistance__ = -1;
    this.worldMatrix__ = new h3d.MatrixImpl@649();
    this.IS_RELATIVE__ = false;
    this.instanceCount__ = 0;
    this.modelViewOffset__ = 0;
    this.instanceStride__ = 0;
    this.ENABLE_HZB_CULLING__ = false;
    this.ENABLE_DIRLIGHT_OBB_CULLING__ = false;
    this.ENABLE_DISTANCE_CLIPPING__ = false;
    this.ENABLE_FRUSTUM_CULLING__ = false;
    // __constructor__@3459
    __constructor__(this);
  }
}

class h3d.scene._Batcher.$EmitData extends hl.Class {

  dynamic function __constructor__(_: h3d.scene._Batcher.BatchPass) {
    // alloc_array@333
    // <none>@334
    this.textureHandles = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.bufferHandles = <none>(alloc_array([missing expr], 0));
    this.batchPass = bp;
    // push@64
  }
}

class h3d.scene._Batcher.$BatchPass extends hl.Class {
  var emitGPU_z: h3d.VectorImpl;
  var emitGPU_lightMatrix: h3d.MatrixImpl;
  var emitGPU_bounds: h3d.col.Bounds;
  var shaderPerInstCache: haxe.ds.IntMap;
  var INDIRECT_DRAW_ARGUMENTS_FMT: hxd.BufferFormat;
  var PASS_INSTANCES_INFOS_FMT: hxd.BufferFormat;
  var modelViewID: Int;
  var modelViewInverseID: Int;
  var previousModelViewID: Int;

  dynamic function __constructor__(batch: h3d.scene.Renderer, p: h3d.scene._Batcher.Batch, sl: h3d.mat.Pass, prim: hxsl.ShaderList, _: h3d.prim.BatchPrimitive) {
    this.tmpUp = new h3d.VectorImpl@664(0, 1, 0);
    this.builderShader = new h3d.scene._Batcher.BatchCommandBuilder@23339();
    this.instancesDirty = false;
    // alloc_array@333
    // <none>@334
    this.toEmit = <none>(alloc_array([missing expr], 0));
    this.totalInstanceCount = 0;
    this.isShadowPass = false;
    this.primitive = prim;
    var output = renderer.emptyPasses(p.name);
    if (output == null) {
      // __add__@21
      // thrown@23
      throw thrown("Unknown pass " + p.name)
    }
    var shaderLinker = output.output;
    // compileShaders@3571
    var rt = shaderLinker.compileShaders(renderer.ctx.globals, sl, [unknown enum variant]);
    if (!batch.needLogicNormal) {
      // getInputFormat@3562
      // hasInput@2700
    }
    if (!rt.getInputFormat(null).hasInput("logicNormal", null)) {
    }
    batch.needLogicNormal = true;
    this.batcher = batch.batcher;
    var shaderVisited = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    var forcedPerInstance = <none>(alloc_array([missing expr], 0));
    while (sl != null) {
      var s1 = sl.s;
      var si = s1.instance;
      var name = si.shader.name;
      // exists@534
      if (shaderVisited.exists(name)) {
        continue;
      }
      // set@533
      shaderVisited.set(name, true);
      // get@2580
      var params = h3d.scene._Batcher.$BatchPass.shaderPerInstCache.get(si.id);
      if (params == null) {
        // alloc_array@333
        // <none>@334
        params = <none>(alloc_array([missing expr], 0));
        while (si.shader.vars.length > 0) {
          if (si.shader.vars.length <= 0) {
            var v = null;
          }
          v = si.shader.vars.array[0];
          0++;
          if (v.kind == [unknown enum variant]) {
            switch (v.type.constructorIndex) {
              case 1:
              case 5:
              case 10:
              case 16:
                switch (v.type.0.constructorIndex) {
                  case 1:
                }
            }
          }
          if (true) {
            continue;
          }
          // push@64
        }
        // set@2579
        h3d.scene._Batcher.$BatchPass.shaderPerInstCache.set(si.id, params);
      }
      if (params.length == 0) {
        continue;
      }
      // push@64
    }
    // reverse@65
    forcedPerInstance.reverse();
    // makeBatchShader@3580
    this.batchShader = shaderLinker.shaderCache.makeBatchShader(rt, reg30, new hxsl.BatchInstanceParams@2307(forcedPerInstance));
    this.batchShader.constModified = true;
    this.batchShader.Batch_UseStorage__ = true;
    this.batchShader.constModified = true;
    this.batchShader.Batch_HasOffset__ = true;
    this.batchShader.constBits = 3;
    // updateConstants@5965
    this.batchShader.updateConstants(null);
    // clone@3488
    this.pass = p.clone();
    // alloc_array@333
    // <none>@334
    this.shaders = <none>(alloc_array([missing expr], 0));
    while (reg30 != null) {
      // push@64
      sl = reg30.next;
    }
    // addSelfShader@3473
    // set_batchMode@3493
    // set_dynamicParameters@3490
    if (this.pass.name == "shadow") {
    }
    this.isShadowPass = false;
    var p1 = this.batchShader.params;
    while (p1 != null) {
      if (p1.perObjectGlobal != null) {
        if (p1.perObjectGlobal.gid == h3d.scene._Batcher.$BatchPass.modelViewID) {
          this.modelViewOffset = p1.pos >> 2;
          break;
        }
      }
      p1 = p1.next;
    }
  }
}

class h3d.scene._Batcher.$Batch extends hl.Class {

  dynamic function __constructor__(prim: h3d.scene.Batcher, _: h3d.prim.BatchPrimitive) {
    // alloc_array@333
    // <none>@334
    this.groups = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.passes = <none>(alloc_array([missing expr], 0));
    this.needLogicNormal = false;
    this.batcher = b;
    this.primitive = prim;
  }
}

class h3d.scene._Batcher.$FollowShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.prevFollowMatrix__ = new h3d.MatrixImpl@649();
    this.followMatrix__ = new h3d.MatrixImpl@649();
    // __constructor__@3459
    __constructor__(this);
  }
}

class h3d.scene.$Batcher extends hl.Class {

  dynamic function __constructor__(renderer: h3d.scene.Object, library: h3d.scene.Renderer, batchFlags: h3d.scene.BatchLibrary, _: other) {
    this.tmpMat = new h3d.MatrixImpl@649();
    this.shouldDisposeLibrary = false;
    this.primToBatch = new haxe.ds.ObjectMap@347();
    // alloc_array@333
    // <none>@334
    this.batches = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.groups = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocI32@53
    this.freeGroupIDs = allocI32(alloc_bytes(0), 0);
    this.highestGroupID = 1;
    this.batchFlags = 0;
    this.isRelative = false;
    this.hzbCulling = false;
    this.shadowCullingOffset = 100;
    this.shadowCameraFrustumCulling = false;
    this.shadowMaxDistance = -1;
    if (!h3d.$Engine.CURRENT.driver.shaderCache([unknown enum variant])) {
      // thrown@23
      throw thrown("h3d.scene.Batcher requires Bindless support.")
    }
    // __constructor__@3962
    __constructor__(this, parent);
    if (batchFlags != null) {
      this.batchFlags = batchFlags;
    }
    if (library == null) {
    }
    this.shouldDisposeLibrary = false;
    if (this.shouldDisposeLibrary) {
    }
    this.library = library;
    this.renderer = renderer;
    this.flags = this.flags || 1024;
  }
}

class h3d.scene.$BatchGroup extends hl.Class {

  dynamic function __constructor__(groupID: h3d.scene.Batcher, _: Int) {
    this.batcher = b;
    this.groupID = groupID;
  }
}

class h3d.scene._Batcher.$ShaderData extends hl.Class {

  dynamic function __constructor__() {}
}

class h3d.scene._Batcher.$DrawInstance extends hl.Class {

  dynamic function __constructor__(passID: h3d.scene._Batcher.ShaderData, _: Int) {
    this.shaderData = shaderData;
    this.passID = passID;
  }
}

class h3d.scene._Batcher.$MaterialInstance extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    this.draws = draws;
  }
}

class h3d.scene._Batcher.$MeshInstance extends hl.Class {

  dynamic function __constructor__(batchID: h3d.MatrixImpl, subMeshID: Int, materials: Int, _: hl.types.ArrayObj) {
    this.relPos = relPos;
    this.batchID = batchID;
    this.subMeshID = subMeshID;
    this.materials = materials;
  }
}

class h3d.scene.$ObjectInstance extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    this.meshes = meshes;
  }
}

class h3d.scene.$BaseSync extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.instanceCount__ = 0;
    this.modelViewOffset__ = 0;
    this.instanceStride__ = 0;
    // __constructor__@3459
    __constructor__(this);
  }
}

class h3d.scene._Batcher.Batch {
  var batcher: h3d.scene.Batcher;
  var primitive: h3d.prim.BatchPrimitive;
  var totalInstanceCount: Int;
  var instancesDirty: Bool;
  var needLogicNormal: Bool;
  var passes: hl.types.ArrayObj;
  var groups: hl.types.ArrayObj;

  static function __constructor__(b: h3d.scene._Batcher.Batch, prim: h3d.scene.Batcher, _: h3d.prim.BatchPrimitive) {
    // alloc_array@333
    // <none>@334
    this.groups = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.passes = <none>(alloc_array([missing expr], 0));
    this.needLogicNormal = false;
    this.batcher = b;
    this.primitive = prim;
  }

  function addModel(_: h3d.scene.Mesh): Int {
    // addModel@5847
    return this.primitive.addModel(mesh.primitive);
  }

  function findPassID(shaders: hxsl.Globals, pass: hxsl.ShaderList, _: h3d.mat.Pass): Int {
    while (this.passes.length > 0) {
      if (this.passes.length <= 0) {
      }
      reg7++;
      var i = 0;
      var bp = this.passes.array[0];
      if (pass.bits == bp.pass.bits) {
        if (pass.name == bp.pass.name) {
          if (pass.layer == bp.pass.layer) {
            var sl = shaders;
            var sIdx = 0;
            while (sl != null) {
              var s1 = sl.s;
              if (bp.shaders.length <= sIdx) {
                var s2 = null;
              }
              s2 = bp.shaders.array[sIdx];
              s1.<field5>(globals);
              s2.<field5>(globals);
              if (s1.instance.id != s2.instance.id) {
                break;
              }
              sIdx++;
              sl = sl.next;
            }
            if (sIdx == bp.shaders.length) {
              return i;
            }
          }
        }
      }
    }
    return -1;
  }

  function addMaterial(renderer: h3d.mat.Material, _: h3d.scene.Renderer): h3d.scene._Batcher.MaterialInstance {
    var globals = renderer.ctx.globals;
    // alloc_array@333
    // <none>@334
    var draws = <none>(alloc_array([missing expr], 0));
    // getPasses@4558
    while (m.getPasses().length > 0) {
      if (m.getPasses().length <= 0) {
        var p = null;
      }
      p = m.getPasses().array[0];
      0++;
      // getShadersRec@3486
      var shaders = p.getShadersRec();
      // findPassID@5865
      var passID = this.findPassID(globals, shaders, p);
      if (0 > passID) {
        passID = this.passes.length;
      }
      if (this.passes.length <= passID) {
        var bp = null;
      }
      bp = this.passes.array[passID];
      var draw = new h3d.scene._Batcher.DrawInstance@23376([missing expr], passID);
      // push@64
    }
    return new h3d.scene._Batcher.MaterialInstance@23345(draws);
  }

  function emitMesh(worldPosition: h3d.scene._Batcher.MeshInstance, syncID: h3d.MatrixImpl, groupID: Int, _: Int) {
    var group = if (this.groups.length <= groupID) {
      null;
    } else {
      this.groups.array[groupID];
    };
    if (group == null) {
      group = new h3d.scene._Batcher.GroupData@23391(this);
      if (this.groups.length <= groupID) {
        // __expand@84
        this.groups.__expand(groupID);
      }
      this.groups.array[groupID] = group;
    }
    var subMeshID = mesh.subMeshID;
    this.instancesDirty = true;
    this.totalInstanceCount++;
    this.totalInstanceCount = this.totalInstanceCount;
    // emitMesh@5875
    emitMesh(group, this.primitive, subMeshID, mesh.materials, worldPosition, syncID, groupID);
  }

  function uploadPrimitive(_: h3d.scene.RenderContext) {
    if (this.primitive.gpuSubMeshInfos != null) {
    }
    if (this.primitive.gpuSubMeshInfos.vbuf == null) {
      // alloc@5855
      this.primitive.alloc(ctx.engine);
      if (this.batcher.library.instancesOffset != null) {
        // addBuffer@4681
        this.primitive.addBuffer(this.batcher.library.instancesOffset);
      }
    }
    if (this.needLogicNormal) {
      // addLogicNormal@5848
      this.primitive.addLogicNormal();
    }
  }

  function disposeGroup(_: Int) {
    if (this.groups.length <= groupID) {
    }
    if (this.groups.array[groupID] != null) {
      // dispose@5876
      this.groups.array[groupID].dispose();
    }
  }

  function syncGPU(_: h3d.scene.RenderContext) {
    while (this.passes.length > 0) {
      if (this.passes.length <= 0) {
        var p = null;
      }
      p = this.passes.array[0];
      var i = 0;
      i++;
      if (p.totalInstanceCount == 0) {
        continue;
      }
      // syncGPU@5880
      p.syncGPU(ctx);
    }
  }

  function emitGPU(_: h3d.scene.RenderContext) {
    while (this.passes.length > 0) {
      if (this.passes.length <= 0) {
        var p = null;
      }
      p = this.passes.array[0];
      var i = 0;
      i++;
      if (p.totalInstanceCount == 0) {
        continue;
      }
      // emitGPU@5881
      p.emitGPU(ctx);
    }
  }

  function emit(batchID: h3d.scene.RenderContext, doEmitGPU: Int, _: Bool) {
    if (this.totalInstanceCount == 0) {
      return;
    }
    while (this.passes.length > 0) {
      if (this.passes.length <= 0) {
        var p = null;
      }
      p = this.passes.array[0];
      var i = 0;
      i++;
      if (p.totalInstanceCount == 0) {
        continue;
      }
      if (doEmitGPU) {
        // emitGPU@5881
        p.emitGPU(ctx);
      }
      // getShader@3478
      if (p.pass.getShader(h3d.scene._Batcher.$FollowShader) != null) {
        var hasFollowShader = true;
      }
      hasFollowShader = false;
      if (!this.batcher.isRelative) {
        if (hasFollowShader) {
          // removeShader@3476
        }
      }
      if (this.batcher.isRelative) {
        if (!hasFollowShader) {
          // addShader@3472
        }
      }
      // emitPass@4033
      ctx.emitPass(p.pass, this.batcher).index = i << 16 || batchID;
      // checkOffsetBuffer@5846
      this.batcher.library.checkOffsetBuffer(p.totalInstanceCount);
    }
  }

  function draw(_: h3d.scene.RenderContext) {
    if (this.passes.length <= ctx.drawPass.index >> 16) {
    }
    // draw@5882
    this.passes.array[ctx.drawPass.index >> 16].draw(ctx);
  }

  function dispose() {
    while (this.passes.length > 0) {
      if (this.passes.length <= 0) {
        var p = null;
      }
      p = this.passes.array[0];
      0++;
      // dispose@5883
      p.dispose();
    }
    // resize@83
    this.passes.resize(0);
    while (this.groups.length > 0) {
      if (this.groups.length <= 0) {
        var g = null;
      }
      g = this.groups.array[0];
      0++;
      if (g != null) {
        // dispose@5876
        g.dispose();
      }
    }
    // resize@83
    this.groups.resize(0);
    if (this.totalInstanceCount != 0) {
      // thrown@23
      throw thrown("Instance leak in batcher")
    }
    this.totalInstanceCount = 0;
    this.instancesDirty = false;
    this.needLogicNormal = false;
  }
}

class h3d.scene._Batcher.BatchPass {
  var primitive: h3d.prim.BatchPrimitive;
  var pass: h3d.mat.Pass;
  var batchShader: hxsl.BatchShader;
  var shaders: hl.types.ArrayObj;
  var batcher: h3d.scene.Batcher;
  var isShadowPass: Bool;
  var modelViewOffset: Int;
  var totalInstanceCount: Int;
  var toEmit: hl.types.ArrayObj;
  var instancesDirty: Bool;
  var instancesData: h3d.Buffer;
  var instancesInfos: h3d.Buffer;
  var instancesFormat: hxd.BufferFormat;
  var syncIDs: h3d.Buffer;
  var command: h3d.impl.InstanceBuffer;
  var commandBuffer: h3d.Buffer;
  var countBuffer: h3d.GPUCounter;
  var builderShader: h3d.scene._Batcher.BatchCommandBuilder;
  var bufferHandles: hl.types.ArrayObj;
  var textureHandles: hl.types.ArrayObj;
  var tmpUp: h3d.VectorImpl;
  static var emitGPU_z: h3d.VectorImpl;
  static var emitGPU_lightMatrix: h3d.MatrixImpl;
  static var emitGPU_bounds: h3d.col.Bounds;
  static var shaderPerInstCache: haxe.ds.IntMap;
  static var INDIRECT_DRAW_ARGUMENTS_FMT: hxd.BufferFormat;
  static var PASS_INSTANCES_INFOS_FMT: hxd.BufferFormat;
  static var modelViewID: Int;
  static var modelViewInverseID: Int;
  static var previousModelViewID: Int;

  static function __constructor__(renderer: h3d.scene._Batcher.BatchPass, batch: h3d.scene.Renderer, p: h3d.scene._Batcher.Batch, sl: h3d.mat.Pass, prim: hxsl.ShaderList, _: h3d.prim.BatchPrimitive) {
    this.tmpUp = new h3d.VectorImpl@664(0, 1, 0);
    this.builderShader = new h3d.scene._Batcher.BatchCommandBuilder@23339();
    this.instancesDirty = false;
    // alloc_array@333
    // <none>@334
    this.toEmit = <none>(alloc_array([missing expr], 0));
    this.totalInstanceCount = 0;
    this.isShadowPass = false;
    this.primitive = prim;
    var output = renderer.emptyPasses(p.name);
    if (output == null) {
      // __add__@21
      // thrown@23
      throw thrown("Unknown pass " + p.name)
    }
    var shaderLinker = output.output;
    // compileShaders@3571
    var rt = shaderLinker.compileShaders(renderer.ctx.globals, sl, [unknown enum variant]);
    if (!batch.needLogicNormal) {
      // getInputFormat@3562
      // hasInput@2700
    }
    if (!rt.getInputFormat(null).hasInput("logicNormal", null)) {
    }
    batch.needLogicNormal = true;
    this.batcher = batch.batcher;
    var shaderVisited = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    var forcedPerInstance = <none>(alloc_array([missing expr], 0));
    while (sl != null) {
      var s1 = sl.s;
      var si = s1.instance;
      var name = si.shader.name;
      // exists@534
      if (shaderVisited.exists(name)) {
        continue;
      }
      // set@533
      shaderVisited.set(name, true);
      // get@2580
      var params = h3d.scene._Batcher.$BatchPass.shaderPerInstCache.get(si.id);
      if (params == null) {
        // alloc_array@333
        // <none>@334
        params = <none>(alloc_array([missing expr], 0));
        while (si.shader.vars.length > 0) {
          if (si.shader.vars.length <= 0) {
            var v = null;
          }
          v = si.shader.vars.array[0];
          0++;
          if (v.kind == [unknown enum variant]) {
            switch (v.type.constructorIndex) {
              case 1:
              case 5:
              case 10:
              case 16:
                switch (v.type.0.constructorIndex) {
                  case 1:
                }
            }
          }
          if (true) {
            continue;
          }
          // push@64
        }
        // set@2579
        h3d.scene._Batcher.$BatchPass.shaderPerInstCache.set(si.id, params);
      }
      if (params.length == 0) {
        continue;
      }
      // push@64
    }
    // reverse@65
    forcedPerInstance.reverse();
    // makeBatchShader@3580
    this.batchShader = shaderLinker.shaderCache.makeBatchShader(rt, reg30, new hxsl.BatchInstanceParams@2307(forcedPerInstance));
    this.batchShader.constModified = true;
    this.batchShader.Batch_UseStorage__ = true;
    this.batchShader.constModified = true;
    this.batchShader.Batch_HasOffset__ = true;
    this.batchShader.constBits = 3;
    // updateConstants@5965
    this.batchShader.updateConstants(null);
    // clone@3488
    this.pass = p.clone();
    // alloc_array@333
    // <none>@334
    this.shaders = <none>(alloc_array([missing expr], 0));
    while (reg30 != null) {
      // push@64
      sl = reg30.next;
    }
    // addSelfShader@3473
    // set_batchMode@3493
    // set_dynamicParameters@3490
    if (this.pass.name == "shadow") {
    }
    this.isShadowPass = false;
    var p1 = this.batchShader.params;
    while (p1 != null) {
      if (p1.perObjectGlobal != null) {
        if (p1.perObjectGlobal.gid == h3d.scene._Batcher.$BatchPass.modelViewID) {
          this.modelViewOffset = p1.pos >> 2;
          break;
        }
      }
      p1 = p1.next;
    }
  }

  function getShaderData(_: hxsl.ShaderList): h3d.scene._Batcher.ShaderData {
    var sd = new h3d.scene._Batcher.ShaderData@23377();
    var p = this.batchShader.params;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var shaders = <none>(alloc_array([missing expr], 1));
    while (sl != null) {
      // push@64
      sl = sl.next;
    }
    if (this.batchShader.paramsSize * 4 > 0) {
      if (this.batchShader.paramsSize * 4 > new hl.types.ArrayBytes_hl_F32@34().length) {
        if (new hl.types.ArrayBytes_hl_F32@34().length <= this.batchShader.paramsSize * 4 - 1) {
          // __expand@230
          new hl.types.ArrayBytes_hl_F32@34().__expand(this.batchShader.paramsSize * 4 - 1);
        }
        new hl.types.ArrayBytes_hl_F32@34().bytes[this.batchShader.paramsSize * 4 - 1 << 2] = 0;
      }
    }
    var shaderData = new hl.types.ArrayBytes_hl_F32@34();
    while (p != null) {
      if (p.perObjectGlobal != null) {
        if (p.perObjectGlobal.gid != h3d.scene._Batcher.$BatchPass.modelViewID) {
          if (p.perObjectGlobal.gid != h3d.scene._Batcher.$BatchPass.modelViewInverseID) {
            if (p.perObjectGlobal.gid != h3d.scene._Batcher.$BatchPass.previousModelViewID) {
              // __add__@21
              // thrown@23
              throw thrown("Unsupported global param " + p.perObjectGlobal.path)
            }
          }
        }
        p = p.next;
        continue;
      }
      var bufLoader.pos = p.pos;
      if (shaders.length <= p.instance) {
        var curShader = null;
      }
      curShader = shaders.array[p.instance];
      switch (p.type.constructorIndex) {
        default:
          // string@388
          // __add__@21
          // thrown@23
          throw thrown("Unsupported per instance type " + string(p.type))
          reg16++;
          // i32ToFloat@22700
          if (shaderData.length <= bufLoader.pos) {
            // __expand@230
            shaderData.__expand(bufLoader.pos);
          }
          shaderData.bytes[bufLoader.pos << 2] = i32ToFloat(curShader.shader(p.index));
        case 3:
          reg16++;
          if (shaderData.length <= reg16) {
            // __expand@230
            shaderData.__expand(reg16);
          }
          shaderData.bytes[reg16 << 2] = curShader.shader(p.index);
        case 5:
          var size = p.type.0;
          switch (size) {
            case 2:
              var v = curShader.priority(p.index);
              reg26++;
              if (shaderData.length <= reg16) {
                // __expand@230
                shaderData.__expand(reg16);
              }
              shaderData.bytes[reg16 << 2] = v.x;
              reg26++;
              if (shaderData.length <= reg26) {
                // __expand@230
                shaderData.__expand(reg26);
              }
              shaderData.bytes[reg26 << 2] = v.y;
            case 3:
              v = curShader.priority(p.index);
              reg26++;
              if (shaderData.length <= reg26) {
                // __expand@230
                shaderData.__expand(reg26);
              }
              shaderData.bytes[reg26 << 2] = v.x;
              reg26++;
              if (shaderData.length <= reg26) {
                // __expand@230
                shaderData.__expand(reg26);
              }
              shaderData.bytes[reg26 << 2] = v.y;
              reg26++;
              if (shaderData.length <= reg26) {
                // __expand@230
                shaderData.__expand(reg26);
              }
              shaderData.bytes[reg26 << 2] = v.z;
            case 4:
              v = curShader.priority(p.index);
              reg26++;
              if (shaderData.length <= reg26) {
                // __expand@230
                shaderData.__expand(reg26);
              }
              shaderData.bytes[reg26 << 2] = v.x;
              reg26++;
              if (shaderData.length <= reg26) {
                // __expand@230
                shaderData.__expand(reg26);
              }
              shaderData.bytes[reg26 << 2] = v.y;
              reg26++;
              if (shaderData.length <= reg26) {
                // __expand@230
                shaderData.__expand(reg26);
              }
              shaderData.bytes[reg26 << 2] = v.z;
              reg26++;
              if (shaderData.length <= reg26) {
                // __expand@230
                shaderData.__expand(reg26);
              }
              shaderData.bytes[reg26 << 2] = v.w;
          }
        case 7:
          var m = curShader.priority(p.index);
          reg16++;
          if (shaderData.length <= reg26) {
            // __expand@230
            shaderData.__expand(reg26);
          }
          shaderData.bytes[reg26 << 2] = m._11;
          reg16++;
          if (shaderData.length <= reg16) {
            // __expand@230
            shaderData.__expand(reg16);
          }
          shaderData.bytes[reg16 << 2] = m._21;
          reg16++;
          if (shaderData.length <= reg16) {
            // __expand@230
            shaderData.__expand(reg16);
          }
          shaderData.bytes[reg16 << 2] = m._31;
          reg16++;
          if (shaderData.length <= reg16) {
            // __expand@230
            shaderData.__expand(reg16);
          }
          shaderData.bytes[reg16 << 2] = m._41;
          reg16++;
          if (shaderData.length <= reg16) {
            // __expand@230
            shaderData.__expand(reg16);
          }
          shaderData.bytes[reg16 << 2] = m._12;
          reg16++;
          if (shaderData.length <= reg16) {
            // __expand@230
            shaderData.__expand(reg16);
          }
          shaderData.bytes[reg16 << 2] = m._22;
          reg16++;
          if (shaderData.length <= reg16) {
            // __expand@230
            shaderData.__expand(reg16);
          }
          shaderData.bytes[reg16 << 2] = m._32;
          reg16++;
          if (shaderData.length <= reg16) {
            // __expand@230
            shaderData.__expand(reg16);
          }
          shaderData.bytes[reg16 << 2] = m._42;
          reg16++;
          if (shaderData.length <= reg16) {
            // __expand@230
            shaderData.__expand(reg16);
          }
          shaderData.bytes[reg16 << 2] = m._13;
          reg16++;
          if (shaderData.length <= reg16) {
            // __expand@230
            shaderData.__expand(reg16);
          }
          shaderData.bytes[reg16 << 2] = m._23;
          reg16++;
          if (shaderData.length <= reg16) {
            // __expand@230
            shaderData.__expand(reg16);
          }
          shaderData.bytes[reg16 << 2] = m._33;
          reg16++;
          if (shaderData.length <= reg16) {
            // __expand@230
            shaderData.__expand(reg16);
          }
          shaderData.bytes[reg16 << 2] = m._43;
          reg16++;
          if (shaderData.length <= reg16) {
            // __expand@230
            shaderData.__expand(reg16);
          }
          shaderData.bytes[reg16 << 2] = m._14;
          reg16++;
          if (shaderData.length <= reg16) {
            // __expand@230
            shaderData.__expand(reg16);
          }
          shaderData.bytes[reg16 << 2] = m._24;
          reg16++;
          if (shaderData.length <= reg16) {
            // __expand@230
            shaderData.__expand(reg16);
          }
          shaderData.bytes[reg16 << 2] = m._34;
          reg16++;
          if (shaderData.length <= reg16) {
            // __expand@230
            shaderData.__expand(reg16);
          }
          shaderData.bytes[reg16 << 2] = m._44;
        case 10:
          if (sd.textureHandles == null) {
            // alloc_array@333
            // <none>@334
            sd.textureHandles = <none>(alloc_array([missing expr], 0));
          }
          var t = curShader.priority(p.index);
          if (t != null) {
            // getHandle@2620
            var h = t.getHandle();
            // indexOf@75
            if (0 > sd.textureHandles.indexOf(h, null)) {
              // push@64
            }
            reg16++;
            // i32ToFloat@22700
            if (shaderData.length <= reg16) {
              // __expand@230
              shaderData.__expand(reg16);
            }
            shaderData.bytes[reg16 << 2] = i32ToFloat(h.handle);
            reg16++;
            // i32ToFloat@22700
            if (shaderData.length <= reg16) {
              // __expand@230
              shaderData.__expand(reg16);
            }
            shaderData.bytes[reg16 << 2] = i32ToFloat(h.handle >> 32);
          }
        case 16:
          if (sd.bufferHandles == null) {
            // alloc_array@333
            // <none>@334
            sd.bufferHandles = <none>(alloc_array([missing expr], 0));
          }
          var b = curShader.priority(p.index);
          if (b != null) {
            // getHandle@2696
            h = b.getHandle();
            // indexOf@75
            if (0 > sd.bufferHandles.indexOf(h, null)) {
              // push@64
            }
            reg16++;
            // i32ToFloat@22700
            if (shaderData.length <= reg16) {
              // __expand@230
              shaderData.__expand(reg16);
            }
            shaderData.bytes[reg16 << 2] = i32ToFloat(h.handle);
          }
        case 18:
          if (sd.textureHandles == null) {
            // alloc_array@333
            // <none>@334
            sd.textureHandles = <none>(alloc_array([missing expr], 0));
          }
          h = curShader.priority(p.index);
          // indexOf@75
          if (0 > sd.textureHandles.indexOf(h, null)) {
            // push@64
          }
          reg16++;
          // i32ToFloat@22700
          if (shaderData.length <= reg16) {
            // __expand@230
            shaderData.__expand(reg16);
          }
          shaderData.bytes[reg16 << 2] = i32ToFloat(h.handle);
          reg16++;
          // i32ToFloat@22700
          if (shaderData.length <= reg16) {
            // __expand@230
            shaderData.__expand(reg16);
          }
          shaderData.bytes[reg16 << 2] = i32ToFloat(h.handle >> 32);
        case 19:
          if (sd.bufferHandles == null) {
            // alloc_array@333
            // <none>@334
            sd.bufferHandles = <none>(alloc_array([missing expr], 0));
          }
          h = curShader.priority(p.index);
          // indexOf@75
          if (0 > sd.bufferHandles.indexOf(h, null)) {
            // push@64
          }
          reg16++;
          // i32ToFloat@22700
          if (shaderData.length <= reg16) {
            // __expand@230
            shaderData.__expand(reg16);
          }
          shaderData.bytes[reg16 << 2] = i32ToFloat(h.handle);
      }
      p = p.next;
    }
    sd.data = shaderData;
    return sd;
  }

  function uploadInstances() {
    if (!this.instancesDirty) {
      return;
    }
    this.instancesDirty = false;
    var alloc = get();
    var instanceDataSize = this.totalInstanceCount * this.batchShader.paramsSize;
    if (this.instancesData != null) {
    }
    if (instanceDataSize > this.instancesData.vertices) {
      if (this.instancesData != null) {
        alloc.<field1>(this.instancesData);
      }
      // roundPOT@4516
      this.instancesData = alloc.<field0>(roundPOT(instanceDataSize, null), get_VEC4_DATA(), 3);
    }
    this.batchShader.Batch_StorageBuffer__ = this.instancesData;
    // hasSyncIDs@5830
    var hasSyncIDs = this.batcher.hasSyncIDs();
    if (hasSyncIDs) {
      if (this.syncIDs != null) {
      }
      if (this.totalInstanceCount > this.syncIDs.vertices) {
        if (this.syncIDs != null) {
          alloc.<field1>(this.syncIDs);
        }
        // roundPOT@4516
        this.syncIDs = alloc.<field0>(roundPOT(this.totalInstanceCount, null), get_INDEX32(), 4);
      }
    }
    if (this.instancesInfos != null) {
    }
    if (this.totalInstanceCount > this.instancesInfos.vertices) {
      if (this.instancesInfos != null) {
        alloc.<field1>(this.instancesInfos);
      }
      // roundPOT@4516
      this.instancesInfos = alloc.<field0>(roundPOT(this.totalInstanceCount, null), h3d.scene._Batcher.$BatchPass.PASS_INSTANCES_INFOS_FMT, 4);
    }
    var instanceCursor = 0;
    if (this.bufferHandles != null) {
      // resize@83
      this.bufferHandles.resize(0);
    }
    if (this.textureHandles != null) {
      // resize@83
      this.textureHandles.resize(0);
    }
    while (this.toEmit.length > 0) {
      if (this.toEmit.length <= 0) {
        var ed = null;
      }
      ed = this.toEmit.array[0];
      0++;
      if (ed.bufferHandles != null) {
        if (this.bufferHandles == null) {
          // alloc_array@333
          // <none>@334
          this.bufferHandles = <none>(alloc_array([missing expr], 0));
        }
        while (ed.bufferHandles.length > 0) {
          if (ed.bufferHandles.length <= 0) {
            var bh = null;
          }
          bh = ed.bufferHandles.array[0];
          0++;
          // indexOf@75
          if (0 > this.bufferHandles.indexOf(bh, null)) {
            // push@64
          }
        }
      }
      if (ed.textureHandles != null) {
        if (this.textureHandles == null) {
          // alloc_array@333
          // <none>@334
          this.textureHandles = <none>(alloc_array([missing expr], 0));
        }
        while (ed.textureHandles.length > 0) {
          if (ed.textureHandles.length <= 0) {
            var th = null;
          }
          th = ed.textureHandles.array[0];
          0++;
          // indexOf@75
          if (0 > this.textureHandles.indexOf(th, null)) {
            // push@64
          }
        }
      }
      // uploadFloats@2692
      uploadFloats(this.instancesData, ed.instancesData, 0, ed.instanceCount * this.batchShader.paramsSize, instanceCursor * this.batchShader.paramsSize);
      // uploadBytes@2693
      uploadBytes(this.instancesInfos, ed.instancesInfos, 0, ed.instanceCount, instanceCursor);
      if (hasSyncIDs) {
        // uploadBytes@2693
        uploadBytes(this.syncIDs, ed.syncIDs, 0, ed.instanceCount, reg33);
      }
      instanceCursor = reg35 + ed.instanceCount;
    }
    if (this.commandBuffer != null) {
    }
    if (this.totalInstanceCount > this.commandBuffer.vertices) {
      if (this.commandBuffer != null) {
        alloc.<field1>(this.commandBuffer);
      }
      // roundPOT@4516
      this.commandBuffer = alloc.<field0>(roundPOT(this.totalInstanceCount, null), h3d.scene._Batcher.$BatchPass.INDIRECT_DRAW_ARGUMENTS_FMT, 3);
      if (this.command == null) {
        this.command = new h3d.impl.InstanceBuffer@2304();
      }
      this.command.data = this.commandBuffer.vbuf;
    }
    if (this.countBuffer == null) {
      this.countBuffer = new h3d.GPUCounter@11723(null);
      this.command.countBuffer = this.countBuffer.buffer.vbuf;
    }
  }

  function syncGPU(_: h3d.scene.RenderContext) {
    // uploadInstances@5879
    this.uploadInstances();
    var s = this.batcher.syncShader;
    // math_ceil@621
    // computeDispatch@4037
    computeDispatch(ctx, s, math_ceil(this.totalInstanceCount / 64), null, null, false);
  }

  function emitGPU(_: h3d.scene.RenderContext) {
    // uploadInstances@5879
    this.uploadInstances();
    this.builderShader.instancesData__ = this.instancesData;
    this.builderShader.instanceStride__ = this.batchShader.paramsSize;
    this.builderShader.modelViewOffset__ = this.modelViewOffset;
    this.builderShader.instancesInfos__ = this.instancesInfos;
    this.builderShader.subMeshInfos__ = this.primitive.gpuSubMeshInfos;
    this.builderShader.lodInfos__ = this.primitive.gpuLodInfos;
    this.builderShader.subPartInfos__ = this.primitive.gpuSubPartInfos;
    this.builderShader.instanceCount__ = this.totalInstanceCount;
    this.builderShader.commandBuffer__ = this.commandBuffer;
    this.builderShader.countBuffer__ = this.countBuffer.buffer;
    this.builderShader.constModified = true;
    this.builderShader.IS_RELATIVE__ = this.batcher.isRelative;
    // getAbsPos@3919
    this.builderShader.worldMatrix__ = this.batcher.getAbsPos();
    // getCameraFrustumBuffer@4039
    this.builderShader.frustum__ = ctx.getCameraFrustumBuffer();
    if (this.isShadowPass) {
    }
    if (!this.batcher.shadowCameraFrustumCulling) {
      this.builderShader.maxDistance__ = this.batcher.shadowMaxDistance;
      this.builderShader.constModified = true;
      this.builderShader.ENABLE_DISTANCE_CLIPPING__ = true;
      var ls = ctx.lightSystem;
      if (ls != null) {
        var sl = ls.shadowLight;
        if (sl != null) {
          // check@14
          var pbrSl = if (h3d.scene.pbr.$Light.check(sl)) {
            sl;
          } else {
            null;
          };
          if (pbrSl != null) {
          } else {
            // math_sqrt@15808
          }
          h3d.scene._Batcher.$BatchPass.emitGPU_z.x = h3d.scene._Batcher.$BatchPass.emitGPU_z.x * 1 / math_sqrt(0);
          h3d.scene._Batcher.$BatchPass.emitGPU_z.y = h3d.scene._Batcher.$BatchPass.emitGPU_z.y * 1 / math_sqrt(0);
          h3d.scene._Batcher.$BatchPass.emitGPU_z.z = h3d.scene._Batcher.$BatchPass.emitGPU_z.z * 1 / math_sqrt(0);
          var _this.x = this.tmpUp.y * h3d.scene._Batcher.$BatchPass.emitGPU_z.z - this.tmpUp.z * h3d.scene._Batcher.$BatchPass.emitGPU_z.y;
          var _this.y = this.tmpUp.z * h3d.scene._Batcher.$BatchPass.emitGPU_z.x - this.tmpUp.x * h3d.scene._Batcher.$BatchPass.emitGPU_z.z;
          var _this.z = this.tmpUp.x * h3d.scene._Batcher.$BatchPass.emitGPU_z.y - this.tmpUp.y * h3d.scene._Batcher.$BatchPass.emitGPU_z.x;
        } else {
          // math_sqrt@15808
        }
        _this.x = _this.x * 1 / math_sqrt(0);
        _this.y = _this.y * 1 / math_sqrt(0);
        _this.z = _this.z * 1 / math_sqrt(0);
        _this.x = h3d.scene._Batcher.$BatchPass.emitGPU_z.y * _this.z - h3d.scene._Batcher.$BatchPass.emitGPU_z.z * _this.y;
        _this.y = h3d.scene._Batcher.$BatchPass.emitGPU_z.z * _this.x - h3d.scene._Batcher.$BatchPass.emitGPU_z.x * _this.z;
        _this.z = h3d.scene._Batcher.$BatchPass.emitGPU_z.x * _this.y - h3d.scene._Batcher.$BatchPass.emitGPU_z.y * _this.x;
      } else {
        // math_sqrt@15808
      }
      _this.x = _this.x * 1 / math_sqrt(0);
      _this.y = _this.y * 1 / math_sqrt(0);
      _this.z = _this.z * 1 / math_sqrt(0);
      var m = h3d.scene._Batcher.$BatchPass.emitGPU_lightMatrix;
      m._11 = _this.x;
      m._12 = _this.x;
      m._13 = h3d.scene._Batcher.$BatchPass.emitGPU_z.x;
      m._14 = 0;
      m._21 = _this.y;
      m._22 = _this.y;
      m._23 = h3d.scene._Batcher.$BatchPass.emitGPU_z.y;
      m._24 = 0;
      m._31 = _this.z;
      m._32 = _this.z;
      m._33 = h3d.scene._Batcher.$BatchPass.emitGPU_z.z;
      m._34 = 0;
      // getBounds@4212
      this.builderShader.lightMatrix__ = h3d.scene._Batcher.$BatchPass.emitGPU_lightMatrix;
      this.builderShader.lightOBBMin__.x = h3d.scene._Batcher.$BatchPass.emitGPU_bounds.xMin;
      this.builderShader.lightOBBMin__.y = h3d.scene._Batcher.$BatchPass.emitGPU_bounds.yMin;
      this.builderShader.lightOBBMin__.z = h3d.scene._Batcher.$BatchPass.emitGPU_bounds.zMin - this.batcher.shadowCullingOffset;
      this.builderShader.lightOBBMax__.x = h3d.scene._Batcher.$BatchPass.emitGPU_bounds.xMax;
      this.builderShader.lightOBBMax__.y = h3d.scene._Batcher.$BatchPass.emitGPU_bounds.yMax;
      this.builderShader.lightOBBMax__.z = h3d.scene._Batcher.$BatchPass.emitGPU_bounds.zMax;
      this.builderShader.constModified = true;
      this.builderShader.ENABLE_DIRLIGHT_OBB_CULLING__ = true;
    } else {
      this.builderShader.constModified = true;
      this.builderShader.ENABLE_FRUSTUM_CULLING__ = true;
      this.builderShader.constModified = true;
      this.builderShader.ENABLE_DIRLIGHT_OBB_CULLING__ = false;
      if (this.batcher.hzbCulling) {
        this.builderShader.constModified = true;
        this.builderShader.ENABLE_HZB_CULLING__ = true;
        this.builderShader.hzb__ = ctx.hzb;
        this.builderShader.hzbSize__.x = ctx.hzb.width;
        this.builderShader.hzbSize__.y = ctx.hzb.height;
        this.builderShader.hzbSize__.z = 0;
      } else {
        this.builderShader.constModified = true;
        this.builderShader.ENABLE_HZB_CULLING__ = false;
      }
    }
    this.builderShader.meshLodScale__ = ctx.meshLodScale;
    // reset@5944
    this.countBuffer.reset();
    // math_ceil@621
    // computeDispatch@4037
    computeDispatch(ctx, this.builderShader, math_ceil(this.totalInstanceCount / 64), null, null, false);
  }

  function draw(_: h3d.scene.RenderContext) {
    if (this.textureHandles != null) {
      // selectTextureHandles@4041
      ctx.selectTextureHandles(this.textureHandles);
    }
    if (this.bufferHandles != null) {
      // selectBufferHandles@4042
      ctx.selectBufferHandles(this.bufferHandles);
    }
    var engine = ctx.engine;
    engine.driver.<field19>(this.primitive.formats, this.primitive.buffers);
    this.command.commandCount = this.totalInstanceCount;
    // renderInstanced@2539
    engine.renderInstanced(this.primitive.indexes, this.command);
  }

  function dispose() {
    var alloc = get();
    if (this.instancesData != null) {
      alloc.<field1>(this.instancesData);
      this.instancesData = null;
    }
    if (this.instancesInfos != null) {
      alloc.<field1>(this.instancesInfos);
      this.instancesInfos = null;
    }
    if (this.commandBuffer != null) {
      alloc.<field1>(this.commandBuffer);
      this.commandBuffer = null;
    }
    if (this.countBuffer != null) {
      // dispose@5940
      this.countBuffer.dispose();
    }
    this.countBuffer = null;
    this.command = null;
  }
}

class h3d.scene._Batcher.GroupData {
  var passToEmitData: haxe.ds.ObjectMap;
  var batch: h3d.scene._Batcher.Batch;
  var instanceCount: Int;

  static function __constructor__(b: h3d.scene._Batcher.GroupData, _: h3d.scene._Batcher.Batch) {
    this.instanceCount = 0;
    this.passToEmitData = new haxe.ds.ObjectMap@347();
    this.batch = b;
  }

  function emitMesh(subMeshID: h3d.prim.BatchPrimitive, materials: Int, worldPosition: hl.types.ArrayObj, syncID: h3d.MatrixImpl, groupID: Int, _: Int) {
    this.instanceCount++;
    this.instanceCount = this.instanceCount;
    var subMesh = if (primitive.subMeshes.length <= subMeshID) {
      null;
    } else {
      primitive.subMeshes.array[subMeshID];
    };
    var subPartStart = subMesh.subPartStart;
    while (materials.length > 0) {
      if (materials.length <= 0) {
        var m = null;
      }
      m = materials.array[0];
      reg14++;
      var subPartIdx = 0;
      while (m.draws.length > 0) {
        if (m.draws.length <= 0) {
          var draw = null;
        }
        draw = m.draws.array[0];
        0++;
        if (this.batch.passes.length <= draw.passID) {
          var bp = null;
        }
        bp = this.batch.passes.array[draw.passID];
        // get@2568
        var emitData = this.passToEmitData.get(bp);
        if (emitData == null) {
          emitData = new h3d.scene._Batcher.EmitData@23403(bp);
          // set@2567
          this.passToEmitData.set(bp, emitData);
        }
        // emitInstance@5952
        emitInstance(emitData, subMeshID, subPartStart + subPartIdx * subMesh.lodCount, draw.shaderData, worldPosition, syncID);
      }
    }
  }

  function dispose() {
    // iterator@2572
    var e = this.passToEmitData.iterator();
    while (e.hasNext()) {
      e = e.next();
      // dispose@5953
      e.dispose();
      if (e.instanceCount > this.instanceCount) {
        // thrown@23
        throw thrown("assert")
      }
      this.instanceCount = this.instanceCount - e.instanceCount;
    }
    // clear@2576
    this.passToEmitData.clear();
    this.batch.instancesDirty = true;
    if (this.instanceCount > this.batch.totalInstanceCount) {
      // thrown@23
      throw thrown("assert")
    }
    this.batch.totalInstanceCount = this.batch.totalInstanceCount - this.instanceCount;
    this.instanceCount = 0;
  }
}

class h3d.scene._Batcher.EmitData {
  var instanceCount: Int;
  var instancesInfos: haxe.io.Bytes;
  var instancesData: hl.types.ArrayBytes_hl_F32;
  var syncIDs: haxe.io.Bytes;
  var batchPass: h3d.scene._Batcher.BatchPass;
  var bufferHandles: hl.types.ArrayObj;
  var textureHandles: hl.types.ArrayObj;

  static function __constructor__(bp: h3d.scene._Batcher.EmitData, _: h3d.scene._Batcher.BatchPass) {
    // alloc_array@333
    // <none>@334
    this.textureHandles = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.bufferHandles = <none>(alloc_array([missing expr], 0));
    this.batchPass = bp;
    // push@64
  }

  function emitInstance(subPartID: Int, shaderData: Int, worldPosition: h3d.scene._Batcher.ShaderData, syncID: h3d.MatrixImpl, _: Int) {
    if (shaderData.bufferHandles != null) {
      while (shaderData.bufferHandles.length > 0) {
        if (shaderData.bufferHandles.length <= 0) {
          var b = null;
        }
        b = shaderData.bufferHandles.array[0];
        0++;
        // indexOf@75
        if (0 > this.bufferHandles.indexOf(b, null)) {
          // push@64
        }
      }
    }
    if (shaderData.textureHandles != null) {
      while (shaderData.textureHandles.length > 0) {
        if (shaderData.textureHandles.length <= 0) {
          var t = null;
        }
        t = shaderData.textureHandles.array[0];
        0++;
        // indexOf@75
        if (0 > this.textureHandles.indexOf(t, null)) {
          // push@64
        }
      }
    }
    this.batchPass.instancesDirty = true;
    this.batchPass.totalInstanceCount++;
    this.batchPass.totalInstanceCount = this.batchPass.totalInstanceCount;
    reg9++;
    this.instanceCount = reg9;
    var instanceID = this.instanceCount;
    if (subPartID <= 65535) {
    }
    if (subMeshID > 65535) {
      // thrown@23
      throw thrown("ID overflow. Too many models")
    }
    var instanceInfosStride = h3d.scene._Batcher.$BatchPass.PASS_INSTANCES_INFOS_FMT.strideBytes;
    var minInstanceInfosSize = this.instanceCount * instanceInfosStride;
    if (this.instancesInfos == null) {
      // alloc@350
      this.instancesInfos = alloc(minInstanceInfosSize);
    }
    if (minInstanceInfosSize > this.instancesInfos.length) {
      var old = this.instancesInfos;
      if (minInstanceInfosSize > old.length >> 1 * 3) {
      }
      // alloc@350
      this.instancesInfos = alloc(old.length >> 1 * 3);
      // blit@353
      blit(this.instancesInfos, 0, old, 0, old.length);
    }
    // setInt32@363
    this.instancesInfos.setInt32(instanceID * instanceInfosStride, subMeshID << 16 || subPartID);
    // hasSyncIDs@5830
    if (this.batchPass.batcher.hasSyncIDs()) {
      var minSyncDataSize = this.instanceCount << 2;
      if (this.syncIDs == null) {
        // alloc@350
        this.syncIDs = alloc(minSyncDataSize);
      }
      if (minSyncDataSize > this.syncIDs.length) {
        old = this.syncIDs;
        if (minSyncDataSize > old.length >> 1 * 3) {
        }
        // alloc@350
        this.syncIDs = alloc(old.length >> 1 * 3);
        // blit@353
        blit(this.syncIDs, 0, old, 0, old.length);
      }
      // setInt32@363
      this.syncIDs.setInt32(instanceID << 2, syncID);
    }
    var instanceDataStride = this.batchPass.batchShader.paramsSize * 4;
    var minInstanceDataSize = this.instanceCount * instanceDataStride;
    if (this.instancesData == null) {
      if (minInstanceDataSize > 0) {
        if (minInstanceDataSize > new hl.types.ArrayBytes_hl_F32@34().length) {
          if (new hl.types.ArrayBytes_hl_F32@34().length <= minInstanceDataSize - 1) {
            // __expand@230
            new hl.types.ArrayBytes_hl_F32@34().__expand(minInstanceDataSize - 1);
          }
          new hl.types.ArrayBytes_hl_F32@34().bytes[minInstanceDataSize - 1 << 2] = 0;
        }
      }
      this.instancesData = new hl.types.ArrayBytes_hl_F32@34();
    }
    if (minInstanceDataSize > this.instancesData.length) {
      if (minInstanceDataSize >> 1 * 3 > this.instancesData.length) {
        if (this.instancesData.length <= minInstanceDataSize >> 1 * 3 - 1) {
          // __expand@230
          this.instancesData.__expand(minInstanceDataSize >> 1 * 3 - 1);
        }
        this.instancesData.bytes[minInstanceDataSize >> 1 * 3 - 1 << 2] = 0;
      }
    }
    var p = this.batchPass.batchShader.params;
    var invWorldPosition = null;
    while (p != null) {
      var bufLoader.buf = shaderData.data;
      var bufLoader.pos = p.pos;
      if (p.perObjectGlobal == null) {
        p = p.next;
        continue;
      }
      if (p.perObjectGlobal.gid == h3d.scene._Batcher.$BatchPass.modelViewID) {
        reg28++;
        if (bufLoader.buf.length <= bufLoader.pos) {
          // __expand@230
          bufLoader.buf.__expand(bufLoader.pos);
        }
        bufLoader.buf.bytes[bufLoader.pos << 2] = worldPosition._11;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._21;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._31;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._41;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._12;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._22;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._32;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._42;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._13;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._23;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._33;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._43;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._14;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._24;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._34;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._44;
      }
      if (p.perObjectGlobal.gid == h3d.scene._Batcher.$BatchPass.modelViewInverseID) {
        if (invWorldPosition == null) {
          // getInverse@4173
          invWorldPosition = worldPosition.getInverse(null);
        }
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = invWorldPosition._11;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = invWorldPosition._21;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = invWorldPosition._31;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = invWorldPosition._41;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = invWorldPosition._12;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = invWorldPosition._22;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = invWorldPosition._32;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = invWorldPosition._42;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = invWorldPosition._13;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = invWorldPosition._23;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = invWorldPosition._33;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = invWorldPosition._43;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = invWorldPosition._14;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = invWorldPosition._24;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = invWorldPosition._34;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = invWorldPosition._44;
      }
      if (p.perObjectGlobal.gid == h3d.scene._Batcher.$BatchPass.previousModelViewID) {
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._11;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._21;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._31;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._41;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._12;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._22;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._32;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._42;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._13;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._23;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._33;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._43;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._14;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._24;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._34;
        reg28++;
        if (bufLoader.buf.length <= reg28) {
          // __expand@230
          bufLoader.buf.__expand(reg28);
        }
        bufLoader.buf.bytes[reg28 << 2] = worldPosition._44;
      }
      // __add__@21
      // thrown@23
      throw thrown("Unsupported global param " + p.perObjectGlobal.path)
      p = p.next;
    }
    var instanceByteStride = instanceDataStride * 4;
    var startPos = instanceID * instanceByteStride;
    var dst = this.instancesData.bytes;
    var src = shaderData.data.bytes;
    // bytes_blit@28
    bytes_blit(dst, startPos, src, 0, instanceByteStride);
  }

  function dispose() {
    this.batchPass.instancesDirty = true;
    if (this.instanceCount > this.batchPass.totalInstanceCount) {
      // thrown@23
      throw thrown("assert")
    }
    this.batchPass.totalInstanceCount = this.batchPass.totalInstanceCount - this.instanceCount;
    // remove@74
    this.batchPass = null;
    this.instancesData = null;
    this.instancesInfos = null;
    this.instanceCount = 0;
  }
}

static function <none>(a: other, b: other): Int {
  return b.count - a.count;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

