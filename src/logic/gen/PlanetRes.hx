// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.gen.PlanetRes {
  var resources: hl.types.ArrayObj;
  var instances: hl.types.ArrayObj;
  var summary: haxe.ds.Int64Map;
  var rand: hxd.Rand;
  var planet: ent.Planet;
  var planetPrefab: prefab.planet.Planet;
  var planetHeight: prefab.planet.PlanetHeightManager;
  var planetSize: Float;
  var pois: hl.types.ArrayObj;
  var partitions: hl.types.ArrayObj;
  var partition: lib.LatLonPartition;
  var exclusionZones: hl.types.ArrayObj;
  var skipCounts: haxe.ds.StringMap;
  var allowFactor: Float;
  var errors: haxe.ds.StringMap;
  var currentID: <none>;
  var poi: other;
  var poiIndex: other;
  var generatedResources: haxe.ds.StringMap;
  var asteroidIndex: other;

  static function __constructor__(planet: logic.gen.PlanetRes, _: ent.Planet) {
    this.poiIndex = null;
    this.allowFactor = 1;
    this.skipCounts = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.exclusionZones = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.partitions = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.instances = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.resources = <none>(alloc_array([missing expr], 0));
    this.planet = planet;
  }

  static function removeSkippedResources(src: hl.types.ArrayObj, skipCounts: haxe.ds.StringMap, maxWrecks: other): hl.types.ArrayObj {
    // copy@539
    skipCounts = skipCounts.copy();
    // alloc_bytes@14396
    // allocI32@53
    var toRemove = allocI32(alloc_bytes(0), 0);
    while (src.length > 0) {
      if (src.length <= 0) {
        var res = null;
      }
      res = src.array[0];
      var i = 0;
      i++;
      // get@532
      var sc = skipCounts.get(res.kind);
      if (sc != null) {
        if (sc != null) {
          if (sc > 0) {
            sc--;
            // set@533
            skipCounts.set(res.kind, sc);
            // push@302
          }
        }
      }
    }
    if (maxWrecks != null) {
      var rem = maxWrecks;
      while (reg8.length > 0) {
        if (reg8.length <= 0) {
          res = null;
        }
        res = reg8.array[0];
        i = 0;
        i++;
        if (res.kind == "ShipWreck_Core") {
          if (rem > 0) {
            rem--;
          }
          // push@302
        }
      }
    }
    // removeResourcesAtIndices@11217
    return removeResourcesAtIndices(reg8, toRemove);
  }

  static function randomPointOnSphericalCircle(rand: hxd.Rand, lat: Float, lon: Float, dist: Float): other {
    rand.seed = 36969 * rand.seed && 65535 + rand.seed >> 16;
    rand.seed2 = 18000 * rand.seed2 && 65535 + rand.seed2 >> 16;
    var azimut = rand.seed << 16 + rand.seed2 && 1073741823 % 10007 / 10007 * 3.141592653589793 * 2;
    // math_cos@16700
    var cosTheta = math_cos(lat);
    // math_sin@16701
    var sinTheta = math_sin(lat);
    // math_cos@16700
    var cosDelta = math_cos(dist);
    // math_sin@16701
    var sinDelta = math_sin(dist);
    // math_cos@16700
    var cosNewTheta = cosTheta * cosDelta + sinTheta * sinDelta * math_cos(azimut);
    cosNewTheta = -1;
    cosNewTheta = 1;
    // math_acos@16705
    var newLat = math_acos(cosNewTheta);
    // math_sin@16701
    var y = math_sin(azimut) * sinDelta * sinTheta;
    var x = cosDelta - cosTheta * cosNewTheta;
    // math_atan2@16707
    var newLon = lon + math_atan2(y, x);
    newLon = newLon + 3.141592653589793 % 6.283185307179586 - 3.141592653589793;
    return {lat: newLat, lon: newLon};
  }

  static function getPlanetResourcesGroups(inf: other, systemFlags: other, info: hl.types.ArrayObj): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var out = <none>(alloc_array([missing expr], 0));
    while (inf.resources.length > 0) {
      reg9++;
      if (inf.resources.length <= 0) {
        var g = null;
      }
      g = inf.resources.array[0];
      // resolve@551
      var gr = $Data.resGen.resolve(g.group, true, null);
      if (gr == null) {
        continue;
      }
      while (gr.resources.length > 0) {
        reg10++;
        if (gr.resources.length <= 0) {
          var r = null;
        }
        r = gr.resources.array[0];
        if (g.resource != null) {
          if (g.resource != r.res) {
            continue;
          }
        }
        if (r.props.flags && 1 << 6 != 0) {
          if (inf.props.flags && 1 << 3 == 0) {
            continue;
          }
        }
        if (r.props.flags && 1 << 5 != 0) {
          if (inf.props.flags && 1 << 3 != 0) {
            continue;
          }
        }
        if (r.density != null) {
          if (r.density == 0) {
            continue;
          }
        }
        if (systemFlags != null) {
          if (systemFlags && 1 << 1 != 0) {
          }
        }
        if (null) {
          var found = false;
          // get_res@1239
          // getBaseResourcesGroup@22893
          var resources = getBaseResourcesGroup(get_res(r), null);
          while (resources.length > 0) {
            if (resources.length <= 0) {
              var rr = null;
            }
            rr = resources.array[0];
            0++;
            // get@532
            var rrinf = $Data.resource.byId.get(rr);
            if (rrinf.type != 3) {
            }
            if (rrinf.type == 6) {
              found = true;
              break;
            }
          }
          if (found) {
            continue;
          }
        }
        if (info != null) {
          if (g.poiIndex != null) {
          }
          // push@64
        }
        // get_res@1239
        // push@64
      }
    }
    return out;
  }

  static function makeSummary(resources: hl.types.ArrayObj, planet: ent.Planet): haxe.ds.Int64Map {
    var summary = new haxe.ds.Int64Map@156();
    while (resources.length > 0) {
      if (resources.length <= 0) {
        var res = null;
      }
      res = resources.array[0];
      0++;
      // getMainResource@22209
      var kind = getMainResource(res.kind);
      // get@532
      var rinf = $Data.resource.byId.get(kind);
      if (rinf.props != null) {
      }
      if (null != null) {
        if (null && 1 << 3 != 0) {
        }
      }
      if (null) {
        continue;
      }
      // toInt@812
      var guid = toInt(rinf.guid);
      // get@595
      if (summary.get(guid) != null) {
        var data = summary.get(guid);
      }
      data = 0;
      var count = data && 65535;
      count++;
      if (0 <= count) {
      }
      if (count > 65535) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Resource summary invalid count " + count);
        if (null != null) {
        }
        if (null != null) {
        }
        // toString@14286
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 102;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace(toString(callStack()));
        shiro.online.$Log.maxErrorCount = 10;
        if (null == null) {
        }
        // fillExtra@14389
        fillExtra(new dynobj@10325());
        // aggregate@14390
        aggregate("stats.errors.sum", 1);
        // logError@14303
        logError("spacecraft", getVersion(), "Resource summary invalid count " + count, false, new dynobj@10325(), null, null);
      }
      data = data && -65536 || reg22;
      // getSunLightAtPosition@7227
      data = data || 65536;
      data = data || 131072;
      if (res.poi != null) {
        if (0 <= res.poi) {
        }
        if (8 <= res.poi) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 101;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace("[ERROR] " + "Resource summary invalid POI index " + res.poi);
          if (null != null) {
          }
          if (null != null) {
          }
          // toString@14286
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 102;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace(toString(callStack()));
          shiro.online.$Log.maxErrorCount = 10;
          if (null == null) {
          }
          // fillExtra@14389
          fillExtra(new dynobj@10325());
          // aggregate@14390
          aggregate("stats.errors.sum", 1);
          // logError@14303
          logError("spacecraft", getVersion(), "Resource summary invalid POI index " + res.poi, false, new dynobj@10325(), null, null);
        }
        data = data || 1 << 24 + reg26;
      }
      data = reg26 || 8388608;
      // set@594
      summary.set(guid, data);
    }
    return summary;
  }

  static function removeResourcesAtIndices(src: hl.types.ArrayObj, toRemove: hl.types.ArrayBytes_Int): hl.types.ArrayObj {
    if (toRemove.length == 0) {
      return src;
    }
    // copy@316
    toRemove = toRemove.copy();
    while (src.length > 0) {
      if (src.length <= 0) {
        var res = null;
      }
      res = src.array[0];
      var i = 0;
      i++;
      if (res.parentResIdx != null) {
        // contains@312
        if (toRemove.contains(res.parentResIdx)) {
          // push@302
        }
      }
    }
    // alloc_bytes@14396
    // allocI32@53
    var offsets = allocI32(alloc_bytes(0), 0);
    // resize@321
    offsets.resize(reg6.length);
    // alloc_array@333
    // <none>@334
    var fr = <none>(alloc_array([missing expr], 0));
    var remCount = 0;
    while (reg6.length > 0) {
      if (reg6.length <= 0) {
        res = null;
      }
      res = reg6.array[0];
      i = 0;
      i++;
      // contains@312
      if (toRemove.contains(i)) {
        remCount++;
      }
      // push@64
      if (offsets.length <= i) {
        // __expand@332
        offsets.__expand(i);
      }
      offsets.bytes[i << 2] = remCount;
    }
    while (fr.length > 0) {
      if (fr.length <= 0) {
        res = null;
      }
      res = fr.array[0];
      0++;
      if (res.parentResIdx != null) {
        if (offsets.length <= res.parentResIdx) {
        }
        var pi = res.parentResIdx - offsets.bytes[0 << 2];
        if (0 > pi) {
          // thrown@23
          throw thrown("Bug?")
        }
        res.parentResIdx = pi;
      }
    }
    return fr;
  }

  function get_asteroid(): ent.Asteroid {
    // check@14
    if (ent.$Asteroid.check(this.planet)) {
    }
    return null;
  }

  function get_isAsteroid(): Bool {
    // get_asteroid@11177
    if (this.get_asteroid() != null) {
    }
    return false;
  }

  function getResSize(_: other): Float {
    if (rinf.generation.size != null) {
    }
    // get_isAsteroid@11178
    if (this.get_isAsteroid()) {
    }
    if (rinf.visuals.scale != null) {
    }
    return $Const.ResGenSlotSize * 1 * 1;
  }

  function getZLatLon(lon: Float, _: Float): Float {
    // getHeightAt@7719
    return this.planetHeight.getHeightAt(lon, lat, true);
  }

  function loadExisting() {
    var timeBefore = sys_time();
    // setPartition@11184
    this.setPartition(null);
    // closure : <none>@37264
    if (this.planet.res.resources != null) {
      while (this.planet.res.resources.count > 0) {
        reg11++;
        if (new st.PlanetResourceProxy@15393(this.planet.res, 0).s.x == 0) {
          continue;
        }
        this.<none>(new st.PlanetResourceProxy@15393(this.planet.res, 0));
      }
    }
    if (this.planet.res.resources != null) {
    }
    if (null != null) {
    }
    if (this.planet.res.instances != null) {
    }
    var newSeed = this.planet.__uid + 0 + null * 31;
    this.rand = new hxd.Rand@940(reg9);
    // get_isAsteroid@11178
    if (!this.get_isAsteroid()) {
      // initPrefab@11187
      this.initPrefab();
      this.planetHeight = new prefab.planet.PlanetHeightManager@944(this.planetPrefab);
    }
    var timeSpent = sys_time() - timeBefore;
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    new dynobj@10325()["fileName"] = "src/logic/gen/PlanetRes.hx";
    new dynobj@10325()["lineNumber"] = 85;
    new dynobj@10325()["className"] = "logic.gen.PlanetRes";
    new dynobj@10325()["methodName"] = "loadExisting";
    trace("Took " + __alloc__(ftos(timeSpent, newSeed), newSeed) + " s to loadExisting");
  }

  function addExclusionZones(_: hl.types.ArrayObj) {
    while (zones.length > 0) {
      if (zones.length <= 0) {
      }
      0++;
      // push@64
    }
  }

  function addSkipCount(count: <none>, _: Int) {
    // get@532
    // set@533
    this.skipCounts.set(rk, this.skipCounts.get(rk) + count);
  }

  function setPartition(_: other) {
    i = if (i == null) {
      -1;
    } else {
      i;
    };
    if (i != -1) {
      // get_isAsteroid@11178
    }
    if (!this.get_isAsteroid()) {
      this.partition = new lib.LatLonPartition@947(8);
      // getSize@7218
      this.planetSize = this.planet.getSize();
      return;
    }
    if (this.partitions.length <= i) {
    }
    if (this.partitions.array[i] == null) {
      if (this.partitions.length <= i) {
        // __expand@84
        this.partitions.__expand(i);
      }
      this.partitions.array[i] = new lib.LatLonPartition@947(8);
    }
    if (this.partitions.length <= i) {
    }
    this.partition = this.partitions.array[i];
    // getAsteroidSize@11185
    this.planetSize = this.getAsteroidSize(i);
  }

  function getAsteroidSize(_: Int): Float {
    // get_asteroid@11177
    if (this.get_asteroid().genData == null) {
      // generate@22571
      this.get_asteroid().generate();
    }
    var a = if (this.get_asteroid().genData.objects.length <= idx) {
      null;
    } else {
      this.get_asteroid().genData.objects.array[idx];
    };
    return 0.1 * a.scale * $Const.NANOPARSEC_TO_DISTANCE;
  }

  function getAsteroidOrbitPos(lon: Float, i: Float, _: Int): h3d.VectorImpl {
    // math_sin@16701
    // math_cos@16700
    // math_sin@16701
    // math_sin@16701
    // math_cos@16700
    // math_sqrt@15808
    var dir.x = math_sin(lat) * math_cos(lon) * 1 / math_sqrt(0);
    var dir.y = math_sin(lat) * math_sin(lon) * 1 / math_sqrt(0);
    var dir.z = math_cos(lat) * 1 / math_sqrt(0);
    // get_asteroid@11177
    if (this.get_asteroid().genData == null) {
      // generate@22571
      this.get_asteroid().generate();
    }
    var a = if (this.get_asteroid().genData.objects.length <= i) {
      null;
    } else {
      this.get_asteroid().genData.objects.array[i];
    };
    // get_asteroid@11177
    // getAsteroidSize@11185
    return new h3d.VectorImpl@664(this.get_asteroid().x + a.pos.x + dir.x * this.getAsteroidSize(i), this.get_asteroid().y + a.pos.y + dir.y * this.getAsteroidSize(i), this.get_asteroid().z + a.pos.z + dir.z * this.getAsteroidSize(i));
  }

  function initPrefab() {
    if (null == null) {
    } else {
      // closure : <none>@37265
    }
    // find@4788
    this.planetPrefab = find(this.planet.data().reloadedVersion(), prefab.planet.$Planet, null.<none>, null, null);
    // alloc_array@333
    // <none>@334
    this.pois = <none>(alloc_array([missing expr], 0));
    while (this.planetPrefab.stamps.length > 0) {
      if (this.planetPrefab.stamps.length <= 0) {
        var p = null;
      }
      p = this.planetPrefab.stamps.array[0];
      0++;
      // angleFromDistance@25860
      // push@64
    }
  }

  function cancelResources(_: Int) {
    if (this.resources.length <= startPos) {
      return;
    }
    while (this.resources.length > startPos) {
      // pop@63
      var r = this.resources.pop();
      // remove@11206
      // get@532
      // set@533
      this.generatedResources.set(r.kind, this.generatedResources.get(r.kind) - 1);
    }
  }

  function countResources(_: Int): Int {
    if (this.resources.length <= startPos) {
      return 0;
    }
    var count = 0;
    while (this.resources.length > startPos) {
      var i = startPos;
      i++;
      if (this.resources.length <= i) {
        var r = null;
      }
      r = this.resources.array[i];
      // get@532
      var inf = $Data.resource.byId.get(r.kind);
      if (inf.type != 11) {
      }
      if (inf.type == 12) {
        continue;
      }
      count++;
    }
    return count;
  }

  function error(_: <none>) {
    // __add__@21
    // __add__@21
    // __add__@21
    var key = name + "(" + this.currentID + ")";
    // get@532
    var v = this.errors.get(key);
    if (v == null) {
      v = {count: 0};
      // set@533
      this.errors.set(key, v);
    }
    v.count++;
    v.count = v.count;
  }

  function run(_: other) {
    var timeBefore = sys_time();
    var seed = if (opt != null) {
      opt.seed;
    } else {
      if (this.planet.inf.props.resourcesPlacementSeed != null) {
      }
      this.planet.__uid;
    };
    // itos@24
    // __alloc__@16
    // __add__@21
    // log@11199
    reg2.log("New gen with seed: " + seed);
    this.rand = new hxd.Rand@940(seed);
    if (this.partition == null) {
      // setPartition@11184
      reg2.setPartition(null);
    }
    while (this.exclusionZones.length > 0) {
      if (this.exclusionZones.length <= 0) {
        var ez = null;
      }
      ez = this.exclusionZones.array[0];
      0++;
      // add@11205
      add(this.partition, ez.lat, ez.lon, ez.r, null);
    }
    this.generatedResources = new haxe.ds.StringMap@137();
    // get_isAsteroid@11178
    if (!reg2.get_isAsteroid()) {
      // initPrefab@11187
      reg2.initPrefab();
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = true;
      // <none>@334
      var loading = <none>(alloc_array([missing expr], 1));
      // closure capture
      <construct0>().0 = loading;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@37266
      var loadHeight = (_: other) -> {
        reg0.1.planetHeight = new prefab.planet.PlanetHeightManager@944(reg0.1.planetPrefab);
        if (reg0.0.length <= 0) {
          // __expand@84
          reg0.0.__expand(0);
        }
        reg0.0.array[0] = false;
      };
      if (get_current() == get_main()) {
        loadHeight();
      } else {
        // run@2844
      }
      while (loading.array[0]) {
        if (loading.length <= 0) {
        }
        // sys_sleep@486
        sys_sleep(0.01);
      }
    }
    // alloc_array@333
    // <none>@334
    var placements = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var resGroups = <none>(alloc_array([missing expr], 0));
    if (opt != null) {
      while (opt.resGens.length > 0) {
        if (opt.resGens.length <= 0) {
          var rgen = null;
        }
        rgen = opt.resGens.array[0];
        0++;
        while (rgen.resources.length > 0) {
          reg20++;
          if (rgen.resources.length <= 0) {
            var r = null;
          }
          r = rgen.resources.array[0];
          // get_res@1239
          // push@64
          // push@64
        }
      }
    } else {
      // get_system@5483
      // getPlanetResourcesGroups@11219
      resGroups = getPlanetResourcesGroups(this.planet.inf, this.planet.get_system().inf.props.flags, placements);
    }
    while (resGroups.length > 0) {
      if (resGroups.length <= 0) {
        var ginf = null;
      }
      ginf = resGroups.array[0];
      var i = 0;
      i++;
      var startPos = this.resources.length;
      if (placements.length <= i) {
      }
      var rinf = placements.array[i].gen;
      if (placements.length <= i) {
      }
      this.poiIndex = placements.array[i].poi;
      // getDensityCount@8066
      var resCount = this.planet.res.getDensityCount(rinf, this.poiIndex);
      var nothingDone = 0;
      if (rinf.props.flags && 1 << 0 != 0) {
        var flatCount = true;
      }
      flatCount = false;
      var emptyGroups = 0;
      var groupCount = 0;
      if (this.poiIndex == null) {
      }
      if (this.pois.length <= this.poiIndex) {
      }
      this.poi = this.pois.array[this.poiIndex];
      this.errors = new haxe.ds.StringMap@137();
      this.currentID = ginf.id;
      while (true) {
        if (flatCount) {
          if (resCount <= groupCount) {
            break;
          }
        }
        // countResources@11189
        if (resCount <= reg2.countResources(startPos)) {
          break;
        }
        // get_isAsteroid@11178
        if (reg2.get_isAsteroid()) {
          // get_asteroid@11177
          if (reg2.get_asteroid().genData == null) {
            // generate@22571
            reg2.get_asteroid().generate();
          }
          this.rand.seed = 36969 * this.rand.seed && 65535 + this.rand.seed >> 16;
          this.rand.seed2 = 18000 * this.rand.seed2 && 65535 + this.rand.seed2 >> 16;
          i = this.rand.seed << 16 + this.rand.seed2 && 1073741823 % reg2.get_asteroid().genData.objects.length;
          // setPartition@11184
          reg2.setPartition(i);
          this.asteroidIndex = reg61;
        }
        var curPos = this.resources.length;
        // generateGroups@11192
        if (!reg2.generateGroups(rinf)) {
          // cancelResources@11188
          reg2.cancelResources(curPos);
          reg66++;
          if (10000 <= nothingDone) {
            // alloc_array@333
            // <none>@334
            var errors = <none>(alloc_array([missing expr], 0));
            if (this.errors == null) {
            }
            if (this.errors. == null) {
              this.errors. = this.errors;
            }
            while (reg70.keys().hasNext()) {
              var k = reg70.keys().next();
              var v = this.errors.get(k);
              // push@64
            }
            // closure : <none>@37267
            if ((e1: other, e2: other) -> {
              return e2.count - e1.count;
            } == null) {
            }
            // closure : <none>@17591
            // sort@68
            errors.sort((e1: other, e2: other) -> {
              return e2.count - e1.count;
            }.<none>);
            var error = true;
            if (error) {
              // string@388
              // get_system@5483
              // getName@5534
              // string@388
              // __add__@21
              new dynobj@10325()["fileName"] = "src/lib/Error.hx";
              new dynobj@10325()["lineNumber"] = 101;
              new dynobj@10325()["className"] = "lib.Error";
              new dynobj@10325()["methodName"] = "logError";
              trace("[ERROR] " + "Generation Aborted");
              if (null != null) {
              }
              if (null != null) {
              }
              // toString@14286
              new dynobj@10325()["fileName"] = "src/lib/Error.hx";
              new dynobj@10325()["lineNumber"] = 102;
              new dynobj@10325()["className"] = "lib.Error";
              new dynobj@10325()["methodName"] = "logError";
              trace(toString(callStack()));
              shiro.online.$Log.maxErrorCount = 10;
              if (reg23 == null) {
              }
              // fillExtra@14389
              fillExtra(new dynobj@10325());
              // aggregate@14390
              aggregate("stats.errors.sum", 1);
              // logError@14303
              logError("spacecraft", getVersion(), "Generation Aborted", false, new dynobj@10325(), null, null);
            }
            // __add__@21
            // __add__@21
            // string@388
            // __add__@21
            // __add__@21
            // string@388
            // __add__@21
            // println@454
            println("**** GENERATION ABORTED FOR " + this.planet.<field86>() + " " + string(rinf) + " " + string(errors));
            break;
          }
        }
        groupCount++;
        if (this.resources.length == curPos) {
          reg66++;
          if (emptyGroups > 1000) {
            if (rinf.res == null) {
            }
            // __add__@21
            // __add__@21
            new dynobj@10325()["fileName"] = "src/lib/Error.hx";
            new dynobj@10325()["lineNumber"] = 101;
            new dynobj@10325()["className"] = "lib.Error";
            new dynobj@10325()["methodName"] = "logError";
            trace("[ERROR] " + "Too many empty groups " + rinf.res);
            if (null != null) {
            }
            if (null != null) {
            }
            // toString@14286
            new dynobj@10325()["fileName"] = "src/lib/Error.hx";
            new dynobj@10325()["lineNumber"] = 102;
            new dynobj@10325()["className"] = "lib.Error";
            new dynobj@10325()["methodName"] = "logError";
            trace(toString(callStack()));
            shiro.online.$Log.maxErrorCount = 10;
            if (null == null) {
            }
            // fillExtra@14389
            fillExtra(new dynobj@10325());
            // aggregate@14390
            aggregate("stats.errors.sum", 1);
            // logError@14303
            logError("spacecraft", getVersion(), "Too many empty groups " + rinf.res, false, new dynobj@10325(), null, null);
            break;
          }
        }
        emptyGroups = 0;
        nothingDone = 0;
      }
      if ($Main.PREFS.debugResources) {
        if (rinf.res == null) {
        }
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // log@11199
        reg2.log("- Resource group ended: " + rinf.res + " = tot:" + this.resources.length - startPos);
      }
    }
    if (opt != null) {
    }
    if (null != null) {
    }
    if (true) {
      if (this.planet.instances != null) {
        if (this.planet.instances == null) {
        }
        while (this.planet.instances.array.length > 0) {
          reg19++;
          if (this.planet.instances.array.length <= 0) {
            i = 0;
          }
          i = this.planet.instances.array.bytes[0 << 3];
          // get@809
          // generateInstance@11198
          reg2.generateInstance(get(i));
        }
      }
    }
    if (opt == null) {
    }
    // removeSkippedResources@11216
    this.resources = removeSkippedResources(this.resources, this.skipCounts, null);
    while (this.resources.length > 0) {
      if (this.resources.length <= 0) {
        var res = null;
      }
      res = this.resources.array[0];
      0++;
      if (res.parentResIdx != null) {
        if (this.resources.length <= res.parentResIdx) {
          var parent = null;
        }
        parent = this.resources.array[res.parentResIdx];
        parent.childCount++;
        parent.childCount = parent.childCount;
      }
    }
    // makeSummary@11218
    this.summary = makeSummary(this.resources, this.planet);
    // get_isAsteroid@11178
    if (reg2.get_isAsteroid()) {
      // get_asteroid@11177
      reg2.get_asteroid().genData = null;
    }
    var timeSpent = sys_time() - timeBefore;
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    new dynobj@10325()["fileName"] = "src/logic/gen/PlanetRes.hx";
    new dynobj@10325()["lineNumber"] = 322;
    new dynobj@10325()["className"] = "logic.gen.PlanetRes";
    new dynobj@10325()["methodName"] = "run";
    trace("Spent " + __alloc__(ftos(timeSpent, 0), 0) + " s to run resgen");
  }

  function generateGroups(_: other): Bool {
    // get_isAsteroid@11178
    if (this.get_isAsteroid()) {
      this.rand.seed = 36969 * this.rand.seed && 65535 + this.rand.seed >> 16;
      this.rand.seed2 = 18000 * this.rand.seed2 && 65535 + this.rand.seed2 >> 16;
      // math_acos@16705
      var lat = math_acos(this.rand.seed << 16 + this.rand.seed2 % 10007 / 10007);
      this.rand.seed = 36969 * this.rand.seed && 65535 + this.rand.seed >> 16;
      this.rand.seed2 = 18000 * this.rand.seed2 && 65535 + this.rand.seed2 >> 16;
      var lon = this.rand.seed << 16 + this.rand.seed2 % 10007 / 10007 * 3.141592653589793;
    } else {
      if (this.poi == null) {
        while ([no condition]) {
          this.rand.seed = 36969 * this.rand.seed && 65535 + this.rand.seed >> 16;
          this.rand.seed2 = 18000 * this.rand.seed2 && 65535 + this.rand.seed2 >> 16;
          // math_acos@16705
          lat = math_acos(this.rand.seed << 16 + this.rand.seed2 % 10007 / 10007);
          this.rand.seed = 36969 * this.rand.seed && 65535 + this.rand.seed >> 16;
          this.rand.seed2 = 18000 * this.rand.seed2 && 65535 + this.rand.seed2 >> 16;
          lon = this.rand.seed << 16 + this.rand.seed2 % 10007 / 10007 * 3.141592653589793;
          // getStampResAt@7720
        }
      } else {
        while ([no condition]) {
          this.rand.seed = 36969 * this.rand.seed && 65535 + this.rand.seed >> 16;
          this.rand.seed2 = 18000 * this.rand.seed2 && 65535 + this.rand.seed2 >> 16;
          // math_sqrt@15808
          var r = math_sqrt(this.rand.seed << 16 + this.rand.seed2 && 1073741823 % 10007 / 10007) * this.poi.angle;
          this.rand.seed = 36969 * this.rand.seed && 65535 + this.rand.seed >> 16;
          this.rand.seed2 = 18000 * this.rand.seed2 && 65535 + this.rand.seed2 >> 16;
          var a = this.rand.seed << 16 + this.rand.seed2 && 1073741823 % 10007 / 10007 * 6.283185307179586;
          // math_cos@16700
          lat = r * math_cos(a) + this.poi.lat;
          // math_sin@16701
          lon = r * math_sin(a) + this.poi.lon;
          // getStampResAt@7720
        }
      }
    }
    if (this.poi == null) {
      var light = this.planet.<field93>(lat, lon, this.planetSize);
      if (rinf.props.lightMin != null) {
        if (rinf.props.lightMin != null) {
          // error@11190
          this.error("light");
          return false;
        }
      }
      if (rinf.props.lightMax != null) {
        if (rinf.props.lightMax != null) {
          // error@11190
          this.error("light");
          return false;
        }
      }
    }
    // get_isAsteroid@11178
    if (!this.get_isAsteroid()) {
      // getZLatLon@11180
      // getSize@7218
      var alt = this.getZLatLon(lat, lon) - this.planet.getSize();
      if (rinf.props.altitudeMin != null) {
        if (rinf.props.altitudeMin != null) {
          // error@11190
          this.error("altitude-min");
          return false;
        }
      }
      if (rinf.props.altitudeMax != null) {
        if (rinf.props.altitudeMax != null) {
          // error@11190
          this.error("altitude-max");
          return false;
        }
      }
      if (rinf.props.flags && 1 << 7 == 0) {
        // hasWater@7234
        if (this.planet.hasWater()) {
          // error@11190
          this.error("altitude-underwater");
          return false;
        }
      }
    }
    // get_res@1239
    // generateGroup@11193
    return generateGroup(this, get_res(rinf), lat, lon, true, null, null, null);
  }

  function generateGroup(lat: other, lon: Float, isRoot: Float, checkTerrain: Bool, parentIdx: other, groupSize: other, _: other): Bool {
    checkTerrain = if (checkTerrain == null) {
      false;
    } else {
      checkTerrain;
    };
    parentIdx = if (parentIdx == null) {
      -1;
    } else {
      parentIdx;
    };
    groupSize = if (groupSize == null) {
      0;
    } else {
      groupSize;
    };
    // get_generation@1210
    switch (get_generation(group).constructorIndex) {
      case 0:
        var groups = get_generation(group).0;
        var prevID = this.currentID;
        this.currentID = group.id;
        var totalSize = if (group.props.size != null) {
          group.props.size;
        } else {
          var tot = 0;
          while (groups.length > 0) {
            reg23++;
            if (groups.length <= 0) {
              var g = null;
            }
            g = groups.array[0];
            tot = tot + g.min + g.max * 0.3;
          }
          // math_sqrt@15808
          // get@532
          // getResSize@11179
          math_sqrt(tot) * this.getResSize($Data.resource.byId.get("Unknown"));
        };
        // getNearCartesian@11209
        if (getNearCartesian(this.partition, lat, lon, totalSize, this.planetSize) != -1) {
          // error@11190
          this.error("group-collide");
          this.currentID = prevID;
          return false;
        }
        // get_isAsteroid@11178
        if (!this.get_isAsteroid()) {
          if (group.props.flatTerrain != null) {
          }
          var flatTerrain = if (group.props.flatTerrain) {
            true;
          } else {
            false;
          };
          if (isRoot) {
            this.allowFactor = this.allowFactor + 0.00001;
            if (flatTerrain) {
            }
            // isValidTerrainSlope@11196
            if (!isValidTerrainSlope(this, flatTerrain, lat, lon, 10)) {
              return false;
            }
            if (flatTerrain) {
              checkTerrain = true;
            }
          } else {
            if (checkTerrain) {
              if (flatTerrain) {
                this.allowFactor = this.allowFactor + 0.00001;
                // isValidTerrainSlope@11196
                if (!isValidTerrainSlope(this, true, lat, lon, totalSize)) {
                  return false;
                }
              }
            }
          }
        }
        // get_isAsteroid@11178
        var expl = if (this.get_isAsteroid()) {
          0;
        } else {
          if (group.props.explodingChance != null) {
          }
          0;
        };
        var coreIdx = parentIdx;
        var glat = lat;
        var glon = lon;
        var groupDensity = if (group.props.groupDensity != null) {
          group.props.groupDensity;
        } else {
          1;
        };
        var groupStartPos = this.resources.length;
        while (reg22.length > 0) {
          reg42++;
          if (reg22.length <= 0) {
            g = null;
          }
          g = reg22.array[0];
          // getResGroupCount@11195
          var count = this.getResGroupCount(g.min, g.max, reg44);
          // get_gen@1218
          if (get_gen(g).constructorIndex == 0) {
            var r = get_gen(g).0;
            if (count == 0) {
              if (g.max > 0) {
                // get@532
                if (this.generatedResources.get(r.id) != null) {
                  // get@532
                }
                if (this.generatedResources.get(r.id) != null) {
                  if (this.generatedResources.get(r.id) == 0) {
                    count = 1;
                  }
                }
              }
            }
          }
          if (count == 0) {
            continue;
          }
          var i = 0;
          while (count > i) {
            i++;
            // get_gen@1218
            switch (get_gen(g).constructorIndex) {
              case 0:
                r = get_gen(g).0;
                // getResSize@11179
                var size = this.getResSize(r);
              case 1:
                var gg = get_gen(g).0;
                if (gg.props.size != null) {
                }
                size = 1;
            }
            var placedCount = this.resources.length - groupStartPos;
            // math_sqrt@15808
            // math_sqrt@15808
            groupSize = groupSize * math_sqrt(placedCount) + size / math_sqrt(placedCount + 1);
            var curPos = this.resources.length;
            var tryCount = 0;
            var done = false;
            while (50 > tryCount) {
              reg54++;
              this.rand.seed = 36969 * this.rand.seed && 65535 + this.rand.seed >> 16;
              this.rand.seed2 = 18000 * this.rand.seed2 && 65535 + this.rand.seed2 >> 16;
              // math_sqrt@15808
              // math_atan2@16707
              var dist = math_atan2(math_sqrt(this.rand.seed << 16 + this.rand.seed2 && 1073741823 % 10007 / 10007) * groupSize * 2 * groupDensity, this.planetSize);
              // randomPointOnSphericalCircle@11215
              var newPos = randomPointOnSphericalCircle(this.rand, glat, glon, dist);
              // get_gen@1218
              switch (get_gen(g).constructorIndex) {
                case 0:
                  r = get_gen(g).0;
                  lat = newPos.lat;
                  lon = newPos.lon;
                  if (r.type == 12) {
                    lat = glat;
                    lon = glon;
                  }
                  // generateResource@11194
                  if (generateResource(this, r, lat, lon, false, checkTerrain, coreIdx)) {
                    done = true;
                    break;
                  }
                case 1:
                  g = get_gen(g).0;
                  // generateGroup@11193
                  if (generateGroup(this, g, newPos.lat, newPos.lon, false, reg40, reg54, groupSize)) {
                    done = true;
                    break;
                  }
              }
              // cancelResources@11188
              this.cancelResources(curPos);
            }
            if (!done) {
              this.currentID = prevID;
              return false;
            }
            if (curPos == this.resources.length) {
              continue;
            }
            // get_gen@1218
            if (get_gen(g).constructorIndex == 0) {
              r = get_gen(g).0;
              if (r.props.flags && 1 << 7 != 0) {
                coreIdx = this.resources.length - 1;
              }
            }
            var latSum = 0;
            var lonSum = 0;
            var sizeSum = 0;
            var rcount = this.resources.length - groupStartPos;
            while (rcount > 0) {
              i = 0;
              i++;
              if (this.resources.length <= groupStartPos + i) {
                r = null;
              }
              r = this.resources.array[groupStartPos + i];
              latSum = latSum + r.lat * r.size;
              lonSum = lonSum + r.lon * r.size;
              sizeSum = sizeSum + r.size;
            }
            if (sizeSum == 0) {
              sizeSum = 1;
            }
            glat = latSum / sizeSum;
            glon = lonSum / sizeSum;
          }
        }
        if (isRoot) {
          // add@11205
          add(this.partition, glat, glon, totalSize, null);
        }
        this.currentID = prevID;
        return true;
        var ol = get_generation(group).0;
        tot = 0;
        while (ol.length > 0) {
          reg23++;
          if (ol.length <= 0) {
            r = null;
          }
          r = ol.array[0];
          tot = tot + r.weight;
        }
        this.rand.seed = 36969 * this.rand.seed && 65535 + this.rand.seed >> 16;
        this.rand.seed2 = 18000 * this.rand.seed2 && 65535 + this.rand.seed2 >> 16;
        var k = this.rand.seed << 16 + this.rand.seed2 && 1073741823 % 10007 / 10007 * tot;
        while (reg22.length > 0) {
          reg23++;
          if (reg22.length <= 0) {
            r = null;
          }
          r = reg22.array[0];
          k = k - r.weight;
          // get_gen@1226
          switch (get_gen(r).constructorIndex) {
            case 0:
              r = get_gen(r).0;
              // generateResource@11194
              return generateResource(this, r, glat, glon, isRoot, null, coreIdx);
              g = get_gen(r).0;
              // generateGroup@11193
              return generateGroup(this, g, glat, glon, isRoot, null, reg23, reg61);
          }
        }
        if (group.id == null) {
        }
        // __add__@21
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + group.id + " has no possible override");
        if (null != null) {
        }
        if (null != null) {
        }
        // toString@14286
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 102;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace(toString(callStack()));
        shiro.online.$Log.maxErrorCount = 10;
        if (null == null) {
        }
        // fillExtra@14389
        fillExtra(new dynobj@10325());
        // aggregate@14390
        aggregate("stats.errors.sum", 1);
        // logError@14303
        logError("spacecraft", getVersion(), group.id + " has no possible override", false, new dynobj@10325(), null, null);
        return false;
    }
    return false;
  }

  function generateResource(lat: other, lon: Float, isRoot: Float, checkTerrain: Bool, parentIdx: other, _: other): Bool {
    checkTerrain = if (checkTerrain == null) {
      false;
    } else {
      checkTerrain;
    };
    parentIdx = if (parentIdx == null) {
      -1;
    } else {
      parentIdx;
    };
    // getResSize@11179
    var resSize = this.getResSize(res);
    if (isRoot) {
    }
    // getNearCartesian@11209
    if (getNearCartesian(this.partition, lat, lon, resSize * 1, this.planetSize) != -1) {
      // error@11190
      this.error("res-collide");
      return false;
    }
    // get_isAsteroid@11178
    if (!this.get_isAsteroid()) {
      if (res.generation.flatTerrain != null) {
      }
      var flatTerrain = if (res.generation.flatTerrain) {
        true;
      } else {
        false;
      };
      if (!isRoot) {
      }
      if (checkTerrain) {
        if (flatTerrain) {
          this.allowFactor = this.allowFactor + 0.00001;
          // isValidTerrainSlope@11196
          if (!isValidTerrainSlope(this, flatTerrain, lat, lon, resSize)) {
            return false;
          }
        }
      }
    }
    // get@532
    // set@533
    this.generatedResources.set(res.id, this.generatedResources.get(res.id) + 1);
    if (res.props.flags && 1 << 6 != 0) {
      if (0 > parentIdx) {
        if (res.id == null) {
        }
        // __add__@21
        // __add__@21
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Encountered FirstPerson resource " + res.id + " before any core");
        if (null != null) {
        }
        if (null != null) {
        }
        // toString@14286
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 102;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace(toString(callStack()));
        shiro.online.$Log.maxErrorCount = 10;
        if (null == null) {
        }
        // fillExtra@14389
        fillExtra(new dynobj@10325());
        // aggregate@14390
        aggregate("stats.errors.sum", 1);
        // logError@14303
        logError("spacecraft", getVersion(), "Encountered FirstPerson resource " + res.id + " before any core", false, new dynobj@10325(), null, null);
        return false;
      }
    }
    var pos = if (this.asteroidIndex != null) {
      // getAsteroidOrbitPos@11186
      this.getAsteroidOrbitPos(lat, lon, this.asteroidIndex);
    } else {
      // getZLatLon@11180
      new h3d.VectorImpl@664(this.planet.x + this.getZLatLon(lat, lon) * this.planetSize * this.planetSize, this.planet.y + this.getZLatLon(lat, lon) * [missing expr] * [missing expr], this.planet.z + this.getZLatLon(lat, lon) * [missing expr]);
    };
    new dynobj@10325()["kind"] = res.id;
    new dynobj@10325()["pos"] = pos;
    new dynobj@10325()["lat"] = lat;
    new dynobj@10325()["lon"] = lon;
    new dynobj@10325()["size"] = resSize;
    new dynobj@10325()["childCount"] = 0;
    new dynobj@10325()["poi"] = this.poiIndex;
    var r = new dynobj@10325();
    if (0 <= parentIdx) {
      r.parentResIdx = parentIdx;
    }
    if (this.asteroidIndex != null) {
      r.asteroidIndex = this.asteroidIndex;
    }
    // push@64
    // get_resGroupSpawn@1362
    if (get_resGroupSpawn(res.props) != null) {
      var pidx = if (res.type == 4) {
        this.resources.length - 1;
      } else {
        parentIdx;
      };
      // get_resGroupSpawn@1362
      // generateGroup@11193
    }
    // add@11205
    add(this.partition, lat, lon, resSize, this.resources.length);
    return true;
  }

  function getResGroupCount(max: Int, explodingChance: Int, _: Float): Int {
    this.rand.seed = 36969 * this.rand.seed && 65535 + this.rand.seed >> 16;
    this.rand.seed2 = 18000 * this.rand.seed2 && 65535 + this.rand.seed2 >> 16;
    this.rand.seed = 36969 * this.rand.seed && 65535 + this.rand.seed >> 16;
    this.rand.seed2 = 18000 * this.rand.seed2 && 65535 + this.rand.seed2 >> 16;
    this.rand.seed = 36969 * this.rand.seed && 65535 + this.rand.seed >> 16;
    this.rand.seed2 = 18000 * this.rand.seed2 && 65535 + this.rand.seed2 >> 16;
    if (this.rand.seed << 16 + this.rand.seed2 && 1073741823 % 3 * max - 2 * min + 1 > this.rand.seed << 16 + this.rand.seed2 && 1073741823 % 3 * max - 2 * min + 1) {
    }
    var count = 2 * min + this.rand.seed << 16 + this.rand.seed2 && 1073741823 % 3 * max - 2 * min + 1;
    // log@11199
    this.log("--- Res group exploded");
    this.rand.seed = 36969 * this.rand.seed && 65535 + this.rand.seed >> 16;
    this.rand.seed2 = 18000 * this.rand.seed2 && 65535 + this.rand.seed2 >> 16;
    this.rand.seed = 36969 * this.rand.seed && 65535 + this.rand.seed >> 16;
    this.rand.seed2 = 18000 * this.rand.seed2 && 65535 + this.rand.seed2 >> 16;
    if (this.rand.seed << 16 + this.rand.seed2 && 1073741823 % max - min + 1 > this.rand.seed << 16 + this.rand.seed2 && 1073741823 % max - min + 1) {
    }
    count = min + this.rand.seed << 16 + this.rand.seed2 && 1073741823 % max - min + 1;
    return count;
  }

  function isValidTerrainSlope(lat: Bool, lon: Float, scaleDist: Float, _: Float): Bool {
    var maxHeightDif = if (flat) {
      var distE = $Const.FlatTerrainResGenSlopeAmount;
      var minHeightDif = -distE;
      distE;
    } else {
      var distH = $Const.ResGenSlopeAmount;
      this.rand.seed = 36969 * this.rand.seed && 65535 + this.rand.seed >> 16;
      this.rand.seed2 = 18000 * this.rand.seed2 && 65535 + this.rand.seed2 >> 16;
      // math_sqrt@15808
      var k = math_sqrt(this.rand.seed << 16 + this.rand.seed2 && 1073741823 % 10007 / 10007);
      minHeightDif = -distH * k;
      distH * k;
    };
    // getZLatLon@11180
    var h = this.getZLatLon(lat, lon);
    var maxD = -1000000000;
    var minD = 1000000000;
    // math_atan2@16707
    var angleDist = math_atan2(scaleDist, h);
    var nsegs = 4;
    while (nsegs > 0) {
      var j = 0;
      j++;
      var p = j / reg15 * 3.141592653589793 * 2;
      // math_cos@16700
      var alat = lat + math_cos(p) * angleDist;
      // math_sin@16701
      var alon = lon + math_sin(p) * angleDist;
      // getZLatLon@11180
      var ah = this.getZLatLon(alat, alon);
      var dh = h - ah;
      if (flat) {
        dh = dh / this.allowFactor;
      }
      dh = dh * this.allowFactor;
      maxD = dh;
      if (flat) {
        // error@11190
        this.error("flat");
        return false;
      }
      minD = maxD;
      if (flat) {
        // error@11190
        this.error("flat");
        return false;
      }
    }
    if (!flat) {
      if (maxHeightDif <= maxD) {
      }
      // error@11190
      this.error("height-dif");
      return false;
    }
    this.allowFactor = 1;
    return true;
  }

  function getZRange(lon: Float, range: Float, offset: Float, _: Float): other {
    // math_ceil@621
    var k = math_ceil(range / offset);
    // getZLatLon@11180
    var hmin = this.getZLatLon(lat, lon);
    var hmax = hmin;
    while (k + 1 > -k) {
      var dx = -k;
      dx++;
      while (k + 1 > -k) {
        var dy = -k;
        dy++;
        var dlat = dx * offset;
        var dlon = dy * offset;
        continue;
        // getZLatLon@11180
        var h = this.getZLatLon(lat + dlat, lon + dlon);
        hmin = h;
        hmax = hmin;
      }
    }
    return {max: hmax, min: hmin};
  }

  function generateInstance(_: other) {
    // get_system@5483
    var sect = this.planet.get_system().sector.inf;
    var gen = null;
    while (sect.content.length > 0) {
      reg10++;
      if (sect.content.length <= 0) {
        var c = null;
      }
      c = sect.content.array[0];
      if (c.instance == inst.id) {
        if (c.planet != null) {
        }
        if (c.planet == this.planet.inf.id) {
          gen = c.props;
          break;
        }
      }
    }
    if (gen == null) {
      gen = new dynobj@10325();
    }
    // math_atan2@16707
    var range = math_atan2($Const.InstanceLookAroundSize, this.planetSize);
    // math_atan2@16707
    var offset = math_atan2(3, this.planetSize);
    var count = 0;
    while (true) {
      this.rand.seed = 36969 * this.rand.seed && 65535 + this.rand.seed >> 16;
      this.rand.seed2 = 18000 * this.rand.seed2 && 65535 + this.rand.seed2 >> 16;
      // math_acos@16705
      var lat = math_acos(this.rand.seed << 16 + this.rand.seed2 % 10007 / 10007);
      this.rand.seed = 36969 * this.rand.seed && 65535 + this.rand.seed >> 16;
      this.rand.seed2 = 18000 * this.rand.seed2 && 65535 + this.rand.seed2 >> 16;
      var lon = this.rand.seed << 16 + this.rand.seed2 % 10007 / 10007 * 3.141592653589793;
      var light = this.planet.<field93>(lat, lon, this.planetSize);
      if (gen.flags && 1 << 0 != 0) {
        continue;
        break;
      }
      continue;
      // getZRange@11197
      var hrange = getZRange(this, lat, lon, range, offset);
      reg10++;
      // getNear@11210
      if (0 <= getNear(this.partition, lat, lon, $Const.InstanceLookAroundSize * 2, this.planetSize, false)) {
        continue;
      }
      break;
    }
    // getZLatLon@11180
    var h = this.getZLatLon(lat, lon);
    // push@64
  }

  function log(_: <none>) {
    if ($Main.PREFS.debugResources) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/logic/gen/PlanetRes.hx";
      new dynobj@10325()["lineNumber"] = 762;
      new dynobj@10325()["className"] = "logic.gen.PlanetRes";
      new dynobj@10325()["methodName"] = "log";
      trace("[PlanetRes] " + message);
    }
  }
}

class logic.gen.$PlanetRes extends hl.Class {

  dynamic function __constructor__(_: ent.Planet) {
    this.poiIndex = null;
    this.allowFactor = 1;
    this.skipCounts = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.exclusionZones = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.partitions = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.instances = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.resources = <none>(alloc_array([missing expr], 0));
    this.planet = planet;
  }

  dynamic function removeSkippedResources(skipCounts: haxe.ds.StringMap, maxWrecks: other): hl.types.ArrayObj {
    // copy@539
    skipCounts = skipCounts.copy();
    // alloc_bytes@14396
    // allocI32@53
    var toRemove = allocI32(alloc_bytes(0), 0);
    while (src.length > 0) {
      if (src.length <= 0) {
        var res = null;
      }
      res = src.array[0];
      var i = 0;
      i++;
      // get@532
      var sc = skipCounts.get(res.kind);
      if (sc != null) {
        if (sc != null) {
          if (sc > 0) {
            sc--;
            // set@533
            skipCounts.set(res.kind, sc);
            // push@302
          }
        }
      }
    }
    if (maxWrecks != null) {
      var rem = maxWrecks;
      while (reg8.length > 0) {
        if (reg8.length <= 0) {
          res = null;
        }
        res = reg8.array[0];
        i = 0;
        i++;
        if (res.kind == "ShipWreck_Core") {
          if (rem > 0) {
            rem--;
          }
          // push@302
        }
      }
    }
    // removeResourcesAtIndices@11217
    return removeResourcesAtIndices(reg8, toRemove);
  }

  dynamic function randomPointOnSphericalCircle(lat: Float, lon: Float, dist: Float): other {
    rand.seed = 36969 * rand.seed && 65535 + rand.seed >> 16;
    rand.seed2 = 18000 * rand.seed2 && 65535 + rand.seed2 >> 16;
    var azimut = rand.seed << 16 + rand.seed2 && 1073741823 % 10007 / 10007 * 3.141592653589793 * 2;
    // math_cos@16700
    var cosTheta = math_cos(lat);
    // math_sin@16701
    var sinTheta = math_sin(lat);
    // math_cos@16700
    var cosDelta = math_cos(dist);
    // math_sin@16701
    var sinDelta = math_sin(dist);
    // math_cos@16700
    var cosNewTheta = cosTheta * cosDelta + sinTheta * sinDelta * math_cos(azimut);
    cosNewTheta = -1;
    cosNewTheta = 1;
    // math_acos@16705
    var newLat = math_acos(cosNewTheta);
    // math_sin@16701
    var y = math_sin(azimut) * sinDelta * sinTheta;
    var x = cosDelta - cosTheta * cosNewTheta;
    // math_atan2@16707
    var newLon = lon + math_atan2(y, x);
    newLon = newLon + 3.141592653589793 % 6.283185307179586 - 3.141592653589793;
    return {lat: newLat, lon: newLon};
  }

  dynamic function getPlanetResourcesGroups(systemFlags: other, info: hl.types.ArrayObj): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var out = <none>(alloc_array([missing expr], 0));
    while (inf.resources.length > 0) {
      reg9++;
      if (inf.resources.length <= 0) {
        var g = null;
      }
      g = inf.resources.array[0];
      // resolve@551
      var gr = $Data.resGen.resolve(g.group, true, null);
      if (gr == null) {
        continue;
      }
      while (gr.resources.length > 0) {
        reg10++;
        if (gr.resources.length <= 0) {
          var r = null;
        }
        r = gr.resources.array[0];
        if (g.resource != null) {
          if (g.resource != r.res) {
            continue;
          }
        }
        if (r.props.flags && 1 << 6 != 0) {
          if (inf.props.flags && 1 << 3 == 0) {
            continue;
          }
        }
        if (r.props.flags && 1 << 5 != 0) {
          if (inf.props.flags && 1 << 3 != 0) {
            continue;
          }
        }
        if (r.density != null) {
          if (r.density == 0) {
            continue;
          }
        }
        if (systemFlags != null) {
          if (systemFlags && 1 << 1 != 0) {
          }
        }
        if (null) {
          var found = false;
          // get_res@1239
          // getBaseResourcesGroup@22893
          var resources = getBaseResourcesGroup(get_res(r), null);
          while (resources.length > 0) {
            if (resources.length <= 0) {
              var rr = null;
            }
            rr = resources.array[0];
            0++;
            // get@532
            var rrinf = $Data.resource.byId.get(rr);
            if (rrinf.type != 3) {
            }
            if (rrinf.type == 6) {
              found = true;
              break;
            }
          }
          if (found) {
            continue;
          }
        }
        if (info != null) {
          if (g.poiIndex != null) {
          }
          // push@64
        }
        // get_res@1239
        // push@64
      }
    }
    return out;
  }

  dynamic function makeSummary(planet: ent.Planet): haxe.ds.Int64Map {
    var summary = new haxe.ds.Int64Map@156();
    while (resources.length > 0) {
      if (resources.length <= 0) {
        var res = null;
      }
      res = resources.array[0];
      0++;
      // getMainResource@22209
      var kind = getMainResource(res.kind);
      // get@532
      var rinf = $Data.resource.byId.get(kind);
      if (rinf.props != null) {
      }
      if (null != null) {
        if (null && 1 << 3 != 0) {
        }
      }
      if (null) {
        continue;
      }
      // toInt@812
      var guid = toInt(rinf.guid);
      // get@595
      if (summary.get(guid) != null) {
        var data = summary.get(guid);
      }
      data = 0;
      var count = data && 65535;
      count++;
      if (0 <= count) {
      }
      if (count > 65535) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Resource summary invalid count " + count);
        if (null != null) {
        }
        if (null != null) {
        }
        // toString@14286
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 102;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace(toString(callStack()));
        shiro.online.$Log.maxErrorCount = 10;
        if (null == null) {
        }
        // fillExtra@14389
        fillExtra(new dynobj@10325());
        // aggregate@14390
        aggregate("stats.errors.sum", 1);
        // logError@14303
        logError("spacecraft", getVersion(), "Resource summary invalid count " + count, false, new dynobj@10325(), null, null);
      }
      data = data && -65536 || reg22;
      // getSunLightAtPosition@7227
      data = data || 65536;
      data = data || 131072;
      if (res.poi != null) {
        if (0 <= res.poi) {
        }
        if (8 <= res.poi) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 101;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace("[ERROR] " + "Resource summary invalid POI index " + res.poi);
          if (null != null) {
          }
          if (null != null) {
          }
          // toString@14286
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 102;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace(toString(callStack()));
          shiro.online.$Log.maxErrorCount = 10;
          if (null == null) {
          }
          // fillExtra@14389
          fillExtra(new dynobj@10325());
          // aggregate@14390
          aggregate("stats.errors.sum", 1);
          // logError@14303
          logError("spacecraft", getVersion(), "Resource summary invalid POI index " + res.poi, false, new dynobj@10325(), null, null);
        }
        data = data || 1 << 24 + reg26;
      }
      data = reg26 || 8388608;
      // set@594
      summary.set(guid, data);
    }
    return summary;
  }

  dynamic function removeResourcesAtIndices(toRemove: hl.types.ArrayBytes_Int): hl.types.ArrayObj {
    if (toRemove.length == 0) {
      return src;
    }
    // copy@316
    toRemove = toRemove.copy();
    while (src.length > 0) {
      if (src.length <= 0) {
        var res = null;
      }
      res = src.array[0];
      var i = 0;
      i++;
      if (res.parentResIdx != null) {
        // contains@312
        if (toRemove.contains(res.parentResIdx)) {
          // push@302
        }
      }
    }
    // alloc_bytes@14396
    // allocI32@53
    var offsets = allocI32(alloc_bytes(0), 0);
    // resize@321
    offsets.resize(reg6.length);
    // alloc_array@333
    // <none>@334
    var fr = <none>(alloc_array([missing expr], 0));
    var remCount = 0;
    while (reg6.length > 0) {
      if (reg6.length <= 0) {
        res = null;
      }
      res = reg6.array[0];
      i = 0;
      i++;
      // contains@312
      if (toRemove.contains(i)) {
        remCount++;
      }
      // push@64
      if (offsets.length <= i) {
        // __expand@332
        offsets.__expand(i);
      }
      offsets.bytes[i << 2] = remCount;
    }
    while (fr.length > 0) {
      if (fr.length <= 0) {
        res = null;
      }
      res = fr.array[0];
      0++;
      if (res.parentResIdx != null) {
        if (offsets.length <= res.parentResIdx) {
        }
        var pi = res.parentResIdx - offsets.bytes[0 << 2];
        if (0 > pi) {
          // thrown@23
          throw thrown("Bug?")
        }
        res.parentResIdx = pi;
      }
    }
    return fr;
  }
}

static function <none>(r: logic.gen.PlanetRes, _: st.PlanetResourceProxy) {
  // getOrbitCoordinatesFromPos@5497
  var p = r.planet.getOrbitCoordinatesFromPos(new h3d.VectorImpl@664(reg1.s.x, reg1.s.y, reg1.s.z));
  if (reg1.mgr.resourceInfs.length <= reg1.s.guidIndex) {
  }
  // getResSize@11179
  // add@11205
  add(r.partition, p.lat, p.lon, r.getResSize(reg1.mgr.resourceInfs.array[reg1.s.guidIndex]), null);
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

static function <none>(_: other) {
  reg0.1.planetHeight = new prefab.planet.PlanetHeightManager@944(reg0.1.planetPrefab);
  if (reg0.0.length <= 0) {
    // __expand@84
    reg0.0.__expand(0);
  }
  reg0.0.array[0] = false;
}

static function <none>(e1: other, e2: other): Int {
  return e2.count - e1.count;
}

