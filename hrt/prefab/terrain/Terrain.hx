// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.terrain.$Terrain extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.modified = false;
    this.generateMipMaps = false;
    // alloc_array@333
    // <none>@334
    this.tmpSurfacesProps = <none>(alloc_array([missing expr], 0));
    this.surfaceSize = 0;
    this.surfaceCount = 0;
    this.castShadows = false;
    this.blendSharpness = 0;
    this.heightBlendStrength = 0;
    this.parallaxMaxStep = 16;
    this.parallaxMinStep = 1;
    this.parallaxAmount = 0;
    this.weightMapPixelPerMeter = 1;
    this.vertexPerMeter = 1;
    this.tileSizeY = 64;
    this.tileSizeX = 64;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.terrain.$Terrain.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 28)[0] = {defaultValue: 64, hasSetter: false, meta: new dynobj@10325(), name: "tileSizeX", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[1] = {defaultValue: 64, hasSetter: false, meta: new dynobj@10325(), name: "tileSizeY", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "vertexPerMeter", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "weightMapPixelPerMeter", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "parallaxAmount", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "parallaxMinStep", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[6] = {defaultValue: 16, hasSetter: false, meta: new dynobj@10325(), name: "parallaxMaxStep", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "heightBlendStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "blendSharpness", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "castShadows", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[10] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "generateMipMaps", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 28)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 28)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 28)[13] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[14] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[15] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[16] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[17] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[18] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[19] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[20] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 28)[21] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 28)[22] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 28)[23] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 28)[24] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 28)[25] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 28)[26] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 28)[27] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.terrain.$Terrain.serializablePropsFields = <none>(alloc_array([missing expr], 28));
    }
    return hrt.prefab.terrain.$Terrain.serializablePropsFields;
  }
}

class hrt.prefab.terrain.Terrain extends hrt.prefab.Object3D {
  var terrain: hrt.prefab.terrain.TerrainMesh;
  var tileSizeX: Float;
  var tileSizeY: Float;
  var vertexPerMeter: Float;
  var weightMapPixelPerMeter: Float;
  var parallaxAmount: Float;
  var parallaxMinStep: Int;
  var parallaxMaxStep: Int;
  var heightBlendStrength: Float;
  var blendSharpness: Float;
  var castShadows: Bool;
  var surfaceCount: Int;
  var surfaceSize: Int;
  var tmpSurfacesProps: hl.types.ArrayObj;
  var generateMipMaps: Bool;
  var modified: Bool;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.terrain.Terrain, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.modified = false;
    this.generateMipMaps = false;
    // alloc_array@333
    // <none>@334
    this.tmpSurfacesProps = <none>(alloc_array([missing expr], 0));
    this.surfaceSize = 0;
    this.surfaceCount = 0;
    this.castShadows = false;
    this.blendSharpness = 0;
    this.heightBlendStrength = 0;
    this.parallaxMaxStep = 16;
    this.parallaxMinStep = 1;
    this.parallaxAmount = 0;
    this.weightMapPixelPerMeter = 1;
    this.vertexPerMeter = 1;
    this.tileSizeY = 64;
    this.tileSizeX = 64;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.terrain.$Terrain.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 28)[0] = {defaultValue: 64, hasSetter: false, meta: new dynobj@10325(), name: "tileSizeX", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[1] = {defaultValue: 64, hasSetter: false, meta: new dynobj@10325(), name: "tileSizeY", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[2] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "vertexPerMeter", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[3] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "weightMapPixelPerMeter", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "parallaxAmount", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "parallaxMinStep", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[6] = {defaultValue: 16, hasSetter: false, meta: new dynobj@10325(), name: "parallaxMaxStep", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "heightBlendStrength", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "blendSharpness", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "castShadows", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[10] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "generateMipMaps", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 28)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 28)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 28)[13] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[14] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[15] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[16] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[17] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[18] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[19] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 28)[20] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 28)[21] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 28)[22] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 28)[23] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 28)[24] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 28)[25] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 28)[26] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 28)[27] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.terrain.$Terrain.serializablePropsFields = <none>(alloc_array([missing expr], 28));
    }
    return hrt.prefab.terrain.$Terrain.serializablePropsFields;
  }

  function set_modified(_: Bool): Bool {
    this.modified = v;
    if (this.modified) {
      if (this.local3d != null) {
        // check@14
        var terrain = if (hrt.prefab.terrain.$TerrainMesh.check(this.local3d)) {
          this.local3d;
        } else {
          null;
        };
        // onModified@35064
        terrain.onModified();
      }
    }
    return this.modified;
  }

  function load(_: Dynamic) {
    // load@4809
    this.load(obj);
    if (obj["surfaces"] != null) {
      this.tmpSurfacesProps = obj["surfaces"];
    }
    if (obj["surfaceCount"] == null) {
    }
    this.surfaceCount = obj["surfaceCount"];
    if (obj["surfaceSize"] == null) {
    }
    this.surfaceSize = obj["surfaceSize"];
  }

  function copy(_: hrt.prefab.Prefab) {
    // copy@4810
    this.copy(prefab);
  }

  function save(): Dynamic {
    // save@4811
    var obj = this.save();
    if (this.terrain != null) {
    }
    if (this.terrain.surfaces != null) {
      if (this.terrain.surfaces.length == 0) {
      }
      obj.surfaceCount = this.terrain.surfaceArray.surfaceCount;
      if (this.terrain.surfaces.length == 0) {
      }
      obj.surfaceSize = this.terrain.surfaceArray.albedo.width;
      // alloc_array@333
      // <none>@334
      var surfacesProps = <none>(alloc_array([missing expr], 0));
      while (this.terrain.surfaces.length > 0) {
        if (this.terrain.surfaces.length <= 0) {
          var surface = null;
        }
        surface = this.terrain.surfaces.array[0];
        0++;
        var surfaceProps = {albedo: surface.albedo.name, angle: surface.angle, maxHeight: surface.maxHeight, minHeight: surface.minHeight, normal: surface.normal.name, offsetX: surface.offset.x, offsetY: surface.offset.y, pbr: surface.pbr.name, tilling: surface.tilling};
        // push@64
      }
      obj.surfaces = surfacesProps;
    } else {
      obj.surfaceCount = this.tmpSurfacesProps.length;
      if (this.surfaceSize != 0) {
        obj.surfaceSize = this.surfaceSize;
      }
      obj.surfaces = this.tmpSurfacesProps;
    }
    return obj;
  }

  function localRayIntersection(_: h3d.col.Ray): Float {
    if (this.terrain != null) {
      // localRayIntersection@35063
      return this.terrain.localRayIntersection(ray);
    }
    return null;
  }

  function loadTiles() {
    // loadDir@4823
    var resDir = this.shared.loadDir(this.name, null);
    if (resDir == null) {
      return;
    }
    var prevWatch = hxd.res.$Image.ENABLE_AUTO_WATCH;
    hxd.res.$Image.ENABLE_AUTO_WATCH = false;
    var tmpPackedWeightTexture = new h3d.mat.Texture@340(this.terrain.weightMapResolution.x, this.terrain.weightMapResolution.y, null, null);
    var bakeHeightAndNormalInGeometry = false;
    while (resDir.length > 0) {
      if (resDir.length <= 0) {
        var res = null;
      }
      res = resDir.array[0];
      0++;
      if ([missing expr].length <= 1) {
        var ext = null;
      }
      ext = [missing expr].array[1];
      if ([missing expr].length <= 0) {
        var file = null;
      }
      file = [missing expr].array[0];
      if ([missing expr].length <= 0) {
      }
      if ([missing expr].length <= 1) {
      }
      if ([missing expr] != null) {
      }
      if ([missing expr] == null) {
        continue;
      }
      if ([missing expr].length <= 2) {
        var type = null;
      }
      type = [missing expr].array[2];
      var data = {ext: ext, res: res, x: [missing expr], y: [missing expr]};
      if (type != null) {
        if (type.length == 1) {
        }
      }
      if (type.length != 0) {
        if (type != null) {
          if (type.length == 1) {
          }
        }
      }
      if (type.length != 0) {
        if (type != null) {
          if (type.length == 1) {
          }
        }
      }
      if (type.length != 0) {
        if (type != null) {
          if (type.length == 1) {
          }
        }
      }
      if (type.length != 0) {
      }
    }
    while ([missing expr].length > 0) {
      if ([missing expr].length <= 0) {
        var nd = null;
      }
      nd = [missing expr].array[0];
      0++;
      var bytes = nd.res.entry.name();
      var pixels = new hxd.Pixels@378(this.terrain.heightMapResolution.x, this.terrain.heightMapResolution.y, bytes, [unknown enum variant], null);
      if (!bakeHeightAndNormalInGeometry) {
      }
    }
    while ([missing expr].length > 0) {
      if ([missing expr].length <= 0) {
        var id = null;
      }
      id = [missing expr].array[0];
      0++;
      if ([missing expr].surfaceIndexMap == null) {
      }
      if (id.ext == "png") {
      }
      pixels = new hxd.Pixels@378(this.terrain.weightMapResolution.x, this.terrain.weightMapResolution.y, id.res.entry.name(), [unknown enum variant], null);
    }
    var unpackWeight = new h3d.pass.ScreenFx@972(new hrt.prefab.terrain.UnpackWeight@28911(), null);
    while ([missing expr].length > 0) {
      if ([missing expr].length <= 0) {
        var wd = null;
      }
      wd = [missing expr].array[0];
      0++;
      pixels = new hxd.Pixels@378(this.terrain.weightMapResolution.x, this.terrain.weightMapResolution.y, wd.res.entry.name(), [unknown enum variant], null);
      var engine = h3d.$Engine.CURRENT;
      while (this.terrain.surfaceArray.surfaceCount > 0) {
        var i = 0;
        i++;
      }
    }
    while (null.length > 0) {
      if (null.length <= 0) {
        var hd = null;
      }
      hd = null.array[0];
      0++;
      bytes = hd.res.entry.name();
      pixels = new hxd.Pixels@378(this.terrain.heightMapResolution.x, this.terrain.heightMapResolution.y, bytes, [unknown enum variant], null);
      if (!bakeHeightAndNormalInGeometry) {
      }
    }
    if (bakeHeightAndNormalInGeometry) {
      while (this.terrain.tiles.length > 0) {
        if (this.terrain.tiles.length <= 0) {
          var t = null;
        }
        t = this.terrain.tiles.array[0];
        0++;
      }
    }
  }

  function loadSurfaces(_: Function) {
    while (this.tmpSurfacesProps.length > 0) {
      if (this.tmpSurfacesProps.length <= 0) {
        var surfaceProps = null;
      }
      surfaceProps = this.tmpSurfacesProps.array[0];
      0++;
      // addEmptySurface@35046
      var surface = this.terrain.addEmptySurface();
    }
    while (this.tmpSurfacesProps.length > 0) {
      var i = 0;
      i++;
      if (this.tmpSurfacesProps.length <= i) {
        surfaceProps = null;
      }
      surfaceProps = this.tmpSurfacesProps.array[i];
      // getSurface@35043
      surface = this.terrain.getSurface(i);
      var albedo = this.shared.root2d(surfaceProps.albedo, null);
      var normal = this.shared.root2d(surfaceProps.normal, null);
      var pbr = this.shared.root2d(surfaceProps.pbr, null);
      // closure capture
      <construct0>().0 = onEnd;
      // closure capture
      <construct0>().1 = surfaceProps;
      // closure capture
      <construct0>().2 = surface;
      // closure capture
      <construct0>().3 = albedo;
      // closure capture
      <construct0>().4 = normal;
      // closure capture
      <construct0>().5 = pbr;
      // closure : <none>@35156
      var wait = (_: other) -> {
        if (reg0.3.t == null) {
          // isDepth@2619
        }
        if (!reg0.3.isDepth()) {
          if (reg0.3.realloc != null) {
            if (reg0.3.flags && 512 == 0) {
              if (reg0.4.flags && 512 == 0) {
              }
            }
          }
        }
        if (reg0.5.flags && 512 != 0) {
          return;
        }
        // preventAutoDispose@2605
        reg0.3.preventAutoDispose();
        // preventAutoDispose@2605
        reg0.4.preventAutoDispose();
        // preventAutoDispose@2605
        reg0.5.preventAutoDispose();
        reg0.2.albedo = reg0.3;
        reg0.2.normal = reg0.4;
        reg0.2.pbr = reg0.5;
        reg0.2.offset.x = reg0.1.offsetX;
        reg0.2.offset.y = reg0.1.offsetY;
        reg0.2.angle = reg0.1.angle;
        reg0.2.tilling = reg0.1.tilling;
        reg0.2.minHeight = reg0.1.minHeight;
        if (reg0.0 != null) {
          reg0.0();
        }
      };
      // waitLoad@2606
      albedo.waitLoad(wait);
      // waitLoad@2606
      normal.waitLoad(wait);
      // waitLoad@2606
      pbr.waitLoad(wait);
    }
  }

  function initTerrain() {
    // createBigPrimitive@35049
    this.terrain.createBigPrimitive();
    if (this.terrain.surfaceArray != null) {
      return;
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = false;
    // <none>@334
    var initDone = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = initDone;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@35157
    var waitAll = (_: other) -> {
      if (reg0.0.length <= 0) {
      }
      if (reg0.0.array[0]) {
        return;
      }
      while (reg0.1.terrain.surfaces.length > 0) {
        if (reg0.1.terrain.surfaces.length <= 0) {
          var surface = null;
        }
        surface = reg0.1.terrain.surfaces.array[0];
        0++;
        if (surface != null) {
          if (surface.albedo != null) {
            if (surface.normal != null) {
            }
          }
        }
        if (surface.pbr == null) {
          return;
        }
      }
      // generateSurfaceArray@35047
      reg0.1.terrain.generateSurfaceArray();
      // loadTiles@35027
      reg0.1.loadTiles();
      if (reg0.0.length <= 0) {
        // __expand@84
        reg0.0.__expand(0);
      }
      reg0.0.array[0] = true;
    };
    // loadSurfaces@35028
    this.loadSurfaces(waitAll);
  }

  function createTerrain(_: h3d.scene.Object): hrt.prefab.terrain.TerrainMesh {
    return new hrt.prefab.terrain.TerrainMesh@6612(parent);
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    // createTerrain@35030
    this.terrain = this.createTerrain(parent3d);
    this.terrain.tileSize = new h2d.col.PointImpl@447(this.tileSizeX, this.tileSizeY);
    this.terrain.vertexPerMeter = this.vertexPerMeter;
    // math_ceil@621
    // math_ceil@621
    this.terrain.cellCount = new h2d.col.IPoint@3742(math_ceil(this.tileSizeX * this.vertexPerMeter), math_ceil(this.tileSizeY * this.vertexPerMeter));
    this.terrain.cellSize = new h2d.col.PointImpl@447(this.tileSizeX / this.terrain.cellCount.x, this.tileSizeY / this.terrain.cellCount.y);
    this.terrain.heightMapResolution = new h2d.col.IPoint@3742(this.terrain.cellCount.x + 1, this.terrain.cellCount.y + 1);
    // math_round@16697
    // math_round@16697
    this.terrain.weightMapResolution = new h2d.col.IPoint@3742(math_round(this.tileSizeX * this.weightMapPixelPerMeter), math_round(this.tileSizeY * this.weightMapPixelPerMeter));
    this.terrain.parallaxAmount = this.parallaxAmount;
    this.terrain.parallaxMinStep = this.parallaxMinStep;
    this.terrain.parallaxMaxStep = this.parallaxMaxStep;
    this.terrain.heightBlendStrength = this.heightBlendStrength;
    this.terrain.blendSharpness = this.blendSharpness;
    this.terrain.generateMipMaps = this.generateMipMaps;
    this.terrain.name = "terrain";
    return this.terrain;
  }

  function makeInstance() {
    // makeInstance@4862
    this.makeInstance();
    // initTerrain@35029
    this.initTerrain();
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
  }

  function makeInteractive(): other {
    if (null == null) {
    } else {
      if (null. == null) {
        null. = null;
      }
    }
    return null;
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
    if (obj["tileSizeX"] != null) {
    }
    this.tileSizeX = 64;
    if (obj["tileSizeY"] != null) {
    }
    this.tileSizeY = 64;
    if (obj["vertexPerMeter"] != null) {
    }
    this.vertexPerMeter = 1;
    if (obj["weightMapPixelPerMeter"] != null) {
    }
    this.weightMapPixelPerMeter = 1;
    if (obj["parallaxAmount"] != null) {
    }
    this.parallaxAmount = 0;
    if (obj["parallaxMinStep"] != null) {
    }
    this.parallaxMinStep = 1;
    if (obj["parallaxMaxStep"] != null) {
    }
    this.parallaxMaxStep = 16;
    if (obj["heightBlendStrength"] != null) {
    }
    this.heightBlendStrength = 0;
    if (obj["blendSharpness"] != null) {
    }
    this.blendSharpness = 0;
    if (obj["castShadows"] != null) {
    }
    if (obj["castShadows"]) {
    }
    this.castShadows = false;
    if (obj["generateMipMaps"] != null) {
    }
    if (obj["generateMipMaps"]) {
    }
    this.generateMipMaps = false;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.tileSizeX = obj.tileSizeX;
    this.tileSizeY = obj.tileSizeY;
    this.vertexPerMeter = obj.vertexPerMeter;
    this.weightMapPixelPerMeter = obj.weightMapPixelPerMeter;
    this.parallaxAmount = obj.parallaxAmount;
    this.parallaxMinStep = obj.parallaxMinStep;
    this.parallaxMaxStep = obj.parallaxMaxStep;
    this.heightBlendStrength = obj.heightBlendStrength;
    this.blendSharpness = obj.blendSharpness;
    this.castShadows = obj.castShadows;
    this.surfaceCount = obj.surfaceCount;
    this.surfaceSize = obj.surfaceSize;
    this.tmpSurfacesProps = obj.tmpSurfacesProps;
    this.generateMipMaps = obj.generateMipMaps;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.tileSizeX != 64) {
      obj["tileSizeX"] = this.tileSizeX;
    }
    if (this.tileSizeY != 64) {
      obj["tileSizeY"] = this.tileSizeY;
    }
    if (this.vertexPerMeter != 1) {
      obj["vertexPerMeter"] = this.vertexPerMeter;
    }
    if (this.weightMapPixelPerMeter != 1) {
      obj["weightMapPixelPerMeter"] = this.weightMapPixelPerMeter;
    }
    if (this.parallaxAmount != 0) {
      obj["parallaxAmount"] = this.parallaxAmount;
    }
    if (this.parallaxMinStep != 1) {
      obj["parallaxMinStep"] = this.parallaxMinStep;
    }
    if (this.parallaxMaxStep != 16) {
      obj["parallaxMaxStep"] = this.parallaxMaxStep;
    }
    if (this.heightBlendStrength != 0) {
      obj["heightBlendStrength"] = this.heightBlendStrength;
    }
    if (this.blendSharpness != 0) {
      obj["blendSharpness"] = this.blendSharpness;
    }
    if (this.castShadows != false) {
      obj["castShadows"] = this.castShadows;
    }
    if (this.generateMipMaps != false) {
      obj["generateMipMaps"] = this.generateMipMaps;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
    // set_modified@35022
  }
}

static function <none>(_: other) {
  if (reg0.3.t == null) {
    // isDepth@2619
  }
  if (!reg0.3.isDepth()) {
    if (reg0.3.realloc != null) {
      if (reg0.3.flags && 512 == 0) {
        if (reg0.4.flags && 512 == 0) {
        }
      }
    }
  }
  if (reg0.5.flags && 512 != 0) {
    return;
  }
  // preventAutoDispose@2605
  reg0.3.preventAutoDispose();
  // preventAutoDispose@2605
  reg0.4.preventAutoDispose();
  // preventAutoDispose@2605
  reg0.5.preventAutoDispose();
  reg0.2.albedo = reg0.3;
  reg0.2.normal = reg0.4;
  reg0.2.pbr = reg0.5;
  reg0.2.offset.x = reg0.1.offsetX;
  reg0.2.offset.y = reg0.1.offsetY;
  reg0.2.angle = reg0.1.angle;
  reg0.2.tilling = reg0.1.tilling;
  reg0.2.minHeight = reg0.1.minHeight;
  if (reg0.0 != null) {
    reg0.0();
  }
}

static function <none>(_: other) {
  if (reg0.0.length <= 0) {
  }
  if (reg0.0.array[0]) {
    return;
  }
  while (reg0.1.terrain.surfaces.length > 0) {
    if (reg0.1.terrain.surfaces.length <= 0) {
      var surface = null;
    }
    surface = reg0.1.terrain.surfaces.array[0];
    0++;
    if (surface != null) {
      if (surface.albedo != null) {
        if (surface.normal != null) {
        }
      }
    }
    if (surface.pbr == null) {
      return;
    }
  }
  // generateSurfaceArray@35047
  reg0.1.terrain.generateSurfaceArray();
  // loadTiles@35027
  reg0.1.loadTiles();
  if (reg0.0.length <= 0) {
    // __expand@84
    reg0.0.__expand(0);
  }
  reg0.0.array[0] = true;
}

