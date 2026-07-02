// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.gen.$World extends hl.Class {

  dynamic function __constructor__(_: Int) {
    // alloc_array@333
    // <none>@334
    this.systems = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.sectors = <none>(alloc_array([missing expr], 0));
    this.seed = seed;
  }
}

class logic.gen.World {
  var sectors: hl.types.ArrayObj;
  var systems: hl.types.ArrayObj;
  var seed: Int;

  static function __constructor__(seed: logic.gen.World, _: Int) {
    // alloc_array@333
    // <none>@334
    this.systems = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.sectors = <none>(alloc_array([missing expr], 0));
    this.seed = seed;
  }

  function generate() {
    // build@37296
    new logic.gen.Sector@32053().build(this);
    while (changed) {
      var changed = false;
      if (this.sectors.length <= 0) {
      }
      // calcDistances@37306
      this.calcDistances(null, this.sectors.array[0]);
      while (this.sectors.length > 0) {
        if (this.sectors.length <= 0) {
          var s = null;
        }
        s = this.sectors.array[0];
        0++;
        if (s.distance != null) {
          if (0 > s.distance) {
            changed = true;
            // removeSector@37304
            this.removeSector(s);
          }
        }
      }
    }
    var dist = 1;
    // copy@78
    var todo = this.sectors.copy();
    // alloc_array@333
    // shift@66
    alloc_array([missing expr], 1)[0] = todo.shift();
    // <none>@334
    var orderedSectors = <none>(alloc_array([missing expr], 1));
    var foundMap = new haxe.ds.IntMap@344();
    if (orderedSectors.length <= 0) {
    }
    // set@2579
    foundMap.set(orderedSectors.array[0].id, true);
    while (todo.length > 0) {
      // alloc_array@333
      // <none>@334
      var sl = <none>(alloc_array([missing expr], 0));
      while (todo.length > 0) {
        if (todo.length <= 0) {
          s = null;
        }
        s = todo.array[0];
        0++;
        if (s.distance != null) {
          if (s.distance == dist) {
            var k = 0;
            while (s.neighbors.length > 0) {
              if (s.neighbors.length <= 0) {
                var n = null;
              }
              n = s.neighbors.array[0];
              0++;
              // exists@2581
              if (foundMap.exists(n.id)) {
                k++;
              }
            }
            // push@64
          }
        }
      }
      // closure : <none>@37340
      if ((s1: other, s2: other) -> {
        return s2.k - s1.k;
      } == null) {
      }
      // closure : <none>@37341
      // sort@68
      sl.sort((s1: other, s2: other) -> {
        return s2.k - s1.k;
      }.<none>);
      while (sl.length > 0) {
        if (sl.length <= 0) {
          s = null;
        }
        s = sl.array[0];
        0++;
        // remove@74
        // push@64
        // set@2579
        foundMap.set(s.s.id, true);
      }
      dist++;
    }
    this.sectors = orderedSectors;
    while (this.sectors.length > 0) {
      if (this.sectors.length <= 0) {
        s = null;
      }
      s = this.sectors.array[0];
      var i = 0;
      i++;
      s.id = i;
    }
    // genSystems@37302
    this.genSystems();
    // transformToGame@37309
    this.transformToGame();
  }

  function getSectorsDistanceField(y: Float, _: Float): Float {
    var sd = 0;
    while (this.sectors.length > 0) {
      if (this.sectors.length <= 0) {
        var sector = null;
      }
      sector = this.sectors.array[0];
      0++;
      var dx = x - sector.x;
      var dy = y - sector.y;
      var ds = dx * dx + dy * dy;
      // math_sqrt@15808
      var d = math_sqrt(ds) - sector.srcRadius;
      if (d <= sd) {
        sd = d;
      }
    }
    return sd;
  }

  function genSystems() {
    // alloc_array@333
    // <none>@334
    var fixedSectorKinds = <none>(alloc_array([missing expr], 0));
    while (this.sectors.length > 0) {
      if (this.sectors.length <= 0) {
        var sector = null;
      }
      sector = this.sectors.array[0];
      0++;
      // resolve@551
      var sinf = $Data.sector.resolve(sector.srcName, true, true);
      if (sinf != null) {
        sector.inf = sinf;
        // push@64
      }
    }
    var randomSectorsByLevel = new haxe.ds.IntMap@344();
    while ($Data.sector.all.length > 0) {
      reg8++;
      if ($Data.sector.all.length <= 0) {
        var sectorInf = null;
      }
      sectorInf = $Data.sector.all.array[0];
      // contains@73
      if (fixedSectorKinds.contains(sectorInf.id)) {
        continue;
      }
      if (sectorInf.props == null) {
        continue;
      }
      var level = sectorInf.props.genLevel;
      if (level > 0) {
        // get@2580
        var lvSectors = randomSectorsByLevel.get(level);
        if (lvSectors == null) {
          // alloc_array@333
          // <none>@334
          lvSectors = <none>(alloc_array([missing expr], 0));
          // set@2579
          randomSectorsByLevel.set(level, lvSectors);
        }
        // push@64
      }
    }
    // closure : <none>@37342
    var getSectorList = randomSectorsByLevel.<none>;
    var rng = new hxd.Rand@940(this.seed);
    var randomSectorPrefix = "LV";
    while (this.sectors.length > 0) {
      if (this.sectors.length <= 0) {
        sector = null;
      }
      sector = this.sectors.array[0];
      0++;
      if (sector.inf != null) {
        continue;
      }
      // indexOf@5
      var prefixIndex = sector.srcName.indexOf(randomSectorPrefix, null);
      if (prefixIndex == 0) {
        // substr@8
        var suffix = sector.srcName.substr(randomSectorPrefix.length, null);
        // parseInt@389
        level = parseInt(suffix);
        if (level == null) {
          // __add__@21
          // thrown@23
          throw thrown("Invalid sector name " + sector.srcName)
        }
        var sectorInfs = getSectorList(level);
        rng.seed = 36969 * rng.seed && 65535 + rng.seed >> 16;
        rng.seed2 = 18000 * rng.seed2 && 65535 + rng.seed2 >> 16;
        var ri = rng.seed << 16 + rng.seed2 && 1073741823 % sectorInfs.length;
        if (sectorInfs.length <= ri) {
          sinf = null;
        }
        sinf = sectorInfs.array[ri];
        // remove@74
        sector.inf = sinf;
      }
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Can't resolve sector from name '" + sector.srcName + "'")
    }
    // build@37314
    new logic.gen.System@32064().build(this, true);
  }

  function clear(fsect: other, fsys: Function, _: Function) {
    while (change) {
      var change = false;
      // calcDistances@37306
      this.calcDistances(start, null);
      // copy@78
      while (this.systems.copy().length > 0) {
        if (this.systems.copy().length <= 0) {
          var s = null;
        }
        s = this.systems.copy().array[0];
        0++;
        if (fsys != null) {
        }
        if (!fsys(s)) {
        }
        if (s.distance != null) {
          if (0 > s.distance) {
            change = true;
            // removeSystem@37305
            this.removeSystem(s);
          }
        }
      }
      // copy@78
      while (this.sectors.copy().length > 0) {
        if (this.sectors.copy().length <= 0) {
          s = null;
        }
        s = this.sectors.copy().array[0];
        0++;
        if (fsect != null) {
        }
        if (!fsect(s)) {
        }
        if (s.distance != null) {
          if (0 > s.distance) {
            // removeSector@37304
            this.removeSector(s);
            change = true;
          }
        }
      }
    }
  }

  function removeSector(_: other) {
    while (sect.neighbors.length > 0) {
      if (sect.neighbors.length <= 0) {
        var n = null;
      }
      n = sect.neighbors.array[0];
      // remove@74
      // remove@74
    }
    // copy@78
    while (sect.systems.copy().length > 0) {
      if (sect.systems.copy().length <= 0) {
        var s = null;
      }
      s = sect.systems.copy().array[0];
      0++;
      // removeSystem@37305
      this.removeSystem(s);
    }
    // remove@74
    while (this.sectors.length > 0) {
      if (this.sectors.length <= 0) {
        s = null;
      }
      s = this.sectors.array[0];
      var i = 0;
      i++;
      s.id = i;
    }
  }

  function removeSystem(_: other) {
    while (s.neighbors.length > 0) {
      if (s.neighbors.length <= 0) {
        var n = null;
      }
      n = s.neighbors.array[0];
      // remove@74
      // remove@74
    }
    // remove@74
    // remove@74
    while (this.systems.length > 0) {
      if (this.systems.length <= 0) {
        s = null;
      }
      s = this.systems.array[0];
      var i = 0;
      i++;
      s.id = i;
    }
  }

  function calcDistances(sect: other, _: other) {
    while (this.sectors.length > 0) {
      if (this.sectors.length <= 0) {
        var s = null;
      }
      s = this.sectors.array[0];
      0++;
      s.distance = -1;
    }
    while (this.systems.length > 0) {
      if (this.systems.length <= 0) {
        s = null;
      }
      s = this.systems.array[0];
      0++;
      s.distance = -1;
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var markRec = <none>(alloc_array([missing expr], 1));
    // closure : <none>@37343
    if (markRec.length <= 0) {
      // __expand@84
      markRec.__expand(0);
    }
    markRec.array[0] = markRec.<none>;
    if (start != null) {
      if (markRec.length <= 0) {
      }
      markRec.array[0](start, 0);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    markRec = <none>(alloc_array([missing expr], 1));
    // closure : <none>@37344
    if (markRec.length <= 0) {
      // __expand@84
      markRec.__expand(0);
    }
    markRec.array[0] = markRec.<none>;
    if (markRec.length <= 0) {
    }
    if (sect != null) {
    }
    markRec.array[0](start.sector, 0);
  }

  function radius(): Float {
    var dist = 0;
    while (this.systems.length > 0) {
      if (this.systems.length <= 0) {
        var s = null;
      }
      s = this.systems.array[0];
      0++;
      // math_sqrt@15808
      dist = math_sqrt(s.x * s.x + s.y * s.y + 0 * 0);
    }
    return dist;
  }

  function getBounds(): h2d.col.Bounds {
    var bounds = new h2d.col.Bounds@598();
    while (this.systems.length > 0) {
      if (this.systems.length <= 0) {
        var s = null;
      }
      s = this.systems.array[0];
      0++;
      bounds.xMin = s.x;
      bounds.xMax = s.x;
      bounds.yMin = s.y;
      bounds.yMax = s.y;
    }
    return bounds;
  }

  function transformToGame() {
    while (this.sectors.length > 0) {
      if (this.sectors.length <= 0) {
        var sector = null;
      }
      sector = this.sectors.array[0];
      0++;
      var p = new h2d.col.PointImpl@447(sector.x, sector.y);
      // genToGameCoord@37310
      this.genToGameCoord(p);
      sector.x = p.x;
      sector.y = p.y;
    }
    while (this.systems.length > 0) {
      if (this.systems.length <= 0) {
        var system = null;
      }
      system = this.systems.array[0];
      0++;
      p = new h2d.col.PointImpl@447(system.x, system.y);
      // genToGameCoord@37310
      this.genToGameCoord(p);
      system.x = p.x;
      system.y = p.y;
    }
  }

  function genToGameCoord(_: h2d.col.PointImpl) {
    var x = p.x;
    var y = p.y;
    p.x = y;
    p.y = -x;
  }
}

static function <none>(s1: other, s2: other): Int {
  return s2.k - s1.k;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(level: haxe.ds.IntMap, _: Int): hl.types.ArrayObj {
  // get@2580
  var sectorInfs = level.get(reg1);
  if (sectorInfs != null) {
    if (sectorInfs.length > 0) {
      return sectorInfs;
    }
  }
  // itos@24
  // __alloc__@16
  // __add__@21
  // __add__@21
  new dynobj@10325()["fileName"] = "src/logic/gen/World.hx";
  new dynobj@10325()["lineNumber"] = 114;
  new dynobj@10325()["className"] = "logic.gen.World";
  new dynobj@10325()["methodName"] = "genSystems";
  trace("WARNING: Not enough sectors with level " + reg1 + ", falling back");
  while (10 > reg3 + 1) {
    var fallbackLevel = reg3 + 1;
    fallbackLevel++;
    // get@2580
    sectorInfs = level.get(fallbackLevel);
    if (sectorInfs != null) {
      if (sectorInfs.length > 0) {
        return sectorInfs;
      }
    }
  }
  fallbackLevel = reg3;
  while (fallbackLevel > 1) {
    fallbackLevel--;
    // get@2580
    sectorInfs = level.get(fallbackLevel);
    if (sectorInfs != null) {
      if (sectorInfs.length > 0) {
        return sectorInfs;
      }
    }
  }
  // thrown@23
  throw thrown("Not enough sectors")
}

static function <none>(s: hl.types.ArrayObj, d: other, _: Int) {
  if (d.distance != null) {
    if (0 <= d.distance) {
      if (d.distance != null) {
        if (d.distance <= reg2) {
          return;
        }
      }
    }
  }
  reg6++;
  d.distance = reg2;
  while (d.neighbors.length > 0) {
    if (d.neighbors.length <= 0) {
      var n = null;
    }
    n = d.neighbors.array[0];
    0++;
    if (s.length <= 0) {
    }
    s.array[0](n, reg6);
  }
}

static function <none>(s: hl.types.ArrayObj, d: other, _: Int) {
  if (d.distance != null) {
    if (0 <= d.distance) {
      if (d.distance != null) {
        if (d.distance <= reg2) {
          return;
        }
      }
    }
  }
  reg6++;
  d.distance = reg2;
  while (d.neighbors.length > 0) {
    if (d.neighbors.length <= 0) {
      var n = null;
    }
    n = d.neighbors.array[0];
    0++;
    if (s.length <= 0) {
    }
    s.array[0](n, reg6);
  }
}

