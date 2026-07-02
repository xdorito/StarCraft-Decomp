// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.modellibrary.$GPUBatcher extends hl.Class {

  dynamic function __constructor__(library: h3d.scene.Object, _: hrt.prefab.l3d.modellibrary.ModelLibrary) {
    this.GPUMeshBatchThreshold = 100;
    // __constructor__@33643
    __constructor__(this, parent, library);
    this.copyShader = new hrt.prefab.l3d.modellibrary.CopyModelViews@27873();
    this.uvTransformShader = new hrt.prefab.l3d.modellibrary.CopyUvTransform@27874();
    this.libraryParamShader = new hrt.prefab.l3d.modellibrary.CopyLibraryParams@27875();
    this.basicCopyShaders = new hxsl.ShaderList@433(this.copyShader, null);
    // addSort@3460
    this.fullCopyShaders = addSort(this.uvTransformShader, this.basicCopyShaders);
    // addSort@3460
    this.fullCopyShaders = addSort(this.libraryParamShader, this.fullCopyShaders);
  }
}

class hrt.prefab.l3d.modellibrary.GPUBatcher extends hrt.prefab.l3d.modellibrary.Batcher {
  var basicCopyShaders: hxsl.ShaderList;
  var fullCopyShaders: hxsl.ShaderList;
  var copyShader: hrt.prefab.l3d.modellibrary.CopyModelViews;
  var uvTransformShader: hrt.prefab.l3d.modellibrary.CopyUvTransform;
  var libraryParamShader: hrt.prefab.l3d.modellibrary.CopyLibraryParams;
  var currentBatchCount: Int;
  var GPUMeshBatchThreshold: Int;

  static function __constructor__(parent: hrt.prefab.l3d.modellibrary.GPUBatcher, library: h3d.scene.Object, _: hrt.prefab.l3d.modellibrary.ModelLibrary) {
    this.GPUMeshBatchThreshold = 100;
    // __constructor__@33643
    __constructor__(this, parent, library);
    this.copyShader = new hrt.prefab.l3d.modellibrary.CopyModelViews@27873();
    this.uvTransformShader = new hrt.prefab.l3d.modellibrary.CopyUvTransform@27874();
    this.libraryParamShader = new hrt.prefab.l3d.modellibrary.CopyLibraryParams@27875();
    this.basicCopyShaders = new hxsl.ShaderList@433(this.copyShader, null);
    // addSort@3460
    this.fullCopyShaders = addSort(this.uvTransformShader, this.basicCopyShaders);
    // addSort@3460
    this.fullCopyShaders = addSort(this.libraryParamShader, this.fullCopyShaders);
  }

  function defaultCreateMeshBatch(material: other, _: h3d.mat.Material): h3d.scene.MeshBatch {
    if (this.currentBatchCount > this.GPUMeshBatchThreshold) {
      var gpuBatch = new h3d.scene.GPUMeshBatch@11722([missing expr], null, this);
      // alloc_array@333
      // <none>@334
      gpuBatch.primitiveSubMeshes = <none>(alloc_array([missing expr], 0));
      // enableGpuCulling@19005
      gpuBatch.enableGpuCulling();
      // enableGpuLod@19004
      var batch = gpuBatch;
    } else {
      batch = new h3d.scene.MeshBatch@2302([missing expr], null, this);
      // enableStorageBuffer@6307
      batch.enableStorageBuffer();
    }
    // forceGpuUpdate@6309
    batch.forceGpuUpdate();
    batch.calcBounds = false;
    // setupMeshBatch@33650
    this.setupMeshBatch(batch, props, material);
    batch.flags = batch.flags || 8192;
    return batch;
  }

  function emitInstance(absPos: h3d.scene.Mesh, cb: h3d.MatrixImpl, _: Function) {
    // thrown@23
    throw thrown("Unit emitInstance is not compatible with GPU Batcher, use emitInstances with GPU data or use a Batcher instead")
  }

  function emitInstances(ctx: hl.types.ArrayObj, _: h3d.scene.RenderContext) {
    if (this.batches.length > 0) {
      // thrown@23
      throw thrown("GPUBatcher is currently incompatible with additive instancing, please group them in one call")
    }
    var copyList = new haxe.ds.List@325();
    // closure : <none>@33697
    if ((e1: other, e2: other) -> {
      return e2.count - e1.count;
    } == null) {
    } else {
      // closure : <none>@33698
    }
    // sort@68
    emitList.sort((e1: other, e2: other) -> {
      return e2.count - e1.count;
    }.<none>);
    while (emitList.length > 0) {
      if (emitList.length <= 0) {
        var unit = null;
      }
      unit = emitList.array[0];
      0++;
      this.currentBatchCount = unit.count;
      var i = 0;
      while (unit.count > i) {
        i++;
        // emitInstance@33645
        this.emitInstance(unit.mesh, null, null);
      }
      // getMeshEmitter@29015
      var meshEmitter = this.library.getMeshEmitter(unit.mesh);
      while (meshEmitter.bakedMaterials.length > 0) {
        if (meshEmitter.bakedMaterials.length <= 0) {
          var bakedMaterial = null;
        }
        bakedMaterial = meshEmitter.bakedMaterials.array[0];
        var materialIndex = 0;
        materialIndex++;
        // getBatch@33649
        var batch = this.getBatch(bakedMaterial, materialIndex, meshEmitter);
        // push@3044
        copyList.push({bakedMat: bakedMaterial, batch: batch, modelViews: unit.modelViews, size: unit.count, start: batch.instanceCount - unit.count});
      }
    }
    // closure : <none>@33699
    // iterateBatches@33644
    this.iterateBatches((batch: h3d.scene.MeshBatch) -> {
      batch.materials();
    });
    while (copyList.h != null) {
      var copyUnit = copyList.h.item;
      batch = copyUnit.batch;
      var p = copyUnit.batch.dataPasses;
      var bakedMat = copyUnit.bakedMat;
      while (p != null) {
        this.copyShader.positions__ = copyUnit.modelViews;
        if (p.buffers.length <= 0) {
        }
        this.copyShader.constModified = true;
        this.copyShader.positionsOut__ = p.buffers.array[0];
        this.copyShader.start__ = copyUnit.start;
        if (p.buffers.length <= 0) {
        }
        // hasInput@2700
        if (p.buffers.array[0].format.hasInput("uvTransform", null)) {
          if (p.buffers.length <= 0) {
          }
          // hasInput@2700
          if (p.buffers.array[0].format.hasInput("libraryParams", null)) {
            if (p.buffers.length <= 0) {
            }
            this.uvTransformShader.constModified = true;
            this.uvTransformShader.uvTransformOut__ = p.buffers.array[0];
            this.uvTransformShader.uvTransform__.x = bakedMat.uvX;
            this.uvTransformShader.uvTransform__.y = bakedMat.uvY;
            this.uvTransformShader.uvTransform__.z = bakedMat.uvSX;
            this.uvTransformShader.uvTransform__.w = bakedMat.uvSY;
            if (p.buffers.length <= 0) {
            }
            this.libraryParamShader.constModified = true;
            this.libraryParamShader.libraryParamsOut__ = p.buffers.array[0];
            this.libraryParamShader.libraryParams__.x = bakedMat.texId;
            this.libraryParamShader.libraryParams__.y = 1 / this.library.atlasResolution / bakedMat.uvSX;
            this.libraryParamShader.libraryParams__.z = 0;
            this.libraryParamShader.libraryParams__.w = 0;
            // computeList@4035
            ctx.computeList(this.fullCopyShaders);
          }
        }
        // computeList@4035
        ctx.computeList(this.basicCopyShaders);
        // computeDispatch@4037
        computeDispatch(ctx, null, copyUnit.size, null, null, null);
        p = p.next;
      }
    }
  }
}

static function <none>(e1: other, e2: other): Int {
  return e2.count - e1.count;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(batch: h3d.scene.MeshBatch) {
  batch.materials();
}

