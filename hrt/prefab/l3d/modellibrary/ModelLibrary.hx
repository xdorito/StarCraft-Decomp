// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.modellibrary.$ModelLibraryCache extends hl.Class {

  dynamic function __constructor__() {
    this.wasMade = false;
  }
}

class hrt.prefab.l3d.modellibrary.$ModelLibrary extends hl.Class {
  var CURRENT_VERSION: Int;
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function getSystemPath(): <none> {
    // __add__@21
    return "res/" + path;
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.modellibrary.$ModelLibrary.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 23)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "bakedMaterials", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "texturesCount", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "ignoredMaterials", type: PArray([unknown enum variant])};
      alloc_array([missing expr], 23)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "ignoredPrefabs", type: PArray([unknown enum variant])};
      alloc_array([missing expr], 23)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "ignoredObjectNames", type: PArray([unknown enum variant])};
      alloc_array([missing expr], 23)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "preserveObjectNames", type: PArray([unknown enum variant])};
      alloc_array([missing expr], 23)[6] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "meshConvertRule", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mipEnd", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mipStart", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mipPower", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[10] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "mipLevels", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[11] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "compress", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "version", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[13] = {defaultValue: 4096, hasSetter: false, meta: new dynobj@10325(), name: "atlasResolution", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "autoLod", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[15] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "sighash", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 23)[16] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 23)[17] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[18] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[19] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[20] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[21] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 23)[22] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.modellibrary.$ModelLibrary.serializablePropsFields = <none>(alloc_array([missing expr], 23));
    }
    return hrt.prefab.l3d.modellibrary.$ModelLibrary.serializablePropsFields;
  }

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = h3d.shader.pbr.$PropsTexture;
    alloc_array([missing expr], 3)[1] = h3d.shader.$Texture;
    alloc_array([missing expr], 3)[2] = h3d.shader.$NormalMap;
    // <none>@334
    this.forbiddenShaderTypes = <none>(alloc_array([missing expr], 3));
    this.killAlpha = new h3d.shader.KillAlpha@6528(0.5);
    // alloc_array@333
    // <none>@334
    this.errors = <none>(alloc_array([missing expr], 0));
    this.sighash = "";
    this.autoLod = false;
    this.atlasResolution = 4096;
    this.version = 0;
    this.compress = true;
    this.mipLevels = 1;
    this.meshConvertRule = "";
    // alloc_array@333
    // <none>@334
    this.preserveObjectNames = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.ignoredObjectNames = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.ignoredPrefabs = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.ignoredMaterials = <none>(alloc_array([missing expr], 0));
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }

  dynamic function createLibrary(name: <none>, paths: hl.types.ArrayObj) {
    // __add__@21
    var systemDir = "res/" + dir;
    // exists@407
    if (!exists(systemDir)) {
      // createDirectory@444
      createDirectory(systemDir);
    }
    var modelLib = new hrt.prefab.l3d.modellibrary.ModelLibrary@6525(null, null);
    modelLib.name = "Library";
    while (paths.length > 0) {
      if (paths.length <= 0) {
        var path = null;
      }
      path = paths.array[0];
      0++;
      var model = new hrt.prefab.Model@20138(modelLib, null);
      var p = new haxe.io.Path@10522(path);
      model.name = p.file;
      // set_source@4761
    }
    // __add__@21
    // saveLibrary@29024
    modelLib.saveLibrary(dir + name);
  }
}

class hrt.prefab.l3d.modellibrary.ModelLibrary extends hrt.prefab.Prefab {
  var bakedMaterials: Dynamic;
  var texturesCount: Int;
  var ignoredMaterials: hl.types.ArrayObj;
  var ignoredPrefabs: hl.types.ArrayObj;
  var ignoredObjectNames: hl.types.ArrayObj;
  var preserveObjectNames: hl.types.ArrayObj;
  var meshConvertRule: <none>;
  var mipEnd: Float;
  var mipStart: Float;
  var mipPower: Float;
  var mipLevels: Int;
  var compress: Bool;
  var version: Int;
  var atlasResolution: Int;
  var autoLod: Bool;
  var sighash: <none>;
  var meshEmitters: haxe.ds.StringMap;
  var meshEmitterCache: haxe.ds.ObjectMap;
  var cache: hrt.prefab.l3d.modellibrary.ModelLibraryCache;
  var shaderKeyCache: haxe.ds.StringMap;
  var errors: hl.types.ArrayObj;
  var killAlpha: h3d.shader.KillAlpha;
  var forbiddenShaderTypes: hl.types.ArrayObj;
  static var CURRENT_VERSION: Int;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSystemPath(path: <none>): <none> {
    // __add__@21
    return "res/" + path;
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.modellibrary.$ModelLibrary.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 23)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "bakedMaterials", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[1] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "texturesCount", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[2] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "ignoredMaterials", type: PArray([unknown enum variant])};
      alloc_array([missing expr], 23)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "ignoredPrefabs", type: PArray([unknown enum variant])};
      alloc_array([missing expr], 23)[4] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "ignoredObjectNames", type: PArray([unknown enum variant])};
      alloc_array([missing expr], 23)[5] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "preserveObjectNames", type: PArray([unknown enum variant])};
      alloc_array([missing expr], 23)[6] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "meshConvertRule", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[7] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mipEnd", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[8] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mipStart", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[9] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "mipPower", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[10] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "mipLevels", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[11] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "compress", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "version", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[13] = {defaultValue: 4096, hasSetter: false, meta: new dynobj@10325(), name: "atlasResolution", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "autoLod", type: [unknown enum variant]};
      alloc_array([missing expr], 23)[15] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "sighash", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 23)[16] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 23)[17] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[18] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[19] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[20] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 23)[21] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 23)[22] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.modellibrary.$ModelLibrary.serializablePropsFields = <none>(alloc_array([missing expr], 23));
    }
    return hrt.prefab.l3d.modellibrary.$ModelLibrary.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.l3d.modellibrary.ModelLibrary, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = h3d.shader.pbr.$PropsTexture;
    alloc_array([missing expr], 3)[1] = h3d.shader.$Texture;
    alloc_array([missing expr], 3)[2] = h3d.shader.$NormalMap;
    // <none>@334
    this.forbiddenShaderTypes = <none>(alloc_array([missing expr], 3));
    this.killAlpha = new h3d.shader.KillAlpha@6528(0.5);
    // alloc_array@333
    // <none>@334
    this.errors = <none>(alloc_array([missing expr], 0));
    this.sighash = "";
    this.autoLod = false;
    this.atlasResolution = 4096;
    this.version = 0;
    this.compress = true;
    this.mipLevels = 1;
    this.meshConvertRule = "";
    // alloc_array@333
    // <none>@334
    this.preserveObjectNames = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.ignoredObjectNames = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.ignoredPrefabs = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.ignoredMaterials = <none>(alloc_array([missing expr], 0));
    // __constructor__@4852
    __constructor__(this, parent, contextShared);
  }

  static function createLibrary(dir: <none>, name: <none>, paths: hl.types.ArrayObj) {
    // __add__@21
    var systemDir = "res/" + dir;
    // exists@407
    if (!exists(systemDir)) {
      // createDirectory@444
      createDirectory(systemDir);
    }
    var modelLib = new hrt.prefab.l3d.modellibrary.ModelLibrary@6525(null, null);
    modelLib.name = "Library";
    while (paths.length > 0) {
      if (paths.length <= 0) {
        var path = null;
      }
      path = paths.array[0];
      0++;
      var model = new hrt.prefab.Model@20138(modelLib, null);
      var p = new haxe.io.Path@10522(path);
      model.name = p.file;
      // set_source@4761
    }
    // __add__@21
    // saveLibrary@29024
    modelLib.saveLibrary(dir + name);
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(prefab, shared);
    this.cache = new hrt.prefab.l3d.modellibrary.ModelLibraryCache@6526();
    this.meshEmitterCache = new haxe.ds.ObjectMap@347();
  }

  function clone(sh: hrt.prefab.Prefab, withChildren: hrt.prefab.ContextShared, _: other): hrt.prefab.Prefab {
    withChildren = if (withChildren == null) {
      true;
    } else {
      withChildren;
    };
    // clone@4769
    var clone = this.clone(parent, sh, withChildren);
    clone.cache = this.cache;
    return clone;
  }

  function createBatcher(_: h3d.scene.Object): hrt.prefab.l3d.modellibrary.Batcher {
    if (this.meshEmitters == null) {
      // initMeshEmitters@29012
      this.initMeshEmitters();
    }
    return new hrt.prefab.l3d.modellibrary.Batcher@27861(parent, this);
  }

  function createGPUBatcher(_: h3d.scene.Object): hrt.prefab.l3d.modellibrary.GPUBatcher {
    if (this.meshEmitters == null) {
      // initMeshEmitters@29012
      this.initMeshEmitters();
    }
    return new hrt.prefab.l3d.modellibrary.GPUBatcher@27872(parent, this);
  }

  function initMeshEmitters() {
    this.meshEmitters = new haxe.ds.StringMap@137();
    if (null == null) {
    } else {
      // closure : <none>@28712
    }
    // findAll@4790
    while (findAll(this, hrt.prefab.$Model, null.<none>, true, null).length > 0) {
      if (findAll(this, hrt.prefab.$Model, null.<none>, true, null).length <= 0) {
        var model = null;
      }
      model = findAll(this, hrt.prefab.$Model, null.<none>, true, null).array[0];
      0++;
      // clone@4769
      var cloned = model.clone(null, null, false);
      var obj = cloned.local3d;
      // closure : <none>@33700
      // findAll@3898
      while (obj.findAll((o: h3d.scene.Object) -> {
        // check@14
        if (h3d.scene.$Mesh.check(o)) {
        }
        return null;
      }, null).length > 0) {
        if (obj.findAll((o: h3d.scene.Object) -> {
          // check@14
          if (h3d.scene.$Mesh.check(o)) {
          }
          return null;
        }, null).length <= 0) {
          var m = null;
        }
        m = obj.findAll((o: h3d.scene.Object) -> {
          // check@14
          if (h3d.scene.$Mesh.check(o)) {
          }
          return null;
        }, null).array[0];
        0++;
        // initMeshEmitter@29013
        this.initMeshEmitter(m);
      }
    }
  }

  function initMeshEmitter(_: h3d.scene.Mesh) {
    // alloc_array@333
    // <none>@334
    var bakedMaterials = <none>(alloc_array([missing expr], 0));
    // check@14
    var multiMat = if (h3d.scene.$MultiMaterial.check(mesh)) {
      mesh;
    } else {
      null;
    };
    var meshMaterials = if (multiMat != null) {
      multiMat.materials;
    } else {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = mesh.material;
      // <none>@334
      <none>(alloc_array([missing expr], 1));
    };
    while (meshMaterials.length > 0) {
      if (meshMaterials.length <= 0) {
        var material = null;
      }
      material = meshMaterials.array[0];
      0++;
      var hmdModel = mesh.primitive;
      // getBakedMat@29014
      var bakedMat = this.getBakedMat(material, hmdModel, mesh.name);
      if (bakedMat == null) {
        var modelPath = hmdModel.lib.resource.entry.<field10>();
        // getPrim@29026
        var libPath = this.getPrim().lib.resource.entry.<field10>();
        // __add__@21
        // __add__@21
        // __add__@21
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("Can't emit " + modelPath + " because " + material.name + " was not baked in " + libPath)
      }
      // push@64
    }
    // createFromMesh@33653
    var meshEmitter = createFromMesh(bakedMaterials, mesh);
    // meshEmitterKey@29016
    // set@533
    this.meshEmitters.set(this.meshEmitterKey(mesh), meshEmitter);
  }

  function getBakedMat(prim: h3d.mat.Material, meshName: h3d.prim.HMDModel, _: <none>): other {
    var matName = mat.name;
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // field@15987
    var bk = field(this.bakedMaterials, prim.lib.resource.entry.<field10>() + "_" + meshName + "_" + matName);
    if (bk == null) {
      // __add__@21
      // __add__@21
      // field@15987
      bk = field(this.bakedMaterials, prim.lib.resource.entry.<field10>() + "_" + matName);
    }
    return bk;
  }

  function getMeshEmitter(_: h3d.scene.Mesh): hrt.prefab.l3d.modellibrary.MeshEmitter {
    var prim = mesh.primitive;
    // get@2568
    var meshEmitter = this.meshEmitterCache.get(prim);
    if (meshEmitter == null) {
      // meshEmitterKey@29016
      // get@532
      meshEmitter = this.meshEmitters.get(this.meshEmitterKey(mesh));
      // set@2567
      this.meshEmitterCache.set(prim, meshEmitter);
    }
    return meshEmitter;
  }

  function meshEmitterKey(_: h3d.scene.Mesh): <none> {
    var prim = mesh.primitive;
    // __add__@21
    // __add__@21
    return prim.lib.resource.entry.<field10>() + "/" + prim.model.name;
  }

  function emitInstance(primitive: other, batch: h3d.prim.HMDModel, absPos: h3d.scene.MeshBatch, _: h3d.MatrixImpl) {
    this.cache.shader.uvTransform__.x = bakedMaterial.uvX;
    this.cache.shader.uvTransform__.y = bakedMaterial.uvY;
    this.cache.shader.uvTransform__.z = bakedMaterial.uvSX;
    this.cache.shader.uvTransform__.w = bakedMaterial.uvSY;
    this.cache.shader.libraryParams__.x = bakedMaterial.texId;
    this.cache.shader.libraryParams__.y = 1 / this.atlasResolution / bakedMaterial.uvSX;
    this.cache.shader.libraryParams__.z = 0;
    this.cache.shader.libraryParams__.w = 0;
    var curSubMesh = -1;
    while (batch.primitiveSubMeshes.length > 0) {
      if (batch.primitiveSubMeshes.length <= 0) {
        var subMesh = null;
      }
      subMesh = batch.primitiveSubMeshes.array[0];
      var subMeshIndex = 0;
      subMeshIndex++;
      if (subMesh.subParts.length <= 0) {
        var subPart = null;
      }
      subPart = subMesh.subParts.array[0];
      if (subPart.indexStart == bakedMaterial.indexStart) {
        curSubMesh = subMeshIndex;
      }
    }
    if (curSubMesh == -1) {
      subPart = new h3d.scene.SubPart@23479();
      subPart.indexStart = bakedMaterial.indexStart;
      subPart.indexCount = bakedMaterial.indexCount;
      subPart.lodIndexStart = bakedMaterial.lodIndexStart;
      subPart.lodIndexCount = bakedMaterial.lodIndexCount;
      subPart.matIndex = 0;
      subMesh = new h3d.scene.SubMesh@23477();
      if (bakedMaterial.lodIndexCount == null) {
      }
      subMesh.lodCount = bakedMaterial.lodIndexCount.length + 1;
      // getLodConfig@4704
      subMesh.lodConfig = primitive.getLodConfig();
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = subPart;
      // <none>@334
      subMesh.subParts = <none>(alloc_array([missing expr], 1));
      if (this.cache.geomBounds.length <= bakedMaterial.geomId) {
      }
      subMesh.bounds = this.cache.geomBounds.array[bakedMaterial.geomId];
      // push@64
      curSubMesh = batch.primitiveSubMeshes.length - 1;
    }
    batch.curSubMesh = curSubMesh;
    if (absPos != null) {
      batch.worldPosition = absPos;
    }
    // emitInstance@6329
    batch.emitInstance();
  }

  function update(_: <none>) {
    new dynobj@10325()["fileName"] = "hrt/prefab/l3d/modellibrary/ModelLibrary.hx";
    new dynobj@10325()["lineNumber"] = 176;
    new dynobj@10325()["className"] = "hrt.prefab.l3d.modellibrary.ModelLibrary";
    new dynobj@10325()["methodName"] = "update";
    trace(text);
  }

  function loadTexture(texPath: <none>, _: <none>): h3d.mat.Texture {
    // load@11797
    // toTexture@11785
    return hxd.res.$Loader.currentInstance.load(texPath).toTexture();
  }

  function pushError(_: <none>) {
    new dynobj@10325()["fileName"] = "hrt/prefab/l3d/modellibrary/ModelLibrary.hx";
    new dynobj@10325()["lineNumber"] = 192;
    new dynobj@10325()["className"] = "hrt.prefab.l3d.modellibrary.ModelLibrary";
    new dynobj@10325()["methodName"] = "pushError";
    trace(err);
  }

  function isUpToDate(_: hl.types.ArrayObj): Bool {
    if (this.version != 5) {
      new dynobj@10325()["fileName"] = "hrt/prefab/l3d/modellibrary/ModelLibrary.hx";
      new dynobj@10325()["lineNumber"] = 206;
      new dynobj@10325()["className"] = "hrt.prefab.l3d.modellibrary.ModelLibrary";
      new dynobj@10325()["methodName"] = "isUpToDate";
      trace("ModelLibrary is not up to date : version does not match");
      return false;
    }
    var source = this.shared.prefabSource;
    if (source == null) {
      return false;
    }
    // __add__@21
    var filePath = "res/" + source;
    // exists@407
    if (!exists(filePath)) {
      new dynobj@10325()["fileName"] = "hrt/prefab/l3d/modellibrary/ModelLibrary.hx";
      new dynobj@10325()["lineNumber"] = 216;
      new dynobj@10325()["className"] = "hrt.prefab.l3d.modellibrary.ModelLibrary";
      new dynobj@10325()["methodName"] = "isUpToDate";
      trace("ModelLibrary does not exist");
      return false;
    }
    var currentSig = if (paths != null) {
      // fromModels@33707
      fromModels(source, paths);
    } else {
      // fromLib@33708
      fromLib(this);
    };
    // computeHash@33701
    if (currentSig.computeHash() != this.sighash) {
      new dynobj@10325()["fileName"] = "hrt/prefab/l3d/modellibrary/ModelLibrary.hx";
      new dynobj@10325()["lineNumber"] = 225;
      new dynobj@10325()["className"] = "hrt.prefab.l3d.modellibrary.ModelLibrary";
      new dynobj@10325()["methodName"] = "isUpToDate";
      trace("ModelLibrary is not up to date : signature mismatch");
      return false;
    }
    return true;
  }

  function bake() {
    var prevTimeout = get_allowTimeout();
    // set_allowTimeout@16256
    this.shaderKeyCache = new haxe.ds.StringMap@137();
    var materialConfigs = new haxe.ds.StringMap@137();
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    var materialConfigLength = allocI32(alloc_bytes(4), 1);
    this.bakedMaterials = new dynobj@10325();
    var hmd = new hxd.fmt.hmd.Data@753();
    hmd.version = 6;
    // alloc_array@333
    // <none>@334
    hmd.geometries = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    hmd.materials = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    hmd.models = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    hmd.animations = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    hmd.shapes = <none>(alloc_array([missing expr], 0));
    var models = new haxe.ds.StringMap@137();
    var dataOut = new haxe.io.BytesOutput@6880();
    // alloc_array@333
    // <none>@334
    var textures = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var normalMaps = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var specMaps = <none>(alloc_array([missing expr], 0));
    var tmap = new haxe.ds.StringMap@137();
    var whiteDefault.tex = new h3d.mat.Texture@340(16, 16, null, null);
    whiteDefault.tex = new h3d.mat.Texture@340("white");
    // clear@2612
    whiteDefault.tex.clear(16777215, 1, null);
    // capturePixels@2621
    // toDDS@2919
    var whiteDefault.bytes = whiteDefault.tex.capturePixels(null, null, null).toDDS();
    var normalDefault.tex = new h3d.mat.Texture@340(16, 16, null, null);
    normalDefault.tex = new h3d.mat.Texture@340("normal");
    // clear@2612
    normalDefault.tex.clear(8421631, 1, null);
    // capturePixels@2621
    // toDDS@2919
    var normalDefault.bytes = normalDefault.tex.capturePixels(null, null, null).toDDS();
    var specDefault.tex = new h3d.mat.Texture@340(16, 16, null, null);
    specDefault.tex = new h3d.mat.Texture@340("spec");
    // clear@2612
    specDefault.tex.clear(255, 1, null);
    // capturePixels@2621
    // toDDS@2919
    var specDefault.bytes = specDefault.tex.capturePixels(null, null, null).toDDS();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "???";
    // <none>@334
    var matName = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = textures;
    // closure capture
    <construct0>().1 = normalMaps;
    // closure capture
    <construct0>().2 = specMaps;
    // closure capture
    <construct0>().3 = tmap;
    // closure capture
    <construct0>().4 = matName;
    // closure capture
    <construct0>().5 = reg1;
    // closure capture
    <construct0>().6 = whiteDefault.tex;
    // closure capture
    <construct0>().7 = whiteDefault.bytes;
    // closure capture
    <construct0>().8 = normalDefault.tex;
    // closure capture
    <construct0>().9 = normalDefault.bytes;
    // closure capture
    <construct0>().10 = specDefault.tex;
    // closure capture
    <construct0>().11 = specDefault.bytes;
    // closure : <none>@33714
    var packTexture = (sourcePath: other, texPath: <none>, normalMap: <none>, specMap: <none>, _: <none>) -> {
      var t = null;
      if (normalMap == null) {
        return null;
      }
      // loadTexture@29019
      var tmp = sourcePath.5.loadTexture(texPath, normalMap);
      var ntex = if (specMap == null) {
        null;
      } else {
        // loadTexture@29019
        sourcePath.5.loadTexture(texPath, specMap);
      };
      var stex = if (reg4 == null) {
        null;
      } else {
        // loadTexture@29019
        sourcePath.5.loadTexture(texPath, reg4);
      };
      // __add__@21
      if (ntex == null) {
      }
      // __add__@21
      if (stex == null) {
      }
      // __add__@21
      var key = normalMap + "/" + ntex.name + stex.name;
      // get@532
      t = sourcePath.3.get(key);
      if (t != null) {
        return t;
      }
      // __add__@21
      // update@29018
      sourcePath.5.update("Packing " + key);
      if (tmp == sourcePath.6) {
      } else {
        // __add__@21
        // getBytes@15993
      }
      // fromBytes@11802
      // toImage@11788
      var realTex = fromBytes(tmp.name, getBytes("res/" + tmp.name)).toImage();
      while (sourcePath.5.mipLevels > 0) {
        var mipLevel = 0;
        mipLevel++;
        // toTexture@7802
        var texture = realTex.toTexture();
        if (1 << sourcePath.5.mipLevels - mipLevel - 1 > texture.width >> mipLevel) {
          var size = 1 << sourcePath.5.mipLevels - mipLevel - 1;
        }
        size = texture.width >> mipLevel;
        [missing expr][0] = [unknown enum variant];
        var resizedTex = new h3d.mat.Texture@340(size, size, [missing expr], texture.format);
        resizedTex = new h3d.mat.Texture@340(null, null, null);
        // toDDS@2919
        var texBytes = [missing expr].toDDS();
        // dispose@2617
        resizedTex.dispose();
        // dispose@2617
        texture.dispose();
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // fromBytes@11802
        // toImage@11788
        var mipLevelImage = fromBytes(tmp.name + "_" + mipLevel, texBytes).toImage();
        var pos = null;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = null;
        // <none>@334
        var posTex = <none>(alloc_array([missing expr], 1));
        while (sourcePath.0.length > 0) {
          var i = 0;
          i++;
          if (i % sourcePath.5.mipLevels != reg30) {
            continue;
          }
          if (sourcePath.0.length <= i) {
            var b = null;
          }
          b = sourcePath.0.array[i];
          // add@29942
          pos = b.add(mipLevelImage);
          if (pos != null) {
            if (posTex.length <= 0) {
              // __expand@84
              posTex.__expand(0);
            }
            posTex.array[0] = b;
            break;
          }
        }
        if (pos == null) {
          b = new h3d.mat.BigTexture@22846(sourcePath.0.length, sourcePath.5.atlasResolution >> reg30, 0);
          // push@64
          // add@29942
          pos = b.add(mipLevelImage);
          if (posTex.length <= 0) {
            // __expand@84
            posTex.__expand(0);
          }
          posTex.array[0] = b;
        }
        if (pos == null) {
          // __add__@21
          // __add__@21
          // getInfo@7796
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // getInfo@7796
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // thrown@23
          throw thrown("Could not atlas " + texPath + ". " + mipLevelImage.getInfo().width + "x" + mipLevelImage.getInfo().height + " does not fit atlas size " + sourcePath.5.atlasResolution + "x" + sourcePath.5.atlasResolution)
        }
        if (reg30 == 0) {
          if (posTex.length <= 0) {
          }
          t = {pos: pos, tex: posTex.array[0]};
        }
        // closure capture
        <construct0>().0 = sourcePath.4;
        // closure capture
        <construct0>().1 = sourcePath.5;
        // closure capture
        <construct0>().2 = texPath;
        // closure capture
        <construct0>().3 = normalMap;
        // closure capture
        <construct0>().4 = specMap;
        // closure capture
        <construct0>().5 = reg4;
        // closure capture
        <construct0>().6 = tmp;
        // closure capture
        <construct0>().7 = realTex;
        // closure capture
        <construct0>().8 = reg30;
        // closure capture
        <construct0>().9 = posTex;
        // closure capture
        <construct0>().10 = sourcePath.8;
        // closure capture
        <construct0>().11 = sourcePath.9;
        // closure capture
        <construct0>().12 = sourcePath.10;
        // closure capture
        <construct0>().13 = sourcePath.11;
        // closure : <none>@33715
        var packSub = (textures: other, tex: hl.types.ArrayObj, isSpec: h3d.mat.Texture, _: Bool) -> {
          if (textures.9.length <= 0) {
          }
          var t = if (tex.length <= textures.9.array[0].id) {
            null;
          } else {
            tex.array[textures.9.array[0].id];
          };
          if (t == null) {
            if (reg3) {
            }
            t = new h3d.mat.BigTexture@22846(tex.length, textures.1.atlasResolution >> textures.8, -8355585);
            if (textures.9.length <= 0) {
            }
            if (tex.length <= textures.9.array[0].id) {
              // __expand@84
              tex.__expand(textures.9.array[0].id);
            }
            tex.array[textures.9.array[0].id] = t;
          }
          // getInfo@7796
          var inf = textures.7.getInfo();
          if (isSpec == null) {
            var path = if (reg3) {
              textures.5;
            } else {
              textures.4;
            };
            if (path != null) {
              // __add__@21
              // __add__@21
              // __add__@21
              // __add__@21
              // push@64
            } else {
              // __add__@21
              // __add__@21
              if (textures.0.length <= 0) {
              }
              // __add__@21
              // __add__@21
              if (reg3) {
              }
              // __add__@21
              // __add__@21
              // push@64
            }
            tex = if (reg3) {
              textures.12;
            } else {
              textures.10;
            };
          }
          var texBytes = if (tex == textures.10) {
            textures.11;
          } else {
            if (tex == textures.12) {
              textures.13;
            } else {
              // __add__@21
              // getBytes@15993
              getBytes("res/" + tex.name);
            };
          };
          // fromBytes@11802
          // toImage@11788
          var realTex = fromBytes(tex.name, texBytes).toImage();
          // getInfo@7796
          var inf2 = realTex.getInfo();
          if (inf2.width == inf.width) {
          }
          if (inf2.height != inf.height) {
            if (tex != textures.10) {
              if (tex != textures.12) {
                // alloc_array@333
                if (reg3) {
                }
                // __add__@21
                alloc_array([missing expr], 4)[0] = "Normal map " + " has size not matching the albedo";
                // __add__@21
                // itos@24
                // __alloc__@16
                // __add__@21
                // __add__@21
                // itos@24
                // __alloc__@16
                // __add__@21
                // __add__@21
                // __add__@21
                alloc_array([missing expr], 4)[1] = "  Texture: " + tex.name + "(" + inf2.width + "x" + inf2.height + ")";
                // __add__@21
                // itos@24
                // __alloc__@16
                // __add__@21
                // __add__@21
                // itos@24
                // __alloc__@16
                // __add__@21
                // __add__@21
                // __add__@21
                alloc_array([missing expr], 4)[2] = "  Albedo: " + textures.3 + "(" + inf.width + "x" + inf.height + ")";
                // __add__@21
                // __add__@21
                if (textures.0.length <= 0) {
                }
                // __add__@21
                alloc_array([missing expr], 4)[3] = "  Model: " + textures.2 + "@" + textures.0.array[0];
                // <none>@334
                // join@61
                // push@64
              }
            }
          }
          // toTexture@7802
          var texture = realTex.toTexture();
          var size = if (1 << textures.1.mipLevels - textures.8 - 1 > inf.width >> textures.8) {
            1 << textures.1.mipLevels - textures.8 - 1;
          } else {
            inf.width >> textures.8;
          };
          alloc_array([missing expr], 4)[0] = [unknown enum variant];
          var resizedTex = new h3d.mat.Texture@340(size, size, textures.1.errors, texture.format);
          resizedTex = new h3d.mat.Texture@340(null, null, null);
          // toDDS@2919
          texBytes = [missing expr].toDDS();
          // dispose@2617
          resizedTex.dispose();
          // dispose@2617
          texture.dispose();
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          // fromBytes@11802
          // toImage@11788
          var submiplevelImage = fromBytes(textures.6.name + "_" + textures.8, texBytes).toImage();
          // add@29942
          if (t.add(submiplevelImage) == null) {
            // __add__@21
            // __add__@21
            // getInfo@7796
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
            // getInfo@7796
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
            // itos@24
            // __alloc__@16
            // __add__@21
            // thrown@23
            throw thrown("Could not atlas " + textures.2 + ". " + realTex.getInfo().width + "x" + realTex.getInfo().height + " does not fit atlas size " + textures.1.atlasResolution + "x" + textures.1.atlasResolution)
          }
        };
        packSub(sourcePath.1, ntex, false);
        packSub(sourcePath.2, stex, true);
      }
      // set@533
      sourcePath.3.set(key, t);
      // dispose@2617
      tmp.dispose();
      if (ntex != null) {
        // dispose@2617
        ntex.dispose();
      }
      if (stex != null) {
        // dispose@2617
        stex.dispose();
      }
      return t;
    };
    // alloc_array@333
    // <none>@334
    var indexStarts = <none>(alloc_array([missing expr], 0));
    var currentIndex = 0;
    var currentVertex = 0;
    // alloc_array@333
    // <none>@334
    var dataToStore = <none>(alloc_array([missing expr], 0));
    var geomAll = new hxd.fmt.hmd.Geometry@16985();
    geomAll.bounds = new h3d.col.Bounds@672();
    geomAll.bounds.xMin = 0;
    geomAll.bounds.xMax = 0;
    geomAll.bounds.yMin = 0;
    geomAll.bounds.yMax = 0;
    geomAll.bounds.zMin = 0;
    geomAll.bounds.zMax = 0;
    // alloc_bytes@14396
    // allocI32@53
    geomAll.indexCounts = allocI32(alloc_bytes(0), 0);
    geomAll.vertexFormat = get_POS3D_NORMAL();
    // push@64
    // push@64
    var modelRoot = new hxd.fmt.hmd.Model@747();
    modelRoot.name = "ROOT";
    modelRoot.geometry = 0;
    modelRoot.parent = -1;
    modelRoot.position = new hxd.fmt.hmd.Position@748();
    modelRoot.position.x = 0;
    modelRoot.position.y = 0;
    modelRoot.position.z = 0;
    modelRoot.position.sx = 1;
    modelRoot.position.sy = 1;
    modelRoot.position.sz = 1;
    modelRoot.position.qx = 0;
    modelRoot.position.qy = 0;
    modelRoot.position.qz = 0;
    // push@64
    if (null == null) {
    } else {
      // closure : <none>@28712
    }
    // findAll@4790
    while (findAll(reg1, hrt.prefab.$Model, null.<none>, true, null).length > 0) {
      if (findAll(reg1, hrt.prefab.$Model, null.<none>, true, null).length <= 0) {
        var m = null;
      }
      m = findAll(reg1, hrt.prefab.$Model, null.<none>, true, null).array[0];
      0++;
      // exists@534
      if (models.exists(m.source)) {
        continue;
      }
      if (null == null) {
      }
      // closure : <none>@24862
      // findParent@4791
      if (findParent(m, hrt.prefab.fx.$FX, null.<none>, null, null) != null) {
        continue;
      }
      var ignoreModel = false;
      if (m.animation != null) {
        continue;
      }
      while (this.ignoredPrefabs.length > 0) {
        if (this.ignoredPrefabs.length <= 0) {
          var shader = null;
        }
        shader = this.ignoredPrefabs.array[0];
        0++;
        // resolveClass@16335
        var cl = resolveClass(shader.name);
        if (cl != null) {
          if (m._children != null) {
          }
          while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
            if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
              var c = null;
            }
            c = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
            0++;
            // isOfType@387
            if (isOfType(c, cl)) {
              ignoreModel = true;
              break;
            }
          }
          if (m._parent != null) {
            if (m._parent._children != null) {
            }
            while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
              if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
                c = null;
              }
              c = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
              0++;
              // isOfType@387
              if (isOfType(c, cl)) {
                ignoreModel = true;
                break;
              }
            }
          }
        }
      }
      if (ignoreModel) {
        continue;
      }
      var sourcePath = m.source;
      // set@533
      models.set(m.source, true);
      var lib = null;
      // loadModel@4828
      // getMeshes@3905
      while (this.shared.loadModel(m.source, null).getMeshes(null).length > 0) {
        if (this.shared.loadModel(m.source, null).getMeshes(null).length <= 0) {
          m = null;
        }
        m = this.shared.loadModel(m.source, null).getMeshes(null).array[0];
        0++;
        // check@14
        if (h3d.prim.$HMDModel.check(m.primitive)) {
          m = m.primitive;
        }
        m = null;
        if (m != null) {
          lib = m.lib;
          break;
        }
      }
      if (lib == null) {
        continue;
      }
      // closure capture
      <construct0>().0 = materialConfigs;
      // closure capture
      <construct0>().1 = materialConfigLength;
      // closure capture
      <construct0>().2 = hmd;
      // closure capture
      <construct0>().3 = matName;
      // closure capture
      <construct0>().4 = this;
      // closure capture
      <construct0>().5 = packTexture;
      // closure capture
      <construct0>().6 = sourcePath;
      // closure capture
      <construct0>().7 = lib;
      // closure : <none>@33716
      var addMaterial = (mid: other, modelName: Int, _: <none>) -> {
        var m = if (mid.7.header.materials.length <= modelName) {
          null;
        } else {
          mid.7.header.materials.array[modelName];
        };
        var m2 = new hxd.fmt.hmd.Material@6532();
        m2.name = m.name;
        m2.props = m.props;
        m2.blendMode = m.blendMode;
        if (mid.3.length <= 0) {
          // __expand@84
          mid.3.__expand(0);
        }
        mid.3.array[0] = m.name;
        if (mid.7.header.models.length <= modelName) {
        }
        // closure : <none>@33717
        // makeMaterial@4745
        var heapsMat = mid.7.makeMaterial(mid.7.header.models.array[modelName], modelName, (path: other, _: <none>) -> {
          // loadTexture@29019
          return path.4.loadTexture(path.6, reg1);
        });
        var diffuseTexture = m.diffuseTexture;
        // getShader@3478
        var tshader = heapsMat.passes.getShader(h3d.shader.$Texture);
        if (tshader != null) {
          diffuseTexture = tshader.texture__.name;
        }
        var normalMap = m.normalMap;
        // getShader@3478
        var nmshader = heapsMat.passes.getShader(h3d.shader.$NormalMap);
        if (nmshader != null) {
          normalMap = nmshader.texture__.name;
        }
        var specularTexture = m.specularTexture;
        // getShader@3478
        var pshader = heapsMat.passes.getShader(h3d.shader.pbr.$PropsTexture);
        if (pshader != null) {
          specularTexture = pshader.texture__.name;
        } else {
          // getShader@3478
          pshader = heapsMat.passes.getShader(h3d.shader.$SpecularTexture);
          if (pshader != null) {
            specularTexture = pshader.texture__.name;
          }
        }
        var pos = mid.5(mid.6, diffuseTexture, normalMap, specularTexture);
        if (pos == null) {
          return null;
        }
        var matName = m.name;
        if (reg2 != "root") {
          // __add__@21
        }
        // __add__@21
        // __add__@21
        // __add__@21
        var key = mid.7.resource.entry.<field10>() + "" + "_" + matName;
        // field@15987
        var bk = field(mid.4.bakedMaterials, key);
        if (bk != null) {
          return bk;
        }
        // getMaterialKey@29023
        var materialKey = mid.4.getMaterialKey(heapsMat);
        // exists@534
        if (!mid.0.exists(materialKey)) {
          if (mid.1.length <= 0) {
            // __expand@332
            mid.1.__expand(0);
          }
          mid.1.bytes[0 << 2]++;
          mid.1.bytes[0 << 2] = mid.1.bytes[0 << 2];
          if (mid.1.length <= 0) {
          }
          // set@533
          mid.0.set(materialKey, mid.1.bytes[0 << 2]);
        }
        // get@532
        var materialConfig = mid.0.get(materialKey);
        // alloc_bytes@14396
        // allocI32@53
        // alloc_bytes@14396
        // allocI32@53
        // math_floor@619
        bk = {geomId: 0, indexCount: 0, indexStart: 0, lodIndexCount: allocI32(alloc_bytes(0), 0), lodIndexStart: allocI32(alloc_bytes(0), 0), materialConfig: materialConfig, texId: math_floor(pos.tex.id / mid.4.mipLevels), uvSX: pos.pos.su, uvSY: pos.pos.sv, uvX: pos.pos.du, uvY: pos.pos.dv};
        // setField@15989
        setField(mid.4.bakedMaterials, key, bk);
        // push@64
        return bk;
      };
      var offsetGeom = hmd.geometries.length;
      var offsetModels = hmd.models.length;
      // getData@4739
      var libData = lib.getData();
      while (lib.header.geometries.length > 0) {
        if (lib.header.geometries.length <= 0) {
          var g = null;
        }
        g = lib.header.geometries.array[0];
        0++;
        // hasInput@2700
        if (!geomAll.vertexFormat.hasInput("tangent", null)) {
          // hasInput@2700
          if (g.vertexFormat.hasInput("tangent", null)) {
            // append@2701
            geomAll.vertexFormat = geomAll.vertexFormat.append("tangent", 3);
          }
        }
        // hasInput@2700
        if (!geomAll.vertexFormat.hasInput("color", null)) {
          // hasInput@2700
          if (g.vertexFormat.hasInput("color", null)) {
            // getInput@2697
            // append@2701
            geomAll.vertexFormat = geomAll.vertexFormat.append("color", g.vertexFormat.getInput("color").type);
          }
        }
        var g2 = new hxd.fmt.hmd.Geometry@16985();
        g2.props = g.props;
        g2.vertexCount = 0;
        g2.vertexFormat = g.vertexFormat;
        // alloc_bytes@14396
        // allocI32@53
        g2.indexCounts = allocI32(alloc_bytes(0), 0);
        g2.bounds = g.bounds;
        geomAll.bounds.xMin = g2.bounds.xMin;
        geomAll.bounds.xMax = g2.bounds.xMax;
        geomAll.bounds.yMin = g2.bounds.yMin;
        geomAll.bounds.yMax = g2.bounds.yMax;
        geomAll.bounds.zMin = g2.bounds.zMin;
        geomAll.bounds.zMax = g2.bounds.zMax;
        // push@64
        // push@64
        currentVertex = currentVertex + g.vertexCount;
        // alloc_bytes@14396
        // allocI32@53
        var arr = allocI32(alloc_bytes(0), 0);
        while (g.indexCounts.length > 0) {
          if (g.indexCounts.length <= 0) {
            var i = 0;
          }
          i = g.indexCounts.bytes[0 << 2];
          0++;
          // push@302
          currentIndex = currentIndex + i;
          // push@302
        }
        // push@64
      }
      var root = true;
      while (lib.header.models.length > 0) {
        if (lib.header.models.length <= 0) {
          m = null;
        }
        m = lib.header.models.array[0];
        0++;
        var lods = null;
        if (m.lods != null) {
          var hasLod = true;
        }
        hasLod = false;
        if (hasLod) {
          // isLOD@4712
          if (m.isLOD()) {
            continue;
          }
          // alloc_array@333
          // <none>@334
          while (m.lods.length > 0) {
            if (m.lods.length <= 0) {
              var lod = 0;
            }
            lod = m.lods.bytes[0 << 2];
            0++;
            if (lib.header.models.length <= lod) {
            }
            // push@64
          }
          lods = <none>(alloc_array([missing expr], 0));
        }
        // getLODInfos@4715
        var lodInfos = m.getLODInfos();
        if (lodInfos.lodLevel > 0) {
          continue;
        }
        if (lodInfos.lodLevel == 0) {
          // findLODs@4748
          lods = lib.findLODs(lodInfos.modelName, m);
        }
        ignoreModel = false;
        var m2 = new hxd.fmt.hmd.Model@747();
        m2.name = m.name;
        if (m.props != null) {
          // copy@78
        }
        m2.props = null;
        if (m2.props != null) {
          // remove@74
        }
        if (0 > m.parent) {
        }
        m2.parent = m.parent + offsetModels;
        m2.follow = m.follow;
        m2.position = m.position;
        if (0 > m.geometry) {
        }
        m2.geometry = m.geometry + offsetGeom;
        if (hasLod) {
          // alloc_bytes@14396
          // allocI32@53
        }
        m2.lods = null;
        if (m.materials != null) {
          // alloc_bytes@14396
          // allocI32@53
          m2.materials = allocI32(alloc_bytes(0), 0);
          while (m.materials.length > 0) {
            if (m.materials.length <= 0) {
            }
            reg114++;
            var index = 0;
            var mid = m.materials.bytes[0 << 2];
            while (this.ignoredMaterials.length > 0) {
              if (this.ignoredMaterials.length <= 0) {
                var ignoredMat = null;
              }
              ignoredMat = this.ignoredMaterials.array[0];
              0++;
              if (lib.header.materials.length <= mid) {
              }
              // indexOf@5
              if (lib.header.materials.array[mid].name.indexOf(ignoredMat.name, null) == 0) {
                ignoreModel = true;
                break;
              }
            }
            if (ignoreModel) {
              break;
            }
            if (root) {
            }
            // getObjectName@4711
            var mat = addMaterial(mid, m.getObjectName());
            if (mat != null) {
              mat.geomId = m2.geometry;
              if (lib.header.geometries.length <= m.geometry) {
              }
              if (lib.header.geometries.array[m.geometry].indexCounts.length <= index) {
              }
              mat.indexCount = lib.header.geometries.array[m.geometry].indexCounts.bytes[index << 2];
              if (indexStarts.length <= m2.geometry) {
              }
              if (indexStarts.array[m2.geometry].length <= index) {
              }
              mat.indexStart = indexStarts.array[m2.geometry].bytes[index << 2];
              if (hasLod) {
                // alloc_bytes@14396
                // allocI32@53
                mat.lodIndexCount = allocI32(alloc_bytes(0), 0);
                // alloc_bytes@14396
                // allocI32@53
                mat.lodIndexStart = allocI32(alloc_bytes(0), 0);
                // resize@321
                mat.lodIndexCount.resize(lods.length);
                // resize@321
                mat.lodIndexStart.resize(lods.length);
                while (lods.length > 0) {
                  if (lods.length <= 0) {
                    lod = null;
                  }
                  lod = lods.array[0];
                  i = 0;
                  i++;
                  if (lib.header.geometries.length <= lod.geometry) {
                    var geom = null;
                  }
                  geom = lib.header.geometries.array[lod.geometry];
                  if (geom.indexCounts.length <= index) {
                  }
                  if (mat.lodIndexCount.length <= i) {
                    // __expand@332
                    mat.lodIndexCount.__expand(i);
                  }
                  mat.lodIndexCount.bytes[i << 2] = geom.indexCounts.bytes[index << 2];
                  if (indexStarts.length <= lod.geometry + offsetGeom) {
                  }
                  if (indexStarts.array[lod.geometry + offsetGeom].length <= index) {
                  }
                  if (mat.lodIndexStart.length <= i) {
                    // __expand@332
                    mat.lodIndexStart.__expand(i);
                  }
                  mat.lodIndexStart.bytes[i << 2] = indexStarts.array[lod.geometry + offsetGeom].bytes[index << 2];
                }
              }
              // push@302
            }
          }
        }
        if (m.skin != null) {
          // __add__@21
          // __add__@21
          // __add__@21
          // __add__@21
          // push@64
        }
        // push@64
        root = false;
      }
    }
    // alloc_bytes@14396
    // allocI32@53
    while (hmd.materials.length > 0) {
      i = 0;
      i++;
      // push@302
    }
    modelRoot.materials = allocI32(alloc_bytes(0), 0);
    // append@2701
    geomAll.vertexFormat = geomAll.vertexFormat.append("uv", 2);
    var highPrecFormat = geomAll.vertexFormat;
    // check@14
    var fs = if (hxd.fs.$LocalFileSystem.check(hxd.res.$Loader.currentInstance.fs)) {
      hxd.res.$Loader.currentInstance.fs;
    } else {
      null;
    };
    if (fs != null) {
      // split@7
      var dirPath = if (this.shared.currentPath.split(".prefab").length <= 0) {
        null;
      } else {
        this.shared.currentPath.split(".prefab").array[0];
      };
      // __add__@21
      // getConvertRule@25601
      var config = fs.convert.getConvertRule(dirPath + ".fbx");
      this.meshConvertRule = config.cmd.paramsStr;
      // field@15987
      var lowp = field(config.cmd.params, "lowp");
      if (lowp != null) {
        // alloc_array@333
        // <none>@334
        var lowpInputs = <none>(alloc_array([missing expr], 0));
        i = new haxe.iterators.ArrayIterator@8845(geomAll.vertexFormat.inputs);
        while (i.hasNext()) {
          i = i.next();
          // remapPrecision@33718
          // field@15987
          var precStr = field(lowp, remapPrecision(i.name));
          var prec = 0;
          if (precStr != null) {
            if (precStr == null) {
              // thrown@23
              throw thrown("unsupported precision")
            }
            if (precStr != null) {
              if (precStr.length == 3) {
                // string_compare@2484
              }
            }
            if (string_compare(precStr.bytes, "f16", precStr.length) != 0) {
              if (precStr != null) {
                if (precStr.length == 3) {
                  // string_compare@2484
                }
              }
            }
            if (string_compare(precStr.bytes, "f32", precStr.length) != 0) {
              if (precStr != null) {
                if (precStr.length == 2) {
                  // string_compare@2484
                }
              }
            }
            if (string_compare(precStr.bytes, "s8", precStr.length) != 0) {
              if (precStr != null) {
                if (precStr.length == 2) {
                  // string_compare@2484
                }
              }
            }
            if (string_compare(precStr.bytes, "u8", precStr.length) != 0) {
              // thrown@23
              throw thrown("unsupported precision")
              prec = 1;
              prec = 0;
              prec = 3;
            }
            prec = 2;
          }
          // push@64
        }
        // make@2726
        geomAll.vertexFormat = make(lowpInputs);
      }
    }
    geomAll.vertexCount = currentVertex;
    geomAll.vertexPosition = dataOut.b.pos;
    if (3 > geomAll.vertexFormat.stride) {
      // pushError@29020
      reg1.pushError("No model found in data");
      if (prevTimeout) {
        timeoutTick();
      }
      // set_allowTimeout@16256
      return;
    }
    while (dataToStore.length > 0) {
      if (dataToStore.length <= 0) {
        var inf = null;
      }
      inf = dataToStore.array[0];
      0++;
      g = inf.g;
      g.vertexPosition = dataOut.b.pos;
      // alloc_array@333
      // <none>@334
      var _ = new haxe.iterators.ArrayIterator@8845(highPrecFormat.inputs);
      while (_.hasNext()) {
        _ = _.next();
      }
      if (!geomAll.vertexFormat.hasLowPrecision) {
        while (geomAll.vertexFormat.stride * inf.origin.vertexCount > 0) {
          i = 0;
          i++;
          if ([missing expr].vertexes.length <= i) {
          }
          if ([missing expr].vertexes.bytes[i << 2] == 0) {
          }
        }
        break;
      }
      i = new haxe.iterators.ArrayIterator@8845(geomAll.vertexFormat.inputs);
      while (i.hasNext()) {
        i = i.next();
        if (i.type == 9) {
        }
      }
      while (inf.origin.vertexCount > 0) {
        i = 0;
        i++;
        var p = 0;
        while (highPrecFormat.inputs.length > 0) {
          if (highPrecFormat.inputs.length <= 0) {
            m = null;
          }
          m = highPrecFormat.inputs.array[0];
          0++;
          _ = 0;
          while (m.size > _) {
            _++;
            if ([missing expr].vertexes.length <= i * geomAll.vertexFormat.stride + p) {
            }
            switch (m.prec) {
              case 0:
                if ([missing expr].vertexes.bytes[i * geomAll.vertexFormat.stride + p << 2] == 0) {
                }
              case 1:
              case 2:
              case 3:
            }
            p++;
          }
          switch (m.prec) {
            case 0:
            case 1:
            case 2:
          }
          switch (m.size * 1 && 3) {
            case 0:
            case 1:
            case 2:
            case 3:
          }
        }
      }
    }
    while (dataToStore.length > 0) {
      if (dataToStore.length <= 0) {
        inf = null;
      }
      inf = dataToStore.array[0];
      0++;
      g = inf.g;
      var dataPos = inf.origin.indexPosition;
      if (inf.origin.vertexCount <= 65536) {
        var read16 = true;
      }
      read16 = false;
      if (geomAll.vertexCount <= 65536) {
        var write16 = true;
      }
      write16 = false;
      while (65536 > 0) {
        i = 0;
        i++;
        if (read16) {
          if (inf.data.length <= dataPos + i << 1 + 1) {
            var idx = 0;
          }
          idx = idx;
        }
        idx = dataPos + i << 2;
        if (write16) {
        }
      }
    }
    var out = new haxe.io.BytesOutput@6880();
    var w = new hxd.fmt.hmd.Writer@27956(out);
    this.texturesCount = textures.length;
    while (textures.length > 0) {
      reg104++;
      if (textures.length <= 0) {
      }
      // closure capture
      <construct0>().0 = <none>(alloc_array([missing expr], 0));
      // closure capture
      <construct0>().1 = textures.array[0];
      // closure : <none>@33729
    }
    while (normalMaps.length > 0) {
      reg104++;
      if (normalMaps.length <= 0) {
      }
      // closure capture
      <construct0>().0 = <none>(alloc_array([missing expr], 0));
      // closure capture
      <construct0>().1 = normalMaps.array[0];
      // closure : <none>@33730
    }
    while (specMaps.length > 0) {
      reg104++;
      if (specMaps.length <= 0) {
      }
      // closure capture
      <construct0>().0 = <none>(alloc_array([missing expr], 0));
      // closure capture
      <construct0>().1 = specMaps.array[0];
      // closure : <none>@33731
    }
    this.version = 5;
    this.sighash = "specular";
    if (prevTimeout) {
      timeoutTick();
    }
  }

  function getMaterialKey(_: h3d.mat.Material): <none> {
    var pbrProps = material.props;
    // print@16673
    var key = print(pbrProps, null, null);
    // loadMaterialProps@24697
    var props = h3d.mat.$MaterialSetup.current.loadMaterialProps(material);
    if (props != null) {
      var matLibPath = props["__ref"];
      if (matLibPath != null) {
        var matName = props["name"];
        // get@532
        var shaderKey = this.shaderKeyCache.get(matName);
        if (shaderKey == null) {
          // load@11797
          // toPrefab@11790
          var prefab = hxd.res.$Loader.currentInstance.load(matLibPath).toPrefab();
          var libMat = prefab.reloadedVersion().<field11>(hrt.prefab.$Material, matName, null);
          shaderKey = "";
          if (libMat._children != null) {
          }
          while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
            if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
              var c = null;
            }
            c = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
            0++;
            // serialize@4805
            // print@16673
            // __add__@21
            shaderKey = shaderKey + print(c.serialize(), null, null);
          }
          // set@533
          this.shaderKeyCache.set(matName, shaderKey);
        }
        // __add__@21
        key = key + shaderKey;
      }
    }
    return key;
  }

  function saveLibrary(_: <none>) {
    var path = if (filePath != null) {
      filePath;
    } else {
      this.shared.prefabSource;
    };
    if (path == null) {
      // thrown@23
      throw thrown("There is no destination path for saving the model library")
    }
    var root = new hrt.prefab.Prefab@774(null, null);
    // addChild@4776
    root.addChild(this);
    // serialize@4805
    // print@16673
    var content = print(root.serialize(), null, null);
    // __add__@21
    // saveContent@15991
    saveContent("res/" + path, content);
  }

  function __makeInternal(_: hrt.prefab.ContextShared): hrt.prefab.Prefab {
    if (this.cache.wasMade) {
      return this;
    }
    if (this.cache.hmdPrim == null) {
      // getPrefabDatPath@4825
      // loadModel@4828
      // toMesh@3922
      // check@14
      if (h3d.prim.$HMDModel.check(this.shared.loadModel(this.shared.getPrefabDatPath("model", "hmd", this.name), null).toMesh().primitive)) {
      }
      this.cache.hmdPrim = null;
    }
    this.cache.wasMade = true;
    if (this.cache.geomBounds == null) {
      // alloc_array@333
      // <none>@334
      while (this.cache.hmdPrim.lib.header.geometries.length > 0) {
        if (this.cache.hmdPrim.lib.header.geometries.length <= 0) {
          var g = null;
        }
        g = this.cache.hmdPrim.lib.header.geometries.array[0];
        0++;
        // push@64
      }
      this.cache.geomBounds = <none>(alloc_array([missing expr], 0));
    }
    this.cache.hmdPrim.curMaterial = -1;
    if (this.cache.shader == null) {
      var pbrMaterialSetup = h3d.mat.$MaterialSetup.current;
      this.cache.shader = new hrt.prefab.l3d.modellibrary.AtlasShader@6527();
      this.cache.shader.constModified = true;
      this.cache.shader.GLOSS__ = pbrMaterialSetup.<field4>();
      this.cache.shader.mipStart__ = this.mipStart;
      this.cache.shader.mipEnd__ = this.mipEnd;
      this.cache.shader.mipPower__ = this.mipPower;
      this.cache.shader.mipNumber__ = this.mipLevels;
      this.cache.shader.constModified = true;
      this.cache.shader.AUTO_LOD__ = this.autoLod;
      // getPrefabDatPath@4825
      var tex = this.shared.root2d(this.shared.getPrefabDatPath("texture", "dds", this.name), null);
      try {
        // getPrefabDatPath@4825
        var tnormal = this.shared.root2d(this.shared.getPrefabDatPath("normal", "dds", this.name), null);
      }
      // caught@2493
      // isOfType@387
      if (isOfType(caught(this.cache.hmdPrim.lib.header.geometries.array[0]).__exceptionMessage(), hxd.fs.$NotFound)) {
        tnormal = null;
      } else {
        throw this.cache.hmdPrim.lib.header.geometries.array[0]
      }
      try {
        // getPrefabDatPath@4825
        var tspec = this.shared.root2d(this.shared.getPrefabDatPath("specular", "dds", this.name), null);
      }
      // caught@2493
      // isOfType@387
      if (isOfType(caught(caught(this.cache.hmdPrim.lib.header.geometries.array[0]).__exceptionMessage()).__exceptionMessage(), hxd.fs.$NotFound)) {
        tspec = null;
      } else {
        throw caught(this.cache.hmdPrim.lib.header.geometries.array[0]).__exceptionMessage()
      }
      // set_wrap@2624
      // set_wrap@2624
      // set_wrap@2624
      if (this.texturesCount != 1) {
        // isOfType@387
      }
      if (!isOfType(tex, h3d.mat.$TextureArray)) {
        this.cache.shader.constModified = true;
        this.cache.shader.singleTexture__ = true;
        this.cache.shader.texture__ = tex;
        this.cache.shader.normalMap__ = tnormal;
        this.cache.shader.specular__ = tspec;
      } else {
        this.cache.shader.textures__ = tex;
        this.cache.shader.normalMaps__ = tnormal;
        this.cache.shader.speculars__ = tspec;
      }
      this.cache.shader.constModified = true;
      if (tnormal != null) {
      }
      this.cache.shader.hasNormal__ = false;
      this.cache.shader.constModified = true;
      if (tspec != null) {
      }
      this.cache.shader.hasPbr__ = false;
    }
    return this;
  }

  function getPrim(): h3d.prim.HMDModel {
    return this.cache.hmdPrim;
  }

  function isForbiddenShader(_: Dynamic): Bool {
    while (this.forbiddenShaderTypes.length > 0) {
      if (this.forbiddenShaderTypes.length <= 0) {
        var type = null;
      }
      type = this.forbiddenShaderTypes.array[0];
      0++;
      // isOfType@387
      if (isOfType(s, type)) {
        return true;
      }
    }
    return false;
  }

  function compression() {
    var convert = new hxd.fs.CompressIMG@27963("png,tga,jpg,jpeg,dds,envd,envs", "dds");
    convert.params = {format: "BC3"};
    if ([missing expr]) {
    }
    new haxe.io.Path@10522(null.baseDir).ext = "dat";
    // toString@16006
    // __add__@21
    // __add__@21
    // __add__@21
    var datDir = new haxe.io.Path@10522(null.baseDir).toString() + "/" + this.name + "/";
    convert.dstPath = datDir;
    // exists@11796
    if (!hxd.res.$Loader.currentInstance.exists(convert.dstPath)) {
      // createDirectory@444
      createDirectory(convert.dstPath);
    }
    // closure capture
    <construct0>().0 = convert;
    // closure capture
    <construct0>().1 = datDir;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@33736
    var convertFile = (name: other, _: <none>) -> {
      // __add__@21
      // update@29018
      name.2.update("Compress " + reg1);
      // __add__@21
      var filename = reg1 + ".dds";
      // __add__@21
      name.0.srcPath = name.1 + filename;
      name.0.originalFilename = filename;
      // getBytes@33737
      name.0.srcBytes = getBytes(name.0.srcPath);
      // convert@33734
      name.0.convert();
      var success = false;
      // alloc_array@333
      alloc_array([missing expr], 4)[0] = "BC1";
      alloc_array([missing expr], 4)[1] = "BC3";
      alloc_array([missing expr], 4)[2] = "dds_BC1";
      alloc_array([missing expr], 4)[3] = "dds_BC3";
      // <none>@334
      while (<none>(alloc_array([missing expr], 4)).length > 0) {
        if (<none>(alloc_array([missing expr], 4)).length <= 0) {
          var fmt = null;
        }
        fmt = <none>(alloc_array([missing expr], 4)).array[0];
        0++;
        try {
          // __add__@21
          // __add__@21
          // __add__@21
          // __add__@21
          var compressedTex = name.1 + reg1 + "_" + fmt + ".dds";
          // exists@407
          if (exists(compressedTex)) {
            // deleteFile@447
            deleteFile(name.0.srcPath);
          }
          // rename@412
          rename(compressedTex, name.0.srcPath);
          success = true;
          break;
        }
      }
      if (!success) {
        // __add__@21
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("Failed to replace compressed texture in " + name.1 + " to " + name.0.srcPath)
      }
    };
    convertFile("texture");
    convertFile("normal");
    convertFile("specular");
  }

  function make(_: hrt.prefab.ContextShared): hrt.prefab.Prefab {
    if (this.shared == sh) {
      sh = null;
    }
    if (sh == null) {
    }
    if (!this.shared.isInstance) {
      // makeClone@4768
      return this.makeClone(sh);
    }
    // shouldBeInstanciated@4808
    if (!this.shouldBeInstanciated()) {
      return this;
    }
    // __makeInternal@29025
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@4816
    this.copyFromDynamic(obj);
    this.bakedMaterials = obj["bakedMaterials"];
    if (obj["texturesCount"] != null) {
    }
    this.texturesCount = 0;
    if (obj["ignoredMaterials"] == null) {
      // alloc_array@333
      // <none>@334
    } else {
      var _a = obj["ignoredMaterials"];
      // alloc_array@333
      // <none>@334
      var target = <none>(alloc_array([missing expr], 0));
      // get_length@552
      // resize@83
      target.resize(_a.get_length());
      while (_a.get_length() > 0) {
        // get_length@552
        var _elem = _a.array(0);
        var idx = 0;
        idx++;
        if (_elem != null) {
        }
        if (target.length <= idx) {
          // __expand@84
          target.__expand(idx);
        }
        target.array[idx] = null;
      }
    }
    this.ignoredMaterials = target;
    if (obj["ignoredPrefabs"] == null) {
      // alloc_array@333
      // <none>@334
    } else {
      _a = obj["ignoredPrefabs"];
      // alloc_array@333
      // <none>@334
      target = <none>(alloc_array([missing expr], 0));
      // get_length@552
      // resize@83
      target.resize(_a.get_length());
      while (_a.get_length() > 0) {
        // get_length@552
        _elem = _a.array(0);
        idx = 0;
        idx++;
        if (_elem != null) {
        }
        if (target.length <= idx) {
          // __expand@84
          target.__expand(idx);
        }
        target.array[idx] = null;
      }
    }
    this.ignoredPrefabs = target;
    if (obj["ignoredObjectNames"] == null) {
      // alloc_array@333
      // <none>@334
    } else {
      _a = obj["ignoredObjectNames"];
      // alloc_array@333
      // <none>@334
      target = <none>(alloc_array([missing expr], 0));
      // get_length@552
      // resize@83
      target.resize(_a.get_length());
      while (_a.get_length() > 0) {
        // get_length@552
        _elem = _a.array(0);
        idx = 0;
        idx++;
        if (_elem != null) {
        }
        if (target.length <= idx) {
          // __expand@84
          target.__expand(idx);
        }
        target.array[idx] = null;
      }
    }
    this.ignoredObjectNames = target;
    if (obj["preserveObjectNames"] == null) {
      // alloc_array@333
      // <none>@334
    } else {
      _a = obj["preserveObjectNames"];
      // alloc_array@333
      // <none>@334
      target = <none>(alloc_array([missing expr], 0));
      // get_length@552
      // resize@83
      target.resize(_a.get_length());
      while (_a.get_length() > 0) {
        // get_length@552
        _elem = _a.array(0);
        idx = 0;
        idx++;
        if (_elem != null) {
        }
        if (target.length <= idx) {
          // __expand@84
          target.__expand(idx);
        }
        target.array[idx] = null;
      }
    }
    this.preserveObjectNames = target;
    if (obj["meshConvertRule"] != null) {
    }
    this.meshConvertRule = "";
    if (obj["mipEnd"] != null) {
    }
    this.mipEnd = 0;
    if (obj["mipStart"] != null) {
    }
    this.mipStart = 0;
    if (obj["mipPower"] != null) {
    }
    this.mipPower = 0;
    if (obj["mipLevels"] != null) {
    }
    this.mipLevels = 1;
    if (obj["compress"] != null) {
    }
    this.compress = true;
    if (obj["version"] != null) {
    }
    this.version = 0;
    if (obj["atlasResolution"] != null) {
    }
    this.atlasResolution = 4096;
    if (obj["autoLod"] != null) {
    }
    if (obj["autoLod"]) {
    }
    this.autoLod = false;
    if (obj["sighash"] != null) {
    }
    this.sighash = "";
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4817
    this.copyFromOther(obj);
    obj = obj;
    this.bakedMaterials = obj.bakedMaterials;
    this.texturesCount = obj.texturesCount;
    this.ignoredMaterials = obj.ignoredMaterials;
    this.ignoredPrefabs = obj.ignoredPrefabs;
    this.ignoredObjectNames = obj.ignoredObjectNames;
    this.preserveObjectNames = obj.preserveObjectNames;
    this.meshConvertRule = obj.meshConvertRule;
    this.mipEnd = obj.mipEnd;
    this.mipStart = obj.mipStart;
    this.mipPower = obj.mipPower;
    this.mipLevels = obj.mipLevels;
    this.compress = obj.compress;
    this.version = obj.version;
    this.atlasResolution = obj.atlasResolution;
    this.autoLod = obj.autoLod;
    this.sighash = obj.sighash;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4818
    obj = this.copyToDynamic(obj);
    if (this.bakedMaterials != null) {
      obj["bakedMaterials"] = this.bakedMaterials;
    }
    if (this.texturesCount != 0) {
      obj["texturesCount"] = this.texturesCount;
    }
    if (this.ignoredMaterials.length > 0) {
      if (this.ignoredMaterials == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
      } else {
        var _a = this.ignoredMaterials;
        // alloc_array@333
        // <none>@334
        var target = <none>(alloc_array([missing expr], 0));
        // get_length@552
        // resize@83
        target.resize(_a.get_length());
        while (_a.get_length() > 0) {
          // get_length@552
          var _elem = _a.array(0);
          var idx = 0;
          idx++;
          if (_elem != null) {
          }
          if (target.length <= idx) {
            // __expand@84
            target.__expand(idx);
          }
          target.array[idx] = null;
        }
      }
      obj["ignoredMaterials"] = target;
    }
    if (this.ignoredPrefabs.length > 0) {
      if (this.ignoredPrefabs == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
      } else {
        _a = this.ignoredPrefabs;
        // alloc_array@333
        // <none>@334
        target = <none>(alloc_array([missing expr], 0));
        // get_length@552
        // resize@83
        target.resize(_a.get_length());
        while (_a.get_length() > 0) {
          // get_length@552
          _elem = _a.array(0);
          idx = 0;
          idx++;
          if (_elem != null) {
          }
          if (target.length <= idx) {
            // __expand@84
            target.__expand(idx);
          }
          target.array[idx] = null;
        }
      }
      obj["ignoredPrefabs"] = target;
    }
    if (this.ignoredObjectNames.length > 0) {
      if (this.ignoredObjectNames == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
      } else {
        _a = this.ignoredObjectNames;
        // alloc_array@333
        // <none>@334
        target = <none>(alloc_array([missing expr], 0));
        // get_length@552
        // resize@83
        target.resize(_a.get_length());
        while (_a.get_length() > 0) {
          // get_length@552
          _elem = _a.array(0);
          idx = 0;
          idx++;
          if (_elem != null) {
          }
          if (target.length <= idx) {
            // __expand@84
            target.__expand(idx);
          }
          target.array[idx] = null;
        }
      }
      obj["ignoredObjectNames"] = target;
    }
    if (this.preserveObjectNames.length > 0) {
      if (this.preserveObjectNames == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
      } else {
        _a = this.preserveObjectNames;
        // alloc_array@333
        // <none>@334
        target = <none>(alloc_array([missing expr], 0));
        // get_length@552
        // resize@83
        target.resize(_a.get_length());
        while (_a.get_length() > 0) {
          // get_length@552
          _elem = _a.array(0);
          idx = 0;
          idx++;
          if (_elem != null) {
          }
          if (target.length <= idx) {
            // __expand@84
            target.__expand(idx);
          }
          target.array[idx] = null;
        }
      }
      obj["preserveObjectNames"] = target;
    }
    if (this.meshConvertRule != "") {
      obj["meshConvertRule"] = this.meshConvertRule;
    }
    if (this.mipEnd != 0) {
      obj["mipEnd"] = this.mipEnd;
    }
    if (this.mipStart != 0) {
      obj["mipStart"] = this.mipStart;
    }
    if (this.mipPower != 0) {
      obj["mipPower"] = this.mipPower;
    }
    if (this.mipLevels != 1) {
      obj["mipLevels"] = this.mipLevels;
    }
    if (this.compress != true) {
      obj["compress"] = this.compress;
    }
    if (this.version != 0) {
      obj["version"] = this.version;
    }
    if (this.atlasResolution != 4096) {
      obj["atlasResolution"] = this.atlasResolution;
    }
    if (this.autoLod != false) {
      obj["autoLod"] = this.autoLod;
    }
    if (this.sighash != "") {
      obj["sighash"] = this.sighash;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4819
    this.postCloneInit();
    // alloc_array@333
    // <none>@334
    this.errors = <none>(alloc_array([missing expr], 0));
    this.killAlpha = new h3d.shader.KillAlpha@6528(0.5);
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = h3d.shader.pbr.$PropsTexture;
    alloc_array([missing expr], 3)[1] = h3d.shader.$Texture;
    alloc_array([missing expr], 3)[2] = h3d.shader.$NormalMap;
    // <none>@334
    this.forbiddenShaderTypes = <none>(alloc_array([missing expr], 3));
  }
}

static function <none>(o: h3d.scene.Object): h3d.scene.Mesh {
  // check@14
  if (h3d.scene.$Mesh.check(o)) {
  }
  return null;
}

static function <none>(textures: other, tex: hl.types.ArrayObj, isSpec: h3d.mat.Texture, _: Bool) {
  if (textures.9.length <= 0) {
  }
  var t = if (tex.length <= textures.9.array[0].id) {
    null;
  } else {
    tex.array[textures.9.array[0].id];
  };
  if (t == null) {
    if (reg3) {
    }
    t = new h3d.mat.BigTexture@22846(tex.length, textures.1.atlasResolution >> textures.8, -8355585);
    if (textures.9.length <= 0) {
    }
    if (tex.length <= textures.9.array[0].id) {
      // __expand@84
      tex.__expand(textures.9.array[0].id);
    }
    tex.array[textures.9.array[0].id] = t;
  }
  // getInfo@7796
  var inf = textures.7.getInfo();
  if (isSpec == null) {
    var path = if (reg3) {
      textures.5;
    } else {
      textures.4;
    };
    if (path != null) {
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      // push@64
    } else {
      // __add__@21
      // __add__@21
      if (textures.0.length <= 0) {
      }
      // __add__@21
      // __add__@21
      if (reg3) {
      }
      // __add__@21
      // __add__@21
      // push@64
    }
    tex = if (reg3) {
      textures.12;
    } else {
      textures.10;
    };
  }
  var texBytes = if (tex == textures.10) {
    textures.11;
  } else {
    if (tex == textures.12) {
      textures.13;
    } else {
      // __add__@21
      // getBytes@15993
      getBytes("res/" + tex.name);
    };
  };
  // fromBytes@11802
  // toImage@11788
  var realTex = fromBytes(tex.name, texBytes).toImage();
  // getInfo@7796
  var inf2 = realTex.getInfo();
  if (inf2.width == inf.width) {
  }
  if (inf2.height != inf.height) {
    if (tex != textures.10) {
      if (tex != textures.12) {
        // alloc_array@333
        if (reg3) {
        }
        // __add__@21
        alloc_array([missing expr], 4)[0] = "Normal map " + " has size not matching the albedo";
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // __add__@21
        alloc_array([missing expr], 4)[1] = "  Texture: " + tex.name + "(" + inf2.width + "x" + inf2.height + ")";
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // __add__@21
        alloc_array([missing expr], 4)[2] = "  Albedo: " + textures.3 + "(" + inf.width + "x" + inf.height + ")";
        // __add__@21
        // __add__@21
        if (textures.0.length <= 0) {
        }
        // __add__@21
        alloc_array([missing expr], 4)[3] = "  Model: " + textures.2 + "@" + textures.0.array[0];
        // <none>@334
        // join@61
        // push@64
      }
    }
  }
  // toTexture@7802
  var texture = realTex.toTexture();
  var size = if (1 << textures.1.mipLevels - textures.8 - 1 > inf.width >> textures.8) {
    1 << textures.1.mipLevels - textures.8 - 1;
  } else {
    inf.width >> textures.8;
  };
  alloc_array([missing expr], 4)[0] = [unknown enum variant];
  var resizedTex = new h3d.mat.Texture@340(size, size, textures.1.errors, texture.format);
  resizedTex = new h3d.mat.Texture@340(null, null, null);
  // toDDS@2919
  texBytes = [missing expr].toDDS();
  // dispose@2617
  resizedTex.dispose();
  // dispose@2617
  texture.dispose();
  // __add__@21
  // itos@24
  // __alloc__@16
  // __add__@21
  // fromBytes@11802
  // toImage@11788
  var submiplevelImage = fromBytes(textures.6.name + "_" + textures.8, texBytes).toImage();
  // add@29942
  if (t.add(submiplevelImage) == null) {
    // __add__@21
    // __add__@21
    // getInfo@7796
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // getInfo@7796
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // thrown@23
    throw thrown("Could not atlas " + textures.2 + ". " + realTex.getInfo().width + "x" + realTex.getInfo().height + " does not fit atlas size " + textures.1.atlasResolution + "x" + textures.1.atlasResolution)
  }
}

static function <none>(sourcePath: other, texPath: <none>, normalMap: <none>, specMap: <none>, _: <none>): other {
  var t = null;
  if (normalMap == null) {
    return null;
  }
  // loadTexture@29019
  var tmp = sourcePath.5.loadTexture(texPath, normalMap);
  var ntex = if (specMap == null) {
    null;
  } else {
    // loadTexture@29019
    sourcePath.5.loadTexture(texPath, specMap);
  };
  var stex = if (reg4 == null) {
    null;
  } else {
    // loadTexture@29019
    sourcePath.5.loadTexture(texPath, reg4);
  };
  // __add__@21
  if (ntex == null) {
  }
  // __add__@21
  if (stex == null) {
  }
  // __add__@21
  var key = normalMap + "/" + ntex.name + stex.name;
  // get@532
  t = sourcePath.3.get(key);
  if (t != null) {
    return t;
  }
  // __add__@21
  // update@29018
  sourcePath.5.update("Packing " + key);
  if (tmp == sourcePath.6) {
  } else {
    // __add__@21
    // getBytes@15993
  }
  // fromBytes@11802
  // toImage@11788
  var realTex = fromBytes(tmp.name, getBytes("res/" + tmp.name)).toImage();
  while (sourcePath.5.mipLevels > 0) {
    var mipLevel = 0;
    mipLevel++;
    // toTexture@7802
    var texture = realTex.toTexture();
    if (1 << sourcePath.5.mipLevels - mipLevel - 1 > texture.width >> mipLevel) {
      var size = 1 << sourcePath.5.mipLevels - mipLevel - 1;
    }
    size = texture.width >> mipLevel;
    [missing expr][0] = [unknown enum variant];
    var resizedTex = new h3d.mat.Texture@340(size, size, [missing expr], texture.format);
    resizedTex = new h3d.mat.Texture@340(null, null, null);
    // toDDS@2919
    var texBytes = [missing expr].toDDS();
    // dispose@2617
    resizedTex.dispose();
    // dispose@2617
    texture.dispose();
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // fromBytes@11802
    // toImage@11788
    var mipLevelImage = fromBytes(tmp.name + "_" + mipLevel, texBytes).toImage();
    var pos = null;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var posTex = <none>(alloc_array([missing expr], 1));
    while (sourcePath.0.length > 0) {
      var i = 0;
      i++;
      if (i % sourcePath.5.mipLevels != reg30) {
        continue;
      }
      if (sourcePath.0.length <= i) {
        var b = null;
      }
      b = sourcePath.0.array[i];
      // add@29942
      pos = b.add(mipLevelImage);
      if (pos != null) {
        if (posTex.length <= 0) {
          // __expand@84
          posTex.__expand(0);
        }
        posTex.array[0] = b;
        break;
      }
    }
    if (pos == null) {
      b = new h3d.mat.BigTexture@22846(sourcePath.0.length, sourcePath.5.atlasResolution >> reg30, 0);
      // push@64
      // add@29942
      pos = b.add(mipLevelImage);
      if (posTex.length <= 0) {
        // __expand@84
        posTex.__expand(0);
      }
      posTex.array[0] = b;
    }
    if (pos == null) {
      // __add__@21
      // __add__@21
      // getInfo@7796
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // getInfo@7796
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Could not atlas " + texPath + ". " + mipLevelImage.getInfo().width + "x" + mipLevelImage.getInfo().height + " does not fit atlas size " + sourcePath.5.atlasResolution + "x" + sourcePath.5.atlasResolution)
    }
    if (reg30 == 0) {
      if (posTex.length <= 0) {
      }
      t = {pos: pos, tex: posTex.array[0]};
    }
    // closure capture
    <construct0>().0 = sourcePath.4;
    // closure capture
    <construct0>().1 = sourcePath.5;
    // closure capture
    <construct0>().2 = texPath;
    // closure capture
    <construct0>().3 = normalMap;
    // closure capture
    <construct0>().4 = specMap;
    // closure capture
    <construct0>().5 = reg4;
    // closure capture
    <construct0>().6 = tmp;
    // closure capture
    <construct0>().7 = realTex;
    // closure capture
    <construct0>().8 = reg30;
    // closure capture
    <construct0>().9 = posTex;
    // closure capture
    <construct0>().10 = sourcePath.8;
    // closure capture
    <construct0>().11 = sourcePath.9;
    // closure capture
    <construct0>().12 = sourcePath.10;
    // closure capture
    <construct0>().13 = sourcePath.11;
    // closure : <none>@33715
    var packSub = (textures: other, tex: hl.types.ArrayObj, isSpec: h3d.mat.Texture, _: Bool) -> {
      if (textures.9.length <= 0) {
      }
      var t = if (tex.length <= textures.9.array[0].id) {
        null;
      } else {
        tex.array[textures.9.array[0].id];
      };
      if (t == null) {
        if (reg3) {
        }
        t = new h3d.mat.BigTexture@22846(tex.length, textures.1.atlasResolution >> textures.8, -8355585);
        if (textures.9.length <= 0) {
        }
        if (tex.length <= textures.9.array[0].id) {
          // __expand@84
          tex.__expand(textures.9.array[0].id);
        }
        tex.array[textures.9.array[0].id] = t;
      }
      // getInfo@7796
      var inf = textures.7.getInfo();
      if (isSpec == null) {
        var path = if (reg3) {
          textures.5;
        } else {
          textures.4;
        };
        if (path != null) {
          // __add__@21
          // __add__@21
          // __add__@21
          // __add__@21
          // push@64
        } else {
          // __add__@21
          // __add__@21
          if (textures.0.length <= 0) {
          }
          // __add__@21
          // __add__@21
          if (reg3) {
          }
          // __add__@21
          // __add__@21
          // push@64
        }
        tex = if (reg3) {
          textures.12;
        } else {
          textures.10;
        };
      }
      var texBytes = if (tex == textures.10) {
        textures.11;
      } else {
        if (tex == textures.12) {
          textures.13;
        } else {
          // __add__@21
          // getBytes@15993
          getBytes("res/" + tex.name);
        };
      };
      // fromBytes@11802
      // toImage@11788
      var realTex = fromBytes(tex.name, texBytes).toImage();
      // getInfo@7796
      var inf2 = realTex.getInfo();
      if (inf2.width == inf.width) {
      }
      if (inf2.height != inf.height) {
        if (tex != textures.10) {
          if (tex != textures.12) {
            // alloc_array@333
            if (reg3) {
            }
            // __add__@21
            alloc_array([missing expr], 4)[0] = "Normal map " + " has size not matching the albedo";
            // __add__@21
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
            // __add__@21
            alloc_array([missing expr], 4)[1] = "  Texture: " + tex.name + "(" + inf2.width + "x" + inf2.height + ")";
            // __add__@21
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
            // __add__@21
            alloc_array([missing expr], 4)[2] = "  Albedo: " + textures.3 + "(" + inf.width + "x" + inf.height + ")";
            // __add__@21
            // __add__@21
            if (textures.0.length <= 0) {
            }
            // __add__@21
            alloc_array([missing expr], 4)[3] = "  Model: " + textures.2 + "@" + textures.0.array[0];
            // <none>@334
            // join@61
            // push@64
          }
        }
      }
      // toTexture@7802
      var texture = realTex.toTexture();
      var size = if (1 << textures.1.mipLevels - textures.8 - 1 > inf.width >> textures.8) {
        1 << textures.1.mipLevels - textures.8 - 1;
      } else {
        inf.width >> textures.8;
      };
      alloc_array([missing expr], 4)[0] = [unknown enum variant];
      var resizedTex = new h3d.mat.Texture@340(size, size, textures.1.errors, texture.format);
      resizedTex = new h3d.mat.Texture@340(null, null, null);
      // toDDS@2919
      texBytes = [missing expr].toDDS();
      // dispose@2617
      resizedTex.dispose();
      // dispose@2617
      texture.dispose();
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // fromBytes@11802
      // toImage@11788
      var submiplevelImage = fromBytes(textures.6.name + "_" + textures.8, texBytes).toImage();
      // add@29942
      if (t.add(submiplevelImage) == null) {
        // __add__@21
        // __add__@21
        // getInfo@7796
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // getInfo@7796
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Could not atlas " + textures.2 + ". " + realTex.getInfo().width + "x" + realTex.getInfo().height + " does not fit atlas size " + textures.1.atlasResolution + "x" + textures.1.atlasResolution)
      }
    };
    packSub(sourcePath.1, ntex, false);
    packSub(sourcePath.2, stex, true);
  }
  // set@533
  sourcePath.3.set(key, t);
  // dispose@2617
  tmp.dispose();
  if (ntex != null) {
    // dispose@2617
    ntex.dispose();
  }
  if (stex != null) {
    // dispose@2617
    stex.dispose();
  }
  return t;
}

static function <none>(path: other, _: <none>): h3d.mat.Texture {
  // loadTexture@29019
  return path.4.loadTexture(path.6, reg1);
}

static function <none>(mid: other, modelName: Int, _: <none>): other {
  var m = if (mid.7.header.materials.length <= modelName) {
    null;
  } else {
    mid.7.header.materials.array[modelName];
  };
  var m2 = new hxd.fmt.hmd.Material@6532();
  m2.name = m.name;
  m2.props = m.props;
  m2.blendMode = m.blendMode;
  if (mid.3.length <= 0) {
    // __expand@84
    mid.3.__expand(0);
  }
  mid.3.array[0] = m.name;
  if (mid.7.header.models.length <= modelName) {
  }
  // closure : <none>@33717
  // makeMaterial@4745
  var heapsMat = mid.7.makeMaterial(mid.7.header.models.array[modelName], modelName, (path: other, _: <none>) -> {
    // loadTexture@29019
    return path.4.loadTexture(path.6, reg1);
  });
  var diffuseTexture = m.diffuseTexture;
  // getShader@3478
  var tshader = heapsMat.passes.getShader(h3d.shader.$Texture);
  if (tshader != null) {
    diffuseTexture = tshader.texture__.name;
  }
  var normalMap = m.normalMap;
  // getShader@3478
  var nmshader = heapsMat.passes.getShader(h3d.shader.$NormalMap);
  if (nmshader != null) {
    normalMap = nmshader.texture__.name;
  }
  var specularTexture = m.specularTexture;
  // getShader@3478
  var pshader = heapsMat.passes.getShader(h3d.shader.pbr.$PropsTexture);
  if (pshader != null) {
    specularTexture = pshader.texture__.name;
  } else {
    // getShader@3478
    pshader = heapsMat.passes.getShader(h3d.shader.$SpecularTexture);
    if (pshader != null) {
      specularTexture = pshader.texture__.name;
    }
  }
  var pos = mid.5(mid.6, diffuseTexture, normalMap, specularTexture);
  if (pos == null) {
    return null;
  }
  var matName = m.name;
  if (reg2 != "root") {
    // __add__@21
  }
  // __add__@21
  // __add__@21
  // __add__@21
  var key = mid.7.resource.entry.<field10>() + "" + "_" + matName;
  // field@15987
  var bk = field(mid.4.bakedMaterials, key);
  if (bk != null) {
    return bk;
  }
  // getMaterialKey@29023
  var materialKey = mid.4.getMaterialKey(heapsMat);
  // exists@534
  if (!mid.0.exists(materialKey)) {
    if (mid.1.length <= 0) {
      // __expand@332
      mid.1.__expand(0);
    }
    mid.1.bytes[0 << 2]++;
    mid.1.bytes[0 << 2] = mid.1.bytes[0 << 2];
    if (mid.1.length <= 0) {
    }
    // set@533
    mid.0.set(materialKey, mid.1.bytes[0 << 2]);
  }
  // get@532
  var materialConfig = mid.0.get(materialKey);
  // alloc_bytes@14396
  // allocI32@53
  // alloc_bytes@14396
  // allocI32@53
  // math_floor@619
  bk = {geomId: 0, indexCount: 0, indexStart: 0, lodIndexCount: allocI32(alloc_bytes(0), 0), lodIndexStart: allocI32(alloc_bytes(0), 0), materialConfig: materialConfig, texId: math_floor(pos.tex.id / mid.4.mipLevels), uvSX: pos.pos.su, uvSY: pos.pos.sv, uvX: pos.pos.du, uvY: pos.pos.dv};
  // setField@15989
  setField(mid.4.bakedMaterials, key, bk);
  // push@64
  return bk;
}

static function <none>(pix: other, _: hxd.Pixels) {
  // clone@2920
  // push@64
  // closure : dispose@29937
  // delay@2867
}

static function <none>(pix: other, _: hxd.Pixels) {
  // clone@2920
  // push@64
  // closure : dispose@29937
  // delay@2867
}

static function <none>(pix: other, _: hxd.Pixels) {
  // clone@2920
  // push@64
  // closure : dispose@29937
  // delay@2867
}

static function <none>(name: other, _: <none>) {
  // __add__@21
  // update@29018
  name.2.update("Compress " + reg1);
  // __add__@21
  var filename = reg1 + ".dds";
  // __add__@21
  name.0.srcPath = name.1 + filename;
  name.0.originalFilename = filename;
  // getBytes@33737
  name.0.srcBytes = getBytes(name.0.srcPath);
  // convert@33734
  name.0.convert();
  var success = false;
  // alloc_array@333
  alloc_array([missing expr], 4)[0] = "BC1";
  alloc_array([missing expr], 4)[1] = "BC3";
  alloc_array([missing expr], 4)[2] = "dds_BC1";
  alloc_array([missing expr], 4)[3] = "dds_BC3";
  // <none>@334
  while (<none>(alloc_array([missing expr], 4)).length > 0) {
    if (<none>(alloc_array([missing expr], 4)).length <= 0) {
      var fmt = null;
    }
    fmt = <none>(alloc_array([missing expr], 4)).array[0];
    0++;
    try {
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      var compressedTex = name.1 + reg1 + "_" + fmt + ".dds";
      // exists@407
      if (exists(compressedTex)) {
        // deleteFile@447
        deleteFile(name.0.srcPath);
      }
      // rename@412
      rename(compressedTex, name.0.srcPath);
      success = true;
      break;
    }
  }
  if (!success) {
    // __add__@21
    // __add__@21
    // __add__@21
    // thrown@23
    throw thrown("Failed to replace compressed texture in " + name.1 + " to " + name.0.srcPath)
  }
}

