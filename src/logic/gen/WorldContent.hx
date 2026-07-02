// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.gen.$WorldContent extends hl.Class {

  dynamic function __constructor__(gen: logic.gen.WorldLoader, seed: logic.gen.World, _: Int) {
    // alloc_array@333
    // <none>@334
    this.instancesToGen = <none>(alloc_array([missing expr], 0));
    this.rnd = new hxd.Rand@940(seed);
    this.loader = loader;
    this.gen = gen;
  }
}

class logic.gen.WorldContent {
  var gen: logic.gen.World;
  var rnd: hxd.Rand;
  var loader: logic.gen.WorldLoader;
  var starsTot: Float;
  var stars: hl.types.ArrayObj;
  var instancesToGen: hl.types.ArrayObj;

  static function __constructor__(loader: logic.gen.WorldContent, gen: logic.gen.WorldLoader, seed: logic.gen.World, _: Int) {
    // alloc_array@333
    // <none>@334
    this.instancesToGen = <none>(alloc_array([missing expr], 0));
    this.rnd = new hxd.Rand@940(seed);
    this.loader = loader;
    this.gen = gen;
  }

  function generateSystemName(_: logic.gen.World): <none> {
    while (true) {
      // generate@37153
      var name = generate("system", null);
      var same = false;
      while (gen.systems.length > 0) {
        if (gen.systems.length <= 0) {
          var s = null;
        }
        s = gen.systems.array[0];
        0++;
        if (s.inf != null) {
          if (s.inf.name == name) {
            same = true;
            break;
          }
        }
      }
      if (!same) {
        return name;
      }
    }
    return null;
  }

  function generateSystem(_: other): other {
    var star = null;
    this.rnd.seed = 36969 * this.rnd.seed && 65535 + this.rnd.seed >> 16;
    this.rnd.seed2 = 18000 * this.rnd.seed2 && 65535 + this.rnd.seed2 >> 16;
    var k = this.rnd.seed << 16 + this.rnd.seed2 && 1073741823 % 10007 / 10007 * this.starsTot;
    while (this.stars.length > 0) {
      if (this.stars.length <= 0) {
        var s = null;
      }
      s = this.stars.array[0];
      0++;
      k = k - s.p;
      star = s.g;
      break;
    }
    // generateSystemName@37346
    var name = this.generateSystemName(this.gen);
    this.rnd.seed = 36969 * this.rnd.seed && 65535 + this.rnd.seed >> 16;
    this.rnd.seed2 = 18000 * this.rnd.seed2 && 65535 + this.rnd.seed2 >> 16;
    var size = this.rnd.seed << 16 + this.rnd.seed2 && 1073741823 % 10007 / 10007 * $Const.StarMaxSize - $Const.StarMinSize + $Const.StarMinSize;
    var attributes = null;
    if (sinf.generation.systemAttributes != null) {
      var totalWeight = 0;
      while (sinf.generation.systemAttributes.length > 0) {
        reg6++;
        if (sinf.generation.systemAttributes.length <= 0) {
          var a = null;
        }
        a = sinf.generation.systemAttributes.array[0];
        totalWeight = totalWeight + a.weight;
      }
      this.rnd.seed = 36969 * this.rnd.seed && 65535 + this.rnd.seed >> 16;
      this.rnd.seed2 = 18000 * this.rnd.seed2 && 65535 + this.rnd.seed2 >> 16;
      var w = this.rnd.seed << 16 + this.rnd.seed2 && 1073741823 % 10007 / 10007 * totalWeight;
      while (sinf.generation.systemAttributes.length > 0) {
        reg6++;
        if (sinf.generation.systemAttributes.length <= 0) {
          a = null;
        }
        a = sinf.generation.systemAttributes.array[0];
        w = w - a.weight;
        if (a.attribute == "SystemNothing") {
          break;
        }
        // alloc_array@333
        new dynobj@10325()["attribute"] = a.attribute;
        alloc_array([missing expr], 1)[0] = new dynobj@10325();
        // <none>@334
        attributes = <none>(alloc_array([missing expr], 1));
        break;
      }
    }
    // replace@490
    new dynobj@10325()["id"] = replace(name, " ", "_");
    new dynobj@10325()["name"] = name;
    new dynobj@10325()["star"] = star.id;
    new dynobj@10325()["starSize"] = size;
    new dynobj@10325()["attributes"] = attributes;
    new dynobj@10325()["props"] = new dynobj@10325();
    return new dynobj@10325();
  }

  function generate() {
    var start = if (this.gen.systems.length <= 0) {
      null;
    } else {
      this.gen.systems.array[0];
    };
    // closure : <none>@37351
    // clear@37303
    this.gen.clear(start, (s: other) -> {
      if (s.systems.length != 0) {
      }
      if (s.inf != null) {
      }
      return true;
    }, null);
    while (this.gen.sectors.length > 0) {
      if (this.gen.sectors.length <= 0) {
        var s = null;
      }
      s = this.gen.sectors.array[0];
      0++;
      s.sector = new st.Sector@986([missing expr], this.loader.quadrant, null);
    }
    while (this.gen.sectors.length > 0) {
      if (this.gen.sectors.length <= 0) {
        s = null;
      }
      s = this.gen.sectors.array[0];
      0++;
      while (s.neighbors.length > 0) {
        if (s.neighbors.length <= 0) {
          var n = null;
        }
        n = s.neighbors.array[0];
        0++;
        // push@64
        if (s.sector.nears.obj != null) {
        }
      }
    }
    // alloc_array@333
    // <none>@334
    while ($Data.planetGen.all.length > 0) {
      reg4++;
      if ($Data.planetGen.all.length <= 0) {
        var g = null;
      }
      g = $Data.planetGen.all.array[0];
      if (g.group == 9) {
        if (g.props.proba != null) {
        }
        // push@64
      }
    }
    this.stars = <none>(alloc_array([missing expr], 0));
    this.starsTot = 0;
    while (this.stars.length > 0) {
      if (this.stars.length <= 0) {
        s = null;
      }
      s = this.stars.array[0];
      0++;
      this.starsTot = this.starsTot + s.p;
    }
    while (this.gen.sectors.length > 0) {
      if (this.gen.sectors.length <= 0) {
        s = null;
      }
      s = this.gen.sectors.array[0];
      0++;
      // generateSector@37350
      this.generateSector(s);
    }
    var visitedSystems = new haxe.ds.IntMap@344();
    while (this.gen.systems.length > 0) {
      if (this.gen.systems.length <= 0) {
        s = null;
      }
      s = this.gen.systems.array[0];
      0++;
      // set@2579
      visitedSystems.set(s.id, true);
      while (s.neighbors.length > 0) {
        if (s.neighbors.length <= 0) {
          n = null;
        }
        n = s.neighbors.array[0];
        0++;
        // exists@2581
        if (visitedSystems.exists(n.id)) {
          continue;
        }
        // alloc_array@333
        // <none>@334
        var ftlAttributes = <none>(alloc_array([missing expr], 0));
        if (s.sector.inf.generation.ftlLinkAttributes != null) {
          while (s.sector.inf.generation.ftlLinkAttributes.length > 0) {
            reg45++;
            if (s.sector.inf.generation.ftlLinkAttributes.length <= 0) {
              var a = null;
            }
            a = s.sector.inf.generation.ftlLinkAttributes.array[0];
            // push@64
          }
        }
        if (s.sector.id != n.sector.id) {
          if (n.sector.inf.generation.ftlLinkAttributes != null) {
            while (n.sector.inf.generation.ftlLinkAttributes.length > 0) {
              reg45++;
              if (n.sector.inf.generation.ftlLinkAttributes.length <= 0) {
                a = null;
              }
              a = n.sector.inf.generation.ftlLinkAttributes.array[0];
              var existing = null;
              while (ftlAttributes.length > 0) {
                if (ftlAttributes.length <= 0) {
                }
                0++;
                if (ftlAttributes.array[0].attribute == a.attribute) {
                  existing = ftlAttributes.array[0];
                  break;
                }
              }
              if (existing == null) {
                // push@64
              }
              existing.weight = existing.weight;
            }
          }
        }
        if (reg51.length > 0) {
          var totalWeight = 0;
          while (reg51.length > 0) {
            if (reg51.length <= 0) {
              a = null;
            }
            a = reg51.array[0];
            0++;
            totalWeight = totalWeight + a.weight;
          }
          this.rnd.seed = 36969 * this.rnd.seed && 65535 + this.rnd.seed >> 16;
          this.rnd.seed2 = 18000 * this.rnd.seed2 && 65535 + this.rnd.seed2 >> 16;
          var w = this.rnd.seed << 16 + this.rnd.seed2 && 1073741823 % 10007 / 10007 * totalWeight;
          while (reg51.length > 0) {
            if (reg51.length <= 0) {
              a = null;
            }
            a = reg51.array[0];
            0++;
            w = w - a.weight;
            if (a.attribute == "LinkNothing") {
              break;
            }
            if (s.inf.props.attributes == null) {
              // alloc_array@333
              // <none>@334
              s.inf.props.attributes = <none>(alloc_array([missing expr], 0));
            }
            // push@64
            break;
          }
        }
      }
    }
    while (this.gen.systems.length > 0) {
      if (this.gen.systems.length <= 0) {
        s = null;
      }
      s = this.gen.systems.array[0];
      0++;
      s.system = new ent.System@985(s.sector.sector, s.inf, null);
      var m = $Const.SystemsDistanceScale;
      this.rnd.seed = 36969 * this.rnd.seed && 65535 + this.rnd.seed >> 16;
      this.rnd.seed2 = 18000 * this.rnd.seed2 && 65535 + this.rnd.seed2 >> 16;
      this.rnd.seed = 36969 * this.rnd.seed && 65535 + this.rnd.seed >> 16;
      this.rnd.seed2 = 18000 * this.rnd.seed2 && 65535 + this.rnd.seed2 >> 16;
      // setPosition@5423
      s.system.setPosition(new h3d.VectorImpl@664(s.x * m, s.y * m, this.rnd.seed << 16 + this.rnd.seed2 % 10007 / 10007 * this.rnd.seed << 16 + this.rnd.seed2 % 10007 / 10007 * $Const.SystemsMaxZ * m));
    }
    while (this.gen.systems.length > 0) {
      if (this.gen.systems.length <= 0) {
        s = null;
      }
      s = this.gen.systems.array[0];
      0++;
      while (s.neighbors.length > 0) {
        if (s.neighbors.length <= 0) {
          var s2 = null;
        }
        s2 = s.neighbors.array[0];
        0++;
        // push@64
        if (s.system.nears.obj != null) {
        }
      }
    }
    var gsys = new haxe.ds.ObjectMap@347();
    while (this.gen.systems.length > 0) {
      if (this.gen.systems.length <= 0) {
        s = null;
      }
      s = this.gen.systems.array[0];
      0++;
      g = new logic.gen.SystemContent@32071(this.loader, s.system);
      // generate@37321
      g.generate(s.content);
      // closure : <none>@37352
      if ((p1: ent.Planet, p2: ent.Planet) -> {
        // math_sqrt@15808
        // math_sqrt@15808
        // dyn_compare@16406
        return dyn_compare(math_sqrt(p1.x * p1.x + p1.y * p1.y + p1.z * p1.z), math_sqrt(p2.x * p2.x + p2.y * p2.y + p2.z * p2.z));
      } == null) {
      }
      // closure : <none>@37353
      // sort@68
      s.system.planets.array.sort((p1: ent.Planet, p2: ent.Planet) -> {
        // math_sqrt@15808
        // math_sqrt@15808
        // dyn_compare@16406
        return dyn_compare(math_sqrt(p1.x * p1.x + p1.y * p1.y + p1.z * p1.z), math_sqrt(p2.x * p2.x + p2.y * p2.y + p2.z * p2.z));
      }.<none>);
      if (s.system.planets.obj != null) {
      }
      // set@2567
      gsys.set(s, g);
    }
    while (this.instancesToGen.length > 0) {
      if (this.instancesToGen.length <= 0) {
        var i = null;
      }
      i = this.instancesToGen.array[0];
      0++;
      var ntry = 1000;
      while (true) {
        ntry--;
        if (0 > ntry) {
          if (i.instance.instance == null) {
          }
          // __add__@21
          // __add__@21
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 101;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace("[ERROR] " + "Failed to place instance " + i.instance.instance);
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
          logError("spacecraft", getVersion(), "Failed to place instance " + i.instance.instance, false, new dynobj@10325(), null, null);
          break;
        }
        // locateSystem@37349
        s = this.locateSystem(i.sector, i.instance);
        // get@2568
        // addInstance@37322
        if (gsys.get(s).addInstance(i.instance)) {
          break;
        }
      }
    }
  }

  function locateSystem(content: other, _: other): other {
    if (content.system != null) {
      while (sinf.sector.systems.length > 0) {
        if (sinf.sector.systems.length <= 0) {
          var s = null;
        }
        s = sinf.sector.systems.array[0];
        0++;
        if (s.inf != null) {
        }
        if (null == content.system) {
          return s;
        }
      }
    } else {
      if (content.props != null) {
      }
      if (null != null) {
        if (null && 1 << 1 != 0) {
        }
      }
      if (null) {
        return sinf.center;
      }
    }
    var systems = sinf.sector.systems;
    var min = 1000;
    var count = 0;
    while (systems.length > 0) {
      if (systems.length <= 0) {
        s = null;
      }
      s = systems.array[0];
      0++;
      if (min > s.content.length) {
        min = s.content.length;
        count = 0;
      }
      if (s.content.length == min) {
        count++;
      }
    }
    this.rnd.seed = 36969 * this.rnd.seed && 65535 + this.rnd.seed >> 16;
    this.rnd.seed2 = 18000 * this.rnd.seed2 && 65535 + this.rnd.seed2 >> 16;
    count = this.rnd.seed << 16 + this.rnd.seed2 && 1073741823 % count + 1;
    this.rnd.seed = 36969 * this.rnd.seed && 65535 + this.rnd.seed >> 16;
    this.rnd.seed2 = 18000 * this.rnd.seed2 && 65535 + this.rnd.seed2 >> 16;
    var start = this.rnd.seed << 16 + this.rnd.seed2 && 1073741823 % systems.length;
    while (systems.length > 0) {
      var i = 0;
      i++;
      if (systems.length <= start + i % systems.length) {
        s = null;
      }
      s = systems.array[start + i % systems.length];
      if (s.content.length != min) {
        continue;
      }
      count--;
      if (count == 0) {
        return s;
      }
    }
    // thrown@23
    throw thrown("assert")
  }

  function generateSector(_: other) {
    var systems = sector.systems;
    while (systems.length > 0) {
      if (systems.length <= 0) {
        var s = null;
      }
      s = systems.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      s.content = <none>(alloc_array([missing expr], 0));
    }
    var sectorBarycenter.x = 0;
    var sectorBarycenter.y = 0;
    while (systems.length > 0) {
      if (systems.length <= 0) {
        s = null;
      }
      s = systems.array[0];
      0++;
      sectorBarycenter.x = sectorBarycenter.x + s.x;
      sectorBarycenter.y = sectorBarycenter.y + s.y;
    }
    sectorBarycenter.x = sectorBarycenter.x * 1 / systems.length;
    sectorBarycenter.y = sectorBarycenter.y * 1 / systems.length;
    // copy@78
    var systemsByDistanceToBarycenter = systems.copy();
    // closure capture
    <construct0>().0 = sectorBarycenter.x;
    // closure capture
    <construct0>().1 = sectorBarycenter.y;
    // closure : <none>@37354
    if ((a: other, b: other, _: other) -> {
      var _this.x = b.x;
      var _this.y = b.y;
      _this.x = reg2.x;
      _this.y = reg2.y;
      var dsA = _this.x - a.0 * _this.x - a.0 + _this.y - a.1 * _this.y - a.1;
      var dsB = _this.x - a.0 * _this.x - a.0 + _this.y - a.1 * _this.y - a.1;
      return -1;
      return 1;
      return 0;
    } == null) {
    } else {
      // closure : <none>@37355
    }
    // sort@68
    systemsByDistanceToBarycenter.sort((a: other, b: other, _: other) -> {
      var _this.x = b.x;
      var _this.y = b.y;
      _this.x = reg2.x;
      _this.y = reg2.y;
      var dsA = _this.x - a.0 * _this.x - a.0 + _this.y - a.1 * _this.y - a.1;
      var dsB = _this.x - a.0 * _this.x - a.0 + _this.y - a.1 * _this.y - a.1;
      return -1;
      return 1;
      return 0;
    }.<none>);
    // alloc_array@333
    // <none>@334
    var toPlace = <none>(alloc_array([missing expr], 0));
    var found = new haxe.ds.StringMap@137();
    while (sector.inf.content.length > 0) {
      reg5++;
      if (sector.inf.content.length <= 0) {
        var c = null;
      }
      c = sector.inf.content.array[0];
      if (c.system != null) {
        // exists@534
        if (!found.exists(c.system)) {
          // push@64
          // set@533
          found.set(c.system, true);
        }
      }
    }
    if (toPlace.length > systems.length) {
      if (sector.inf.id == null) {
      }
      // __add__@21
      // thrown@23
      throw thrown("Too many static systems for sector " + sector.inf.id)
    }
    var innerSystemIndex = 0;
    while (toPlace.length > 0) {
      reg6--;
      if (toPlace.length <= reg6) {
      }
      if (toPlace.array[reg6].props != null) {
      }
      if (null != null) {
        if (null && 1 << 1 != 0) {
        }
      }
      if (null) {
        if (systemsByDistanceToBarycenter.length <= innerSystemIndex) {
        }
        // get_system@1118
        systemsByDistanceToBarycenter.array[innerSystemIndex].inf = get_system(toPlace.array[reg6]);
        innerSystemIndex++;
      }
      if (false) {
        // remove@74
      }
    }
    if (toPlace.length > 0) {
      // alloc_array@333
      // <none>@334
      var remaining = <none>(alloc_array([missing expr], 0));
      while (systemsByDistanceToBarycenter.length > innerSystemIndex) {
        var i = innerSystemIndex;
        i++;
        if (systemsByDistanceToBarycenter.length <= i) {
        }
        // push@64
      }
      while (remaining.length > 0) {
        reg36++;
        if (this.rnd != null) {
          this.rnd.seed = 36969 * this.rnd.seed && 65535 + this.rnd.seed >> 16;
          this.rnd.seed2 = 18000 * this.rnd.seed2 && 65535 + this.rnd.seed2 >> 16;
        }
        // random@386
        if (remaining.length <= 0) {
        }
        if (remaining.length <= random(reg32)) {
        }
        if (remaining.length <= 0) {
          // __expand@84
          remaining.__expand(0);
        }
        remaining.array[0] = remaining.array[random(reg32)];
        if (remaining.length <= random(reg32)) {
          // __expand@84
          remaining.__expand(random(reg32));
        }
        remaining.array[random(reg32)] = remaining.array[0];
      }
      while (toPlace.length > 0) {
        if (toPlace.length <= 0) {
          c = null;
        }
        c = toPlace.array[0];
        i = 0;
        i++;
        if (remaining.length <= i) {
          var genSys = null;
        }
        genSys = remaining.array[i];
        // get_system@1118
        genSys.inf = get_system(c);
      }
    }
    if (systemsByDistanceToBarycenter.length <= 0) {
    }
    var systemByKind = new haxe.ds.StringMap@137();
    while (systems.length > 0) {
      if (systems.length <= 0) {
        s = null;
      }
      s = systems.array[0];
      0++;
      if (s.inf == null) {
        // generateSystem@37347
        s.inf = this.generateSystem(sector.inf);
      }
      if (s.inf.name == null) {
        // obj_copy@16411
        s.inf = obj_copy(s.inf);
        // generateSystemName@37346
        s.inf.name = this.generateSystemName(this.gen);
      }
      if (s.inf.genProps == null) {
        s.inf.genProps = new dynobj@10325();
      }
      if (s.inf.genProps.seed == null) {
        this.rnd.seed = 36969 * this.rnd.seed && 65535 + this.rnd.seed >> 16;
        this.rnd.seed2 = 18000 * this.rnd.seed2 && 65535 + this.rnd.seed2 >> 16;
        s.inf.genProps.seed = this.rnd.seed << 16 + this.rnd.seed2 && 1073741823 % 2147483647;
      }
      if (s.inf.id != null) {
        // set@533
        systemByKind.set(s.inf.id, s);
      }
    }
    while (sector.inf.content.length > 0) {
      reg6++;
      if (sector.inf.content.length <= 0) {
        c = null;
      }
      c = sector.inf.content.array[0];
      if (c.planet == null) {
      }
      if (c.object != null) {
        // locateSystem@37349
        s = this.locateSystem({center: systemsByDistanceToBarycenter.array[0], sector: sector}, c);
        // push@64
      }
      if (c.instance != null) {
        // push@64
      }
    }
  }
}

static function <none>(s: other): Bool {
  if (s.systems.length != 0) {
  }
  if (s.inf != null) {
  }
  return true;
}

static function <none>(p1: ent.Planet, p2: ent.Planet): Int {
  // math_sqrt@15808
  // math_sqrt@15808
  // dyn_compare@16406
  return dyn_compare(math_sqrt(p1.x * p1.x + p1.y * p1.y + p1.z * p1.z), math_sqrt(p2.x * p2.x + p2.y * p2.y + p2.z * p2.z));
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(a: other, b: other, _: other): Int {
  var _this.x = b.x;
  var _this.y = b.y;
  _this.x = reg2.x;
  _this.y = reg2.y;
  var dsA = _this.x - a.0 * _this.x - a.0 + _this.y - a.1 * _this.y - a.1;
  var dsB = _this.x - a.0 * _this.x - a.0 + _this.y - a.1 * _this.y - a.1;
  return -1;
  return 1;
  return 0;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

