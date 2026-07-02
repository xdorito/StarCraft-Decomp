// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d._HeightMap.$HeightMapTileBakeShader extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.albedoGamma__ = 0;
    this.albedoProps__ = new hl.types.ArrayObj@45();
    this.hasAlbedoProps__ = false;
    this.splats__ = new hl.types.ArrayObj@45();
    this.albedoIndexes__ = new hl.types.ArrayObj@45();
    this.albedos__ = new hl.types.ArrayObj@45();
    this.albedoTiling__ = 0;
    this.albedoIsArray__ = false;
    this.SplatMode__ = 0;
    this.AlbedoCount__ = 0;
    this.SplatCount__ = 0;
    // __constructor__@6575
    __constructor__(this);
  }
}

class hrt.prefab.l3d.$HeightMap extends hl.Class {
  var INVALID_Z: Float;
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.albedoRoughness = 0;
    this.albedoNormals = 0;
    this.splatMode = "Weights4";
    this.splatNearest = false;
    this.albedoColorGamma = 1;
    this.albedoGamma = 1;
    this.albedoTiling = 1;
    this.autoSize = false;
    this.minTileY = 0;
    this.minTileX = 0;
    this.sizeY = 0;
    this.sizeX = 0;
    this.castShadows = true;
    this.shadowQuality = 4;
    this.bakedAlbedoSize = 2048;
    this.bakedAlbedo = false;
    this.quality = 4;
    this.maxZ = 30;
    this.minZ = -10;
    this.heightPrecision = 1;
    this.normalScale = 1;
    this.heightFlipY = false;
    this.heightFlipX = false;
    this.heightScale = 0.2;
    this.size = 128;
    // alloc_array@333
    // <none>@334
    this.textures = <none>(alloc_array([missing expr], 0));
    this.tilesCache = new haxe.ds.IntMap@344();
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$HeightMap.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 42)[0] = {defaultValue: 128, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[1] = {defaultValue: 0.2, hasSetter: false, meta: new dynobj@10325(), name: "heightScale", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[2] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "heightFlipX", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[3] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "heightFlipY", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "normalScale", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "heightPrecision", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[6] = {defaultValue: -10, hasSetter: false, meta: new dynobj@10325(), name: "minZ", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[7] = {defaultValue: 30, hasSetter: false, meta: new dynobj@10325(), name: "maxZ", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[8] = {defaultValue: 4, hasSetter: false, meta: new dynobj@10325(), name: "quality", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "bakedAlbedo", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[10] = {defaultValue: 2048, hasSetter: false, meta: new dynobj@10325(), name: "bakedAlbedoSize", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[11] = {defaultValue: 4, hasSetter: false, meta: new dynobj@10325(), name: "shadowQuality", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "castShadows", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[13] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "sizeX", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "sizeY", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[15] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "minTileX", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "minTileY", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[17] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "autoSize", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[18] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "albedoTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[19] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "albedoGamma", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[20] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "albedoColorGamma", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[21] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "splatNearest", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[22] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "splatMode", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[23] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "albedoNormals", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[24] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "albedoRoughness", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 42)[25] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 42)[26] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 42)[27] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[28] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[29] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[30] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[31] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[32] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[33] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[34] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 42)[35] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 42)[36] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 42)[37] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 42)[38] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 42)[39] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 42)[40] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 42)[41] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$HeightMap.serializablePropsFields = <none>(alloc_array([missing expr], 42));
    }
    return hrt.prefab.l3d.$HeightMap.serializablePropsFields;
  }
}

class hrt.prefab.l3d.$HeightMapTile extends hl.Class {

  dynamic function __constructor__(tx: hrt.prefab.l3d.HeightMap, ty: Int, _: Int) {
    this.hmap = hmap;
    this.tx = tx;
    this.ty = ty;
    new h3d.col.Bounds@672().xMin = tx * hmap.size;
    new h3d.col.Bounds@672().yMin = ty * hmap.size;
    new h3d.col.Bounds@672().zMin = hmap.minZ;
    new h3d.col.Bounds@672().xMax = tx * hmap.size + hmap.size;
    new h3d.col.Bounds@672().yMax = ty * hmap.size + hmap.size;
    new h3d.col.Bounds@672().zMax = hmap.minZ + hmap.maxZ - hmap.minZ;
    this.bounds = new h3d.col.Bounds@672();
  }
}

class hrt.prefab.l3d.$HeightGrid extends hl.Class {

  dynamic function __constructor__(height: Int, cellWidth: Int, cellHeight: other, xOffset: other, yOffset: other, _: other) {
    cellWidth = if (cellWidth == null) {
      1;
    } else {
      cellWidth;
    };
    cellHeight = if (cellHeight == null) {
      1;
    } else {
      cellHeight;
    };
    xOffset = if (xOffset == null) {
      0;
    } else {
      xOffset;
    };
    yOffset = if (yOffset == null) {
      0;
    } else {
      yOffset;
    };
    this.yOffset = 0;
    this.xOffset = 0;
    this.zMax = 0;
    this.zMin = 0;
    // __constructor__@4485
    __constructor__(this);
    this.width = width;
    this.height = height;
    this.cellWidth = cellWidth;
    this.cellHeight = cellHeight;
    this.xOffset = xOffset;
    this.yOffset = yOffset;
  }
}

class hrt.prefab.l3d.$HeightMapMesh extends hl.Class {

  dynamic function __constructor__(parent: hrt.prefab.l3d.HeightMap, _: h3d.scene.Object) {
    if (this.onTileReady == null) {
      // closure : onTileReady@32975
      this.onTileReady = this.onTileReady;
    }
    if (this.isAssetFiltered == null) {
      // closure : isAssetFiltered@32976
      this.isAssetFiltered = this.isAssetFiltered;
    }
    // __constructor__@3962
    __constructor__(this, parent);
    this.hmap = hmap;
  }
}

class hrt.prefab.l3d.HeightMapTile {
  var tx: Int;
  var ty: Int;
  var bounds: h3d.col.Bounds;
  var root: h3d.scene.Mesh;
  var albedoTex: h3d.mat.Texture;
  var hmap: hrt.prefab.l3d.HeightMap;
  var height: hxd.Pixels;
  var shader: hrt.prefab.l3d.HeightMapShader;
  var shadows: h3d.scene.Mesh;

  static function __constructor__(hmap: hrt.prefab.l3d.HeightMapTile, tx: hrt.prefab.l3d.HeightMap, ty: Int, _: Int) {
    this.hmap = hmap;
    this.tx = tx;
    this.ty = ty;
    new h3d.col.Bounds@672().xMin = tx * hmap.size;
    new h3d.col.Bounds@672().yMin = ty * hmap.size;
    new h3d.col.Bounds@672().zMin = hmap.minZ;
    new h3d.col.Bounds@672().xMax = tx * hmap.size + hmap.size;
    new h3d.col.Bounds@672().yMax = ty * hmap.size + hmap.size;
    new h3d.col.Bounds@672().zMax = hmap.minZ + hmap.maxZ - hmap.minZ;
    this.bounds = new h3d.col.Bounds@672();
  }

  function remove() {
    if (this.root != null) {
      if (this.root != null) {
        if (this.root.parent != null) {
          // removeChild@3915
          this.root.parent.removeChild(this.root);
        }
      }
      this.root = null;
    }
    if (this.albedoTex != null) {
      // dispose@2617
      this.albedoTex.dispose();
    }
  }

  function isEmpty(): Bool {
    if (this.tx == 0) {
      if (this.ty == 0) {
        if (this.hmap.sizeX == 0) {
          if (this.hmap.sizeY == 0) {
            if (!this.hmap.autoSize) {
              return false;
            }
          }
        }
      }
    }
    // getHeight@32942
    if (this.height.width == 1) {
    }
    return false;
  }

  function getHeight(): hxd.Pixels {
    if (this.height == null) {
      while (this.hmap.textures.length > 0) {
        if (this.hmap.textures.length <= 0) {
          var t = null;
        }
        t = this.hmap.textures.array[0];
        0++;
        if (t.kind == "height") {
          if (t.enable) {
            if (t.path != null) {
              // resolveTexturePath@32958
              var path = this.hmap.resolveTexturePath(t.path, this.tx, this.ty);
              if (path == t.path) {
                if (this.tx == 0) {
                }
                if (this.ty != 0) {
                  continue;
                }
              }
              try {
                // load@11797
                // toImage@11788
                // getPixels@7797
              }
              // caught@2493
              // isOfType@387
              if (isOfType(caught(this.hmap.textures.array[0]).__exceptionMessage(), hxd.fs.$NotFound)) {
              }
              throw this.hmap.textures.array[0]
              this.height = null;
              break;
            }
          }
        }
      }
      if (this.height == null) {
        // alloc@2929
        this.height = alloc(1, 1, [unknown enum variant]);
      }
      // convert@2911
      this.height.convert([unknown enum variant]);
    }
    return this.height;
  }

  function createShadows(_: hrt.prefab.l3d.HeightMapMesh) {
    this.shadows = new h3d.scene.Mesh@794(mesh.shadowGrid, null, this.root);
    // set_castShadows@4571
    // setPassName@3465
    this.shadows.material.passes.setPassName("shadow");
    var smat = this.shadows.material;
    smat.castShadows = true;
    // addShader@3472
  }

  function create(_: hrt.prefab.l3d.HeightMapMesh) {
    if (this.root != null) {
      // thrown@23
      throw thrown("assert")
    }
    this.root = new h3d.scene.Mesh@794(mesh.grid, null, null);
    // setPassName@3465
    this.root.material.passes.setPassName("terrain");
    // set_castShadows@4571
    if (this.root.x != this.hmap.size * this.tx) {
      if (true) {
        this.root.flags = this.root.flags || 1;
      } else {
        this.root.flags = this.root.flags && 1 ^ -1;
      }
      if (true) {
        if (this.root.flags && 131072 != 0) {
          this.root.flags = this.root.flags || 262144;
        }
      }
    }
    this.root.x = this.hmap.size * this.tx;
    if (this.root.y != this.hmap.size * this.ty) {
      if (true) {
        this.root.flags = this.root.flags || 1;
      } else {
        this.root.flags = this.root.flags && 1 ^ -1;
      }
      if (true) {
        if (this.root.flags && 131072 != 0) {
          this.root.flags = this.root.flags || 262144;
        }
      }
    }
    this.root.y = this.hmap.size * this.ty;
    // getTextures@32959
    var htex = if (reg2.hmap.getTextures("height", reg2.tx, reg2.ty).length <= 0) {
      null;
    } else {
      reg2.hmap.getTextures("height", reg2.tx, reg2.ty).array[0];
    };
    // getTextures@32959
    var splat = reg2.hmap.getTextures("splatmap", reg2.tx, reg2.ty);
    // getTextures@32959
    var normal = if (reg2.hmap.getTextures("normal", reg2.tx, reg2.ty).length <= 0) {
      null;
    } else {
      reg2.hmap.getTextures("normal", reg2.tx, reg2.ty).array[0];
    };
    // addShader@3472
    this.shader = this.root.material.passes.addShader(new hrt.prefab.l3d.HeightMapShader@27114());
    if (mesh.hmap.castShadows) {
      // createShadows@32943
      reg2.createShadows(mesh);
    }
    this.shader.constModified = true;
    if (htex != null) {
    }
    this.shader.hasHeight__ = false;
    this.shader.heightMapFrag__ = htex;
    this.shader.heightMap__ = htex;
    this.shader.constModified = true;
    if (normal != null) {
    }
    this.shader.hasNormal__ = false;
    this.shader.normalMap__ = normal;
    // getHScale@32964
    this.shader.heightScale__ = this.hmap.getHScale();
    this.shader.normalScale__ = this.hmap.heightScale * this.hmap.normalScale;
    // get_quality@32947
    // math_pow@620
    var qsize = math_pow(2, 4 - this.hmap.get_quality());
    this.shader.cellSize__.x = mesh.grid.cellWidth / qsize;
    this.shader.cellSize__.y = mesh.grid.cellHeight / qsize;
    this.shader.cellSize__.z = 0;
    this.shader.constModified = true;
    this.shader.heightFlipX__ = this.hmap.heightFlipX;
    this.shader.constModified = true;
    this.shader.heightFlipY__ = this.hmap.heightFlipY;
    if (htex != null) {
      if (this.hmap.heightFlipX) {
      }
      this.shader.heightOffset__.x = 1 / htex.width;
      if (this.hmap.heightFlipY) {
      }
      this.shader.heightOffset__.y = 1 / htex.height;
      this.shader.heightOffset__.z = 0;
    }
    this.shader.constModified = true;
    this.shader.SplatCount__ = splat.length;
    this.shader.constModified = true;
    this.shader.albedoIsArray__ = false;
    if (this.hmap.splatMode != null) {
      if (this.hmap.splatMode.length == 12) {
        // string_compare@2484
      }
    }
    if (string_compare(this.hmap.splatMode.bytes, "BaseWeights3", this.hmap.splatMode.length) != 0) {
      if (this.hmap.splatMode != null) {
        if (this.hmap.splatMode.length == 12) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.hmap.splatMode.bytes, "BaseWeights4", this.hmap.splatMode.length) != 0) {
      if (this.hmap.splatMode != null) {
        if (this.hmap.splatMode.length == 8) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.hmap.splatMode.bytes, "I1I2W1W2", this.hmap.splatMode.length) != 0) {
      if (this.hmap.splatMode != null) {
        if (this.hmap.splatMode.length == 8) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.hmap.splatMode.bytes, "Weights3", this.hmap.splatMode.length) != 0) {
      if (this.hmap.splatMode != null) {
        if (this.hmap.splatMode.length == 8) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(this.hmap.splatMode.bytes, "Weights4", this.hmap.splatMode.length) != 0) {
    } else {
      this.shader.constModified = true;
      this.shader.albedoIsArray__ = true;
    }
    this.shader.constModified = true;
    this.shader.SplatMode__ = 1;
    this.shader.albedoTiling__ = this.hmap.albedoTiling;
    this.shader.albedoGamma__ = this.hmap.albedoGamma;
    this.shader.splats__ = splat;
    while (splat.length > 0) {
      if (splat.length <= 0) {
        var t = null;
      }
      t = splat.array[0];
      0++;
      if (this.hmap.splatNearest) {
      }
      // set_filter@2623
    }
    if (this.shader.albedoIsArray__) {
      // getTextureArray@32961
      var arr = this.hmap.getTextureArray("albedo");
      this.shader.albedoArray__ = arr.texture;
      // alloc_array@333
      // <none>@334
      while (arr.indexes.length > 0) {
        if (arr.indexes.length <= 0) {
          var i = 0;
        }
        i = arr.indexes.bytes[0 << 2];
        0++;
      }
    } else {
      if (<none>(alloc_array([missing expr], 0)).length == 0) {
        alloc_array([missing expr], 0)[0] = t;
        var albedo = [missing expr];
      }
    }
    if (this.shader.albedoProps__.length > 0) {
    }
    if (this.hmap.bakedAlbedo) {
    }
  }

  function bake() {
    [missing expr][0] = [unknown enum variant];
    this.albedoTex = new h3d.mat.Texture@340(this.hmap.bakedAlbedoSize, this.hmap.bakedAlbedoSize, [missing expr], null);
    [missing expr][0] = Value("albedoOutput", null);
    var ss = new h3d.pass.ScreenFx@972(new hrt.prefab.l3d._HeightMap.HeightMapTileBakeShader@27137(), [missing expr]);
    ss.shader.constModified = true;
    ss.shader.SplatCount__ = this.shader.SplatCount__;
    ss.shader.constModified = true;
    ss.shader.albedoIsArray__ = this.shader.albedoIsArray__;
    ss.shader.constModified = true;
    ss.shader.SplatMode__ = this.shader.SplatMode__;
    ss.shader.albedoTiling__ = this.shader.albedoTiling__;
    ss.shader.albedoGamma__ = this.shader.albedoGamma__;
    ss.shader.splats__ = this.shader.splats__;
    ss.shader.constModified = true;
    ss.shader.AlbedoCount__ = this.shader.AlbedoCount__;
    if (this.shader.albedoIsArray__) {
      ss.shader.albedoArray__ = this.shader.albedoArray__;
      ss.shader.albedoIndexes__ = this.shader.albedoIndexes__;
    } else {
      ss.shader.albedos__ = this.shader.albedos__;
    }
    ss.shader.albedoProps__ = this.shader.albedoProps__;
    ss.shader.constModified = true;
    ss.shader.hasAlbedoProps__ = this.shader.hasAlbedoProps__;
    var engine = h3d.$Engine.CURRENT;
    // pushTarget@2552
    pushTarget(engine, this.albedoTex, null, null, null);
    // render@6564
    ss.render();
    // popTarget@2556
    engine.popTarget();
    this.shader.constModified = true;
    this.shader.USE_BAKED_ALBEDO__ = true;
    this.shader.bakedAlbedo__ = this.albedoTex;
  }

  function resolveTexturePath(_: <none>): <none> {
    // resolveTexturePath@32958
    return this.hmap.resolveTexturePath(path, this.tx, this.ty);
  }
}

class hrt.prefab.l3d.HeightMap extends hrt.prefab.Object3D {
  var tilesCache: haxe.ds.IntMap;
  var emptyTile: hrt.prefab.l3d.HeightMapTile;
  var textures: hl.types.ArrayObj;
  var size: Float;
  var heightScale: Float;
  var heightFlipX: Bool;
  var heightFlipY: Bool;
  var normalScale: Float;
  var heightPrecision: Float;
  var minZ: Int;
  var maxZ: Int;
  var quality: Int;
  var bakedAlbedo: Bool;
  var bakedAlbedoSize: Int;
  var shadowQuality: Int;
  var castShadows: Bool;
  var sizeX: Int;
  var sizeY: Int;
  var minTileX: Int;
  var minTileY: Int;
  var autoSize: Bool;
  var albedoTiling: Float;
  var albedoGamma: Float;
  var albedoColorGamma: Float;
  var splatNearest: Bool;
  var splatMode: <none>;
  var albedoNormals: Float;
  var albedoRoughness: Float;
  var albedoProps: hl.types.ArrayObj;
  var texArrayCache: haxe.ds.StringMap;
  static var INVALID_Z: Float;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.l3d.HeightMap, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.albedoRoughness = 0;
    this.albedoNormals = 0;
    this.splatMode = "Weights4";
    this.splatNearest = false;
    this.albedoColorGamma = 1;
    this.albedoGamma = 1;
    this.albedoTiling = 1;
    this.autoSize = false;
    this.minTileY = 0;
    this.minTileX = 0;
    this.sizeY = 0;
    this.sizeX = 0;
    this.castShadows = true;
    this.shadowQuality = 4;
    this.bakedAlbedoSize = 2048;
    this.bakedAlbedo = false;
    this.quality = 4;
    this.maxZ = 30;
    this.minZ = -10;
    this.heightPrecision = 1;
    this.normalScale = 1;
    this.heightFlipY = false;
    this.heightFlipX = false;
    this.heightScale = 0.2;
    this.size = 128;
    // alloc_array@333
    // <none>@334
    this.textures = <none>(alloc_array([missing expr], 0));
    this.tilesCache = new haxe.ds.IntMap@344();
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$HeightMap.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 42)[0] = {defaultValue: 128, hasSetter: false, meta: new dynobj@10325(), name: "size", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[1] = {defaultValue: 0.2, hasSetter: false, meta: new dynobj@10325(), name: "heightScale", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[2] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "heightFlipX", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[3] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "heightFlipY", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "normalScale", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "heightPrecision", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[6] = {defaultValue: -10, hasSetter: false, meta: new dynobj@10325(), name: "minZ", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[7] = {defaultValue: 30, hasSetter: false, meta: new dynobj@10325(), name: "maxZ", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[8] = {defaultValue: 4, hasSetter: false, meta: new dynobj@10325(), name: "quality", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[9] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "bakedAlbedo", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[10] = {defaultValue: 2048, hasSetter: false, meta: new dynobj@10325(), name: "bakedAlbedoSize", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[11] = {defaultValue: 4, hasSetter: false, meta: new dynobj@10325(), name: "shadowQuality", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[12] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "castShadows", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[13] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "sizeX", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[14] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "sizeY", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[15] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "minTileX", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[16] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "minTileY", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[17] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "autoSize", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[18] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "albedoTiling", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[19] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "albedoGamma", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[20] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "albedoColorGamma", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[21] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "splatNearest", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[22] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "splatMode", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[23] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "albedoNormals", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[24] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "albedoRoughness", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 42)[25] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 42)[26] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 42)[27] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[28] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[29] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[30] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[31] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[32] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[33] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 42)[34] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 42)[35] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 42)[36] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 42)[37] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 42)[38] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 42)[39] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 42)[40] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 42)[41] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$HeightMap.serializablePropsFields = <none>(alloc_array([missing expr], 42));
    }
    return hrt.prefab.l3d.$HeightMap.serializablePropsFields;
  }

  function get_quality(): Int {
    return this.quality;
  }

  function get_shadowQuality(): Int {
    return this.shadowQuality;
  }

  function set_castShadows(_: Bool): Bool {
    this.castShadows = v;
    // iterator@2584
    var t = this.tilesCache.iterator();
    while (t.hasNext()) {
      t = t.next();
      var shadows = t.shadows;
      if (!this.castShadows) {
        if (shadows != null) {
          if (shadows != null) {
            if (shadows.parent != null) {
              // removeChild@3915
              shadows.parent.removeChild(shadows);
            }
          }
          shadows = null;
        }
      }
      if (shadows == null) {
        if (t.root != null) {
          if (t.root.parent != null) {
            // createShadows@32943
            t.createShadows(t.root.parent);
          }
        }
      }
    }
    return this.castShadows;
  }

  function save(): Dynamic {
    // save@4811
    var o = this.save();
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (this.textures.length > 0) {
      if (this.textures.length <= 0) {
        var t = null;
      }
      t = this.textures.array[0];
      0++;
      var v = {kind: t.kind, path: t.path};
      if (!t.enable) {
        v["enable"] = false;
      }
      if (t.props != null) {
        v["props"] = t.props;
      }
      // push@559
    }
    o["textures"] = alloc(<none>(alloc_array([missing expr], 0)), true);
    o["quality"] = this.quality;
    o["shadowQuality"] = this.shadowQuality;
    return o;
  }

  function load(_: Dynamic) {
    // load@4809
    this.load(obj);
    // alloc_array@333
    // <none>@334
    while (obj["textures"].get_length() > 0) {
      // get_length@552
      var o = obj["textures"].array(0);
      0++;
      if (o["enable"] == null) {
      }
      // push@64
    }
    this.textures = <none>(alloc_array([missing expr], 0));
  }

  function copy(_: hrt.prefab.Prefab) {
    // copy@4810
    this.copy(o);
    var p = o;
    this.textures = p.textures;
  }

  function getAlbedoProps(): hl.types.ArrayObj {
    if (this.albedoProps != null) {
      return this.albedoProps;
    }
    var hasProps = false;
    while (this.textures.length > 0) {
      if (this.textures.length <= 0) {
        var t = null;
      }
      t = this.textures.array[0];
      0++;
      if (t.kind == "albedo") {
        if (t.props != null) {
          hasProps = true;
        }
      }
    }
    if (!hasProps) {
      // alloc_array@333
      // <none>@334
      this.albedoProps = <none>(alloc_array([missing expr], 0));
      return this.albedoProps;
    }
    // alloc_array@333
    // <none>@334
    while (this.textures.length > 0) {
      if (this.textures.length <= 0) {
        t = null;
      }
      t = this.textures.array[0];
      0++;
      if (t.kind == "albedo") {
        if (t.props == null) {
        }
        var v = new h3d.Vector4Impl@323(t.props.color >> 16 && 255 * 0.00392156862745098, t.props.color >> 8 && 255 * 0.00392156862745098, t.props.color && 255 * 0.00392156862745098, t.props.color >> 24 * 0.00392156862745098);
      }
    }
    this.albedoProps = <none>(alloc_array([missing expr], 0));
    return this.albedoProps;
  }

  function getZ(y: Float, _: Float): Float {
    var rx = x / this.size;
    var ry = y / this.size;
    // math_floor@619
    var tx = math_floor(rx);
    // math_floor@619
    var ty = math_floor(ry);
    // getTile@32957
    // getHeight@32942
    var curMap = this.getTile(tx, ty).getHeight();
    if (curMap == null) {
      return hrt.prefab.l3d.$HeightMap.INVALID_Z;
    }
    var w = curMap.width;
    var ix = rx - tx * w;
    var iy = ry - ty * w;
    // getFloat@358
    var h = curMap.bytes.getFloat(ix + iy * w << 2);
    // getHScale@32964
    h = h * this.getHScale();
    return h;
  }

  function localRayIntersection(_: h3d.col.Ray): Float {
    return -1;
    if (ray.lx == 0) {
      if (ray.ly == 0) {
        // getZ@32954
        var z = this.getZ(ray.px, ray.py);
        if (z != hrt.prefab.l3d.$HeightMap.INVALID_Z) {
        }
        return -1;
        return ray.pz - z;
      }
    }
    var dist = 0;
    if (ray.lz == 0) {
      return -1;
    }
    dist = this.maxZ - ray.pz / ray.lz;
    var pt.x = ray.px + dist * ray.lx;
    var pt.y = ray.py + dist * ray.ly;
    var pt.z = ray.pz + dist * ray.lz;
    return -1;
    var prim = this.local3d.grid;
    var m = prim.cellWidth * 0.5;
    var curX = -1;
    var curY = -1;
    var curMap = null;
    var offX = 0;
    var offY = 0;
    var cw = 0;
    var ch = 0;
    var prevH = pt.z;
    // getHScale@32964
    var hscale = this.getHScale();
    while (true) {
      pt.x = pt.x + ray.lx * m;
      pt.y = pt.y + ray.ly * m;
      pt.z = prevH + ray.lz * m;
      return -1;
      // math_floor@619
      var px = math_floor(pt.x / this.size);
      // math_floor@619
      var py = math_floor(pt.y / this.size);
      if (px == curX) {
      }
      if (py != curY) {
        curX = px;
        curY = py;
        offX = -curX * this.size;
        offY = -curY * this.size;
        // getTile@32957
        var t = this.getTile(curX, curY);
        // getHeight@32942
        curMap = t.getHeight();
        // isEmpty@32941
        if (t.isEmpty()) {
          curMap = null;
        }
        cw = curMap.width / this.size;
        ch = curMap.height / this.size;
      }
      if (curMap == null) {
        continue;
      }
      var ix = pt.x + offX * cw;
      var iy = pt.y + offY * ch;
      // getFloat@358
      var h = curMap.bytes.getFloat(ix + iy * curMap.width << 2);
      h = h * hscale;
      var k = 1 - prevH - pt.z - ray.lz * m / ray.lz * m - h - prevH;
      pt.x = pt.x - k * ray.lx * m;
      pt.y = pt.y - k * ray.ly * m;
      pt.z = pt.z - k * ray.lz * m;
      // math_sqrt@15808
      return math_sqrt(pt.x - ray.px * pt.x - ray.px + pt.y - ray.py * pt.y - ray.py + pt.z - ray.pz * pt.z - ray.pz);
      prevH = h;
    }
    return 0;
  }

  function isTileInBounds(y: Int, _: Int): Bool {
    if (this.minTileX <= x) {
      if (this.minTileY <= y) {
        if (this.sizeX + this.minTileX > x) {
        }
      }
    }
    if (this.sizeY + this.minTileY > y) {
    }
    return false;
  }

  function getTile(y: Int, _: Int): hrt.prefab.l3d.HeightMapTile {
    if (this.sizeX > 0) {
      if (this.sizeY > 0) {
      }
    }
    if (this.minTileX <= x) {
      if (this.minTileY <= y) {
        if (this.sizeX + this.minTileX > x) {
          if (this.sizeY + this.minTileY > y) {
          }
        }
      }
    }
    if (this.sizeX == 0) {
      if (this.sizeY == 0) {
        if (x == 0) {
        }
        if (y != 0) {
          if (!this.autoSize) {
            if (this.emptyTile == null) {
              this.emptyTile = new hrt.prefab.l3d.HeightMapTile@27154(this, -this.minTileX - 1, -this.minTileY - 1);
            }
            return this.emptyTile;
          }
        }
      }
    }
    var id = x - this.minTileX + y - this.minTileY * 65535;
    // get@2580
    var t = this.tilesCache.get(id);
    if (t != null) {
      return t;
    }
    t = new hrt.prefab.l3d.HeightMapTile@27154(this, x, y);
    // set@2579
    this.tilesCache.set(id, t);
    return t;
  }

  function resolveTexturePath(tx: <none>, ty: Int, _: Int): <none> {
    if (tx == 0) {
    }
    if (ty != 0) {
      // split@7
      var parts = path.split("0");
      switch (parts.length) {
        case 2:
          // itos@24
          // __alloc__@16
          if (parts.length <= 0) {
          }
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          if (parts.length <= 1) {
          }
          // __add__@21
          path = tx + parts.array[0] + ty + parts.array[1];
        case 3:
          if (parts.length <= 0) {
          }
          // itos@24
          // __alloc__@16
          // __add__@21
          if (parts.length <= 1) {
          }
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          if (parts.length <= 2) {
          }
          // __add__@21
          path = parts.array[0] + reg4 + parts.array[1] + reg4 + parts.array[2];
      }
    }
    return path;
  }

  function getTextures(tx: <none>, ty: Int, _: Int): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var tl = <none>(alloc_array([missing expr], 0));
    while (this.textures.length > 0) {
      if (this.textures.length <= 0) {
        var t = null;
      }
      t = this.textures.array[0];
      0++;
      if (t.kind == k) {
        if (t.path != null) {
          if (t.enable) {
            var b = true;
          }
        }
      }
      b = false;
      if (b) {
        // resolveTexturePath@32958
        var path = this.resolveTexturePath(t.path, tx, ty);
        // push@64
      }
    }
    return tl;
  }

  function cleanCache() {
    if (this.texArrayCache == null) {
      return;
    }
    // iterator@537
    var k = this.texArrayCache.iterator();
    while (k.hasNext()) {
      k = k.next();
      // dispose@2617
      k.texture.dispose();
    }
    this.texArrayCache = null;
  }

  function getTextureArray(_: <none>): other {
    if (this.texArrayCache == null) {
      this.texArrayCache = new haxe.ds.StringMap@137();
    }
    // get@532
    var arr = this.texArrayCache.get(k);
    if (arr != null) {
      if (arr.texture.t == null) {
        // isDepth@2619
        if (!arr.texture.isDepth()) {
        }
      }
      if (arr.texture.realloc == null) {
      }
    }
    if (false) {
      return arr;
    }
    if (k != null) {
      if (k.length == 6) {
        // string_compare@2484
      }
    }
    if (string_compare(k.bytes, "albedo", k.length) != 0) {
      if (k != null) {
        if (k.length == 6) {
          // string_compare@2484
        }
      }
    }
    pl = if (string_compare(k.bytes, "normal", k.length) != 0) {
      // thrown@23
      throw thrown("assert")
      // alloc_array@333
      // <none>@334
      var pl = <none>(alloc_array([missing expr], 0));
      while (this.textures.length > 0) {
        if (this.textures.length <= 0) {
          var t = null;
        }
        t = this.textures.array[0];
        0++;
        if (t.kind == "albedo") {
          if (t.path != null) {
          }
        }
        if (!t.enable) {
          continue;
        }
        // load@11797
        // toImage@11788
        var image = hxd.res.$Loader.currentInstance.load(t.path).toImage();
        // getPixels@7797
        // push@64
      }
      pl;
    } else {
      // alloc_array@333
      // <none>@334
      pl = <none>(alloc_array([missing expr], 0));
      while (this.textures.length > 0) {
        if (this.textures.length <= 0) {
          t = null;
        }
        t = this.textures.array[0];
        0++;
        if (t.kind == "albedo") {
          if (t.path != null) {
          }
        }
        if (!t.enable) {
          continue;
        }
        var path = new haxe.io.Path@10522(t.path);
        // split@7
        // join@61
        path.file = path.file.split("_Albedo").join("");
        // __add__@21
        path.file = path.file + "_Normal";
        // toString@16006
        // load@11797
        // toImage@11788
        image = hxd.res.$Loader.currentInstance.load(path.toString()).toImage();
        // getPixels@7797
        // push@64
      }
      pl;
    };
    var defaultTexture = null;
    if (pl.length == 0) {
      if (k == "normal") {
      }
      // fromColor@2883
      defaultTexture = fromColor(16711935, null);
    }
    // alloc_bytes@14396
    // allocI32@53
    var indexes = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    var layers = <none>(alloc_array([missing expr], 0));
    while (pl.length > 0) {
      if (pl.length <= 0) {
        var p = null;
      }
      p = pl.array[0];
      0++;
      // indexOf@75
      var idx = layers.indexOf(p, null);
      if (0 > idx) {
        idx = layers.length;
        // push@64
      }
      // push@302
    }
    var tex = if (defaultTexture != null) {
      new h3d.mat.TextureArray@958(defaultTexture.width, defaultTexture.height, 1, null, defaultTexture.format);
    } else {
      if (layers.length <= 0) {
      }
      if (layers.length <= 0) {
      }
      if (layers.length <= 0) {
      }
      new h3d.mat.TextureArray@958(layers.array[0].width, layers.array[0].height, layers.length, null, layers.array[0].innerFormat);
    };
    // closure capture
    <construct0>().0 = defaultTexture;
    // closure capture
    <construct0>().1 = layers;
    // closure capture
    <construct0>().2 = tex;
    // closure : <none>@32986
    tex.realloc();
    tex = new h3d.mat.TextureArray@958([unknown enum variant]);
    arr = {indexes: indexes, texture: tex};
    return arr;
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    var mesh = new hrt.prefab.l3d.HeightMapMesh@27163(this, parent3d);
    return mesh;
  }

  function updateInstance(_: <none>) {
    this.albedoProps = null;
    // cleanCache@32960
    this.cleanCache();
    // updateInstance@4864
    this.updateInstance(propName);
    // iterator@2584
    var t = this.tilesCache.iterator();
    while (t.hasNext()) {
      t = t.next();
      // remove@32940
      t.remove();
    }
    this.tilesCache = new haxe.ds.IntMap@344();
    var mesh = this.local3d;
    // init@32979
    mesh.init();
  }

  function getHScale(): Float {
    return this.heightScale * this.size * 0.1;
  }

  function edit2(_: hrt.prefab.EditContext2) {
    // edit2@4875
    reg2.edit2(ctx);
    var hasSplat = false;
    while (this.textures.length > 0) {
      if (this.textures.length <= 0) {
        var t = null;
      }
      t = this.textures.array[0];
      0++;
      if (t.kind == "splatmap") {
        hasSplat = true;
        break;
      }
    }
    // closure : <none>@32987
    var makeTextureItem = ctx.<none>;
    var splatBlock = null;
    var __parent = ctx.root;
    var element = new hide.kit.Category@16470(__parent, null, "View");
    element = new hide.kit.Range@16892(element, "size", 0, 1000);
    element = new hide.kit.Range@16892("Size");
    element.fieldName = "size";
    // set_value@24714
    // closure capture
    <construct0>().0 = element;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@33000
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.1.size = temp.0.get_value();
    };
    // closure : <none>@33001
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "heightScale", 0, 1);
    element = new hide.kit.Range@16892("Height Scale");
    element.fieldName = "heightScale";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33002
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.heightScale = temp.1.get_value();
    };
    // closure : <none>@33003
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "heightPrecision", 0.1, 1);
    element = new hide.kit.Range@16892("Height Precision");
    element.fieldName = "heightPrecision";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33004
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.heightPrecision = temp.1.get_value();
    };
    // closure : <none>@33005
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Line@16459(element, "Height Flip");
    element.label = "Height Flip";
    element = new hide.kit.Checkbox@16484(element, "heightFlipX");
    // set_label@24711
    element.fieldName = "heightFlipX";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33006
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.heightFlipX = temp.1.get_value();
    };
    // closure : <none>@33007
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "heightFlipY");
    // set_label@24711
    element.fieldName = "heightFlipY";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33008
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.heightFlipY = temp.1.get_value();
    };
    // closure : <none>@33009
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "normalScale", 0, 2);
    element = new hide.kit.Range@16892("Normal Scale");
    element.fieldName = "normalScale";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33010
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.normalScale = temp.1.get_value();
    };
    // closure : <none>@33011
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Line@16459(element, "Z");
    element.label = "Z";
    element = new hide.kit.Range@16892(element, "minZ", -1000, 0);
    element = new hide.kit.Range@16892("Min");
    element.int = true;
    element.fieldName = "minZ";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33012
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.minZ = temp.1.get_value();
    };
    // closure : <none>@33013
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "maxZ", 0, 1000);
    element = new hide.kit.Range@16892("Max");
    element.int = true;
    element.fieldName = "maxZ";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33014
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.maxZ = temp.1.get_value();
    };
    // closure : <none>@33015
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "quality", 0, 4);
    element = new hide.kit.Range@16892("Quality");
    element.int = true;
    element.fieldName = "quality";
    // get_quality@32947
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33016
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.quality = temp.1.get_value();
    };
    // closure : <none>@33017
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "castShadows");
    // set_label@24711
    element.fieldName = "castShadows";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33018
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.castShadows = temp.1.get_value();
    };
    // closure : <none>@33019
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "shadowQuality", 0, 4);
    element = new hide.kit.Range@16892("Shadow Quality");
    element.int = true;
    element.fieldName = "shadowQuality";
    // get_shadowQuality@32948
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33020
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.shadowQuality = temp.1.get_value();
    };
    // closure : <none>@33021
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "albedoGamma", 0, 4);
    element = new hide.kit.Range@16892("Gamma");
    element.fieldName = "albedoGamma";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33022
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.albedoGamma = temp.1.get_value();
    };
    // closure : <none>@33023
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "albedoColorGamma", 0, 4);
    element = new hide.kit.Range@16892("Gamma Color");
    element.fieldName = "albedoColorGamma";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33024
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.albedoColorGamma = temp.1.get_value();
    };
    // closure : <none>@33025
    if (this.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Line@16459(element, "Fixed Size");
    element.label = "Fixed Size";
    element = new hide.kit.Slider@16839(element, "sizeX");
    // set_label@24711
    element.int = true;
    element.fieldName = "sizeX";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33026
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.sizeX = temp.1.get_value();
    };
    // closure : <none>@33027
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "sizeY");
    // set_label@24711
    element.int = true;
    element.fieldName = "sizeY";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33028
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.sizeY = temp.1.get_value();
    };
    // closure : <none>@33029
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "autoSize");
    // set_label@24711
    element.fieldName = "autoSize";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33030
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.autoSize = temp.1.get_value();
    };
    // closure : <none>@33031
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Line@16459(element, "Min Tile");
    element.label = "Min Tile";
    element = new hide.kit.Range@16892(element, "minTileX", -1000, 0);
    element = new hide.kit.Range@16892("X");
    element.int = true;
    element.fieldName = "minTileX";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33032
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.minTileX = temp.1.get_value();
    };
    // closure : <none>@33033
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Range@16892(element, "minTileY", -1000, 0);
    element = new hide.kit.Range@16892("Y");
    element.int = true;
    element.fieldName = "minTileY";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33034
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.minTileY = temp.1.get_value();
    };
    // closure : <none>@33035
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Checkbox@16484(element, "bakedAlbedo");
    // set_label@24711
    element.fieldName = "bakedAlbedo";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33036
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.bakedAlbedo = temp.1.get_value();
    };
    // closure : <none>@33037
    if (this.<none> == null) {
    } else {
      // closure : <none>@24887
    }
    element.getFieldValue = this.<none>.<none>;
    element = new hide.kit.Slider@16839(element, "bakedAlbedoSize");
    element.step = 2;
    // set_label@24711
    element.int = true;
    element.fieldName = "bakedAlbedoSize";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@33038
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.bakedAlbedoSize = temp.1.get_value();
    };
    // closure : <none>@33039
    if (this.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = this.<none>.<none>;
    splatBlock = new hide.kit.Block@16912(element, "splatBlock");
    element = new hide.kit.Category@16470(__parent, null, "Textures");
    if (makeTextureItem == null) {
    } else {
      // closure : <none>@33040
    }
    // closure : <none>@33041
    new hide.kit.List@24984("Textures").fieldName = "textures";
    // set_value@24714
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = new hide.kit.List@24984("Textures");
    // closure : <none>@33042
    new hide.kit.List@24984("Textures").onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.textures = temp.1.get_value();
    };
    // closure : <none>@33043
    new hide.kit.List@24984("Textures").getFieldValue = this.<none>;
    var _ = true;
    if (hasSplat) {
      element = new hide.kit.Category@16470(splatBlock, null, "Splat");
      element = new hide.kit.Slider@16839(element, "albedoTiling");
      // set_label@24711
      element.fieldName = "albedoTiling";
      // set_value@24714
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@33044
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.albedoTiling = temp.1.get_value();
      };
      // closure : <none>@33045
      if (this.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = this.<none>.<none>;
      element = new hide.kit.Select@16446(element, "splatMode", null);
      // set_label@24711
      if (element.entries == null) {
        // alloc_array@333
        alloc_array([missing expr], 5)[0] = {label: "Weights 3", value: "Weights3"};
        alloc_array([missing expr], 5)[1] = {label: "Weights 4", value: "Weights4"};
        alloc_array([missing expr], 5)[2] = {label: "Base Weights 3", value: "BaseWeights3"};
        alloc_array([missing expr], 5)[3] = {label: "Base Weights 4", value: "BaseWeights4"};
        alloc_array([missing expr], 5)[4] = {label: "I1I2W1W2", value: "I1I2W1W2"};
        // <none>@334
        // setEntries@24759
        element.setEntries(<none>(alloc_array([missing expr], 5)));
      }
      element.fieldName = "splatMode";
      // set_value@24714
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@33046
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.splatMode = temp.1.get_value();
      };
      // closure : <none>@33047
      element.getFieldValue = this.<none>;
      element = new hide.kit.Checkbox@16484(element, "splatNearest");
      // set_label@24711
      element.fieldName = "splatNearest";
      // set_value@24714
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@33048
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.splatNearest = temp.1.get_value();
      };
      // closure : <none>@33049
      if (this.<none> == null) {
      } else {
        // closure : <none>@24887
      }
      element.getFieldValue = this.<none>.<none>;
      element = new hide.kit.Range@16892(element, "albedoNormals", 0, 1);
      element = new hide.kit.Range@16892("Albedo Normals");
      element.fieldName = "albedoNormals";
      // set_value@24714
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@33050
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.albedoNormals = temp.1.get_value();
      };
      // closure : <none>@33051
      if (this.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = this.<none>.<none>;
      element = new hide.kit.Range@16892(element, "albedoRoughness", 0, 1);
      element = new hide.kit.Range@16892("Albedo Roughness");
      element.fieldName = "albedoRoughness";
      // set_value@24714
      // closure capture
      <construct0>().0 = this;
      // closure capture
      <construct0>().1 = element;
      // closure : <none>@33052
      element.onFieldChange = (temp: other, _: Bool) -> {
        // get_value@24713
        temp.0.albedoRoughness = temp.1.get_value();
      };
      // closure : <none>@33053
      if (this.<none> == null) {
      } else {
        // closure : <none>@25250
      }
      element.getFieldValue = this.<none>.<none>;
      _ = true;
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
    if (obj["size"] != null) {
    }
    this.size = 128;
    if (obj["heightScale"] != null) {
    }
    this.heightScale = 0.2;
    if (obj["heightFlipX"] != null) {
    }
    if (obj["heightFlipX"]) {
    }
    this.heightFlipX = false;
    if (obj["heightFlipY"] != null) {
    }
    if (obj["heightFlipY"]) {
    }
    this.heightFlipY = false;
    if (obj["normalScale"] != null) {
    }
    this.normalScale = 1;
    if (obj["heightPrecision"] != null) {
    }
    this.heightPrecision = 1;
    if (obj["minZ"] != null) {
    }
    this.minZ = -10;
    if (obj["maxZ"] != null) {
    }
    this.maxZ = 30;
    if (obj["quality"] != null) {
    }
    this.quality = 4;
    if (obj["bakedAlbedo"] != null) {
    }
    if (obj["bakedAlbedo"]) {
    }
    this.bakedAlbedo = false;
    if (obj["bakedAlbedoSize"] != null) {
    }
    this.bakedAlbedoSize = 2048;
    if (obj["shadowQuality"] != null) {
    }
    this.shadowQuality = 4;
    if (obj["castShadows"] != null) {
    }
    this.castShadows = true;
    if (obj["sizeX"] != null) {
    }
    this.sizeX = 0;
    if (obj["sizeY"] != null) {
    }
    this.sizeY = 0;
    if (obj["minTileX"] != null) {
    }
    this.minTileX = 0;
    if (obj["minTileY"] != null) {
    }
    this.minTileY = 0;
    if (obj["autoSize"] != null) {
    }
    if (obj["autoSize"]) {
    }
    this.autoSize = false;
    if (obj["albedoTiling"] != null) {
    }
    this.albedoTiling = 1;
    if (obj["albedoGamma"] != null) {
    }
    this.albedoGamma = 1;
    if (obj["albedoColorGamma"] != null) {
    }
    this.albedoColorGamma = 1;
    if (obj["splatNearest"] != null) {
    }
    if (obj["splatNearest"]) {
    }
    this.splatNearest = false;
    if (obj["splatMode"] != null) {
    }
    this.splatMode = "Weights4";
    if (obj["albedoNormals"] != null) {
    }
    this.albedoNormals = 0;
    if (obj["albedoRoughness"] != null) {
    }
    this.albedoRoughness = 0;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.textures = obj.textures;
    this.size = obj.size;
    this.heightScale = obj.heightScale;
    this.heightFlipX = obj.heightFlipX;
    this.heightFlipY = obj.heightFlipY;
    this.normalScale = obj.normalScale;
    this.heightPrecision = obj.heightPrecision;
    this.minZ = obj.minZ;
    this.maxZ = obj.maxZ;
    this.quality = obj.quality;
    this.bakedAlbedo = obj.bakedAlbedo;
    this.bakedAlbedoSize = obj.bakedAlbedoSize;
    this.shadowQuality = obj.shadowQuality;
    this.castShadows = obj.castShadows;
    this.sizeX = obj.sizeX;
    this.sizeY = obj.sizeY;
    this.minTileX = obj.minTileX;
    this.minTileY = obj.minTileY;
    this.autoSize = obj.autoSize;
    this.albedoTiling = obj.albedoTiling;
    this.albedoGamma = obj.albedoGamma;
    this.albedoColorGamma = obj.albedoColorGamma;
    this.splatNearest = obj.splatNearest;
    this.splatMode = obj.splatMode;
    this.albedoNormals = obj.albedoNormals;
    this.albedoRoughness = obj.albedoRoughness;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.size != 128) {
      obj["size"] = this.size;
    }
    if (this.heightScale != 0.2) {
      obj["heightScale"] = this.heightScale;
    }
    if (this.heightFlipX != false) {
      obj["heightFlipX"] = this.heightFlipX;
    }
    if (this.heightFlipY != false) {
      obj["heightFlipY"] = this.heightFlipY;
    }
    if (this.normalScale != 1) {
      obj["normalScale"] = this.normalScale;
    }
    if (this.heightPrecision != 1) {
      obj["heightPrecision"] = this.heightPrecision;
    }
    if (this.minZ != -10) {
      obj["minZ"] = this.minZ;
    }
    if (this.maxZ != 30) {
      obj["maxZ"] = this.maxZ;
    }
    // get_quality@32947
    if (this.get_quality() != 4) {
      // get_quality@32947
      obj["quality"] = this.get_quality();
    }
    if (this.bakedAlbedo != false) {
      obj["bakedAlbedo"] = this.bakedAlbedo;
    }
    if (this.bakedAlbedoSize != 2048) {
      obj["bakedAlbedoSize"] = this.bakedAlbedoSize;
    }
    // get_shadowQuality@32948
    if (this.get_shadowQuality() != 4) {
      // get_shadowQuality@32948
      obj["shadowQuality"] = this.get_shadowQuality();
    }
    if (this.castShadows != true) {
      obj["castShadows"] = this.castShadows;
    }
    if (this.sizeX != 0) {
      obj["sizeX"] = this.sizeX;
    }
    if (this.sizeY != 0) {
      obj["sizeY"] = this.sizeY;
    }
    if (this.minTileX != 0) {
      obj["minTileX"] = this.minTileX;
    }
    if (this.minTileY != 0) {
      obj["minTileY"] = this.minTileY;
    }
    if (this.autoSize != false) {
      obj["autoSize"] = this.autoSize;
    }
    if (this.albedoTiling != 1) {
      obj["albedoTiling"] = this.albedoTiling;
    }
    if (this.albedoGamma != 1) {
      obj["albedoGamma"] = this.albedoGamma;
    }
    if (this.albedoColorGamma != 1) {
      obj["albedoColorGamma"] = this.albedoColorGamma;
    }
    if (this.splatNearest != false) {
      obj["splatNearest"] = this.splatNearest;
    }
    if (this.splatMode != "Weights4") {
      obj["splatMode"] = this.splatMode;
    }
    if (this.albedoNormals != 0) {
      obj["albedoNormals"] = this.albedoNormals;
    }
    if (this.albedoRoughness != 0) {
      obj["albedoRoughness"] = this.albedoRoughness;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
    this.tilesCache = new haxe.ds.IntMap@344();
  }
}

class hrt.prefab.l3d.HeightMapMesh extends h3d.scene.Object {
  var hmap: hrt.prefab.l3d.HeightMap;
  var grid: hrt.prefab.l3d.HeightGrid;
  var shadowGrid: hrt.prefab.l3d.HeightGrid;

  dynamic function onTileReady(_: hrt.prefab.l3d.HeightMapTile) {}

  dynamic function isAssetFiltered(pos: h3d.scene.WorldModel, _: h3d.MatrixImpl): Bool {
    return false;
  }

  static function __constructor__(hmap: hrt.prefab.l3d.HeightMapMesh, parent: hrt.prefab.l3d.HeightMap, _: h3d.scene.Object) {
    if (this.onTileReady == null) {
      // closure : onTileReady@32975
      this.onTileReady = this.onTileReady;
    }
    if (this.isAssetFiltered == null) {
      // closure : isAssetFiltered@32976
      this.isAssetFiltered = this.isAssetFiltered;
    }
    // __constructor__@3962
    __constructor__(this, parent);
    this.hmap = hmap;
  }

  function onRemove() {
    // onRemove@3914
    this.onRemove();
    // cleanCache@32960
    this.hmap.cleanCache();
  }

  function sync(_: h3d.scene.RenderContext) {
    // sync@3931
    this.sync(ctx);
    if (ctx.debugCulling) {
      return;
    }
    if (this.hmap.sizeX == 0) {
      if (this.hmap.sizeY == 0) {
        if (!this.hmap.autoSize) {
          // checkTile@32977
          return;
        }
      }
    }
    // unproject@4121
    // unproject@4121
    var r = new h3d.col.Ray@1406();
    r.px = ctx.camera.unproject(0, 0, 0).x;
    r.py = ctx.camera.unproject(0, 0, 0).y;
    r.pz = ctx.camera.unproject(0, 0, 0).z;
    r.lx = ctx.camera.unproject(0, 0, 1).x - ctx.camera.unproject(0, 0, 0).x;
    r.ly = ctx.camera.unproject(0, 0, 1).y - ctx.camera.unproject(0, 0, 0).y;
    r.lz = ctx.camera.unproject(0, 0, 1).z - ctx.camera.unproject(0, 0, 0).z;
    // normalize@7425
    r.normalize();
    var pt0 = new h3d.VectorImpl@664(r.px, r.py, r.pz);
    pt0 = null;
    pt0 = new h3d.VectorImpl@664(r.px + r.lx * reg23 / reg23, r.py + r.ly * reg23 / reg23, r.pz + r.lz * reg23 / reg23);
    // math_round@16697
    var x0 = math_round(pt0.x / this.hmap.size);
    // math_round@16697
    var y0 = math_round(pt0.y / this.hmap.size);
    var dx = 0;
    var dy = 0;
    var d = 1;
    var m = 1;
    var out = 0;
    while (true) {
      var xyOut = true;
      while (m > 2 * dx * d) {
        // checkTile@32977
        if (this.checkTile(ctx, dx + x0, dy + y0)) {
          xyOut = false;
        }
        dx = dx + d;
      }
      while (m > 2 * dy * d) {
        // checkTile@32977
        if (this.checkTile(ctx, dx + x0, dy + y0)) {
          xyOut = false;
        }
        dy = dy + d;
      }
      if (xyOut) {
        out++;
        if (out == 2) {
          break;
        }
      }
      out = 0;
      d = -d;
      m++;
    }
  }

  function checkTile(x: h3d.scene.RenderContext, y: Int, _: Int): Bool {
    // getTile@32957
    var t = this.hmap.getTile(x, y);
    // hasBounds@4209
    if (ctx.camera.frustum.hasBounds(t.bounds)) {
      // isEmpty@32941
    }
    if (t.isEmpty()) {
      if (t.root != null) {
        t.root.flags = t.root.flags && 2 ^ -1;
      }
      if (this.hmap.minTileX <= x) {
        if (this.hmap.minTileY <= y) {
          if (this.hmap.sizeX + this.hmap.minTileX > x) {
          }
        }
      }
      if (this.hmap.sizeY + this.hmap.minTileY > y) {
      }
      return false;
    }
    if (t.root != null) {
      t.root.flags = t.root.flags || 2;
    } else {
      // initTile@32978
      this.initTile(t);
    }
    return true;
  }

  function initTile(_: hrt.prefab.l3d.HeightMapTile) {
    if (t.root != null) {
      return;
    }
    // create@32944
    t.create(this);
    // addChild@3909
    this.addChild(t.root);
    this.onTileReady(t);
  }

  function init() {
    // getTextures@32959
    var htex = if (this.hmap.getTextures("height", 0, 0).length <= 0) {
      null;
    } else {
      this.hmap.getTextures("height", 0, 0).array[0];
    };
    var size = this.hmap.size;
    var width = if (htex == null) {
      size;
    } else {
      // math_ceil@621
      math_ceil(htex.width * this.hmap.heightPrecision);
    };
    var height = if (htex == null) {
      size;
    } else {
      // math_ceil@621
      math_ceil(htex.height * this.hmap.heightPrecision);
    };
    // get_shadowQuality@32948
    var swidth = width >> 4 - this.hmap.get_shadowQuality();
    // get_shadowQuality@32948
    var sheight = width >> 4 - this.hmap.get_shadowQuality();
    // get_quality@32947
    width = width >> 4 - this.hmap.get_quality();
    // get_quality@32947
    height = height >> 4 - this.hmap.get_quality();
    if (4 > width) {
      width = 4;
    }
    if (4 > height) {
      height = 4;
    }
    var cw = size / width;
    var ch = size / height;
    if (this.grid != null) {
      if (this.grid.width == width) {
        if (this.grid.height == height) {
          if (this.grid.cellWidth == cw) {
          }
        }
      }
    }
    if (this.grid.cellHeight != ch) {
      this.grid = new hrt.prefab.l3d.HeightGrid@27164(width, height, cw, ch, null, null);
      // addNormals@32980
      this.grid.addNormals();
    }
    cw = size / swidth;
    ch = size / sheight;
    if (this.shadowGrid != null) {
      if (this.shadowGrid.width == swidth) {
        if (this.shadowGrid.height == sheight) {
          if (this.shadowGrid.cellWidth == cw) {
          }
        }
      }
    }
    if (this.shadowGrid.cellHeight != ch) {
      if (swidth == width) {
        this.shadowGrid = this.grid;
      } else {
        this.shadowGrid = new hrt.prefab.l3d.HeightGrid@27164(swidth, sheight, cw, ch, null, null);
      }
    }
  }
}

class hrt.prefab.l3d.HeightGrid extends h3d.prim.Primitive {
  var width: Int;
  var height: Int;
  var cellWidth: Float;
  var cellHeight: Float;
  var zMin: Float;
  var zMax: Float;
  var xOffset: Float;
  var yOffset: Float;
  var hasNormals: Bool;
  var hasUVs: Bool;

  static function __constructor__(width: hrt.prefab.l3d.HeightGrid, height: Int, cellWidth: Int, cellHeight: other, xOffset: other, yOffset: other, _: other) {
    cellWidth = if (cellWidth == null) {
      1;
    } else {
      cellWidth;
    };
    cellHeight = if (cellHeight == null) {
      1;
    } else {
      cellHeight;
    };
    xOffset = if (xOffset == null) {
      0;
    } else {
      xOffset;
    };
    yOffset = if (yOffset == null) {
      0;
    } else {
      yOffset;
    };
    this.yOffset = 0;
    this.xOffset = 0;
    this.zMax = 0;
    this.zMin = 0;
    // __constructor__@4485
    __constructor__(this);
    this.width = width;
    this.height = height;
    this.cellWidth = cellWidth;
    this.cellHeight = cellHeight;
    this.xOffset = xOffset;
    this.yOffset = yOffset;
  }

  function addNormals() {
    this.hasNormals = true;
  }

  function addUVs() {
    this.hasUVs = true;
  }

  function getBounds(): h3d.col.Bounds {
    new h3d.col.Bounds@672().xMin = this.xOffset;
    new h3d.col.Bounds@672().yMin = this.yOffset;
    new h3d.col.Bounds@672().zMin = this.zMin;
    new h3d.col.Bounds@672().xMax = this.xOffset + this.width * this.cellWidth + this.xOffset;
    new h3d.col.Bounds@672().yMax = this.yOffset + this.height * this.cellHeight + this.yOffset;
    new h3d.col.Bounds@672().zMax = this.zMin + this.zMax - this.zMin;
    return new h3d.col.Bounds@672();
  }

  function alloc(_: h3d.Engine) {
    // dispose@4480
    this.dispose();
    if (this.hasNormals) {
    }
    var format = if (this.hasUVs) {
      get_POS3D_NORMAL_UV();
    } else {
      if (this.hasNormals) {
        get_POS3D_NORMAL();
      } else {
        if (this.hasUVs) {
          get_POS3D_UV();
        } else {
          get_POS3D();
        };
      };
    };
    if (this.width + 1 * this.height + 1 * format.stride > 0) {
      if (this.width + 1 * this.height + 1 * format.stride > new hl.types.ArrayBytes_hl_F32@34().length) {
        if (new hl.types.ArrayBytes_hl_F32@34().length <= this.width + 1 * this.height + 1 * format.stride - 1) {
          // __expand@230
          new hl.types.ArrayBytes_hl_F32@34().__expand(this.width + 1 * this.height + 1 * format.stride - 1);
        }
        new hl.types.ArrayBytes_hl_F32@34().bytes[this.width + 1 * this.height + 1 * format.stride - 1 << 2] = 0;
      }
    }
    var buf = new hl.types.ArrayBytes_hl_F32@34();
    var p = 0;
    while (this.height + 1 > 0) {
      var y = 0;
      y++;
      while (this.width + 1 > 0) {
        var x = 0;
        x++;
        reg17++;
        if (buf.length <= p) {
          // __expand@230
          buf.__expand(p);
        }
        buf.bytes[p << 2] = x * this.cellWidth + this.xOffset;
        reg17++;
        if (buf.length <= reg17) {
          // __expand@230
          buf.__expand(reg17);
        }
        buf.bytes[reg17 << 2] = y * this.cellHeight + this.yOffset;
        reg17++;
        if (buf.length <= reg17) {
          // __expand@230
          buf.__expand(reg17);
        }
        buf.bytes[reg17 << 2] = 0;
        if (this.hasNormals) {
          reg17++;
          if (buf.length <= reg17) {
            // __expand@230
            buf.__expand(reg17);
          }
          buf.bytes[reg17 << 2] = 0;
          reg17++;
          if (buf.length <= reg17) {
            // __expand@230
            buf.__expand(reg17);
          }
          buf.bytes[reg17 << 2] = 0;
          reg17++;
          if (buf.length <= reg17) {
            // __expand@230
            buf.__expand(reg17);
          }
          buf.bytes[reg17 << 2] = 1;
        }
        if (this.hasUVs) {
          reg17++;
          if (buf.length <= reg17) {
            // __expand@230
            buf.__expand(reg17);
          }
          buf.bytes[reg17 << 2] = x / this.width;
          reg17++;
          if (buf.length <= reg17) {
            // __expand@230
            buf.__expand(reg17);
          }
          buf.bytes[reg17 << 2] = y / this.height;
        }
      }
    }
    // ofFloats@2744
    this.buffer = ofFloats(buf, format, null);
    // _hx_new@29645
    this.indexes = _hx_new(this.width * this.height * 6, true);
    // alloc@350
    var b = alloc(this.indexes.vertices * 4);
    p = 0;
    while (this.height > 0) {
      y = 0;
      y++;
      while (this.width > 0) {
        x = 0;
        x++;
        var s = x + y * this.width + 1;
        reg25++;
        // setInt32@363
        b.setInt32(p << 2, s);
        reg25++;
        // setInt32@363
        b.setInt32(reg25 << 2, s + 1);
        reg25++;
        // setInt32@363
        b.setInt32(reg25 << 2, s + this.width + 1);
        reg25++;
        // setInt32@363
        b.setInt32(reg25 << 2, s + 1);
        reg25++;
        // setInt32@363
        b.setInt32(reg25 << 2, s + this.width + 2);
        reg25++;
        // setInt32@363
        b.setInt32(reg25 << 2, s + this.width + 1);
      }
    }
    // uploadBytes@2693
    uploadBytes(this.indexes, b, 0, this.indexes.vertices, null);
  }
}

static function <none>(_: other) {
  if (reg0.0 != null) {
    // run@18504
    run(reg0.0, reg0.2, null, null, 0, null, null);
  } else {
    while (reg0.1.length > 0) {
      if (reg0.1.length <= 0) {
        var t = null;
      }
      t = reg0.1.array[0];
      var i = 0;
      i++;
      if (reg0.1.length <= i) {
      }
      // uploadPixels@2616
      reg0.2.uploadPixels(reg0.1.array[i], 0, i);
    }
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.enable = temp.1.get_value();
}

static function <none>(_: other): Bool {
  return reg0.enable;
}

static function <none>(b: other, _: Bool) {
  b.enable = true;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.path = temp.1.get_value();
}

static function <none>(_: other): <none> {
  return reg0.path;
}

static function <none>(b: hrt.prefab.EditContext2, _: Bool) {
  // rebuildInspector@13383
  b.rebuildInspector();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.kind = temp.1.get_value();
}

static function <none>(_: other): <none> {
  return reg0.kind;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.props.scale = temp.1.get_value();
}

static function <none>(_: other): Float {
  return reg0.props.scale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.props.color = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.props.color;
}

static function <none>(header: hrt.prefab.EditContext2, content: hide.kit.Element, tex: hide.kit.Element, index: other, _: Int) {
  var element = new hide.kit.Line@16459(content, "#Line:0");
  element.full = true;
  element = new hide.kit.Checkbox@16484(element, "tex.enable");
  // set_label@24711
  element.fieldName = "enable";
  // set_value@24714
  // closure capture
  <construct0>().0 = index;
  // closure capture
  <construct0>().1 = element;
  // closure : <none>@32988
  element.onFieldChange = (temp: other, _: Bool) -> {
    // get_value@24713
    temp.0.enable = temp.1.get_value();
  };
  // closure : <none>@32989
  if (index.<none> == null) {
  } else {
    // closure : <none>@24887
  }
  element.getFieldValue = index.<none>.<none>;
  element = new hide.kit.File@16481(element, "tex.path");
  // set_label@24711
  element.type = "texture";
  // closure : <none>@32990
  element.onValueChange = index.<none>;
  element.fieldName = "path";
  // set_value@24714
  // closure capture
  <construct0>().0 = index;
  // closure capture
  <construct0>().1 = element;
  // closure : <none>@32991
  element.onFieldChange = (temp: other, _: Bool) -> {
    // get_value@24713
    temp.0.path = temp.1.get_value();
  };
  // closure : <none>@32992
  element.getFieldValue = index.<none>;
  element = new hide.kit.Select@16446(element, "tex.kind", null);
  // set_label@24711
  // closure : <none>@32993
  element.onValueChange = header.<none>;
  if (element.entries == null) {
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = {label: "Albedo", value: "albedo"};
    alloc_array([missing expr], 4)[1] = {label: "Height", value: "height"};
    alloc_array([missing expr], 4)[2] = {label: "Normal", value: "normal"};
    alloc_array([missing expr], 4)[3] = {label: "Splat Map", value: "splatmap"};
    // <none>@334
    // setEntries@24759
    element.setEntries(<none>(alloc_array([missing expr], 4)));
  }
  element.fieldName = "kind";
  // set_value@24714
  // closure capture
  <construct0>().0 = index;
  // closure capture
  <construct0>().1 = element;
  // closure : <none>@32994
  element.onFieldChange = (temp: other, _: Bool) -> {
    // get_value@24713
    temp.0.kind = temp.1.get_value();
  };
  // closure : <none>@32995
  element.getFieldValue = index.<none>;
  var _ = true;
  if (index.kind == "albedo") {
    if (index.props == null) {
      index.props = {color: 16777215, scale: 1};
    }
    element = new hide.kit.Range@16892(tex, "tex.props.scale", 0, 10);
    element = new hide.kit.Range@16892("Scale");
    element.fieldName = "scale";
    // set_value@24714
    // closure capture
    <construct0>().0 = index;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32996
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.props.scale = temp.1.get_value();
    };
    // closure : <none>@32997
    if (index.<none> == null) {
    } else {
      // closure : <none>@25250
    }
    element.getFieldValue = index.<none>.<none>;
    element = new hide.kit.Color@16489(tex, "tex.props.color");
    // set_label@24711
    element.fieldName = "color";
    // set_value@24714
    // closure capture
    <construct0>().0 = index;
    // closure capture
    <construct0>().1 = element;
    // closure : <none>@32998
    element.onFieldChange = (temp: other, _: Bool) -> {
      // get_value@24713
      temp.0.props.color = temp.1.get_value();
    };
    // closure : <none>@32999
    if (index.<none> == null) {
    } else {
      // closure : <none>@24796
    }
    element.getFieldValue = index.<none>.<none>;
    _ = true;
  } else {
    if (index.props != null) {
      index.props = null;
    }
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.size = temp.0.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Float {
  return reg0.size;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.heightScale = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Float {
  return reg0.heightScale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.heightPrecision = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Float {
  return reg0.heightPrecision;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.heightFlipX = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Bool {
  return reg0.heightFlipX;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.heightFlipY = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Bool {
  return reg0.heightFlipY;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.normalScale = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Float {
  return reg0.normalScale;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.minZ = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Int {
  return reg0.minZ;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.maxZ = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Int {
  return reg0.maxZ;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.quality = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Int {
  // get_quality@32947
  return reg0.get_quality();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.castShadows = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Bool {
  return reg0.castShadows;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.shadowQuality = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Int {
  // get_shadowQuality@32948
  return reg0.get_shadowQuality();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.albedoGamma = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Float {
  return reg0.albedoGamma;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.albedoColorGamma = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Float {
  return reg0.albedoColorGamma;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.sizeX = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Int {
  return reg0.sizeX;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.sizeY = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Int {
  return reg0.sizeY;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.autoSize = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Bool {
  return reg0.autoSize;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.minTileX = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Int {
  return reg0.minTileX;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.minTileY = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Int {
  return reg0.minTileY;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.bakedAlbedo = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Bool {
  return reg0.bakedAlbedo;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.bakedAlbedoSize = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Int {
  return reg0.bakedAlbedoSize;
}

static function <none>(_: Function, _: hide.kit.Element, _: hide.kit.Element, _: Dynamic, _: Int) {
  reg0(reg1, reg2, reg3, reg4);
}

static function <none>(): other {
  return {enable: true, kind: "albedo", path: null};
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.textures = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): hl.types.ArrayObj {
  return reg0.textures;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.albedoTiling = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Float {
  return reg0.albedoTiling;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.splatMode = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): <none> {
  return reg0.splatMode;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.splatNearest = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Bool {
  return reg0.splatNearest;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.albedoNormals = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Float {
  return reg0.albedoNormals;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.albedoRoughness = temp.1.get_value();
}

static function <none>(_: hrt.prefab.l3d.HeightMap): Float {
  return reg0.albedoRoughness;
}

