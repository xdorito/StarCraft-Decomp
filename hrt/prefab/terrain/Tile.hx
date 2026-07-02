// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.terrain.$Tile extends hl.Class {
  var tmpVec4: h3d.Vector4Impl;

  dynamic function __constructor__(y: Int, parent: Int, _: hrt.prefab.terrain.TerrainMesh) {
    if (this.beforeEmit == null) {
      // closure : beforeEmit@35080
      this.beforeEmit = this.beforeEmit;
    }
    this.insideFrustrum = false;
    this.needNewPixelCapture = false;
    // alloc_array@333
    // <none>@334
    this.surfaceWeights = <none>(alloc_array([missing expr], 0));
    this.needNormalBake = true;
    // __constructor__@4413
    __constructor__(this, null, null, parent);
    this.terrain = parent;
    this.tileX = x;
    this.tileY = y;
    this.shader = new hrt.shader.Terrain@28910();
    this.shader.constModified = true;
    this.shader.GLOSS__ = h3d.mat.$MaterialSetup.current.<field4>();
    // addShader@3472
    // set_culling@3494
    // set_staticShadows@4573
    // setPassName@3465
    this.material.passes.setPassName("terrain");
    this.material.passes.stencil = new h3d.mat.Stencil@688();
    // setFunc@3511
    setFunc(this.material.passes.stencil, [unknown enum variant], 1, 255, 255);
    // setOp@3510
    this.material.passes.stencil.setOp([unknown enum variant], [unknown enum variant], [unknown enum variant]);
    if (this.x != x * this.terrain.tileSize.x) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.x = x * this.terrain.tileSize.x;
    if (this.y != y * this.terrain.tileSize.y) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.y = y * this.terrain.tileSize.y;
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    this.name = "tile_" + x + "_" + y;
  }
}

class hrt.prefab.terrain.$NormalBake extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.heightMapSize__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@6575
    __constructor__(this);
  }
}

class hrt.prefab.terrain.Tile extends h3d.scene.Mesh {
  var shader: hrt.shader.Terrain;
  var terrain: hrt.prefab.terrain.TerrainMesh;
  var tileX: Int;
  var tileY: Int;
  var heightMap: h3d.mat.Texture;
  var heightMapPixels: hxd.Pixels;
  var normalMap: h3d.mat.Texture;
  var normalMapPixels: hxd.Pixels;
  var needNormalBake: Bool;
  var surfaceIndexMap: h3d.mat.Texture;
  var surfaceWeights: hl.types.ArrayObj;
  var surfaceWeightArray: h3d.mat.TextureArray;
  var needNewPixelCapture: Bool;
  var bigPrim: h3d.prim.BigPrimitive;
  var insideFrustrum: Bool;
  var packedWeightMapPixel: hxd.Pixels;
  var indexMapPixels: hxd.Pixels;
  var normalTangentBytes: haxe.io.Bytes;
  var cachedBounds: h3d.col.Bounds;
  static var tmpVec4: h3d.Vector4Impl;

  dynamic function beforeEmit(): Bool {
    return true;
  }

  static function __constructor__(x: hrt.prefab.terrain.Tile, y: Int, parent: Int, _: hrt.prefab.terrain.TerrainMesh) {
    if (this.beforeEmit == null) {
      // closure : beforeEmit@35080
      this.beforeEmit = this.beforeEmit;
    }
    this.insideFrustrum = false;
    this.needNewPixelCapture = false;
    // alloc_array@333
    // <none>@334
    this.surfaceWeights = <none>(alloc_array([missing expr], 0));
    this.needNormalBake = true;
    // __constructor__@4413
    __constructor__(this, null, null, parent);
    this.terrain = parent;
    this.tileX = x;
    this.tileY = y;
    this.shader = new hrt.shader.Terrain@28910();
    this.shader.constModified = true;
    this.shader.GLOSS__ = h3d.mat.$MaterialSetup.current.<field4>();
    // addShader@3472
    // set_culling@3494
    // set_staticShadows@4573
    // setPassName@3465
    this.material.passes.setPassName("terrain");
    this.material.passes.stencil = new h3d.mat.Stencil@688();
    // setFunc@3511
    setFunc(this.material.passes.stencil, [unknown enum variant], 1, 255, 255);
    // setOp@3510
    this.material.passes.stencil.setOp([unknown enum variant], [unknown enum variant], [unknown enum variant]);
    if (this.x != x * this.terrain.tileSize.x) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.x = x * this.terrain.tileSize.x;
    if (this.y != y * this.terrain.tileSize.y) {
      if (true) {
        this.flags = this.flags || 1;
      } else {
        this.flags = this.flags && 1 ^ -1;
      }
      if (true) {
        if (this.flags && 131072 != 0) {
          this.flags = this.flags || 262144;
        }
      }
    }
    this.y = y * this.terrain.tileSize.y;
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    this.name = "tile_" + x + "_" + y;
  }

  function onRemove() {
    // onRemove@4404
    this.onRemove();
    if (this.heightMap != null) {
      // dispose@2617
      this.heightMap.dispose();
    }
    if (this.normalMap != null) {
      // dispose@2617
      this.normalMap.dispose();
    }
    if (this.surfaceIndexMap != null) {
      // dispose@2617
      this.surfaceIndexMap.dispose();
    }
    if (this.surfaceWeightArray != null) {
      // dispose@2617
      this.surfaceWeightArray.dispose();
    }
    while (this.surfaceWeights.length > 0) {
      var i = 0;
      i++;
      if (this.surfaceWeights.length <= i) {
      }
      if (this.surfaceWeights.array[i] != null) {
        // dispose@2617
        this.surfaceWeights.array[i].dispose();
      }
    }
    if (this.packedWeightMapPixel != null) {
      // dispose@2916
      this.packedWeightMapPixel.dispose();
    }
    if (this.indexMapPixels != null) {
      // dispose@2916
      this.indexMapPixels.dispose();
    }
    if (this.heightMapPixels != null) {
      // dispose@2916
      this.heightMapPixels.dispose();
    }
    this.normalTangentBytes = null;
    if (this.bigPrim != null) {
      // dispose@4496
      this.bigPrim.dispose();
    }
  }

  function getHeightMapPixels(): hxd.Pixels {
    if (!this.needNewPixelCapture) {
    }
    if (this.heightMapPixels == null) {
      if (this.heightMap != null) {
        // capturePixels@2621
        this.heightMapPixels = this.heightMap.capturePixels(null, null, null);
      }
    }
    this.needNewPixelCapture = false;
    return this.heightMapPixels;
  }

  function getNormalMapPixels(): hxd.Pixels {
    if (this.normalMapPixels == null) {
      if (this.normalMap != null) {
        // capturePixels@2621
        this.normalMapPixels = this.normalMap.capturePixels(null, null, null);
      }
    }
    return this.normalMapPixels;
  }

  function bakeNormal() {
    if (this.heightMap == null) {
      // thrown@23
      throw thrown("Can't bake the normalMap of the tile if the heightMap is null.")
    }
    var s = new hrt.prefab.terrain.NormalBake@28962();
    s.heightMap__ = this.heightMap;
    s.heightMapSize__.x = this.heightMap.width;
    s.heightMapSize__.y = this.heightMap.height;
    s.heightMapSize__.z = 0;
    // run@6576
    run(s, this.normalMap, null);
    this.needNormalBake = false;
    if (this.normalMapPixels != null) {
      // dispose@2916
      this.normalMapPixels.dispose();
      this.normalMapPixels = null;
    }
  }

  function createBigPrim() {
    if (this.normalMapPixels != null) {
    }
    if (this.heightMapPixels == null) {
      return;
    }
    if (this.bigPrim != null) {
      // dispose@4496
      this.bigPrim.dispose();
    }
    this.bigPrim = new h3d.prim.BigPrimitive@2285(get_POS3D_NORMAL(), null);
    var cellCount = this.terrain.cellCount;
    var cellSize = this.terrain.cellSize;
    // begin@4486
    this.bigPrim.begin(0, 0);
    while (cellCount.y + 1 > 0) {
      var y = 0;
      y++;
      while (cellCount.x + 1 > 0) {
        var x = 0;
        x++;
        // getHeight@35077
        reg27++;
        this.bigPrim.bufPos = reg27;
        if (this.bigPrim.tmpBuf.length <= this.bigPrim.bufPos) {
          // __expand@230
          this.bigPrim.tmpBuf.__expand(this.bigPrim.bufPos);
        }
        this.bigPrim.tmpBuf.bytes[this.bigPrim.bufPos << 2] = x * cellSize.x;
        reg27++;
        this.bigPrim.bufPos = reg27;
        if (this.bigPrim.tmpBuf.length <= this.bigPrim.bufPos) {
          // __expand@230
          this.bigPrim.tmpBuf.__expand(this.bigPrim.bufPos);
        }
        this.bigPrim.tmpBuf.bytes[this.bigPrim.bufPos << 2] = y * cellSize.y;
        reg27++;
        this.bigPrim.bufPos = reg27;
        if (this.bigPrim.tmpBuf.length <= this.bigPrim.bufPos) {
          // __expand@230
          this.bigPrim.tmpBuf.__expand(this.bigPrim.bufPos);
        }
        this.bigPrim.tmpBuf.bytes[this.bigPrim.bufPos << 2] = this.getHeight(x * cellSize.x / this.terrain.tileSize.x, y * cellSize.y / this.terrain.tileSize.y, true);
        this.bigPrim.bounds.xMin = x * cellSize.x;
        this.bigPrim.bounds.xMax = x * cellSize.x;
        this.bigPrim.bounds.yMin = y * cellSize.y;
        this.bigPrim.bounds.yMax = y * cellSize.y;
        this.bigPrim.bounds.zMin = this.getHeight(x * cellSize.x / this.terrain.tileSize.x, y * cellSize.y / this.terrain.tileSize.y, true);
        this.bigPrim.bounds.zMax = this.getHeight(x * cellSize.x / this.terrain.tileSize.x, y * cellSize.y / this.terrain.tileSize.y, true);
        // getPixel@2912
        new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).x + -0.5, new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).y + -0.5, new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).z + -0.5).x = new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).x + -0.5, new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).y + -0.5, new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).z + -0.5).x * 2;
        new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).x + -0.5, new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).y + -0.5, new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).z + -0.5).y = new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).x + -0.5, new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).y + -0.5, new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).z + -0.5).y * 2;
        new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).x + -0.5, new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).y + -0.5, new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).z + -0.5).z = new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).x + -0.5, new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).y + -0.5, new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).z + -0.5).z * 2;
        reg31++;
        this.bigPrim.bufPos = reg31;
        if (this.bigPrim.tmpBuf.length <= this.bigPrim.bufPos) {
          // __expand@230
          this.bigPrim.tmpBuf.__expand(this.bigPrim.bufPos);
        }
        this.bigPrim.tmpBuf.bytes[this.bigPrim.bufPos << 2] = new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).x + -0.5, new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).y + -0.5, new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).z + -0.5).x;
        reg31++;
        this.bigPrim.bufPos = reg31;
        if (this.bigPrim.tmpBuf.length <= this.bigPrim.bufPos) {
          // __expand@230
          this.bigPrim.tmpBuf.__expand(this.bigPrim.bufPos);
        }
        this.bigPrim.tmpBuf.bytes[this.bigPrim.bufPos << 2] = new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).x + -0.5, new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).y + -0.5, new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).z + -0.5).y;
        reg31++;
        this.bigPrim.bufPos = reg31;
        if (this.bigPrim.tmpBuf.length <= this.bigPrim.bufPos) {
          // __expand@230
          this.bigPrim.tmpBuf.__expand(this.bigPrim.bufPos);
        }
        this.bigPrim.tmpBuf.bytes[this.bigPrim.bufPos << 2] = new h3d.VectorImpl@664(new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).x + -0.5, new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).y + -0.5, new h3d.VectorImpl@664(this.normalMapPixels.getPixel(x, y) >> 16 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) >> 8 && 255 * 0.00392156862745098, this.normalMapPixels.getPixel(x, y) && 255 * 0.00392156862745098).z + -0.5).z;
      }
    }
    while (cellCount.y > 0) {
      y = 0;
      y++;
      while (cellCount.x > 0) {
        x = 0;
        x++;
        var i = x + y * cellCount.x + 1;
        reg31++;
        this.bigPrim.idxPos = reg31;
        if (this.bigPrim.tmpIdx.length <= this.bigPrim.idxPos) {
          // __expand@264
          this.bigPrim.tmpIdx.__expand(this.bigPrim.idxPos);
        }
        reg31++;
        this.bigPrim.idxPos = reg31;
        if (this.bigPrim.tmpIdx.length <= this.bigPrim.idxPos) {
          // __expand@264
          this.bigPrim.tmpIdx.__expand(this.bigPrim.idxPos);
        }
        reg31++;
        this.bigPrim.idxPos = reg31;
        if (this.bigPrim.tmpIdx.length <= this.bigPrim.idxPos) {
          // __expand@264
          this.bigPrim.tmpIdx.__expand(this.bigPrim.idxPos);
        }
        reg31++;
        this.bigPrim.idxPos = reg31;
        if (this.bigPrim.tmpIdx.length <= this.bigPrim.idxPos) {
          // __expand@264
          this.bigPrim.tmpIdx.__expand(this.bigPrim.idxPos);
        }
        reg31++;
        this.bigPrim.idxPos = reg31;
        if (this.bigPrim.tmpIdx.length <= this.bigPrim.idxPos) {
          // __expand@264
          this.bigPrim.tmpIdx.__expand(this.bigPrim.idxPos);
        }
        reg31++;
        this.bigPrim.idxPos = reg31;
        if (this.bigPrim.tmpIdx.length <= this.bigPrim.idxPos) {
          // __expand@264
          this.bigPrim.tmpIdx.__expand(this.bigPrim.idxPos);
        }
      }
    }
    // flush@4493
    this.bigPrim.flush();
  }

  function refreshNormalMap() {
    if (this.normalMap != null) {
      if (this.normalMap.width == this.terrain.heightMapResolution.x) {
      }
    }
    if (this.normalMap.height != this.terrain.heightMapResolution.y) {
      var oldNormalMap = this.normalMap;
      this.normalMap = new h3d.mat.Texture@340(this.terrain.heightMapResolution.x, this.terrain.heightMapResolution.y, null, [unknown enum variant]);
      // set_wrap@2624
      // set_filter@2623
      // preventAutoDispose@2605
      this.normalMap.preventAutoDispose();
      // closure : <none>@35187
      this.normalMap.realloc = this.<none>;
      if (oldNormalMap != null) {
        // dispose@2617
        oldNormalMap.dispose();
      }
      if (this.normalMapPixels != null) {
        if (this.normalMapPixels.width == this.normalMap.width) {
        }
        if (this.normalMapPixels.height != this.normalMap.height) {
          // dispose@2916
          this.normalMapPixels.dispose();
          this.normalMapPixels = null;
        }
      }
    }
  }

  function refreshHeightMap() {
    if (this.heightMap != null) {
      if (this.heightMap.width == this.terrain.heightMapResolution.x) {
      }
    }
    if (this.heightMap.height != this.terrain.heightMapResolution.y) {
      var oldHeightMap = this.heightMap;
      this.heightMap = new h3d.mat.Texture@340(this.terrain.heightMapResolution.x, this.terrain.heightMapResolution.y, null, [unknown enum variant]);
      // set_wrap@2624
      // set_filter@2623
      // preventAutoDispose@2605
      this.heightMap.preventAutoDispose();
      this.needNewPixelCapture = true;
      // closure : <none>@35188
      this.heightMap.realloc = this.<none>;
      if (oldHeightMap != null) {
        // run@18504
        run(oldHeightMap, this.heightMap, null, null, null, null, null);
        // dispose@2617
        oldHeightMap.dispose();
      }
      if (this.heightMapPixels != null) {
        if (this.heightMapPixels.width == this.heightMap.width) {
        }
        if (this.heightMapPixels.height != this.heightMap.height) {
          // dispose@2916
          this.heightMapPixels.dispose();
          this.heightMapPixels = null;
        }
      }
    }
  }

  function refreshIndexMap() {
    if (this.surfaceIndexMap != null) {
      if (this.surfaceIndexMap.width == this.terrain.weightMapResolution.x) {
      }
    }
    if (this.surfaceIndexMap.height != this.terrain.weightMapResolution.y) {
      var oldSurfaceIndexMap = this.surfaceIndexMap;
      [missing expr][0] = [unknown enum variant];
      this.surfaceIndexMap = new h3d.mat.Texture@340(this.terrain.weightMapResolution.x, this.terrain.weightMapResolution.y, [missing expr], [unknown enum variant]);
      // set_filter@2623
      // preventAutoDispose@2605
      this.surfaceIndexMap.preventAutoDispose();
      // closure : <none>@35189
      this.surfaceIndexMap.realloc = this.<none>;
      if (oldSurfaceIndexMap != null) {
        // run@18504
        run(oldSurfaceIndexMap, this.surfaceIndexMap, null, null, null, null, null);
        // dispose@2617
        oldSurfaceIndexMap.dispose();
      }
    }
  }

  function refreshSurfaceWeightArray() {
    if (this.terrain.surfaceArray.surfaceCount > 0) {
      if (this.surfaceWeights.length == this.terrain.surfaceArray.surfaceCount) {
        if (this.surfaceWeights.length <= 0) {
        }
        if (this.surfaceWeights.array[0].width == this.terrain.weightMapResolution.x) {
          if (this.surfaceWeights.length <= 0) {
          }
        }
      }
      if (this.surfaceWeights.array[0].height != this.terrain.weightMapResolution.y) {
        var oldArray = this.surfaceWeights;
        this.surfaceWeights = new hl.types.ArrayObj@45();
        // alloc_array@333
        // <none>@334
        var i = 0;
        while (this.terrain.surfaceArray.surfaceCount > i) {
          i++;
          // push@64
        }
        this.surfaceWeights = <none>(alloc_array([missing expr], 0));
        while (this.surfaceWeights.length > 0) {
          i = 0;
          i++;
          alloc_array([missing expr], 0)[0] = [unknown enum variant];
          if (this.surfaceWeights.length <= i) {
          }
          this.surfaceWeights.array[i] = new h3d.mat.Texture@340(this.terrain.weightMapResolution.x, this.terrain.weightMapResolution.y, [missing expr], [unknown enum variant]);
          if (this.surfaceWeights.length <= i) {
          }
          if (this.surfaceWeights.length <= reg15) {
          }
          // set_wrap@2624
          if (this.surfaceWeights.length <= reg15) {
          }
          // preventAutoDispose@2605
          this.surfaceWeights.array[reg15].preventAutoDispose();
          if (oldArray.length > reg15) {
            if (oldArray.length <= reg15) {
            }
            if (oldArray.array[reg15] != null) {
              if (oldArray.length <= reg15) {
              }
              if (this.surfaceWeights.length <= reg15) {
              }
              // run@18504
              run(oldArray.array[reg15], this.surfaceWeights.array[reg15], null, null, null, null, null);
            }
          }
        }
        while (oldArray.length > 0) {
          if (oldArray.length <= 0) {
            var t = null;
          }
          t = oldArray.array[0];
          0++;
          if (t != null) {
            // dispose@2617
            t.dispose();
          }
        }
      }
    }
  }

  function disposeSurfaceWeightArray() {
    if (this.surfaceWeights != null) {
      while (this.surfaceWeights.length > 0) {
        if (this.surfaceWeights.length <= 0) {
          var t = null;
        }
        t = this.surfaceWeights.array[0];
        0++;
        if (t != null) {
          // dispose@2617
          t.dispose();
        }
      }
    }
  }

  function refreshTex() {
    // refreshHeightMap@35071
    this.refreshHeightMap();
    // refreshNormalMap@35070
    this.refreshNormalMap();
    // refreshIndexMap@35072
    this.refreshIndexMap();
    // refreshSurfaceWeightArray@35073
    this.refreshSurfaceWeightArray();
    // generateWeightTextureArray@35076
    this.generateWeightTextureArray();
  }

  function generateWeightTextureArray() {
    if (this.surfaceWeightArray != null) {
      if (this.surfaceWeightArray.width == this.terrain.weightMapResolution.x) {
        if (this.surfaceWeightArray.height == this.terrain.weightMapResolution.y) {
          // get_layerCount@7665
        }
      }
    }
    if (this.surfaceWeightArray.get_layerCount() != this.terrain.surfaceArray.surfaceCount) {
      if (this.surfaceWeightArray != null) {
        // dispose@2617
        this.surfaceWeightArray.dispose();
      }
      [missing expr][0] = [unknown enum variant];
      this.surfaceWeightArray = new h3d.mat.TextureArray@958(this.terrain.weightMapResolution.x, this.terrain.weightMapResolution.y, this.terrain.surfaceArray.surfaceCount, [missing expr], [unknown enum variant]);
      // set_wrap@2624
      // preventAutoDispose@2605
      this.surfaceWeightArray.preventAutoDispose();
      // closure : <none>@35190
      this.surfaceWeightArray.realloc = this.<none>;
    }
    while (this.surfaceWeights.length > 0) {
      var i = 0;
      i++;
      if (this.surfaceWeights.length <= i) {
      }
      if (this.surfaceWeights.array[i] != null) {
        if (this.surfaceWeights.length <= i) {
        }
        // run@18504
        run(this.surfaceWeights.array[i], this.surfaceWeightArray, [unknown enum variant], null, i, null, null);
      }
    }
  }

  function getHeight(v: Float, fast: Float, _: other): Float {
    if (fast == null) {
    }
    var pixels = this.heightMapPixels;
    if (pixels == null) {
      return 0;
    }
    if (!false) {
      var px = u * pixels.width - 1;
      var py = v * pixels.height - 1;
      // math_floor@619
      var pxi = math_floor(px);
      // math_floor@619
      var pyi = math_floor(py);
      if (0 > pxi) {
      }
      if (0 > pyi) {
      }
      // getPixelF@2914
      var c00 = pixels.getPixelF(pxi, pyi, hrt.prefab.terrain.$Tile.tmpVec4).x;
    }
    if (0 > pyi) {
    }
    // getPixelF@2914
    var c10 = pixels.getPixelF(pxi + 1, pyi, hrt.prefab.terrain.$Tile.tmpVec4).x;
    if (0 > pxi) {
    }
    // getPixelF@2914
    var c01 = pixels.getPixelF(pxi, pyi + 1, hrt.prefab.terrain.$Tile.tmpVec4).x;
    // getPixelF@2914
    var c11 = pixels.getPixelF(pxi + 1, pyi + 1, hrt.prefab.terrain.$Tile.tmpVec4).x;
    var wx = px - pxi;
    var wy = py - pyi;
    var a = c00 * 1 - wx + c10 * wx;
    var b = c01 * 1 - wx + c11 * wx;
    return a * 1 - wy + b * wy;
    // math_floor@619
    var x = math_floor(u * pixels.width - 1);
    // math_floor@619
    var y = math_floor(v * pixels.height - 1);
    // getPixelF@2914
    return pixels.getPixelF(x, y, hrt.prefab.terrain.$Tile.tmpVec4).x;
  }

  function computeBounds() {
    if (this.bigPrim == null) {
      if (this.heightMapPixels == null) {
        return;
      }
    }
    if (this.cachedBounds == null) {
      if (this.heightMap != null) {
        this.cachedBounds = new h3d.col.Bounds@672();
        this.cachedBounds.xMax = this.terrain.tileSize.x;
        this.cachedBounds.xMin = 0;
        this.cachedBounds.yMax = this.terrain.tileSize.y;
        this.cachedBounds.yMin = 0;
        while (this.heightMap.width > 0) {
          var u = 0;
          u++;
          while (this.heightMap.height > 0) {
            var v = 0;
            v++;
            // getHeight@35077
            var h = this.getHeight(u / this.heightMap.width, v / this.heightMap.height, true);
            this.cachedBounds.zMin = h;
            this.cachedBounds.zMax = h;
          }
        }
      } else {
        if (this.bigPrim != null) {
          // getBounds@4495
          this.cachedBounds = this.bigPrim.getBounds();
        }
      }
    }
    if (this.cachedBounds != null) {
      // getAbsPos@3919
      // transform@4245
      this.cachedBounds.transform(this.getAbsPos());
    }
  }

  function getCachedBounds(): h3d.col.Bounds {
    if (this.cachedBounds == null) {
      // computeBounds@35078
      this.computeBounds();
    }
    return this.cachedBounds;
  }

  function emit(_: h3d.scene.RenderContext) {
    // isReadyForDraw@35083
    if (!this.isReadyForDraw()) {
      return;
    }
    if (this.cachedBounds == null) {
      // computeBounds@35078
      this.computeBounds();
    }
    if (this.cachedBounds != null) {
      if (this.cachedBounds == null) {
        // computeBounds@35078
        this.computeBounds();
      }
      // hasBounds@4209
    }
    this.insideFrustrum = false;
    this.insideFrustrum = true;
    var b = this.beforeEmit();
    if (b) {
      if (this.insideFrustrum) {
        // emit@4400
        this.emit(ctx);
      }
    }
  }

  function sync(_: h3d.scene.RenderContext) {
    if (this.bigPrim == null) {
    }
    // set_primitive@4405
    this.shader.constModified = true;
    this.shader.SHOW_GRID__ = false;
    this.shader.constModified = true;
    this.shader.CHECKER__ = false;
    this.shader.constModified = true;
    this.shader.COMPLEXITY__ = false;
    this.shader.constModified = true;
    if (this.bigPrim == null) {
    }
    this.shader.VERTEX_DISPLACEMENT__ = false;
    this.shader.primSize__.x = this.terrain.tileSize.x;
    this.shader.primSize__.y = this.terrain.tileSize.y;
    this.shader.primSize__.z = 0;
    this.shader.cellSize__.x = this.terrain.cellSize.x;
    this.shader.cellSize__.y = this.terrain.cellSize.y;
    this.shader.cellSize__.z = 0;
    this.shader.tileIndex__.x = this.tileX;
    this.shader.tileIndex__.y = this.tileY;
    this.shader.tileIndex__.z = 0;
    if (this.terrain.surfaceArray != null) {
      this.shader.constModified = true;
      this.shader.SURFACE_COUNT__ = this.terrain.surfaceArray.surfaceCount;
      this.shader.albedoTextures__ = this.terrain.surfaceArray.albedo;
      this.shader.normalTextures__ = this.terrain.surfaceArray.normal;
      this.shader.pbrTextures__ = this.terrain.surfaceArray.pbr;
      this.shader.surfaceParams__ = this.terrain.surfaceArray.params;
      this.shader.secondSurfaceParams__ = this.terrain.surfaceArray.secondParams;
    }
    this.shader.constModified = true;
    if (this.terrain.enableParallax) {
    }
    if (this.terrain.parallaxAmount != 0) {
    }
    this.shader.PARALLAX__ = false;
    this.shader.parallaxAmount__ = this.terrain.parallaxAmount;
    this.shader.minStep__ = this.terrain.parallaxMinStep;
    this.shader.maxStep__ = this.terrain.parallaxMaxStep;
    this.shader.heightBlendStrength__ = this.terrain.heightBlendStrength;
    this.shader.blendSharpness__ = this.terrain.blendSharpness;
    this.shader.weightTextures__ = this.surfaceWeightArray;
    this.shader.heightMap__ = this.heightMap;
    this.shader.normalMap__ = this.normalMap;
    this.shader.surfaceIndexMap__ = this.surfaceIndexMap;
    if (this.bigPrim == null) {
      if (this.needNormalBake) {
        // isReadyForDraw@35083
        if (this.isReadyForDraw()) {
          // bakeNormal@35068
          this.bakeNormal();
        }
      }
    }
    var needRealloc = false;
    if (this.bigPrim != null) {
      while (this.bigPrim.buffers.length > 0) {
        if (this.bigPrim.buffers.length <= 0) {
          var b = null;
        }
        b = this.bigPrim.buffers.array[0];
        0++;
        if (b.vbuf == null) {
          needRealloc = true;
          break;
        }
      }
      if (needRealloc) {
        // createBigPrim@35069
        this.createBigPrim();
        this.cachedBounds = null;
      }
    }
  }

  function isReadyForDraw(): Bool {
    if (this.primitive == null) {
      return false;
    }
    if (this.bigPrim == null) {
      if (this.heightMap != null) {
        if (this.heightMap.t == null) {
          // isDepth@2619
          if (!this.heightMap.isDepth()) {
          }
        }
        if (this.heightMap.realloc == null) {
        }
      }
    }
    if (false) {
      return false;
    }
    if (!this.shader.CHECKER__) {
      if (this.shader.weightTextures__ != null) {
        if (this.shader.weightTextures__.t == null) {
          // isDepth@2619
          if (!this.shader.weightTextures__.isDepth()) {
          }
        }
        if (this.shader.weightTextures__.realloc == null) {
        }
      }
    }
    if (false) {
      return false;
    }
    if (!this.shader.CHECKER__) {
      if (!this.shader.COMPLEXITY__) {
        if (this.shader.albedoTextures__ != null) {
          if (this.shader.albedoTextures__.t == null) {
            // isDepth@2619
            if (!this.shader.albedoTextures__.isDepth()) {
            }
          }
          if (this.shader.albedoTextures__.realloc == null) {
          }
        }
        if (true) {
          return false;
        }
        if (this.shader.normalTextures__ != null) {
          if (this.shader.normalTextures__.t == null) {
            // isDepth@2619
            if (!this.shader.normalTextures__.isDepth()) {
            }
          }
          if (this.shader.normalTextures__.realloc == null) {
          }
        }
        if (true) {
          return false;
        }
        if (this.shader.pbrTextures__ != null) {
          if (this.shader.pbrTextures__.t == null) {
            // isDepth@2619
            if (!this.shader.pbrTextures__.isDepth()) {
            }
          }
          if (this.shader.pbrTextures__.realloc == null) {
          }
        }
        if (true) {
          return false;
        }
        if (this.shader.surfaceIndexMap__ != null) {
          if (this.shader.surfaceIndexMap__.t == null) {
            // isDepth@2619
            if (!this.shader.surfaceIndexMap__.isDepth()) {
            }
          }
          if (this.shader.surfaceIndexMap__.realloc == null) {
          }
        }
        if (true) {
          return false;
        }
      }
    }
    return true;
  }
}

static function <none>(_: hrt.prefab.terrain.Tile) {
  if (reg0.normalMapPixels != null) {
    // uploadPixels@2616
    reg0.normalMap.uploadPixels(reg0.normalMapPixels, null, null);
  } else {
    reg0.needNormalBake = true;
  }
}

static function <none>(_: hrt.prefab.terrain.Tile) {
  if (reg0.heightMapPixels != null) {
    // uploadPixels@2616
    reg0.heightMap.uploadPixels(reg0.heightMapPixels, null, null);
  }
}

static function <none>(_: hrt.prefab.terrain.Tile) {
  if (reg0.indexMapPixels != null) {
    // uploadPixels@2616
    reg0.surfaceIndexMap.uploadPixels(reg0.indexMapPixels, null, null);
  }
}

static function <none>(_: hrt.prefab.terrain.Tile) {
  var engine = h3d.$Engine.CURRENT;
  var unpackWeight = new h3d.pass.ScreenFx@972(new hrt.prefab.terrain.UnpackWeight@28911(), null);
  [missing expr][0] = [unknown enum variant];
  var tmpPackedWeightTexture = new h3d.mat.Texture@340(reg0.terrain.weightMapResolution.x, reg0.terrain.weightMapResolution.y, null, null);
  tmpPackedWeightTexture = new h3d.mat.Texture@340(reg0.packedWeightMapPixel, null, null);
  unpackWeight.shader.indexMap__ = reg0.surfaceIndexMap;
  unpackWeight.shader.packedWeightTexture__ = tmpPackedWeightTexture;
  // get_layerCount@7665
  while (reg0.surfaceWeightArray.get_layerCount() > 0) {
    var i = 0;
    i++;
    // pushTarget@2552
    pushTarget(engine, reg0.surfaceWeightArray, i, null, null);
    unpackWeight.shader.index__ = reg24;
    // render@6564
    unpackWeight.render();
    // popTarget@2556
    engine.popTarget();
  }
  // dispose@2617
  tmpPackedWeightTexture.dispose();
}

