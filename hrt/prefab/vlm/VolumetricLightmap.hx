// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.vlm.VolumetricLightmap extends hrt.prefab.Object3D {
  var voxelsize_x: Float;
  var voxelsize_y: Float;
  var voxelsize_z: Float;
  var strength: Float;
  var order: Int;
  var volumetricLightmap: hrt.prefab.vlm.VolumetricMesh;
  var useWorldAlignedProbe: Bool;
  var displaySH: Bool;
  var resolution: Int;
  var useGPU: Bool;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.vlm.$VolumetricLightmap.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 25)[0] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "voxelsize_x", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[1] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "voxelsize_y", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "voxelsize_z", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "strength", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "order", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[5] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "useWorldAlignedProbe", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[6] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "displaySH", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[7] = {defaultValue: 16, hasSetter: false, meta: new dynobj@10325(), name: "resolution", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 25)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 25)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 25)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[11] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[12] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[13] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[15] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 25)[17] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 25)[18] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 25)[19] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[20] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[21] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[22] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 25)[23] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 25)[24] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.vlm.$VolumetricLightmap.serializablePropsFields = <none>(alloc_array([missing expr], 25));
    }
    return hrt.prefab.vlm.$VolumetricLightmap.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.vlm.VolumetricLightmap, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.useGPU = true;
    this.resolution = 16;
    this.displaySH = false;
    this.useWorldAlignedProbe = false;
    this.order = 1;
    this.strength = 1;
    this.voxelsize_z = 1;
    this.voxelsize_y = 1;
    this.voxelsize_x = 1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  function __newInit(shared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    // __newInit@4762
    this.__newInit(parent, shared);
  }

  function initProbes() {
    // createDebugPreview@35363
    this.createDebugPreview();
  }

  function resetLightmap() {
    if (this.volumetricLightmap.lightProbeTexture != null) {
      // dispose@2617
      this.volumetricLightmap.lightProbeTexture.dispose();
    }
    this.volumetricLightmap.lightProbeTexture = null;
    // updateProbeCount@35323
    this.volumetricLightmap.updateProbeCount();
    // createDebugPreview@35363
    this.createDebugPreview();
  }

  function updateVolumetricLightmap() {}

  function clearDebugPreview() {
    // closure : <none>@35371
    // findAll@3898
    var previewSpheres = this.volumetricLightmap.findAll((c: h3d.scene.Object) -> {
      if (c.name == "_previewSphere") {
        return c;
      }
      return null;
    }, null);
    if (previewSpheres != null) {
      while (previewSpheres.length > 0) {
        if (previewSpheres.length <= previewSpheres.length - 1) {
        }
        if (previewSpheres.array[previewSpheres.length - 1] != null) {
          if (previewSpheres.array[previewSpheres.length - 1].parent != null) {
            // removeChild@3915
            previewSpheres.array[previewSpheres.length - 1].parent.removeChild(previewSpheres.array[previewSpheres.length - 1]);
          }
        }
        // pop@63
      }
    }
  }

  function createDebugPreview() {
    if (!this.displaySH) {
      return;
    }
    // clearDebugPreview@35362
    this.clearDebugPreview();
    if (this.volumetricLightmap == null) {
      return;
    }
    var pixels = null;
    if (this.volumetricLightmap.lightProbeTexture != null) {
      // capturePixels@2621
      pixels = this.volumetricLightmap.lightProbeTexture.capturePixels(null, null, null);
    }
    // getProbeCount@35321
    while (this.volumetricLightmap.getProbeCount() > 0) {
      var i = 0;
      i++;
      var previewSphere = new h3d.scene.Mesh@794(defaultUnitSphere(), null, this.volumetricLightmap);
      previewSphere.name = "_previewSphere";
      // setDefaultProps@4299
      previewSphere.material.setDefaultProps("ui");
      var size = 0.1;
      if (previewSphere.scaleX != size / this.volumetricLightmap.parent.scaleX) {
        if (true) {
          previewSphere.flags = previewSphere.flags || 1;
        }
        previewSphere.flags = previewSphere.flags && 1 ^ -1;
        if (true) {
          if (previewSphere.flags && 131072 != 0) {
            previewSphere.flags = previewSphere.flags || 262144;
          }
        }
      }
      previewSphere.scaleX = size / this.volumetricLightmap.parent.scaleX;
      if (previewSphere.scaleY != size / this.volumetricLightmap.parent.scaleY) {
        if (true) {
          previewSphere.flags = previewSphere.flags || 1;
        }
        previewSphere.flags = previewSphere.flags && 1 ^ -1;
        if (true) {
          if (previewSphere.flags && 131072 != 0) {
            previewSphere.flags = previewSphere.flags || 262144;
          }
        }
      }
      previewSphere.scaleY = size / this.volumetricLightmap.parent.scaleY;
      if (previewSphere.scaleZ != size / this.volumetricLightmap.parent.scaleZ) {
        if (true) {
          previewSphere.flags = previewSphere.flags || 1;
        }
        previewSphere.flags = previewSphere.flags && 1 ^ -1;
        if (true) {
          if (previewSphere.flags && 131072 != 0) {
            previewSphere.flags = previewSphere.flags || 262144;
          }
        }
      }
      previewSphere.scaleZ = size / this.volumetricLightmap.parent.scaleZ;
      // getProbeCoords@35320
      // getProbePosition@35319
      var probePos = this.volumetricLightmap.getProbePosition(this.volumetricLightmap.getProbeCoords(i));
      // globalToLocal@3901
      if (previewSphere.x != probePos.x) {
        if (true) {
          previewSphere.flags = previewSphere.flags || 1;
        }
        previewSphere.flags = previewSphere.flags && 1 ^ -1;
        if (true) {
          if (previewSphere.flags && 131072 != 0) {
            previewSphere.flags = previewSphere.flags || 262144;
          }
        }
      }
      previewSphere.x = probePos.x;
      if (previewSphere.y != probePos.y) {
        if (true) {
          previewSphere.flags = previewSphere.flags || 1;
        }
        previewSphere.flags = previewSphere.flags && 1 ^ -1;
        if (true) {
          if (previewSphere.flags && 131072 != 0) {
            previewSphere.flags = previewSphere.flags || 262144;
          }
        }
      }
      previewSphere.y = probePos.y;
      if (previewSphere.z != probePos.z) {
        if (true) {
          previewSphere.flags = previewSphere.flags || 1;
        }
        previewSphere.flags = previewSphere.flags && 1 ^ -1;
        if (true) {
          if (previewSphere.flags && 131072 != 0) {
            previewSphere.flags = previewSphere.flags || 262144;
          }
        }
      }
      previewSphere.z = probePos.z;
      var shader = new hrt.shader.DisplaySH@29085();
      shader.constModified = true;
      shader.order__ = this.volumetricLightmap.shOrder;
      shader.strength__ = this.volumetricLightmap.strength;
      var coefCount = this.volumetricLightmap.shOrder * this.volumetricLightmap.shOrder;
      shader.constModified = true;
      shader.SIZE__ = coefCount;
      // getProbeCoords@35320
      // getProbeSH@35317
      var sh = this.volumetricLightmap.getProbeSH(this.volumetricLightmap.getProbeCoords(i), pixels);
      // slice@170
      shader.shCoefsRed__ = sh.coefR.slice(0, coefCount);
      // slice@170
      shader.shCoefsGreen__ = sh.coefG.slice(0, coefCount);
      // slice@170
      shader.shCoefsBlue__ = sh.coefB.slice(0, coefCount);
      // set_culling@3494
      // set_castShadows@4571
      // addShader@3472
    }
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    if (propName == "strength") {
      if (this.displaySH) {
        // closure : <none>@35392
        // findAll@3898
        var previewSpheres = this.volumetricLightmap.findAll((c: h3d.scene.Object) -> {
          if (c.name == "_previewSphere") {
            return c;
          }
          return null;
        }, null);
        while (previewSpheres.length > 0) {
          if (previewSpheres.length <= 0) {
            var ps = null;
          }
          ps = previewSpheres.array[0];
          0++;
          // check@14
          if (h3d.scene.$Mesh.check(ps)) {
            var mesh = ps;
          }
          mesh = null;
          // getShader@3478
          var shader = mesh.material.passes.getShader(hrt.shader.$DisplaySH);
          if (shader != null) {
            shader.strength__ = this.volumetricLightmap.strength;
          }
        }
      }
    }
    if (propName != "visible") {
      if (propName != "strength") {
        if (propName != "order") {
          if (propName != "displaySH_field") {
            if (propName != "useGPU") {
              if (propName != "resolution") {
                // resetLightmap@35360
                this.resetLightmap();
              }
            }
          }
        }
      }
    }
  }

  function makeInstance() {
    var parent = this.shared.current3d;
    var obj = new h3d.scene.Object@653(parent);
    this.volumetricLightmap = new hrt.prefab.vlm.VolumetricMesh@29073(obj);
    this.volumetricLightmap.flags = this.volumetricLightmap.flags || 1024;
    if (this.volumetricLightmap.x != -0.5) {
      if (true) {
        this.volumetricLightmap.flags = this.volumetricLightmap.flags || 1;
      } else {
        this.volumetricLightmap.flags = this.volumetricLightmap.flags && 1 ^ -1;
      }
      if (true) {
        if (this.volumetricLightmap.flags && 131072 != 0) {
          this.volumetricLightmap.flags = this.volumetricLightmap.flags || 262144;
        }
      }
    }
    this.volumetricLightmap.x = -0.5;
    if (this.volumetricLightmap.y != -0.5) {
      if (true) {
        this.volumetricLightmap.flags = this.volumetricLightmap.flags || 1;
      } else {
        this.volumetricLightmap.flags = this.volumetricLightmap.flags && 1 ^ -1;
      }
      if (true) {
        if (this.volumetricLightmap.flags && 131072 != 0) {
          this.volumetricLightmap.flags = this.volumetricLightmap.flags || 262144;
        }
      }
    }
    this.volumetricLightmap.y = -0.5;
    if (this.volumetricLightmap.z != 0) {
      if (true) {
        this.volumetricLightmap.flags = this.volumetricLightmap.flags || 1;
      } else {
        this.volumetricLightmap.flags = this.volumetricLightmap.flags && 1 ^ -1;
      }
      if (true) {
        if (this.volumetricLightmap.flags && 131072 != 0) {
          this.volumetricLightmap.flags = this.volumetricLightmap.flags || 262144;
        }
      }
    }
    this.volumetricLightmap.z = 0;
    this.local3d = obj;
    this.local3d.name = this.name;
    // updateInstance@35364
    this.updateInstance(null);
    // set_voxelSize@35315
    this.volumetricLightmap.shOrder = this.order;
    this.volumetricLightmap.useAlignedProb = false;
    this.volumetricLightmap.strength = this.strength;
    // loadPrefabDat@4824
    var res = this.shared.loadPrefabDat("sh", "bake", this.name);
    if (res != null) {
      // load@35324
    }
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
    if (this.shared.root3d == null) {
      this.shared.current3d = new h3d.scene.Object@653(null);
      this.shared.root3d = new h3d.scene.Object@653(null);
    }
    // __makeInternal@4861
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@4878
    this.copyFromDynamic(obj);
    if (obj["voxelsize_x"] != null) {
    }
    this.voxelsize_x = 1;
    if (obj["voxelsize_y"] != null) {
    }
    this.voxelsize_y = 1;
    if (obj["voxelsize_z"] != null) {
    }
    this.voxelsize_z = 1;
    if (obj["strength"] != null) {
    }
    this.strength = 1;
    if (obj["order"] != null) {
    }
    this.order = 1;
    if (obj["useWorldAlignedProbe"] != null) {
    }
    if (obj["useWorldAlignedProbe"]) {
    }
    this.useWorldAlignedProbe = false;
    if (obj["displaySH"] != null) {
    }
    if (obj["displaySH"]) {
    }
    this.displaySH = false;
    if (obj["resolution"] != null) {
    }
    this.resolution = 16;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.voxelsize_x = obj.voxelsize_x;
    this.voxelsize_y = obj.voxelsize_y;
    this.voxelsize_z = obj.voxelsize_z;
    this.strength = obj.strength;
    this.order = obj.order;
    this.useWorldAlignedProbe = obj.useWorldAlignedProbe;
    this.displaySH = obj.displaySH;
    this.resolution = obj.resolution;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.voxelsize_x != 1) {
      obj["voxelsize_x"] = this.voxelsize_x;
    }
    if (this.voxelsize_y != 1) {
      obj["voxelsize_y"] = this.voxelsize_y;
    }
    if (this.voxelsize_z != 1) {
      obj["voxelsize_z"] = this.voxelsize_z;
    }
    if (this.strength != 1) {
      obj["strength"] = this.strength;
    }
    if (this.order != 1) {
      obj["order"] = this.order;
    }
    if (this.useWorldAlignedProbe != false) {
      obj["useWorldAlignedProbe"] = this.useWorldAlignedProbe;
    }
    if (this.displaySH != false) {
      obj["displaySH"] = this.displaySH;
    }
    if (this.resolution != 16) {
      obj["resolution"] = this.resolution;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
    this.useGPU = true;
  }
}

static function <none>(c: h3d.scene.Object): h3d.scene.Object {
  if (c.name == "_previewSphere") {
    return c;
  }
  return null;
}

static function <none>(c: h3d.scene.Object): h3d.scene.Object {
  if (c.name == "_previewSphere") {
    return c;
  }
  return null;
}

