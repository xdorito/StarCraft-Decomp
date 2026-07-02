// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.gen.WorldLoader {
  var server: Server;
  var initSchedule: hl.types.ArrayObj;
  var onEnd: Function;
  var staticSystems: haxe.ds.StringMap;
  var waitLoadCount: Int;
  var systems: hl.types.ArrayObj;
  var quadrant: st.Quadrant;

  static function __constructor__(server: logic.gen.WorldLoader, _: Server) {
    this.server = server;
  }

  function loadForPlayer(_: st.Player) {
    // alloc_array@333
    // <none>@334
    this.systems = <none>(alloc_array([missing expr], 0));
    this.staticSystems = new haxe.ds.StringMap@137();
    if (p.progress.systems == null) {
    } else {
      if (p.progress.systems. == null) {
        p.progress.systems. = p.progress.systems;
      }
    }
    while (reg12.keys().hasNext()) {
      var s = reg12.keys().next();
      var data = p.progress.systems.get(s);
      // push@64
      if (s.inf != null) {
      }
      if (null != null) {
        // set@533
        this.staticSystems.set(s.inf.id, s);
      }
    }
  }

  function getSystem(opt: <none>, _: other): ent.System {
    opt = if (opt == null) {
      false;
    } else {
      opt;
    };
    // get@532
    var s = this.staticSystems.get(kind);
    if (s == null) {
      if (!opt) {
        if (kind == null) {
        }
        // __add__@21
        // thrown@23
        throw thrown("Missing system " + kind)
      }
    }
    return s;
  }

  function getPlanet(opt: <none>, _: other): ent.Planet {
    opt = if (opt == null) {
      false;
    } else {
      opt;
    };
    while (this.systems.length > 0) {
      if (this.systems.length <= 0) {
        var s = null;
      }
      s = this.systems.array[0];
      0++;
      if (s.planets == null) {
      }
      while (s.planets.array.length > 0) {
        reg7++;
        if (s.planets.array.length <= 0) {
          var p = null;
        }
        p = s.planets.array.array[0];
        if (p.inf.id == kind) {
          return p;
        }
      }
    }
    if (!opt) {
      if (kind == null) {
      }
      // __add__@21
      // thrown@23
      throw thrown("Missing planet " + kind)
    }
    return null;
  }

  function getSpaceObject(opt: <none>, _: other): ent.Building {
    opt = if (opt == null) {
      false;
    } else {
      opt;
    };
    while (this.systems.length > 0) {
      if (this.systems.length <= 0) {
        var s = null;
      }
      s = this.systems.array[0];
      0++;
      if (s.buildings == null) {
      }
      while (s.buildings.array.length > 0) {
        reg7++;
        if (s.buildings.array.length <= 0) {
          var b = null;
        }
        b = s.buildings.array.array[0];
        if (b.soKind == kind) {
          return b;
        }
      }
    }
    if (!opt) {
      if (kind == null) {
      }
      // __add__@21
      // thrown@23
      throw thrown("Missing space object " + kind)
    }
    return null;
  }

  function getInstance(opt: <none>, _: other): ent.b.InstanceEntrance {
    opt = if (opt == null) {
      false;
    } else {
      opt;
    };
    // getInstancePlanet@12670
    var p = this.getInstancePlanet(kind, opt);
    if (p == null) {
      return null;
    }
    if (this.server != null) {
      // isCurrentServer@5430
      // getInstanceEntrance@7211
      return p.getInstanceEntrance(kind, !p.isCurrentServer());
    }
    if (p.groundBuildings != null) {
      // getInstanceEntrance@7211
      return p.getInstanceEntrance(kind, null);
    }
    // createEmptyInstance@16346
    var e = createEmptyInstance(ent.b.$InstanceEntrance);
    // set_planet@5511
    // fromKind@811
    // set_instanceType@9659
    return e;
  }

  function getInstancePlanet(opt: <none>, _: other): ent.Planet {
    opt = if (opt == null) {
      false;
    } else {
      opt;
    };
    while (this.systems.length > 0) {
      if (this.systems.length <= 0) {
        var s = null;
      }
      s = this.systems.array[0];
      0++;
      if (s.planets == null) {
      }
      while (s.planets.array.length > 0) {
        reg7++;
        if (s.planets.array.length <= 0) {
          var p = null;
        }
        p = s.planets.array.array[0];
        var insts = p.instances;
        if (insts == null) {
          continue;
        }
        if (insts == null) {
        }
        while (insts.array.length > 0) {
          reg15++;
          if (insts.array.length <= 0) {
            var i = 0;
          }
          i = insts.array.bytes[0 << 3];
          // fromKind@811
          if (i == fromKind(kind)) {
            return p;
          }
        }
      }
    }
    if (!opt) {
      if (kind == null) {
      }
      // __add__@21
      // thrown@23
      throw thrown("Missing instance " + kind)
    }
    return null;
  }

  function init(_: Function) {
    this.onEnd = onEnd;
    // initFactions@12674
    this.initFactions();
    // initWorld@12677
    this.initWorld();
  }

  function getStartPosition(): other {
    var s0 = if (this.server.state.systems.length <= 0) {
      null;
    } else {
      this.server.state.systems.array[0];
    };
    if (s0.buildings.array.length <= 0) {
    }
    var st = s0.buildings.array.array[0];
    var p0 = if (s0.planets.array.length <= 0) {
      null;
    } else {
      s0.planets.array.array[0];
    };
    var p1 = if (s0.planets.array.length <= 1) {
      null;
    } else {
      s0.planets.array.array[1];
    };
    if (p1 == null) {
      p1 = p0;
    }
    // math_atan2@16707
    return {direction: math_atan2(p1.y + p1.y, p1.x + p1.x), position: {x: p1.x * 0.7, y: p1.y * 0.7, z: p1.z * 0.9}, station: st};
  }

  function wait(_: Function) {
    // closure : <none>@37356
    var next = this.<none>;
    var freal = if (f != null) {
      // closure capture
      <construct0>().0 = f;
      // closure capture
      <construct0>().1 = next;
      // closure : <none>@37357
      (_: other) -> {
        reg0.0(reg0.1);
      };
    } else {
      // closure : <none>@37358
      next.<none>;
    };
    if (this.initSchedule == null) {
      // alloc_array@333
      // <none>@334
      this.initSchedule = <none>(alloc_array([missing expr], 0));
      freal();
    } else {
      // push@64
    }
  }

  function initFactions() {
    while ($Data.faction.all.length > 0) {
      reg8++;
      if ($Data.faction.all.length <= 0) {
        var f = null;
      }
      f = $Data.faction.all.array[0];
      // ofString@368
      var key = ofString(f.id, null);
      // closure capture
      <construct0>().0 = f;
      // closure capture
      <construct0>().1 = key;
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@37359
      if ((c: other, _: st.Corpo) -> {
        if (reg1 == null) {
          c = new st.Corpo@1139(0 * 100, null, c.1);
          // set_faction@6780
        }
        // set@533
        c.2.server.state.factions.set(c.0.id, c);
      } == null) {
      }
      // closure : <none>@37360
      // initSearch@12676
      reg1.initSearch(st.$Corpo, key, (c: other, _: st.Corpo) -> {
        if (reg1 == null) {
          c = new st.Corpo@1139(0 * 100, null, c.1);
          // set_faction@6780
        }
        // set@533
        c.2.server.state.factions.set(c.0.id, c);
      }.<none>);
    }
  }

  function getFaction(_: <none>): st.Corpo {
    // get@532
    var f = this.server.state.factions.get(id);
    if (f == null) {
      if (id == null) {
      }
      // __add__@21
      // thrown@23
      throw thrown("Missing faction #" + id)
    }
    return f;
  }

  function initSearch(key: hl.Class, callb: haxe.io.Bytes, _: Function) {
    // closure capture
    <construct0>().0 = cl;
    // closure capture
    <construct0>().1 = key;
    // closure capture
    <construct0>().2 = callb;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@37361
    // wait@12673
    this.wait((onEnd: other, _: Function) -> {
      // closure capture
      <construct0>().0 = onEnd.2;
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@37362
      if ((r: other, _: st.State) -> {
        r.0(reg1);
        r.1();
      } == null) {
      } else {
        // closure : <none>@37363
      }
      // search@13005
      search(onEnd.3.server.db, onEnd.0, onEnd.1, (r: other, _: st.State) -> {
        r.0(reg1);
        r.1();
      }.<none>, true);
    });
  }

  function initWorld() {
    var realm = this.server.params.realm;
    // closure : <none>@37364
    // wait@12673
    this.wait(this.<none>);
    // alloc@350
    // closure capture
    <construct0>().0 = realm;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@37365
    if ((q: other, _: st.Quadrant) -> {
      if (reg1 == null) {
        // get_isQuadrantAuth@12683
        if (!q.1.server.get_isQuadrantAuth()) {
          // closure : <none>@37366
          // wait@12673
          q.1.wait((onEnd: other, _: Function) -> {
            reg5++;
            onEnd.1.waitLoadCount = reg5;
            if (onEnd.1.waitLoadCount > 60) {
              // __add__@21
              new dynobj@10325()["fileName"] = "src/lib/Error.hx";
              new dynobj@10325()["lineNumber"] = 101;
              new dynobj@10325()["className"] = "lib.Error";
              new dynobj@10325()["methodName"] = "logError";
              trace("[ERROR] " + "Quadrant was not found, exiting");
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
              logError("spacecraft", getVersion(), "Quadrant was not found, exiting", false, new dynobj@10325(), null, null);
              // closure : <none>@37367
              // delay@2867
              return;
            }
            // closure capture
            <construct0>().0 = onEnd.1;
            // closure capture
            <construct0>().1 = reg1;
            // closure : <none>@37368
            // delay@2867
          });
          return;
        }
        q = new st.Quadrant@988(q.0);
        // flushDB@12693
        q.1.server.flushDB(null);
      }
      q.1.quadrant = q;
      // closure capture
      <construct0>().0 = q.1;
      // closure capture
      <construct0>().1 = q;
      // closure : <none>@37369
      // wait@12673
      q.1.wait((onEnd: other, _: Function) -> {
        // closure : <none>@37370
        // closure capture
        <construct0>().0 = onEnd.0;
        // closure capture
        <construct0>().1 = onEnd.1;
        // closure capture
        <construct0>().2 = reg1;
        // closure : <none>@37371
        // transaction@5082
        onEnd.1.transaction((_: other) -> {
          // get_isQuadrantAuth@12683
          if (!reg0.0.server.get_isQuadrantAuth()) {
            if (reg0.1.sectors.array.length == 0) {
              // initWorld@12677
              reg0.0.initWorld();
            }
            return;
          }
          // syncTime@12695
          reg0.0.server.syncTime(reg0.1.globals.savedTime, true);
          if (reg0.1.sectors.array.length == 0) {
            // generateWorld@12679
            reg0.0.generateWorld();
          } else {
            // syncWorld@12680
            reg0.0.syncWorld();
          }
        }, (_: other) -> {
          // get_isQuadrantAuth@12683
          if (!reg0.0.server.get_isQuadrantAuth()) {
            if (reg0.1.sectors.array.length == 0) {
              return;
            }
          }
          // closure : <none>@37372
          // iterStates@12691
          reg0.0.server.iterStates((s: st.State) -> {
            // resetCurrentServer@5028
            s.resetCurrentServer(null);
          });
          // initDone@12678
          reg0.0.initDone();
          // set_quadrant@12797
          reg0.2();
        });
      });
    } == null) {
    } else {
      // closure : <none>@37373
    }
    // initSearch@12676
    this.initSearch(st.$Quadrant, alloc(0), (q: other, _: st.Quadrant) -> {
      if (reg1 == null) {
        // get_isQuadrantAuth@12683
        if (!q.1.server.get_isQuadrantAuth()) {
          // closure : <none>@37366
          // wait@12673
          q.1.wait((onEnd: other, _: Function) -> {
            reg5++;
            onEnd.1.waitLoadCount = reg5;
            if (onEnd.1.waitLoadCount > 60) {
              // __add__@21
              new dynobj@10325()["fileName"] = "src/lib/Error.hx";
              new dynobj@10325()["lineNumber"] = 101;
              new dynobj@10325()["className"] = "lib.Error";
              new dynobj@10325()["methodName"] = "logError";
              trace("[ERROR] " + "Quadrant was not found, exiting");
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
              logError("spacecraft", getVersion(), "Quadrant was not found, exiting", false, new dynobj@10325(), null, null);
              // closure : <none>@37367
              // delay@2867
              return;
            }
            // closure capture
            <construct0>().0 = onEnd.1;
            // closure capture
            <construct0>().1 = reg1;
            // closure : <none>@37368
            // delay@2867
          });
          return;
        }
        q = new st.Quadrant@988(q.0);
        // flushDB@12693
        q.1.server.flushDB(null);
      }
      q.1.quadrant = q;
      // closure capture
      <construct0>().0 = q.1;
      // closure capture
      <construct0>().1 = q;
      // closure : <none>@37369
      // wait@12673
      q.1.wait((onEnd: other, _: Function) -> {
        // closure : <none>@37370
        // closure capture
        <construct0>().0 = onEnd.0;
        // closure capture
        <construct0>().1 = onEnd.1;
        // closure capture
        <construct0>().2 = reg1;
        // closure : <none>@37371
        // transaction@5082
        onEnd.1.transaction((_: other) -> {
          // get_isQuadrantAuth@12683
          if (!reg0.0.server.get_isQuadrantAuth()) {
            if (reg0.1.sectors.array.length == 0) {
              // initWorld@12677
              reg0.0.initWorld();
            }
            return;
          }
          // syncTime@12695
          reg0.0.server.syncTime(reg0.1.globals.savedTime, true);
          if (reg0.1.sectors.array.length == 0) {
            // generateWorld@12679
            reg0.0.generateWorld();
          } else {
            // syncWorld@12680
            reg0.0.syncWorld();
          }
        }, (_: other) -> {
          // get_isQuadrantAuth@12683
          if (!reg0.0.server.get_isQuadrantAuth()) {
            if (reg0.1.sectors.array.length == 0) {
              return;
            }
          }
          // closure : <none>@37372
          // iterStates@12691
          reg0.0.server.iterStates((s: st.State) -> {
            // resetCurrentServer@5028
            s.resetCurrentServer(null);
          });
          // initDone@12678
          reg0.0.initDone();
          // set_quadrant@12797
          reg0.2();
        });
      });
    }.<none>);
  }

  function initDone() {
    this.staticSystems = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    this.systems = <none>(alloc_array([missing expr], 0));
    if (this.quadrant.sectors == null) {
    }
    while (this.quadrant.sectors.array.length > 0) {
      reg12++;
      if (this.quadrant.sectors.array.length <= 0) {
        var s = null;
      }
      s = this.quadrant.sectors.array.array[0];
      if (s.systems == null) {
      }
      while (s.systems.array.length > 0) {
        reg13++;
        if (s.systems.array.length <= 0) {
          s = null;
        }
        s = s.systems.array.array[0];
        if (s.inf != null) {
        }
        if (null != null) {
          // set@533
          this.staticSystems.set(s.inf.id, s);
        }
        // push@64
        // push@64
        // networkSetBit@5031
        this.server.state.networkSetBit(2);
      }
    }
    if (this.systems.length == 0) {
      // thrown@23
      throw thrown("assert")
    }
  }

  function generateWorld() {
    // random@386
    var seed = random(1000000);
    var gen = new logic.gen.World@32054(seed);
    // generate@37300
    gen.generate();
    var content = new logic.gen.WorldContent@32124(this, gen, seed);
    // generate@37348
    content.generate();
  }

  function syncWorld() {
    while ($Data.sector.all.length > 0) {
      reg7++;
      if ($Data.sector.all.length <= 0) {
        var sinf = null;
      }
      sinf = $Data.sector.all.array[0];
      if (this.quadrant.sectors == null) {
      }
      while (this.quadrant.sectors.array.length > 0) {
        reg8++;
        if (this.quadrant.sectors.array.length <= 0) {
          var s = null;
        }
        s = this.quadrant.sectors.array.array[0];
        // fromKind@1024
        if (s.id == fromKind(sinf.id)) {
          // syncSector@12681
          this.syncSector(s, sinf);
        }
      }
    }
  }

  function syncSector(sinf: st.Sector, _: other) {
    var systemByKind = new haxe.ds.StringMap@137();
    var planetByKind = new haxe.ds.StringMap@137();
    var existingObjects = new haxe.ds.StringMap@137();
    var existingInstances = new haxe.ds.Int64Map@156();
    if (s.systems == null) {
    }
    while (s.systems.array.length > 0) {
      reg13++;
      if (s.systems.array.length <= 0) {
        s = null;
      }
      s = s.systems.array.array[0];
      if (s.inf != null) {
      }
      if (null != null) {
        // set@533
        systemByKind.set(s.inf.id, s);
      }
      if (s.planets == null) {
      }
      while (s.planets.array.length > 0) {
        reg14++;
        if (s.planets.array.length <= 0) {
          var p = null;
        }
        p = s.planets.array.array[0];
        if (p.inf != null) {
        }
        if (null != null) {
          // set@533
          planetByKind.set(p.inf.id, p);
        }
        var inst = p.instances;
        if (inst != null) {
          if (inst == null) {
          }
          while (inst.array.length > 0) {
            reg24++;
            if (inst.array.length <= 0) {
              var i = 0;
            }
            i = inst.array.bytes[0 << 3];
            // set@594
            existingInstances.set(i, p);
          }
        }
      }
      if (s.buildings == null) {
      }
      while (s.buildings.array.length > 0) {
        reg14++;
        if (s.buildings.array.length <= 0) {
          var o = null;
        }
        o = s.buildings.array.array[0];
        if (o.soInf != null) {
        }
        if (null != null) {
          // set@533
          existingObjects.set(o.soInf.id, s);
        }
      }
    }
    // closure capture
    <construct0>().0 = s;
    // closure capture
    <construct0>().1 = systemByKind;
    // closure capture
    <construct0>().2 = planetByKind;
    // closure capture
    <construct0>().3 = existingObjects;
    // closure capture
    <construct0>().4 = existingInstances;
    // closure : <none>@37374
    var makeSeed = (_: other) -> {
      var crc.crc = -1;
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.0.__uid && 255 && 255 >> 1 ^ -crc.crc ^ reg0.0.__uid && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 8 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 8 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 16 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 16 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 24 && 255 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 24 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 32 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 32 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 32 >> 8 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 32 >> 8 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 32 >> 16 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 32 >> 16 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 32 >> 24 && 255 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 32 >> 24 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      // size@542
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.1.size() && 255 && 255 >> 1 ^ -crc.crc ^ reg0.1.size() && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.1.size() >> 8 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.1.size() >> 8 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.1.size() >> 16 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.1.size() >> 16 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.1.size() >> 24 && 255 >> 1 ^ -crc.crc ^ reg0.1.size() >> 24 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      // size@542
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.2.size() && 255 && 255 >> 1 ^ -crc.crc ^ reg0.2.size() && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.2.size() >> 8 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.2.size() >> 8 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.2.size() >> 16 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.2.size() >> 16 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.2.size() >> 24 && 255 >> 1 ^ -crc.crc ^ reg0.2.size() >> 24 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      // size@603
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.4.size() && 255 && 255 >> 1 ^ -crc.crc ^ reg0.4.size() && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.4.size() >> 8 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.4.size() >> 8 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.4.size() >> 16 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.4.size() >> 16 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.4.size() >> 24 && 255 >> 1 ^ -crc.crc ^ reg0.4.size() >> 24 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      // size@542
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.3.size() && 255 && 255 >> 1 ^ -crc.crc ^ reg0.3.size() && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.3.size() >> 8 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.3.size() >> 8 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.3.size() >> 16 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.3.size() >> 16 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.3.size() >> 24 && 255 >> 1 ^ -crc.crc ^ reg0.3.size() >> 24 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
      return crc.crc ^ -1;
    };
    var rnd = new hxd.Rand@940(makeSeed());
    // closure capture
    <construct0>().0 = s;
    // closure capture
    <construct0>().1 = rnd;
    // closure : <none>@37375
    var randomSystem = (_: other) -> {
      reg0.1.seed = 36969 * reg0.1.seed && 65535 + reg0.1.seed >> 16;
      reg0.1.seed2 = 18000 * reg0.1.seed2 && 65535 + reg0.1.seed2 >> 16;
      if (reg0.0.systems.array.length <= reg0.1.seed << 16 + reg0.1.seed2 && 1073741823 % reg0.0.systems.array.length) {
      }
      return reg0.0.systems.array.array[reg0.1.seed << 16 + reg0.1.seed2 && 1073741823 % reg0.0.systems.array.length];
    };
    // closure : <none>@37376
    var randomPlanet = rnd.<none>;
    while (sinf.content.length > 0) {
      reg13++;
      if (sinf.content.length <= 0) {
        var c = null;
      }
      c = sinf.content.array[0];
      s = null;
      p = null;
      if (c.system != null) {
        // get@532
        s = systemByKind.get(c.system);
        if (s == null) {
          continue;
        }
      }
      if (c.planet != null) {
        // get@532
        p = planetByKind.get(c.planet);
        if (p == null) {
          continue;
        }
        // get_system@5483
        s = p.get_system();
      }
      if (c.object != null) {
        // exists@534
        if (existingObjects.exists(c.object)) {
          continue;
        }
        if (s == null) {
          s = randomSystem();
        }
      }
      if (c.instance != null) {
        // fromKind@811
        // exists@596
        if (existingInstances.exists(fromKind(c.instance))) {
          continue;
        }
        if (s == null) {
          s = randomSystem();
        }
        if (p == null) {
          p = randomPlanet(s);
        }
        // isCurrentServer@5535
        if (s.isCurrentServer()) {
          // get_instance@1124
          // appendPlanetInstance@12682
          this.appendPlanetInstance(p, get_instance(c));
        }
      }
    }
  }

  function appendPlanetInstance(inst: ent.Planet, _: other) {
    if (inst.id == null) {
    }
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    new dynobj@10325()["fileName"] = "src/logic/gen/WorldLoader.hx";
    new dynobj@10325()["lineNumber"] = 334;
    new dynobj@10325()["className"] = "logic.gen.WorldLoader";
    new dynobj@10325()["methodName"] = "appendPlanetInstance";
    trace("Generating extra instance " + inst.id + " on " + string(p));
    if (p.instances == null) {
      // alloc_bytes@14396
      // allocGUID@59
      if (allocGUID(alloc_bytes(0), 0) == null) {
      }
      // set_instances@7266
    }
    // fromKind@811
    // push@98
    if (p.instances.obj != null) {
    }
    // isGenerated@8056
    if (p.res.isGenerated()) {
      var gen = new logic.gen.PlanetRes@939(p);
      // loadExisting@11181
      gen.loadExisting();
      // generateInstance@11198
      gen.generateInstance(inst);
      // flush@8080
      p.res.flush(gen, [unknown enum variant]);
    }
  }
}

class logic.gen.$WorldLoader extends hl.Class {

  dynamic function __constructor__(_: Server) {
    this.server = server;
  }
}

static function <none>(_: logic.gen.WorldLoader) {
  // shift@66
  var f = reg0.initSchedule.shift();
  if (f == null) {
    reg0.initSchedule = null;
    reg0.onEnd();
    return;
  }
  f();
}

static function <none>(_: other) {
  reg0.0(reg0.1);
}

static function <none>(_: Function) {
  reg0();
}

static function <none>(c: other, _: st.Corpo) {
  if (reg1 == null) {
    c = new st.Corpo@1139(0 * 100, null, c.1);
    // set_faction@6780
  }
  // set@533
  c.2.server.state.factions.set(c.0.id, c);
}

static function <none>(_: Function, _: st.State) {
  reg0(reg1);
}

static function <none>(r: other, _: st.State) {
  r.0(reg1);
  r.1();
}

static function <none>(_: Function, _: shiro.db.State) {
  reg0(reg1);
}

static function <none>(onEnd: other, _: Function) {
  // closure capture
  <construct0>().0 = onEnd.2;
  // closure capture
  <construct0>().1 = reg1;
  // closure : <none>@37362
  if ((r: other, _: st.State) -> {
    r.0(reg1);
    r.1();
  } == null) {
  } else {
    // closure : <none>@37363
  }
  // search@13005
  search(onEnd.3.server.db, onEnd.0, onEnd.1, (r: other, _: st.State) -> {
    r.0(reg1);
    r.1();
  }.<none>, true);
}

static function <none>(onEnd: logic.gen.WorldLoader, _: Function) {
  // prefetchAll@12967
  onEnd.server.db.prefetchAll(st.$Sector);
  // prefetchAll@12967
  onEnd.server.db.prefetchAll(ent.$System);
  // prefetchAll@12967
  onEnd.server.db.prefetchAll(ent.$Planet);
  // prefetchAll@12967
  onEnd.server.db.prefetchAll(ent.$Asteroid);
  // prefetchAll@12967
  onEnd.server.db.prefetchAll(st.$PlanetResourceManager);
  // prefetchAll@12967
  onEnd.server.db.prefetchAll(st.$PlanetResources);
  // prefetchAll@12967
  onEnd.server.db.prefetchAll(st.$ResourceStaticChunk);
  // prefetchAll@12967
  onEnd.server.db.prefetchAll(st.$ResourceDynamicChunk);
  reg1();
}

static function <none>() {
  // sys_exit@402
  sys_exit(-1);
}

static function <none>(_: other) {
  // initWorld@12677
  reg0.0.initWorld();
  reg0.1();
}

static function <none>(onEnd: other, _: Function) {
  reg5++;
  onEnd.1.waitLoadCount = reg5;
  if (onEnd.1.waitLoadCount > 60) {
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "Quadrant was not found, exiting");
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
    logError("spacecraft", getVersion(), "Quadrant was not found, exiting", false, new dynobj@10325(), null, null);
    // closure : <none>@37367
    // delay@2867
    return;
  }
  // closure capture
  <construct0>().0 = onEnd.1;
  // closure capture
  <construct0>().1 = reg1;
  // closure : <none>@37368
  // delay@2867
}

static function <none>(_: other) {
  // get_isQuadrantAuth@12683
  if (!reg0.0.server.get_isQuadrantAuth()) {
    if (reg0.1.sectors.array.length == 0) {
      // initWorld@12677
      reg0.0.initWorld();
    }
    return;
  }
  // syncTime@12695
  reg0.0.server.syncTime(reg0.1.globals.savedTime, true);
  if (reg0.1.sectors.array.length == 0) {
    // generateWorld@12679
    reg0.0.generateWorld();
  } else {
    // syncWorld@12680
    reg0.0.syncWorld();
  }
}

static function <none>(s: st.State) {
  // resetCurrentServer@5028
  s.resetCurrentServer(null);
}

static function <none>(_: other) {
  // get_isQuadrantAuth@12683
  if (!reg0.0.server.get_isQuadrantAuth()) {
    if (reg0.1.sectors.array.length == 0) {
      return;
    }
  }
  // closure : <none>@37372
  // iterStates@12691
  reg0.0.server.iterStates((s: st.State) -> {
    // resetCurrentServer@5028
    s.resetCurrentServer(null);
  });
  // initDone@12678
  reg0.0.initDone();
  // set_quadrant@12797
  reg0.2();
}

static function <none>(onEnd: other, _: Function) {
  // closure : <none>@37370
  // closure capture
  <construct0>().0 = onEnd.0;
  // closure capture
  <construct0>().1 = onEnd.1;
  // closure capture
  <construct0>().2 = reg1;
  // closure : <none>@37371
  // transaction@5082
  onEnd.1.transaction((_: other) -> {
    // get_isQuadrantAuth@12683
    if (!reg0.0.server.get_isQuadrantAuth()) {
      if (reg0.1.sectors.array.length == 0) {
        // initWorld@12677
        reg0.0.initWorld();
      }
      return;
    }
    // syncTime@12695
    reg0.0.server.syncTime(reg0.1.globals.savedTime, true);
    if (reg0.1.sectors.array.length == 0) {
      // generateWorld@12679
      reg0.0.generateWorld();
    } else {
      // syncWorld@12680
      reg0.0.syncWorld();
    }
  }, (_: other) -> {
    // get_isQuadrantAuth@12683
    if (!reg0.0.server.get_isQuadrantAuth()) {
      if (reg0.1.sectors.array.length == 0) {
        return;
      }
    }
    // closure : <none>@37372
    // iterStates@12691
    reg0.0.server.iterStates((s: st.State) -> {
      // resetCurrentServer@5028
      s.resetCurrentServer(null);
    });
    // initDone@12678
    reg0.0.initDone();
    // set_quadrant@12797
    reg0.2();
  });
}

static function <none>(q: other, _: st.Quadrant) {
  if (reg1 == null) {
    // get_isQuadrantAuth@12683
    if (!q.1.server.get_isQuadrantAuth()) {
      // closure : <none>@37366
      // wait@12673
      q.1.wait((onEnd: other, _: Function) -> {
        reg5++;
        onEnd.1.waitLoadCount = reg5;
        if (onEnd.1.waitLoadCount > 60) {
          // __add__@21
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 101;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace("[ERROR] " + "Quadrant was not found, exiting");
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
          logError("spacecraft", getVersion(), "Quadrant was not found, exiting", false, new dynobj@10325(), null, null);
          // closure : <none>@37367
          // delay@2867
          return;
        }
        // closure capture
        <construct0>().0 = onEnd.1;
        // closure capture
        <construct0>().1 = reg1;
        // closure : <none>@37368
        // delay@2867
      });
      return;
    }
    q = new st.Quadrant@988(q.0);
    // flushDB@12693
    q.1.server.flushDB(null);
  }
  q.1.quadrant = q;
  // closure capture
  <construct0>().0 = q.1;
  // closure capture
  <construct0>().1 = q;
  // closure : <none>@37369
  // wait@12673
  q.1.wait((onEnd: other, _: Function) -> {
    // closure : <none>@37370
    // closure capture
    <construct0>().0 = onEnd.0;
    // closure capture
    <construct0>().1 = onEnd.1;
    // closure capture
    <construct0>().2 = reg1;
    // closure : <none>@37371
    // transaction@5082
    onEnd.1.transaction((_: other) -> {
      // get_isQuadrantAuth@12683
      if (!reg0.0.server.get_isQuadrantAuth()) {
        if (reg0.1.sectors.array.length == 0) {
          // initWorld@12677
          reg0.0.initWorld();
        }
        return;
      }
      // syncTime@12695
      reg0.0.server.syncTime(reg0.1.globals.savedTime, true);
      if (reg0.1.sectors.array.length == 0) {
        // generateWorld@12679
        reg0.0.generateWorld();
      } else {
        // syncWorld@12680
        reg0.0.syncWorld();
      }
    }, (_: other) -> {
      // get_isQuadrantAuth@12683
      if (!reg0.0.server.get_isQuadrantAuth()) {
        if (reg0.1.sectors.array.length == 0) {
          return;
        }
      }
      // closure : <none>@37372
      // iterStates@12691
      reg0.0.server.iterStates((s: st.State) -> {
        // resetCurrentServer@5028
        s.resetCurrentServer(null);
      });
      // initDone@12678
      reg0.0.initDone();
      // set_quadrant@12797
      reg0.2();
    });
  });
}

static function <none>(_: Function, _: st.State) {
  reg0(reg1);
}

static function <none>(_: other): Int {
  var crc.crc = -1;
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.0.__uid && 255 && 255 >> 1 ^ -crc.crc ^ reg0.0.__uid && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 8 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 8 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 16 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 16 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 24 && 255 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 24 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 32 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 32 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 32 >> 8 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 32 >> 8 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 32 >> 16 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 32 >> 16 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 32 >> 24 && 255 >> 1 ^ -crc.crc ^ reg0.0.__uid >> 32 >> 24 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  // size@542
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.1.size() && 255 && 255 >> 1 ^ -crc.crc ^ reg0.1.size() && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.1.size() >> 8 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.1.size() >> 8 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.1.size() >> 16 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.1.size() >> 16 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.1.size() >> 24 && 255 >> 1 ^ -crc.crc ^ reg0.1.size() >> 24 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  // size@542
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.2.size() && 255 && 255 >> 1 ^ -crc.crc ^ reg0.2.size() && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.2.size() >> 8 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.2.size() >> 8 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.2.size() >> 16 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.2.size() >> 16 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.2.size() >> 24 && 255 >> 1 ^ -crc.crc ^ reg0.2.size() >> 24 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  // size@603
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.4.size() && 255 && 255 >> 1 ^ -crc.crc ^ reg0.4.size() && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.4.size() >> 8 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.4.size() >> 8 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.4.size() >> 16 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.4.size() >> 16 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.4.size() >> 24 && 255 >> 1 ^ -crc.crc ^ reg0.4.size() >> 24 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  // size@542
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.3.size() && 255 && 255 >> 1 ^ -crc.crc ^ reg0.3.size() && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.3.size() >> 8 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.3.size() >> 8 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.3.size() >> 16 && 255 && 255 >> 1 ^ -crc.crc ^ reg0.3.size() >> 16 && 255 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  crc.crc = crc.crc >> 8 ^ reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -reg5 >> 1 ^ -crc.crc ^ reg0.3.size() >> 24 && 255 >> 1 ^ -crc.crc ^ reg0.3.size() >> 24 && 255 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912 && 1 && -306674912;
  return crc.crc ^ -1;
}

static function <none>(_: other): ent.System {
  reg0.1.seed = 36969 * reg0.1.seed && 65535 + reg0.1.seed >> 16;
  reg0.1.seed2 = 18000 * reg0.1.seed2 && 65535 + reg0.1.seed2 >> 16;
  if (reg0.0.systems.array.length <= reg0.1.seed << 16 + reg0.1.seed2 && 1073741823 % reg0.0.systems.array.length) {
  }
  return reg0.0.systems.array.array[reg0.1.seed << 16 + reg0.1.seed2 && 1073741823 % reg0.0.systems.array.length];
}

static function <none>(s: hxd.Rand, _: ent.System): ent.Planet {
  s.seed = 36969 * s.seed && 65535 + s.seed >> 16;
  s.seed2 = 18000 * s.seed2 && 65535 + s.seed2 >> 16;
  if (reg1.planets.array.length <= s.seed << 16 + s.seed2 && 1073741823 % reg1.planets.array.length) {
  }
  return reg1.planets.array.array[s.seed << 16 + s.seed2 && 1073741823 % reg1.planets.array.length];
}

