// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.terrain.$TerrainMesh extends hl.Class {
  var tmpPt: h3d.VectorImpl;

  dynamic function __constructor__(_: h3d.scene.Object) {
    // alloc_array@333
    // <none>@334
    this.surfaces = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.tiles = <none>(alloc_array([missing expr], 0));
    this.enableParallax = true;
    this.useBigPrim = false;
    // __constructor__@3962
    __constructor__(this, parent);
  }
}

class hrt.prefab.terrain.TerrainMesh extends h3d.scene.Object {
  var primitive: h3d.prim.BigPrimitive;
  var tileSize: h2d.col.PointImpl;
  var cellSize: h2d.col.PointImpl;
  var cellCount: h2d.col.IPoint;
  var vertexPerMeter: Float;
  var heightMapResolution: h2d.col.IPoint;
  var weightMapResolution: h2d.col.IPoint;
  var useBigPrim: Bool;
  var enableParallax: Bool;
  var parallaxAmount: Float;
  var parallaxMinStep: Int;
  var parallaxMaxStep: Int;
  var heightBlendStrength: Float;
  var blendSharpness: Float;
  var generateMipMaps: Bool;
  var tiles: hl.types.ArrayObj;
  var surfaces: hl.types.ArrayObj;
  var surfaceArray: hrt.prefab.terrain.SurfaceArray;
  static var tmpPt: h3d.VectorImpl;

  static function __constructor__(parent: hrt.prefab.terrain.TerrainMesh, _: h3d.scene.Object) {
    // alloc_array@333
    // <none>@334
    this.surfaces = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.tiles = <none>(alloc_array([missing expr], 0));
    this.enableParallax = true;
    this.useBigPrim = false;
    // __constructor__@3962
    __constructor__(this, parent);
  }

  function onRemove() {
    // onRemove@3914
    this.onRemove();
    if (this.surfaceArray != null) {
      // dispose@35019
      this.surfaceArray.dispose();
    }
  }

  function getLocalHeight(y: Float, fast: Float, _: other): other {
    fast = if (fast == null) {
      false;
    } else {
      fast;
    };
    // math_floor@619
    var xi = math_floor(x / this.tileSize.x);
    // math_floor@619
    var yi = math_floor(y / this.tileSize.y);
    // getTile@35058
    var t = this.getTile(xi, yi);
    if (t != null) {
      // getHeight@35077
      return t.getHeight(x - xi * this.tileSize.x / this.tileSize.x, y - yi * this.tileSize.y / this.tileSize.y, fast);
    }
    return null;
  }

  function getHeight(y: Float, fast: Float, _: other): other {
    fast = if (fast == null) {
      false;
    } else {
      fast;
    };
    // getTileAtWorldPos@35059
    var t = this.getTileAtWorldPos(x, y);
    if (t != null) {
      hrt.prefab.terrain.$TerrainMesh.tmpPt.x = x;
      hrt.prefab.terrain.$TerrainMesh.tmpPt.y = y;
      hrt.prefab.terrain.$TerrainMesh.tmpPt.z = 0;
      // globalToLocal@3901
      var pos = t.globalToLocal(hrt.prefab.terrain.$TerrainMesh.tmpPt);
      // getHeight@35077
      return t.getHeight(pos.x / this.tileSize.x, pos.y / this.tileSize.y, fast);
    }
    return null;
  }

  function getSurface(_: Int): hrt.prefab.terrain.Surface {
    if (this.surfaces.length > i) {
      if (this.surfaces.length <= i) {
      }
      return this.surfaces.array[i];
    }
    return null;
  }

  function getSurfaceFromTex(normal: <none>, pbr: <none>, _: <none>): hrt.prefab.terrain.Surface {
    while (this.surfaces.length > 0) {
      if (this.surfaces.length <= 0) {
        var s = null;
      }
      s = this.surfaces.array[0];
      0++;
      var valid = false;
      if (s.albedo.name == albedo) {
        valid = true;
      }
      valid = false;
      if (valid) {
        if (normal != null) {
        }
        if (s.normal.name == normal) {
          valid = true;
        }
      }
      valid = false;
      if (valid) {
        if (pbr != null) {
        }
        if (s.pbr.name == pbr) {
          valid = true;
        }
      }
      valid = false;
      if (valid) {
        return s;
      }
    }
    return null;
  }

  function addSurface(normal: h3d.mat.Texture, pbr: h3d.mat.Texture, _: h3d.mat.Texture): hrt.prefab.terrain.Surface {
    // push@64
    if (this.surfaces.length <= this.surfaces.length - 1) {
    }
    return this.surfaces.array[this.surfaces.length - 1];
  }

  function addEmptySurface(): hrt.prefab.terrain.Surface {
    // push@64
    if (this.surfaces.length <= this.surfaces.length - 1) {
    }
    return this.surfaces.array[this.surfaces.length - 1];
  }

  function generateSurfaceArray() {
    if (this.surfaces.length == 0) {
      return;
    }
    var surfaceSize = 1;
    while (this.surfaces.length > 0) {
      var i = 0;
      i++;
      if (this.surfaces.length <= i) {
      }
      if (this.surfaces.array[i].albedo != null) {
        if (this.surfaces.length <= i) {
        }
        // math_ceil@621
        surfaceSize = math_ceil(this.surfaces.array[i].albedo.width);
      }
    }
    if (this.surfaceArray != null) {
      // dispose@35019
      this.surfaceArray.dispose();
    }
    this.surfaceArray = new hrt.prefab.terrain.SurfaceArray@6613(this.surfaces.length, surfaceSize, this.generateMipMaps);
    var mipLevels = 1;
    if (this.generateMipMaps) {
      if (surfaceSize && surfaceSize - 1 != 0) {
        // thrown@23
        throw thrown("Terrain mip map generation needs power-of-two-sized textures")
      }
      mipLevels = 1;
      while (surfaceSize > 1 << mipLevels - 1) {
        mipLevels = mipLevels + 1;
      }
    }
    // closure capture
    <construct0>().0 = mipLevels;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@35158
    var toLayer = (from: other, to: h3d.mat.Texture, i: h3d.mat.Texture, _: other) -> {
      if (to == null) {
        return;
      }
      // run@18504
      run(to, i, null, null, reg3, null, null);
      if (from.1.generateMipMaps) {
        var engine = h3d.$Engine.CURRENT;
        var copyPass = new h3d.pass.Copy@16510();
        while (from.0 > 1) {
          var m = 1;
          m++;
          if (reg3 == null) {
          }
          // pushTarget@2552
          pushTarget(engine, i, reg3, m, null);
          copyPass.shader.texture__ = to;
          // render@6564
          copyPass.render();
          // popTarget@2556
          engine.popTarget();
        }
      }
    };
    while (this.surfaces.length > 0) {
      i = 0;
      i++;
      if (this.surfaces.length <= i) {
      }
      toLayer(this.surfaces.array[i].albedo, this.surfaceArray.albedo, i);
      if (this.surfaces.length <= i) {
      }
      toLayer(this.surfaces.array[i].normal, this.surfaceArray.normal, i);
      if (this.surfaces.length <= i) {
      }
      toLayer(this.surfaces.array[i].pbr, this.surfaceArray.pbr, i);
    }
    // closure capture
    <construct0>().0 = toLayer;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@35159
    this.surfaceArray.albedo.realloc = (_: other) -> {
      while (reg0.1.surfaceArray.surfaceCount > 0) {
        var i = 0;
        i++;
        if (reg0.1.surfaces.length <= i) {
        }
        reg0.0(reg0.1.surfaces.array[i].albedo, reg0.1.surfaceArray.albedo, i);
      }
    };
    // closure capture
    <construct0>().0 = toLayer;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@35160
    this.surfaceArray.normal.realloc = (_: other) -> {
      while (reg0.1.surfaceArray.surfaceCount > 0) {
        var i = 0;
        i++;
        if (reg0.1.surfaces.length <= i) {
        }
        reg0.0(reg0.1.surfaces.array[i].normal, reg0.1.surfaceArray.normal, i);
      }
    };
    // closure capture
    <construct0>().0 = toLayer;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@35161
    this.surfaceArray.pbr.realloc = (_: other) -> {
      while (reg0.1.surfaceArray.surfaceCount > 0) {
        var i = 0;
        i++;
        if (reg0.1.surfaces.length <= i) {
        }
        reg0.0(reg0.1.surfaces.array[i].pbr, reg0.1.surfaceArray.pbr, i);
      }
    };
    // updateSurfaceParams@35048
    reg1.updateSurfaceParams();
    // refreshAllTex@35051
    reg1.refreshAllTex();
  }

  function updateSurfaceParams() {
    while (this.surfaces.length > 0) {
      var i = 0;
      i++;
      if (this.surfaces.length <= i) {
      }
      if (this.surfaces.length <= i) {
      }
      if (this.surfaces.length <= i) {
      }
      if (this.surfaces.length <= i) {
      }
      if (this.surfaceArray.params.length <= i) {
      }
      this.surfaceArray.params.array[i] = new h3d.Vector4Impl@323(this.surfaces.array[i].tilling, this.surfaces.array[i].offset.x, this.surfaces.array[i].offset.y, this.surfaces.array[i].angle * 3.141592653589793 / 180);
      if (this.surfaces.length <= i) {
      }
      if (this.surfaces.length <= i) {
      }
      if (this.surfaceArray.secondParams.length <= i) {
      }
      this.surfaceArray.secondParams.array[i] = new h3d.Vector4Impl@323(this.surfaces.array[i].minHeight, this.surfaces.array[i].maxHeight, 0, 0);
    }
  }

  function createBigPrimitive() {
    if (this.primitive != null) {
      // dispose@4496
      this.primitive.dispose();
    }
    this.primitive = new h3d.prim.BigPrimitive@2285(get_POS3D(), null);
    // begin@4486
    this.primitive.begin(0, 0);
    while (this.cellCount.y + 1 > 0) {
      var y = 0;
      y++;
      while (this.cellCount.x + 1 > 0) {
        var x = 0;
        x++;
        reg19++;
        this.primitive.bufPos = reg19;
        if (this.primitive.tmpBuf.length <= this.primitive.bufPos) {
          // __expand@230
          this.primitive.tmpBuf.__expand(this.primitive.bufPos);
        }
        this.primitive.tmpBuf.bytes[this.primitive.bufPos << 2] = x * this.cellSize.x;
        reg19++;
        this.primitive.bufPos = reg19;
        if (this.primitive.tmpBuf.length <= this.primitive.bufPos) {
          // __expand@230
          this.primitive.tmpBuf.__expand(this.primitive.bufPos);
        }
        this.primitive.tmpBuf.bytes[this.primitive.bufPos << 2] = y * this.cellSize.y;
        reg19++;
        this.primitive.bufPos = reg19;
        if (this.primitive.tmpBuf.length <= this.primitive.bufPos) {
          // __expand@230
          this.primitive.tmpBuf.__expand(this.primitive.bufPos);
        }
        this.primitive.tmpBuf.bytes[this.primitive.bufPos << 2] = 0;
        this.primitive.bounds.xMin = x * this.cellSize.x;
        this.primitive.bounds.xMax = x * this.cellSize.x;
        this.primitive.bounds.yMin = y * this.cellSize.y;
        this.primitive.bounds.yMax = y * this.cellSize.y;
        this.primitive.bounds.zMin = 0;
        this.primitive.bounds.zMax = 0;
      }
    }
    while (this.cellCount.y > 0) {
      y = 0;
      y++;
      while (this.cellCount.x > 0) {
        x = 0;
        x++;
        var i = x + y * this.cellCount.x + 1;
        if (i % 2 == 0) {
          reg24++;
          this.primitive.idxPos = reg24;
          if (this.primitive.tmpIdx.length <= this.primitive.idxPos) {
            // __expand@264
            this.primitive.tmpIdx.__expand(this.primitive.idxPos);
          }
          reg24++;
          this.primitive.idxPos = reg24;
          if (this.primitive.tmpIdx.length <= this.primitive.idxPos) {
            // __expand@264
            this.primitive.tmpIdx.__expand(this.primitive.idxPos);
          }
          reg24++;
          this.primitive.idxPos = reg24;
          if (this.primitive.tmpIdx.length <= this.primitive.idxPos) {
            // __expand@264
            this.primitive.tmpIdx.__expand(this.primitive.idxPos);
          }
          reg24++;
          this.primitive.idxPos = reg24;
          if (this.primitive.tmpIdx.length <= this.primitive.idxPos) {
            // __expand@264
            this.primitive.tmpIdx.__expand(this.primitive.idxPos);
          }
          reg24++;
          this.primitive.idxPos = reg24;
          if (this.primitive.tmpIdx.length <= this.primitive.idxPos) {
            // __expand@264
            this.primitive.tmpIdx.__expand(this.primitive.idxPos);
          }
          reg24++;
          this.primitive.idxPos = reg24;
          if (this.primitive.tmpIdx.length <= this.primitive.idxPos) {
            // __expand@264
            this.primitive.tmpIdx.__expand(this.primitive.idxPos);
          }
        }
        reg24++;
        this.primitive.idxPos = reg24;
        if (this.primitive.tmpIdx.length <= this.primitive.idxPos) {
          // __expand@264
          this.primitive.tmpIdx.__expand(this.primitive.idxPos);
        }
        reg24++;
        this.primitive.idxPos = reg24;
        if (this.primitive.tmpIdx.length <= this.primitive.idxPos) {
          // __expand@264
          this.primitive.tmpIdx.__expand(this.primitive.idxPos);
        }
        reg24++;
        this.primitive.idxPos = reg24;
        if (this.primitive.tmpIdx.length <= this.primitive.idxPos) {
          // __expand@264
          this.primitive.tmpIdx.__expand(this.primitive.idxPos);
        }
        reg24++;
        this.primitive.idxPos = reg24;
        if (this.primitive.tmpIdx.length <= this.primitive.idxPos) {
          // __expand@264
          this.primitive.tmpIdx.__expand(this.primitive.idxPos);
        }
        reg24++;
        this.primitive.idxPos = reg24;
        if (this.primitive.tmpIdx.length <= this.primitive.idxPos) {
          // __expand@264
          this.primitive.tmpIdx.__expand(this.primitive.idxPos);
        }
        reg24++;
        this.primitive.idxPos = reg24;
        if (this.primitive.tmpIdx.length <= this.primitive.idxPos) {
          // __expand@264
          this.primitive.tmpIdx.__expand(this.primitive.idxPos);
        }
      }
    }
    // flush@4493
    this.primitive.flush();
  }

  function refreshAllGrids() {
    // createBigPrimitive@35049
    this.createBigPrimitive();
  }

  function refreshAllTex() {
    while (this.tiles.length > 0) {
      if (this.tiles.length <= 0) {
        var tile = null;
      }
      tile = this.tiles.array[0];
      0++;
      // refreshTex@35075
      tile.refreshTex();
    }
  }

  function refreshAll() {
    // refreshAllGrids@35050
    this.refreshAllGrids();
    // refreshAllTex@35051
    this.refreshAllTex();
  }

  function createTile(y: Int, createTexture: Int, _: other): hrt.prefab.terrain.Tile {
    if (createTexture == null) {
    }
    // getTile@35058
    var tile = this.getTile(x, y);
    if (tile == null) {
      tile = new hrt.prefab.terrain.Tile@28909(x, y, this);
      if (true) {
        // refreshTex@35075
        tile.refreshTex();
      }
      // push@64
    }
    return tile;
  }

  function addTile(replace: hrt.prefab.terrain.Tile, _: other) {
    if (replace == null) {
    }
    while (this.tiles.length > 0) {
      if (this.tiles.length <= 0) {
        var t = null;
      }
      t = this.tiles.array[0];
      0++;
      if (tile == t) {
        return;
      }
      if (tile.tileX == t.tileX) {
        if (tile.tileY == t.tileY) {
          if (false) {
            // removeTile@35056
            break;
          }
          return;
        }
      }
    }
    tile.parent = this;
    // push@64
    // addChild@3909
    this.addChild(tile);
  }

  function removeTileAt(y: Int, _: Int): Bool {
    // getTile@35058
    var t = this.getTile(x, y);
    if (t == null) {
      // removeTile@35056
      return true;
    }
    return false;
  }

  function removeTile(_: hrt.prefab.terrain.Tile): Bool {
    if (t == null) {
      return false;
    }
    // remove@74
    var r = this.tiles.remove(t);
    if (r) {
      if (t != null) {
        if (t.parent != null) {
          // removeChild@3915
          t.parent.removeChild(t);
        }
      }
    }
    return r;
  }

  function getTileIndex(_: hrt.prefab.terrain.Tile): Int {
    while (this.tiles.length > 0) {
      var i = 0;
      i++;
      if (this.tiles.length <= i) {
      }
      if (t == this.tiles.array[i]) {
        return i;
      }
    }
    return -1;
  }

  function getTile(y: Int, _: Int): hrt.prefab.terrain.Tile {
    var result = null;
    while (this.tiles.length > 0) {
      if (this.tiles.length <= 0) {
        var tile = null;
      }
      tile = this.tiles.array[0];
      0++;
      if (tile.tileX == x) {
        if (tile.tileY == y) {
          result = tile;
        }
      }
    }
    return result;
  }

  function getTileAtWorldPos(y: Float, _: Float): hrt.prefab.terrain.Tile {
    hrt.prefab.terrain.$TerrainMesh.tmpPt.x = x;
    hrt.prefab.terrain.$TerrainMesh.tmpPt.y = y;
    hrt.prefab.terrain.$TerrainMesh.tmpPt.z = 0;
    // globalToLocal@3901
    var pos = hrt.prefab.terrain.$TerrainMesh.tmpPt;
    var result = null;
    // math_floor@619
    var tileX = math_floor(pos.x / this.tileSize.x);
    // math_floor@619
    var tileY = math_floor(pos.y / this.tileSize.y);
    while (this.tiles.length > 0) {
      if (this.tiles.length <= 0) {
        var tile = null;
      }
      tile = this.tiles.array[0];
      0++;
      if (tile.tileX == tileX) {
        if (tile.tileY == tileY) {
          result = tile;
        }
      }
    }
    return result;
  }

  function createTileAtWorldPos(y: Float, _: Float): hrt.prefab.terrain.Tile {
    hrt.prefab.terrain.$TerrainMesh.tmpPt.x = x;
    hrt.prefab.terrain.$TerrainMesh.tmpPt.y = y;
    hrt.prefab.terrain.$TerrainMesh.tmpPt.z = 0;
    // globalToLocal@3901
    var pos = hrt.prefab.terrain.$TerrainMesh.tmpPt;
    // math_floor@619
    var tileX = math_floor(pos.x / this.tileSize.x);
    // math_floor@619
    var tileY = math_floor(pos.y / this.tileSize.y);
    // getTile@35058
    var result = this.getTile(tileX, tileY);
    if (result == null) {
      // createTile@35053
      return this.createTile(tileX, tileY, null);
    }
    return result;
  }

  function getTiles(y: Float, range: Float, create: Float, disconectedTiles: other, _: other): hl.types.ArrayObj {
    if (create == null) {
    }
    if (disconectedTiles == null) {
    }
    hrt.prefab.terrain.$TerrainMesh.tmpPt.x = x;
    hrt.prefab.terrain.$TerrainMesh.tmpPt.y = y;
    hrt.prefab.terrain.$TerrainMesh.tmpPt.z = 0;
    // globalToLocal@3901
    var pos = hrt.prefab.terrain.$TerrainMesh.tmpPt;
    if (false != null) {
      if (false) {
        // math_floor@619
        var maxTileX = math_floor(pos.x + range / this.tileSize.x);
        // math_floor@619
        var minTileX = math_floor(pos.x - range / this.tileSize.x);
        // math_floor@619
        var maxTileY = math_floor(pos.y + range / this.tileSize.y);
        // math_floor@619
        var minTileY = math_floor(pos.y - range / this.tileSize.y);
        var shouldCreate = false;
        if (!shouldCreate) {
          if (this.tiles.length == 0) {
            if (0 <= maxTileX) {
              if (minTileX <= 0) {
                if (0 <= maxTileY) {
                }
              }
            }
            if (minTileY <= 0) {
            }
            shouldCreate = false;
          }
        }
        if (!shouldCreate) {
          while (maxTileX + 1 > minTileX) {
            x = minTileX;
            x++;
            // getTile@35058
            if (this.getTile(x, maxTileY + 1) == null) {
              // getTile@35058
              if (this.getTile(x, minTileY - 1) == null) {
              }
            }
            shouldCreate = true;
            if (shouldCreate) {
              break;
            }
          }
        }
        if (!shouldCreate) {
          while (maxTileY + 1 > minTileY) {
            y = minTileY;
            y++;
            // getTile@35058
            if (this.getTile(maxTileX + 1, y) == null) {
              // getTile@35058
              if (this.getTile(reg18 - 1, y) == null) {
              }
            }
            shouldCreate = true;
            if (shouldCreate) {
              break;
            }
          }
        }
        if (shouldCreate) {
          while (maxTileX + 1 > reg18) {
            x = reg18;
            x++;
            while (maxTileY + 1 > reg18) {
              y = reg18;
              y++;
              // createTile@35053
              var t = this.createTile(x, y, null);
            }
          }
        }
      }
    }
    // alloc_array@333
    // <none>@334
    var result = <none>(alloc_array([missing expr], 0));
    while (this.tiles.length > 0) {
      if (this.tiles.length <= 0) {
        var tile = null;
      }
      tile = this.tiles.array[0];
      0++;
      // math_abs@16696
      // math_abs@16696
      // push@64
    }
    return result;
  }

  function toLocalPos(y: Float, _: Float): h3d.VectorImpl {
    hrt.prefab.terrain.$TerrainMesh.tmpPt.x = x;
    hrt.prefab.terrain.$TerrainMesh.tmpPt.y = y;
    hrt.prefab.terrain.$TerrainMesh.tmpPt.z = 0;
    // globalToLocal@3901
    return hrt.prefab.terrain.$TerrainMesh.tmpPt;
  }

  function localRayIntersection(_: h3d.col.Ray): Float {
    return -1;
    if (ray.lx == 0) {
      if (ray.ly == 0) {
        // getLocalHeight@35041
        var z = this.getLocalHeight(ray.px, ray.py, null);
        if (z != null) {
        }
        if (z != null) {
          return -1;
        }
        return ray.pz - z;
      }
    }
    var b = new h3d.col.Bounds@672();
    while (this.tiles.length > 0) {
      if (this.tiles.length <= 0) {
        var t = null;
      }
      t = this.tiles.array[0];
      0++;
      if (t.cachedBounds == null) {
        // computeBounds@35078
        t.computeBounds();
      }
      var cb = t.cachedBounds;
      if (cb != null) {
        b.xMin = cb.xMin;
        b.xMax = cb.xMax;
        b.yMin = cb.yMin;
        b.yMax = cb.yMax;
        b.zMin = cb.zMin;
        b.zMax = cb.zMax;
      }
      b.xMin = t.x;
      b.xMax = t.x;
      b.yMin = t.y;
      b.yMax = t.y;
      b.zMin = -10000;
      b.zMax = -10000;
      b.xMin = t.x + this.cellSize.x * this.cellCount.x;
      b.xMax = t.x + this.cellSize.x * this.cellCount.x;
      b.yMin = t.y + this.cellSize.y * this.cellCount.y;
      b.yMax = t.y + this.cellSize.y * this.cellCount.y;
      b.zMin = 10000;
      b.zMax = 10000;
    }
    // rayIntersection@4242
    var dist = b.rayIntersection(ray, false);
    if (b.zMax <= ray.pz + 0 * ray.lz) {
      return -1;
    }
    dist = 0;
    var pt.x = ray.px + dist * ray.lx;
    var pt.y = ray.py + dist * ray.ly;
    var pt.z = ray.pz + dist * ray.lz;
    var m = this.vertexPerMeter;
    // getLocalHeight@35041
    var prevH = this.getLocalHeight(pt.x, pt.y, null);
    while (true) {
      pt.x = pt.x + ray.lx * m;
      pt.y = pt.y + ray.ly * m;
      pt.z = pt.z + ray.lz * m;
      if (b.zMax <= pt.z) {
        break;
      }
      // getLocalHeight@35041
      var h = this.getLocalHeight(pt.x, pt.y, null);
      if (h != null) {
        var k = 1 - prevH - pt.z - ray.lz * m / ray.lz * m - h - prevH;
        pt.x = pt.x - k * ray.lx * m;
        pt.y = pt.y - k * ray.ly * m;
        pt.z = pt.z - k * ray.lz * m;
        // math_sqrt@15808
        return math_sqrt(pt.x - ray.px * pt.x - ray.px + pt.y - ray.py * pt.y - ray.py + pt.z - ray.pz * pt.z - ray.pz);
      }
      prevH = h;
    }
    return -1;
  }

  function onModified() {}
}

static function <none>(from: other, to: h3d.mat.Texture, i: h3d.mat.Texture, _: other) {
  if (to == null) {
    return;
  }
  // run@18504
  run(to, i, null, null, reg3, null, null);
  if (from.1.generateMipMaps) {
    var engine = h3d.$Engine.CURRENT;
    var copyPass = new h3d.pass.Copy@16510();
    while (from.0 > 1) {
      var m = 1;
      m++;
      if (reg3 == null) {
      }
      // pushTarget@2552
      pushTarget(engine, i, reg3, m, null);
      copyPass.shader.texture__ = to;
      // render@6564
      copyPass.render();
      // popTarget@2556
      engine.popTarget();
    }
  }
}

static function <none>(_: other) {
  while (reg0.1.surfaceArray.surfaceCount > 0) {
    var i = 0;
    i++;
    if (reg0.1.surfaces.length <= i) {
    }
    reg0.0(reg0.1.surfaces.array[i].albedo, reg0.1.surfaceArray.albedo, i);
  }
}

static function <none>(_: other) {
  while (reg0.1.surfaceArray.surfaceCount > 0) {
    var i = 0;
    i++;
    if (reg0.1.surfaces.length <= i) {
    }
    reg0.0(reg0.1.surfaces.array[i].normal, reg0.1.surfaceArray.normal, i);
  }
}

static function <none>(_: other) {
  while (reg0.1.surfaceArray.surfaceCount > 0) {
    var i = 0;
    i++;
    if (reg0.1.surfaces.length <= i) {
    }
    reg0.0(reg0.1.surfaces.array[i].pbr, reg0.1.surfaceArray.pbr, i);
  }
}

