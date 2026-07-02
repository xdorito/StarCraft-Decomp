// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.modellibrary.$Batcher extends hl.Class {

  dynamic function __constructor__(library: h3d.scene.Object, _: hrt.prefab.l3d.modellibrary.ModelLibrary) {
    if (this.createMeshBatch == null) {
      // closure : createMeshBatch@33648
      this.createMeshBatch = this.createMeshBatch;
    }
    this.emitCountTip = -1;
    this.isStatic = false;
    // __constructor__@3962
    __constructor__(this, parent);
    this.library = library;
    // alloc_array@333
    // <none>@334
    this.batches = <none>(alloc_array([missing expr], 0));
  }
}

class hrt.prefab.l3d.modellibrary.Batcher extends h3d.scene.Object {
  var library: hrt.prefab.l3d.modellibrary.ModelLibrary;
  var isStatic: Bool;
  var emitCountTip: Int;
  var batches: hl.types.ArrayObj;

  dynamic function createMeshBatch(props: hrt.prefab.l3d.modellibrary.Batcher, material: other, _: h3d.mat.Material): h3d.scene.MeshBatch {
    return this.defaultCreateMeshBatch(props, material);
  }

  static function __constructor__(parent: hrt.prefab.l3d.modellibrary.Batcher, library: h3d.scene.Object, _: hrt.prefab.l3d.modellibrary.ModelLibrary) {
    if (this.createMeshBatch == null) {
      // closure : createMeshBatch@33648
      this.createMeshBatch = this.createMeshBatch;
    }
    this.emitCountTip = -1;
    this.isStatic = false;
    // __constructor__@3962
    __constructor__(this, parent);
    this.library = library;
    // alloc_array@333
    // <none>@334
    this.batches = <none>(alloc_array([missing expr], 0));
  }

  function iterateBatches(_: Function) {
    while (this.batches.length > 0) {
      if (this.batches.length <= 0) {
        var b = null;
      }
      b = this.batches.array[0];
      0++;
      if (b != null) {
        f(b);
      }
    }
  }

  function emitInstance(absPos: h3d.scene.Mesh, cb: h3d.MatrixImpl, _: Function) {
    // getMeshEmitter@29015
    var meshEmitter = this.library.getMeshEmitter(mesh);
    if (meshEmitter == null) {
      // __add__@21
      // thrown@23
      throw thrown("No MeshEmitter found for mesh " + mesh.name)
    }
    // emitInstance@33652
    meshEmitter.emitInstance(this, absPos, cb);
  }

  function getPrimitive(): h3d.prim.HMDModel {
    // getPrim@29026
    return this.library.getPrim();
  }

  function defaultCreateMeshBatch(material: other, _: h3d.mat.Material): h3d.scene.MeshBatch {
    var batch = new h3d.scene.MeshBatch@2302([missing expr], null, this);
    // setupMeshBatch@33650
    this.setupMeshBatch(batch, props, material);
    return batch;
  }

  function getBatch(materialIndex: other, meshEmitter: Int, _: hrt.prefab.l3d.modellibrary.MeshEmitter): h3d.scene.MeshBatch {
    var batch = if (this.batches.length <= bakedMaterial.materialConfig) {
      null;
    } else {
      this.batches.array[bakedMaterial.materialConfig];
    };
    if (batch == null) {
      var material = if (meshEmitter.materials.length <= materialIndex) {
        null;
      } else {
        meshEmitter.materials.array[materialIndex];
      };
      var pbrProps = material.props;
      batch = this.createMeshBatch(this, pbrProps, material);
      if (this.batches.length <= bakedMaterial.materialConfig) {
        // __expand@84
        this.batches.__expand(bakedMaterial.materialConfig);
      }
      this.batches.array[bakedMaterial.materialConfig] = batch;
    }
    return batch;
  }

  function setupMeshBatch(props: h3d.scene.MeshBatch, material: other, _: h3d.mat.Material) {
    if (material != null) {
      while (material.passes.shaders != material.passes.parentShaders) {
        var s = material.passes.shaders.s;
        // isForbiddenShader@29027
        if (!this.library.isForbiddenShader(s)) {
          // getClass@15771
          // getShader@3478
          var shader = batch.material.passes.getShader(getClass(s));
          if (shader != null) {
          }
          if (s.<field7>() != shader.<field7>()) {
            // addShader@3472
          }
        }
      }
      while (material.passes.selfShaders != null) {
        s = material.passes.selfShaders.s;
        // isForbiddenShader@29027
        if (!this.library.isForbiddenShader(s)) {
          // getClass@15771
          // getShader@3478
          shader = batch.material.passes.getShader(getClass(s));
          if (shader != null) {
          }
          if (s.<field7>() != shader.<field7>()) {
            // addSelfShader@3473
          }
        }
      }
    }
    if (this.isStatic) {
      // set_staticShadows@4573
      batch.flags = batch.flags || 8192;
    }
    // set_cullingCollider@3855
    batch.name = "modelLibrary";
    // addShader@3472
    if (props != null) {
      // set_props@4298
      batch.material.passes();
      if (batch.material.props.alphaKill) {
        if (batch.material.textureShader == null) {
          // addShader@3472
        }
      }
    }
    // alloc_array@333
    // <none>@334
    batch.primitiveSubMeshes = <none>(alloc_array([missing expr], 0));
  }

  function onRemove() {
    // onRemove@3914
    this.onRemove();
    while (this.batches.length > 0) {
      if (this.batches.length <= 0) {
        var b = null;
      }
      b = this.batches.array[0];
      0++;
      if (b != null) {
        if (b.parent != null) {
          // removeChild@3915
          b.parent.removeChild(b);
        }
      }
    }
    // alloc_array@333
    // <none>@334
    this.batches = <none>(alloc_array([missing expr], 0));
  }
}

