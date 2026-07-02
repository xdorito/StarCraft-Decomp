// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.terrain.$TerrainCopy extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    this.to__ = new h3d.VectorImpl@664(0, 0, 0);
    this.from__ = new h3d.VectorImpl@664(0, 0, 0);
    // __constructor__@6575
    __constructor__(this);
  }
}

class hrt.prefab.terrain.$TerrainResize extends hl.Class {

  dynamic function getTileBounds(yi: Int, s: h2d.col.PointImpl): h2d.col.Bounds {
    var b = new h2d.col.Bounds@598();
    b.xMin = xi * s.x;
    b.yMin = yi * s.y;
    b.xMax = xi + 1 * s.x;
    b.yMax = yi + 1 * s.y;
    return b;
  }

  dynamic function __constructor__() {}

  dynamic function resize(tileSize: h2d.col.PointImpl) {
    if (prefab.terrain.tileSize.x == tileSize.x) {
      if (prefab.terrain.tileSize.y == tileSize.y) {
        return;
      }
    }
    var engine = h3d.$Engine.CURRENT;
    var terrainCopy = new h3d.pass.ScreenFx@972(new hrt.prefab.terrain.TerrainCopy@28948(), null);
    var prevTiles = prefab.terrain.tiles;
    var prevSize = prefab.terrain.tileSize;
    var curSize = tileSize;
    var _this.x = 0;
    var _this.y = 0;
    var _this.z = 0;
    var _this.w = 1;
    _this.x = $Math.POSITIVE_INFINITY;
    _this.y = $Math.POSITIVE_INFINITY;
    _this.z = $Math.NEGATIVE_INFINITY;
    _this.w = 1;
    while (prefab.terrain.tiles.length > 0) {
      if (prefab.terrain.tiles.length <= 0) {
        var t = null;
      }
      t = prefab.terrain.tiles.array[0];
      0++;
      _this.x = _this.x;
      _this.y = _this.y;
      _this.z = _this.z;
      _this.w = _this.w;
    }
    // alloc_array@333
    // <none>@334
    var terrainBounds = <none>(alloc_array([missing expr], 0));
    var bias = 0.1;
    while (prefab.terrain.tiles.length > 0) {
      if (prefab.terrain.tiles.length <= 0) {
        t = null;
      }
      t = prefab.terrain.tiles.array[0];
      0++;
      var b = new h2d.col.Bounds@598();
      b.xMin = t.tileX * prevSize.x + bias;
      b.yMin = t.tileY * prevSize.y + bias;
      b.xMax = t.tileX + 1 * prevSize.x - bias;
      b.yMax = t.tileY + 1 * prevSize.y - bias;
      // push@64
    }
    // alloc_array@333
    // <none>@334
    prefab.terrain.tiles = <none>(alloc_array([missing expr], 0));
    prefab.terrain.tileSize = curSize;
    var x = _this.x;
    var y = _this.y;
    var tmpBounds.xMin = 100000000000000000000;
    var tmpBounds.yMin = 100000000000000000000;
    var tmpBounds.xMax = -100000000000000000000;
    var tmpBounds.yMax = -100000000000000000000;
    while ([no condition]) {
      while ([no condition]) {
        tmpBounds.xMin = x;
        tmpBounds.yMin = y;
        tmpBounds.xMax = tmpBounds.xMin + curSize.x;
        tmpBounds.yMax = tmpBounds.yMin + curSize.y;
        var intersectTerrain = false;
        while (terrainBounds.length > 0) {
          if (terrainBounds.length <= 0) {
            b = null;
          }
          b = terrainBounds.array[0];
          0++;
          if (b.xMin <= tmpBounds.xMax) {
            if (b.yMin <= tmpBounds.yMax) {
              if (tmpBounds.xMin <= b.xMax) {
                if (tmpBounds.yMin <= b.yMax) {
                  intersectTerrain = true;
                  break;
                }
              }
            }
          }
        }
        if (intersectTerrain) {
          // createTile@35053
        }
        y = tmpBounds.yMin + curSize.y;
      }
      y = y;
      x = tmpBounds.xMin + curSize.x;
    }
    while (prefab.terrain.tiles.length > 0) {
      if (prefab.terrain.tiles.length <= 0) {
        var curTile = null;
      }
      curTile = prefab.terrain.tiles.array[0];
      0++;
      var curTileBounds.xMin = 100000000000000000000;
      var curTileBounds.yMin = 100000000000000000000;
      var curTileBounds.xMax = -100000000000000000000;
      var curTileBounds.yMax = -100000000000000000000;
      curTileBounds.xMin = curTile.tileX * curSize.x;
      curTileBounds.yMin = curTile.tileY * curSize.y;
      curTileBounds.xMax = curTile.tileX + 1 * curSize.x;
      curTileBounds.yMax = curTile.tileY + 1 * curSize.y;
      while (prevTiles.length > 0) {
        if (prevTiles.length <= 0) {
          var prevTile = null;
        }
        prevTile = prevTiles.array[0];
        0++;
        var prevTileBounds.xMin = 100000000000000000000;
        var prevTileBounds.yMin = 100000000000000000000;
        var prevTileBounds.xMax = -100000000000000000000;
        var prevTileBounds.yMax = -100000000000000000000;
        prevTileBounds.xMin = prevTile.tileX * prevSize.x;
        prevTileBounds.yMin = prevTile.tileY * prevSize.y;
        prevTileBounds.xMax = prevTile.tileX + 1 * prevSize.x;
        prevTileBounds.yMax = prevTile.tileY + 1 * prevSize.y;
        if (prevTileBounds.xMin <= curTileBounds.xMax) {
          if (prevTileBounds.yMin <= curTileBounds.yMax) {
            if (curTileBounds.xMin <= prevTileBounds.xMax) {
            }
          }
        }
        continue;
        terrainCopy.shader.from__.x = prevTileBounds.xMin - curTileBounds.xMin / curTileBounds.xMax - curTileBounds.xMin;
        terrainCopy.shader.from__.y = prevTileBounds.yMin - curTileBounds.yMin / curTileBounds.yMax - curTileBounds.yMin;
        terrainCopy.shader.from__.z = 0;
        terrainCopy.shader.to__.x = terrainCopy.shader.from__.x + prevTileBounds.xMax - prevTileBounds.xMin / curTileBounds.xMax - curTileBounds.xMin;
        terrainCopy.shader.to__.y = terrainCopy.shader.from__.y + prevTileBounds.yMax - prevTileBounds.yMin / curTileBounds.yMax - curTileBounds.yMin;
        terrainCopy.shader.to__.z = 0;
        // pushTarget@2552
        pushTarget(engine, curTile.heightMap, null, null, null);
        terrainCopy.shader.source__ = prevTile.heightMap;
        // render@6564
        terrainCopy.render();
        // popTarget@2556
        engine.popTarget();
        // pushTarget@2552
        pushTarget(engine, curTile.normalMap, null, null, null);
        terrainCopy.shader.source__ = prevTile.normalMap;
        // render@6564
        terrainCopy.render();
        // popTarget@2556
        engine.popTarget();
        // pushTarget@2552
        pushTarget(engine, curTile.surfaceIndexMap, null, null, null);
        terrainCopy.shader.source__ = prevTile.surfaceIndexMap;
        // render@6564
        terrainCopy.render();
        // popTarget@2556
        engine.popTarget();
        // get_layerCount@7665
        while (curTile.surfaceWeightArray.get_layerCount() > 0) {
          var i = 0;
          i++;
          if (curTile.surfaceWeights.length <= i) {
          }
          // pushTarget@2552
          pushTarget(engine, curTile.surfaceWeights.array[i], null, null, null);
          if (prevTile.surfaceWeights.length <= i) {
          }
          terrainCopy.shader.source__ = prevTile.surfaceWeights.array[i];
          // render@6564
          terrainCopy.render();
          // popTarget@2556
          engine.popTarget();
          // pushTarget@2552
          pushTarget(engine, curTile.surfaceWeightArray, i, null, null);
          // render@6564
          terrainCopy.render();
          // popTarget@2556
          engine.popTarget();
        }
      }
    }
    while (prevTiles.length > 0) {
      if (prevTiles.length <= 0) {
        t = null;
      }
      t = prevTiles.array[0];
      0++;
      if (t != null) {
        if (t.parent != null) {
          // removeChild@3915
          t.parent.removeChild(t);
        }
      }
    }
  }
}

class hrt.prefab.terrain.TerrainResize {

  static function getTileBounds(xi: Int, yi: Int, s: h2d.col.PointImpl): h2d.col.Bounds {
    var b = new h2d.col.Bounds@598();
    b.xMin = xi * s.x;
    b.yMin = yi * s.y;
    b.xMax = xi + 1 * s.x;
    b.yMax = yi + 1 * s.y;
    return b;
  }

  static function __constructor__(_: hrt.prefab.terrain.TerrainResize) {}

  static function resize(prefab: hrt.prefab.terrain.Terrain, tileSize: h2d.col.PointImpl) {
    if (prefab.terrain.tileSize.x == tileSize.x) {
      if (prefab.terrain.tileSize.y == tileSize.y) {
        return;
      }
    }
    var engine = h3d.$Engine.CURRENT;
    var terrainCopy = new h3d.pass.ScreenFx@972(new hrt.prefab.terrain.TerrainCopy@28948(), null);
    var prevTiles = prefab.terrain.tiles;
    var prevSize = prefab.terrain.tileSize;
    var curSize = tileSize;
    var _this.x = 0;
    var _this.y = 0;
    var _this.z = 0;
    var _this.w = 1;
    _this.x = $Math.POSITIVE_INFINITY;
    _this.y = $Math.POSITIVE_INFINITY;
    _this.z = $Math.NEGATIVE_INFINITY;
    _this.w = 1;
    while (prefab.terrain.tiles.length > 0) {
      if (prefab.terrain.tiles.length <= 0) {
        var t = null;
      }
      t = prefab.terrain.tiles.array[0];
      0++;
      _this.x = _this.x;
      _this.y = _this.y;
      _this.z = _this.z;
      _this.w = _this.w;
    }
    // alloc_array@333
    // <none>@334
    var terrainBounds = <none>(alloc_array([missing expr], 0));
    var bias = 0.1;
    while (prefab.terrain.tiles.length > 0) {
      if (prefab.terrain.tiles.length <= 0) {
        t = null;
      }
      t = prefab.terrain.tiles.array[0];
      0++;
      var b = new h2d.col.Bounds@598();
      b.xMin = t.tileX * prevSize.x + bias;
      b.yMin = t.tileY * prevSize.y + bias;
      b.xMax = t.tileX + 1 * prevSize.x - bias;
      b.yMax = t.tileY + 1 * prevSize.y - bias;
      // push@64
    }
    // alloc_array@333
    // <none>@334
    prefab.terrain.tiles = <none>(alloc_array([missing expr], 0));
    prefab.terrain.tileSize = curSize;
    var x = _this.x;
    var y = _this.y;
    var tmpBounds.xMin = 100000000000000000000;
    var tmpBounds.yMin = 100000000000000000000;
    var tmpBounds.xMax = -100000000000000000000;
    var tmpBounds.yMax = -100000000000000000000;
    while ([no condition]) {
      while ([no condition]) {
        tmpBounds.xMin = x;
        tmpBounds.yMin = y;
        tmpBounds.xMax = tmpBounds.xMin + curSize.x;
        tmpBounds.yMax = tmpBounds.yMin + curSize.y;
        var intersectTerrain = false;
        while (terrainBounds.length > 0) {
          if (terrainBounds.length <= 0) {
            b = null;
          }
          b = terrainBounds.array[0];
          0++;
          if (b.xMin <= tmpBounds.xMax) {
            if (b.yMin <= tmpBounds.yMax) {
              if (tmpBounds.xMin <= b.xMax) {
                if (tmpBounds.yMin <= b.yMax) {
                  intersectTerrain = true;
                  break;
                }
              }
            }
          }
        }
        if (intersectTerrain) {
          // createTile@35053
        }
        y = tmpBounds.yMin + curSize.y;
      }
      y = y;
      x = tmpBounds.xMin + curSize.x;
    }
    while (prefab.terrain.tiles.length > 0) {
      if (prefab.terrain.tiles.length <= 0) {
        var curTile = null;
      }
      curTile = prefab.terrain.tiles.array[0];
      0++;
      var curTileBounds.xMin = 100000000000000000000;
      var curTileBounds.yMin = 100000000000000000000;
      var curTileBounds.xMax = -100000000000000000000;
      var curTileBounds.yMax = -100000000000000000000;
      curTileBounds.xMin = curTile.tileX * curSize.x;
      curTileBounds.yMin = curTile.tileY * curSize.y;
      curTileBounds.xMax = curTile.tileX + 1 * curSize.x;
      curTileBounds.yMax = curTile.tileY + 1 * curSize.y;
      while (prevTiles.length > 0) {
        if (prevTiles.length <= 0) {
          var prevTile = null;
        }
        prevTile = prevTiles.array[0];
        0++;
        var prevTileBounds.xMin = 100000000000000000000;
        var prevTileBounds.yMin = 100000000000000000000;
        var prevTileBounds.xMax = -100000000000000000000;
        var prevTileBounds.yMax = -100000000000000000000;
        prevTileBounds.xMin = prevTile.tileX * prevSize.x;
        prevTileBounds.yMin = prevTile.tileY * prevSize.y;
        prevTileBounds.xMax = prevTile.tileX + 1 * prevSize.x;
        prevTileBounds.yMax = prevTile.tileY + 1 * prevSize.y;
        if (prevTileBounds.xMin <= curTileBounds.xMax) {
          if (prevTileBounds.yMin <= curTileBounds.yMax) {
            if (curTileBounds.xMin <= prevTileBounds.xMax) {
            }
          }
        }
        continue;
        terrainCopy.shader.from__.x = prevTileBounds.xMin - curTileBounds.xMin / curTileBounds.xMax - curTileBounds.xMin;
        terrainCopy.shader.from__.y = prevTileBounds.yMin - curTileBounds.yMin / curTileBounds.yMax - curTileBounds.yMin;
        terrainCopy.shader.from__.z = 0;
        terrainCopy.shader.to__.x = terrainCopy.shader.from__.x + prevTileBounds.xMax - prevTileBounds.xMin / curTileBounds.xMax - curTileBounds.xMin;
        terrainCopy.shader.to__.y = terrainCopy.shader.from__.y + prevTileBounds.yMax - prevTileBounds.yMin / curTileBounds.yMax - curTileBounds.yMin;
        terrainCopy.shader.to__.z = 0;
        // pushTarget@2552
        pushTarget(engine, curTile.heightMap, null, null, null);
        terrainCopy.shader.source__ = prevTile.heightMap;
        // render@6564
        terrainCopy.render();
        // popTarget@2556
        engine.popTarget();
        // pushTarget@2552
        pushTarget(engine, curTile.normalMap, null, null, null);
        terrainCopy.shader.source__ = prevTile.normalMap;
        // render@6564
        terrainCopy.render();
        // popTarget@2556
        engine.popTarget();
        // pushTarget@2552
        pushTarget(engine, curTile.surfaceIndexMap, null, null, null);
        terrainCopy.shader.source__ = prevTile.surfaceIndexMap;
        // render@6564
        terrainCopy.render();
        // popTarget@2556
        engine.popTarget();
        // get_layerCount@7665
        while (curTile.surfaceWeightArray.get_layerCount() > 0) {
          var i = 0;
          i++;
          if (curTile.surfaceWeights.length <= i) {
          }
          // pushTarget@2552
          pushTarget(engine, curTile.surfaceWeights.array[i], null, null, null);
          if (prevTile.surfaceWeights.length <= i) {
          }
          terrainCopy.shader.source__ = prevTile.surfaceWeights.array[i];
          // render@6564
          terrainCopy.render();
          // popTarget@2556
          engine.popTarget();
          // pushTarget@2552
          pushTarget(engine, curTile.surfaceWeightArray, i, null, null);
          // render@6564
          terrainCopy.render();
          // popTarget@2556
          engine.popTarget();
        }
      }
    }
    while (prevTiles.length > 0) {
      if (prevTiles.length <= 0) {
        t = null;
      }
      t = prevTiles.array[0];
      0++;
      if (t != null) {
        if (t.parent != null) {
          // removeChild@3915
          t.parent.removeChild(t);
        }
      }
    }
  }
}

