// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.modellibrary.$MeshEmitter extends hl.Class {

  dynamic function createFromMesh(mesh: h3d.scene.Mesh): hrt.prefab.l3d.modellibrary.MeshEmitter {
    // check@14
    var multimat = if (h3d.scene.$MultiMaterial.check(mesh)) {
      mesh;
    } else {
      null;
    };
    var materials = if (multimat != null) {
      multimat.materials;
    } else {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = mesh.material;
      // <none>@334
      <none>(alloc_array([missing expr], 1));
    };
    return new hrt.prefab.l3d.modellibrary.MeshEmitter@6512(bakedMaterials, mesh.primitive, materials);
  }

  dynamic function __constructor__(primitive: hl.types.ArrayObj, materials: h3d.prim.HMDModel, _: hl.types.ArrayObj) {
    this.bakedMaterials = bakedMaterials;
    this.primitive = primitive;
    this.materials = materials;
  }
}

class hrt.prefab.l3d.modellibrary.MeshEmitter {
  var bakedMaterials: hl.types.ArrayObj;
  var primitive: h3d.prim.HMDModel;
  var materials: hl.types.ArrayObj;

  static function createFromMesh(bakedMaterials: hl.types.ArrayObj, mesh: h3d.scene.Mesh): hrt.prefab.l3d.modellibrary.MeshEmitter {
    // check@14
    var multimat = if (h3d.scene.$MultiMaterial.check(mesh)) {
      mesh;
    } else {
      null;
    };
    var materials = if (multimat != null) {
      multimat.materials;
    } else {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = mesh.material;
      // <none>@334
      <none>(alloc_array([missing expr], 1));
    };
    return new hrt.prefab.l3d.modellibrary.MeshEmitter@6512(bakedMaterials, mesh.primitive, materials);
  }

  static function __constructor__(bakedMaterials: hrt.prefab.l3d.modellibrary.MeshEmitter, primitive: hl.types.ArrayObj, materials: h3d.prim.HMDModel, _: hl.types.ArrayObj) {
    this.bakedMaterials = bakedMaterials;
    this.primitive = primitive;
    this.materials = materials;
  }

  function emitInstance(absPos: hrt.prefab.l3d.modellibrary.Batcher, cb: h3d.MatrixImpl, _: Function) {
    while (this.bakedMaterials.length > 0) {
      if (this.bakedMaterials.length <= 0) {
        var bakedMaterial = null;
      }
      bakedMaterial = this.bakedMaterials.array[0];
      var materialIndex = 0;
      materialIndex++;
      // getBatch@33649
      var batch = batcher.getBatch(bakedMaterial, materialIndex, this);
      if (cb != null) {
        cb(batch, materialIndex);
      }
      // emitInstance@29017
      emitInstance(batcher.library, bakedMaterial, this.primitive, batch, absPos);
    }
  }
}

