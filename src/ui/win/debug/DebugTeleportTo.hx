// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.debug.$DebugTeleportTo extends hl.Class {
  var ref: domkit.CompDebugTeleportTo;

  dynamic function __constructor__() {
    // makeRootFrames@15933
    // __constructor__@15932
    __constructor__(this, this.makeRootFrames(), null, null);
  }
}

class ui.win.debug.$DebugTeleportFrame extends hl.Class {
  var ref: domkit.CompDebugTeleportFrame;

  dynamic function __constructor__(anchorX: hl.types.ArrayObj, anchorY: other, _: other) {
    this.expand = null;
    this.frames = frames;
    this.anchorX = anchorX;
    this.anchorY = anchorY;
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.debug.DebugTeleportFrame extends ui.Window {
  var frames: hl.types.ArrayObj;
  var expand: ui.win.debug.DebugTeleportFrame;
  var anchorX: other;
  var anchorY: other;
  static var ref: domkit.CompDebugTeleportFrame;

  static function __constructor__(frames: ui.win.debug.DebugTeleportFrame, anchorX: hl.types.ArrayObj, anchorY: other, _: other) {
    this.expand = null;
    this.frames = frames;
    this.anchorX = anchorX;
    this.anchorY = anchorY;
    // __constructor__@10257
    __constructor__(this);
  }

  function get_currentSystem(): ent.System {
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
    }
    if (this.get_game().me.persona.cinematicSystem != null) {
      return this.get_game().me.persona.cinematicSystem;
    }
    return this.get_game().me.persona.currentSystem;
  }

  function lookupStation(): ent.b.Station {
    // closure : <none>@22303
    var _lookupInSystem = (sys: ent.System) -> {
      if (sys.buildings == null) {
      }
      while (sys.buildings.array.length > 0) {
        reg5++;
        if (sys.buildings.array.length <= 0) {
          var b = null;
        }
        b = sys.buildings.array.array[0];
        // isOfType@387
        if (isOfType(b, ent.b.$Station)) {
          return b;
        }
      }
      return null;
    };
    // closure : <none>@22304
    var _lookupInSector = _lookupInSystem.<none>;
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
    }
    if (this.get_game().me.persona.cinematicSystem != null) {
    }
    var st = _lookupInSystem(this.get_game().me.persona.currentSystem);
    if (st != null) {
      return st;
    }
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
    }
    if (this.get_game().me.persona.cinematicSystem != null) {
    }
    st = _lookupInSector(this.get_game().me.persona.currentSystem.sector);
    if (st != null) {
      return st;
    }
    // get_game@8357
    if (this.get_game().state.quadrant.sectors == null) {
    }
    while (this.get_game().state.quadrant.sectors.array.length > 0) {
      reg25++;
      if (this.get_game().state.quadrant.sectors.array.length <= 0) {
        var sec = null;
      }
      sec = this.get_game().state.quadrant.sectors.array.array[0];
      st = _lookupInSector(sec);
      if (st != null) {
        return st;
      }
    }
    return null;
  }

  function lookupEntity(_: <none>): ent.Entity {
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
    }
    if (this.get_game().me.persona.cinematicSystem != null) {
    }
    if (this.get_game().me.persona.currentSystem.planets == null) {
    }
    while (this.get_game().me.persona.currentSystem.planets.array.length > 0) {
      reg13++;
      if (this.get_game().me.persona.currentSystem.planets.array.length <= 0) {
        var p = null;
      }
      p = this.get_game().me.persona.currentSystem.planets.array.array[0];
      // getInstanceEntrance@7211
      var b = p.getInstanceEntrance(id, null);
      if (b != null) {
        return b;
      }
    }
    // lookupStation@15924
    return this.lookupStation();
  }

  function onTeleport(into: other, _: Bool) {
    var target = loc.target;
    if (target == null) {
      if (loc.instance != null) {
        // lookupEntity@15925
        target = this.lookupEntity(loc.instance);
      }
    }
    // get_game@8357
    // getService@12765
    var tp = this.get_game().state.getService(st.service.$Teleport);
    if (loc.instance != null) {
    }
    // closure capture
    <construct0>().0 = loc;
    // closure capture
    <construct0>().1 = reg12;
    // closure capture
    <construct0>().2 = target;
    // closure capture
    <construct0>().3 = tp;
    // closure capture
    <construct0>().4 = this;
    // closure : <none>@22305
    // adminTeleport@16979
    adminTeleport(tp, target, into, null, (success: other, _: Bool) -> {
      // check@14
      var planet = if (ent.$Planet.check(success.2)) {
        success.2;
      } else {
        null;
      };
      // get_game@8357
      var ship = success.4.get_game().shipCtrl.ship;
      if (ship != null) {
        var currPos = new h3d.VectorImpl@664(ship.x, ship.y, ship.z);
        if (planet != null) {
          // isBelowGround@22306
          if (isBelowGround(currPos, planet)) {
            // getSnappedTerrainPositionFromPos@22218
            var snappedPos = getSnappedTerrainPositionFromPos(new h3d.VectorImpl@664(ship.x, ship.y, ship.z), planet, 100);
            // adminSetPosition@8812
            ship.adminSetPosition(snappedPos);
          }
        }
      }
      if (success.0.instance != null) {
        if (planet != null) {
          var timer = new haxe.Timer@311(100);
          // alloc_bytes@14396
          alloc_bytes(4)[0 << 2] = 50;
          0++;
          // allocI32@53
          var count = allocI32(alloc_bytes(4), 1);
          // closure capture
          <construct0>().0 = success.0;
          // closure capture
          <construct0>().1 = success.1;
          // closure capture
          <construct0>().2 = success.3;
          // closure capture
          <construct0>().3 = planet;
          // closure capture
          <construct0>().4 = timer;
          // closure capture
          <construct0>().5 = count;
          // closure : <none>@22307
          timer.run = (_: other) -> {
            if (reg0.3.groundBuildings != null) {
              // stop@2829
              reg0.4.stop();
              if (reg0.3.groundBuildings == null) {
              }
              while (reg0.3.groundBuildings.array.length > 0) {
                reg8++;
                if (reg0.3.groundBuildings.array.length <= 0) {
                  var b = null;
                }
                b = reg0.3.groundBuildings.array.array[0];
                // check@14
                if (ent.b.$InstanceEntrance.check(b)) {
                  var entrance = b;
                }
                entrance = null;
                if (entrance != null) {
                  // fromKind@811
                  if (entrance.instanceType == fromKind(reg0.0.instance)) {
                    // adminTeleport@16979
                    adminTeleport(reg0.2, b, reg0.1, null, null);
                  }
                }
              }
            }
            if (reg0.5.length <= 0) {
              // __expand@332
              reg0.5.__expand(0);
            }
            reg0.5.bytes[0 << 2]--;
            reg0.5.bytes[0 << 2] = reg0.5.bytes[0 << 2];
            if (reg0.5.length <= 0) {
            }
            if (reg0.5.bytes[0 << 2] <= 0) {
              // stop@2829
              reg0.4.stop();
            }
          };
        } else {
          // isOfType@387
          if (isOfType(success.2, ent.b.$Station)) {
            var st = success.2;
            // adminEnterInstance@16977
            success.3.adminEnterInstance(st, success.0.instance, null);
          }
        }
      }
      // get_game@8357
      // toggleWindow@13704
    });
  }

  function sync(_: h2d.RenderContext) {
    // sync@8362
    this.sync(ctx);
    if (this.anchorX != null) {
      this.posChanged = true;
      this.x = this.anchorX;
    }
    if (this.anchorY != null) {
      this.posChanged = true;
      this.y = this.anchorY;
      // get_height@2974
      var wh = getInstance().get_height();
      this.posChanged = true;
      this.y = wh - this.calculatedHeight;
    }
  }

  function onRemove() {
    // onRemove@10245
    this.onRemove();
    // closeExpand@15930
    this.closeExpand();
  }

  function onExpand(subs: ui.comp.Button, fixed: hl.types.ArrayObj, _: Bool) {
    // closeExpand@15930
    this.closeExpand();
    if (subs != null) {
    }
    if (null != null) {
      if (null > 0) {
        this.expand = new ui.win.debug.DebugTeleportFrame@10503(subs, this.x + this.calculatedWidth - 1, btn.absY - 28);
      }
    }
  }

  function closeExpand() {
    if (this.expand != null) {
      if (this.expand != null) {
        if (this.expand.parent != null) {
          this.expand.parent.visible(this.expand);
        }
      }
      this.expand = null;
    }
  }

  function init() {
    // init@10236
    reg1.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-teleport-frame", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-teleport-frame", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "list"});
    while (this.frames.length > 0) {
      if (this.frames.length <= 0) {
        var f = null;
      }
      f = this.frames.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "frame"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (f.customClass != null) {
        // __add__@21
      }
      // appendClasses@3805
      tmp.appendClasses("", null);
      while (f.locs.length > 0) {
        if (f.locs.length <= 0) {
          var l = null;
        }
        l = f.locs.array[0];
        0++;
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "loc"});
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = null;
        alloc_array([missing expr], 2)[1] = l.label;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
        // closure capture
        <construct0>().0 = l;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@22308
        tmp.obj.onClick = (_: other) -> {
          // onTeleport@15926
          reg0.1.onTeleport(reg0.0, false);
        };
        // closure capture
        <construct0>().0 = l;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@22309
        tmp.obj.onRightClick = (_: other) -> {
          // onTeleport@15926
          reg0.1.onTeleport(reg0.0, true);
        };
        // closure capture
        <construct0>().0 = l;
        // closure capture
        <construct0>().1 = tmp;
        // closure capture
        <construct0>().2 = this;
        // closure : <none>@22310
        tmp.obj.onOver = (_: other) -> {
          // onExpand@15929
          reg0.2.onExpand(reg0.1.obj, reg0.0.subs, false);
        };
        if (l.subs != null) {
        }
        if (null != null) {
          if (null > 0) {
            // alloc_array@333
            // <none>@334
            // alloc@626
            // createNew@3842
            tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ico"});
            // get@532
            // getTile@13707
            var __attrib = ui.$BaseUI.current.getTile($Data.icon.byId.get("RightExpand").icon);
            // set_src@18779
            set_src(tmp.obj, __attrib);
            // initStyle@3802
            tmp.initStyle("src", __attrib);
          }
        }
        if (l.icons != null) {
          while (l.icons.length > 0) {
            if (l.icons.length <= 0) {
              var t = null;
            }
            t = l.icons.array[0];
            0++;
            // alloc_array@333
            // <none>@334
            // alloc@626
            // createNew@3842
            tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "attr-ico"});
            // set_src@18779
            set_src(tmp.obj, t);
            // initStyle@3802
            tmp.initStyle("src", t);
          }
        }
      }
    }
  }
}

class ui.win.debug.DebugTeleportTo extends ui.win.debug.DebugTeleportFrame {
  static var ref: domkit.CompDebugTeleportTo;

  static function __constructor__(_: ui.win.debug.DebugTeleportTo) {
    // makeRootFrames@15933
    // __constructor__@15932
    __constructor__(this, this.makeRootFrames(), null, null);
  }

  function makeRootFrames(): hl.types.ArrayObj {
    // alloc_array@333
    // alloc_array@333
    new dynobj@10325()["label"] = "Instances";
    // alloc_array@333
    // getInstances@15935
    alloc_array([missing expr], 1)[0] = {customClass: "instances", label: "Instances", locs: this.getInstances()};
    // <none>@334
    new dynobj@10325()["subs"] = <none>(alloc_array([missing expr], 1));
    alloc_array([missing expr], 2)[0] = new dynobj@10325();
    new dynobj@10325()["label"] = "Stations";
    // alloc_array@333
    // getStations@15934
    alloc_array([missing expr], 1)[0] = {customClass: "stations", label: "Stations", locs: this.getStations()};
    // <none>@334
    new dynobj@10325()["subs"] = <none>(alloc_array([missing expr], 1));
    alloc_array([missing expr], 2)[1] = new dynobj@10325();
    // <none>@334
    alloc_array([missing expr], 5)[0] = {customClass: "shortcuts", label: "Shortcuts", locs: <none>(alloc_array([missing expr], 2))};
    // getSectors@15936
    alloc_array([missing expr], 5)[1] = {customClass: "sectors", label: "Sectors", locs: this.getSectors()};
    // getSystems@15937
    alloc_array([missing expr], 5)[2] = {customClass: "systems", label: "Systems", locs: this.getSystems(null)};
    // getPlanets@15938
    alloc_array([missing expr], 5)[3] = {customClass: "planets", label: "Planets", locs: this.getPlanets(null)};
    // getBuildings@15939
    alloc_array([missing expr], 5)[4] = {customClass: "buildings", label: "Buildings", locs: this.getBuildings(null)};
    // <none>@334
    return <none>(alloc_array([missing expr], 5));
  }

  function getStations(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var l = <none>(alloc_array([missing expr], 0));
    // get_game@8357
    if (this.get_game().state.quadrant.sectors == null) {
    }
    while (this.get_game().state.quadrant.sectors.array.length > 0) {
      reg14++;
      if (this.get_game().state.quadrant.sectors.array.length <= 0) {
        var sec = null;
      }
      sec = this.get_game().state.quadrant.sectors.array.array[0];
      if (sec.systems == null) {
      }
      while (sec.systems.array.length > 0) {
        reg15++;
        if (sec.systems.array.length <= 0) {
          var sys = null;
        }
        sys = sec.systems.array.array[0];
        if (sys.buildings == null) {
        }
        while (sys.buildings.array.length > 0) {
          reg21++;
          if (sys.buildings.array.length <= 0) {
            var b = null;
          }
          b = sys.buildings.array.array[0];
          // isOfType@387
          if (isOfType(b, ent.b.$Station)) {
            new dynobj@10325()["label"] = b.<field86>();
            new dynobj@10325()["target"] = b;
            // push@64
          }
        }
      }
    }
    // closure : <none>@22313
    if ((a: other, b: other) -> {
      if (b.label > a.label) {
        return -1;
      }
      return 1;
    } == null) {
    } else {
      // closure : <none>@22314
    }
    // sort@68
    l.sort((a: other, b: other) -> {
      if (b.label > a.label) {
        return -1;
      }
      return 1;
    }.<none>);
    return l;
  }

  function getInstances(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var l = <none>(alloc_array([missing expr], 0));
    // lookupStation@15924
    var st = this.lookupStation();
    var prev = null;
    // alloc_array@333
    // <none>@334
    var insts = <none>(alloc_array([missing expr], 0));
    while ($Data.instance.all.length > 0) {
      reg15++;
      if ($Data.instance.all.length <= 0) {
        var i = null;
      }
      i = $Data.instance.all.array[0];
      // push@64
    }
    // closure : <none>@22315
    if ((i1: other, i2: other) -> {
      // dyn_compare@16406
      return dyn_compare(i1.id, i2.id);
    } == null) {
    } else {
      // closure : <none>@22316
    }
    // sort@68
    insts.sort((i1: other, i2: other) -> {
      // dyn_compare@16406
      return dyn_compare(i1.id, i2.id);
    }.<none>);
    while ($Data.instance.all.length > 0) {
      reg15++;
      if ($Data.instance.all.length <= 0) {
        i = null;
      }
      i = $Data.instance.all.array[0];
      if (i.id == null) {
      }
      // __add__@21
      new dynobj@10325()["label"] = "" + i.id;
      new dynobj@10325()["target"] = st;
      new dynobj@10325()["instance"] = i.id;
      var loc = new dynobj@10325();
      if (prev != null) {
        // startsWith@15800
        if (startsWith(loc.label, prev.label)) {
          if (prev.subs == null) {
            // alloc_array@333
            new dynobj@10325()["label"] = "Similars";
            // alloc_array@333
            // obj_copy@16411
            alloc_array([missing expr], 1)[0] = obj_copy(prev);
            // <none>@334
            new dynobj@10325()["locs"] = <none>(alloc_array([missing expr], 1));
            alloc_array([missing expr], 1)[0] = new dynobj@10325();
            // <none>@334
            prev.subs = <none>(alloc_array([missing expr], 1));
          }
          if (prev.subs.length <= 0) {
          }
          // push@64
          continue;
        }
      }
      prev = loc;
      // push@64
    }
    return l;
  }

  function getSectors(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var l = <none>(alloc_array([missing expr], 0));
    // get_game@8357
    if (this.get_game().state.quadrant.sectors == null) {
    }
    while (this.get_game().state.quadrant.sectors.array.length > 0) {
      reg12++;
      if (this.get_game().state.quadrant.sectors.array.length <= 0) {
        var s = null;
      }
      s = this.get_game().state.quadrant.sectors.array.array[0];
      // alloc_array@333
      new dynobj@10325()["label"] = "Systems";
      // getSystems@15937
      new dynobj@10325()["locs"] = this.getSystems(s);
      alloc_array([missing expr], 1)[0] = new dynobj@10325();
      // <none>@334
      var subs = <none>(alloc_array([missing expr], 1));
      // getName@11646
      new dynobj@10325()["label"] = s.getName();
      new dynobj@10325()["target"] = s;
      new dynobj@10325()["subs"] = subs;
      // push@64
    }
    return l;
  }

  function getSystems(_: st.Sector): hl.types.ArrayObj {
    if (sector != null) {
    } else {
      // get_game@8357
      if (this.get_game().me.currentShip != null) {
      }
      if (this.get_game().me.persona.cinematicSystem != null) {
      }
      sector = this.get_game().me.persona.currentSystem.sector;
    }
    // alloc_array@333
    // <none>@334
    var l = <none>(alloc_array([missing expr], 0));
    if (sector.systems == null) {
    }
    while (sector.systems.array.length > 0) {
      reg19++;
      if (sector.systems.array.length <= 0) {
        var s = null;
      }
      s = sector.systems.array.array[0];
      // alloc_array@333
      new dynobj@10325()["label"] = "Planets";
      // getPlanets@15938
      new dynobj@10325()["locs"] = this.getPlanets(s);
      alloc_array([missing expr], 2)[0] = new dynobj@10325();
      // getBuildings@15939
      alloc_array([missing expr], 2)[1] = {label: "Buildings", locs: this.getBuildings(s)};
      // <none>@334
      var subs = <none>(alloc_array([missing expr], 2));
      // getName@5534
      new dynobj@10325()["label"] = s.getName();
      new dynobj@10325()["target"] = s;
      new dynobj@10325()["subs"] = subs;
      // push@64
    }
    // closure : <none>@22317
    if ((a: other, b: other) -> {
      if (b.label > a.label) {
        return -1;
      }
      return 1;
    } == null) {
    } else {
      // closure : <none>@22314
    }
    // sort@68
    l.sort((a: other, b: other) -> {
      if (b.label > a.label) {
        return -1;
      }
      return 1;
    }.<none>);
    return l;
  }

  function getPlanets(_: ent.System): hl.types.ArrayObj {
    if (system != null) {
    } else {
      // get_game@8357
      if (this.get_game().me.currentShip != null) {
      }
      if (this.get_game().me.persona.cinematicSystem != null) {
      }
      system = this.get_game().me.persona.currentSystem;
    }
    // alloc_array@333
    // <none>@334
    var l = <none>(alloc_array([missing expr], 0));
    if (system.planets == null) {
    }
    while (system.planets.array.length > 0) {
      reg19++;
      if (system.planets.array.length <= 0) {
        var p = null;
      }
      p = system.planets.array.array[0];
      // alloc_array@333
      // <none>@334
      var subs = <none>(alloc_array([missing expr], 0));
      if (p.groundBuildings != null) {
        if (p.groundBuildings.array.length > 0) {
          // alloc_array@333
          // <none>@334
          var locs = <none>(alloc_array([missing expr], 0));
          if (p.groundBuildings == null) {
          }
          while (p.groundBuildings.array.length > 0) {
            reg20++;
            if (p.groundBuildings.array.length <= 0) {
              var e = null;
            }
            e = p.groundBuildings.array.array[0];
            new dynobj@10325()["label"] = e.<field86>();
            new dynobj@10325()["target"] = e;
            // push@64
          }
          new dynobj@10325()["label"] = "Building";
          new dynobj@10325()["locs"] = locs;
          // push@64
        }
      }
      if (p.instances != null) {
        // alloc_array@333
        // <none>@334
        locs = <none>(alloc_array([missing expr], 0));
        if (p.instances == null) {
        }
        while (p.instances.array.length > 0) {
          reg20++;
          if (p.instances.array.length <= 0) {
            var i = 0;
          }
          i = p.instances.array.bytes[0 << 3];
          // get@809
          if (get(i) != null) {
          }
          // get@809
          if (null == null) {
          }
          // __add__@21
          new dynobj@10325()["label"] = "" + null;
          new dynobj@10325()["target"] = p;
          if (get(i) != null) {
          }
          new dynobj@10325()["instance"] = null;
          // push@64
        }
        new dynobj@10325()["label"] = "Instances";
        new dynobj@10325()["locs"] = locs;
        // push@64
      }
      // alloc_array@333
      // <none>@334
      var icons = <none>(alloc_array([missing expr], 0));
      while (p.inf.attributes.length > 0) {
        reg20++;
        if (p.inf.attributes.length <= 0) {
          var a = null;
        }
        a = p.inf.attributes.array[0];
        // get_attribute@1418
        var att = get_attribute(a);
        if (att.icon != null) {
          // getTile@13707
          // push@64
        }
        if (att.id != "PlanetWater") {
          if (att.id != "PlanetWaterLow") {
          }
        }
        if (att.id == "PlanetWaterHigh") {
          // loadCache@11798
          // toTile@7803
          // push@64
        }
      }
      new dynobj@10325()["label"] = p.<field86>();
      new dynobj@10325()["target"] = p;
      new dynobj@10325()["subs"] = subs;
      if (icons.length > 0) {
      }
      new dynobj@10325()["icons"] = null;
      // push@64
    }
    // closure : <none>@22318
    if ((a: other, b: other) -> {
      if (b.label > a.label) {
        return -1;
      }
      return 1;
    } == null) {
    } else {
      // closure : <none>@22314
    }
    // sort@68
    l.sort((a: other, b: other) -> {
      if (b.label > a.label) {
        return -1;
      }
      return 1;
    }.<none>);
    return l;
  }

  function getBuildings(_: ent.System): hl.types.ArrayObj {
    if (system != null) {
    } else {
      // get_game@8357
      if (this.get_game().me.currentShip != null) {
      }
      if (this.get_game().me.persona.cinematicSystem != null) {
      }
      system = this.get_game().me.persona.currentSystem;
    }
    // alloc_array@333
    // <none>@334
    var l = <none>(alloc_array([missing expr], 0));
    if (system.buildings == null) {
    }
    while (system.buildings.array.length > 0) {
      reg18++;
      if (system.buildings.array.length <= 0) {
        var b = null;
      }
      b = system.buildings.array.array[0];
      new dynobj@10325()["label"] = b.<field86>();
      new dynobj@10325()["target"] = b;
      var e = new dynobj@10325();
      if (e.label == "") {
        e.label = b.soInf.id;
      }
      // push@64
    }
    // get_game@8357
    switch (this.get_game().me.persona.location.constructorIndex) {
      case 2:
        var p = this.get_game().me.persona.location.0;
        if (p.groundBuildings != null) {
          if (p.groundBuildings == null) {
          }
          while (p.groundBuildings.array.length > 0) {
            reg18++;
            if (p.groundBuildings.array.length <= 0) {
              b = null;
            }
            b = p.groundBuildings.array.array[0];
            new dynobj@10325()["label"] = b.<field86>();
            new dynobj@10325()["target"] = b;
            // push@64
          }
        }
      case 3:
        e = this.get_game().me.persona.location.0;
        if (e.planet != null) {
        }
        if (null != null) {
          if (e.planet != null) {
          }
          if (null == null) {
          }
          while (null.array.length > 0) {
            reg18++;
            if (null.array.length <= 0) {
              b = null;
            }
            b = null.array.array[0];
            new dynobj@10325()["label"] = b.<field86>();
            new dynobj@10325()["target"] = b;
            // push@64
          }
        }
    }
    // closure : <none>@22319
    if ((a: other, b: other) -> {
      if (b.label > a.label) {
        return -1;
      }
      return 1;
    } == null) {
    } else {
      // closure : <none>@22314
    }
    // sort@68
    l.sort((a: other, b: other) -> {
      if (b.label > a.label) {
        return -1;
      }
      return 1;
    }.<none>);
    return l;
  }

  function init() {
    // init@15931
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-teleport-to", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-teleport-to", null);
    }
  }
}

static function <none>(sys: ent.System): ent.Building {
  if (sys.buildings == null) {
  }
  while (sys.buildings.array.length > 0) {
    reg5++;
    if (sys.buildings.array.length <= 0) {
      var b = null;
    }
    b = sys.buildings.array.array[0];
    // isOfType@387
    if (isOfType(b, ent.b.$Station)) {
      return b;
    }
  }
  return null;
}

static function <none>(sec: Function, _: st.Sector): ent.Building {
  if (reg1.systems == null) {
  }
  while (reg1.systems.array.length > 0) {
    reg6++;
    if (reg1.systems.array.length <= 0) {
      var sys = null;
    }
    sys = reg1.systems.array.array[0];
    var st = sec(sys);
    if (st != null) {
      return st;
    }
  }
  return null;
}

static function <none>(_: other) {
  if (reg0.3.groundBuildings != null) {
    // stop@2829
    reg0.4.stop();
    if (reg0.3.groundBuildings == null) {
    }
    while (reg0.3.groundBuildings.array.length > 0) {
      reg8++;
      if (reg0.3.groundBuildings.array.length <= 0) {
        var b = null;
      }
      b = reg0.3.groundBuildings.array.array[0];
      // check@14
      if (ent.b.$InstanceEntrance.check(b)) {
        var entrance = b;
      }
      entrance = null;
      if (entrance != null) {
        // fromKind@811
        if (entrance.instanceType == fromKind(reg0.0.instance)) {
          // adminTeleport@16979
          adminTeleport(reg0.2, b, reg0.1, null, null);
        }
      }
    }
  }
  if (reg0.5.length <= 0) {
    // __expand@332
    reg0.5.__expand(0);
  }
  reg0.5.bytes[0 << 2]--;
  reg0.5.bytes[0 << 2] = reg0.5.bytes[0 << 2];
  if (reg0.5.length <= 0) {
  }
  if (reg0.5.bytes[0 << 2] <= 0) {
    // stop@2829
    reg0.4.stop();
  }
}

static function <none>(success: other, _: Bool) {
  // check@14
  var planet = if (ent.$Planet.check(success.2)) {
    success.2;
  } else {
    null;
  };
  // get_game@8357
  var ship = success.4.get_game().shipCtrl.ship;
  if (ship != null) {
    var currPos = new h3d.VectorImpl@664(ship.x, ship.y, ship.z);
    if (planet != null) {
      // isBelowGround@22306
      if (isBelowGround(currPos, planet)) {
        // getSnappedTerrainPositionFromPos@22218
        var snappedPos = getSnappedTerrainPositionFromPos(new h3d.VectorImpl@664(ship.x, ship.y, ship.z), planet, 100);
        // adminSetPosition@8812
        ship.adminSetPosition(snappedPos);
      }
    }
  }
  if (success.0.instance != null) {
    if (planet != null) {
      var timer = new haxe.Timer@311(100);
      // alloc_bytes@14396
      alloc_bytes(4)[0 << 2] = 50;
      0++;
      // allocI32@53
      var count = allocI32(alloc_bytes(4), 1);
      // closure capture
      <construct0>().0 = success.0;
      // closure capture
      <construct0>().1 = success.1;
      // closure capture
      <construct0>().2 = success.3;
      // closure capture
      <construct0>().3 = planet;
      // closure capture
      <construct0>().4 = timer;
      // closure capture
      <construct0>().5 = count;
      // closure : <none>@22307
      timer.run = (_: other) -> {
        if (reg0.3.groundBuildings != null) {
          // stop@2829
          reg0.4.stop();
          if (reg0.3.groundBuildings == null) {
          }
          while (reg0.3.groundBuildings.array.length > 0) {
            reg8++;
            if (reg0.3.groundBuildings.array.length <= 0) {
              var b = null;
            }
            b = reg0.3.groundBuildings.array.array[0];
            // check@14
            if (ent.b.$InstanceEntrance.check(b)) {
              var entrance = b;
            }
            entrance = null;
            if (entrance != null) {
              // fromKind@811
              if (entrance.instanceType == fromKind(reg0.0.instance)) {
                // adminTeleport@16979
                adminTeleport(reg0.2, b, reg0.1, null, null);
              }
            }
          }
        }
        if (reg0.5.length <= 0) {
          // __expand@332
          reg0.5.__expand(0);
        }
        reg0.5.bytes[0 << 2]--;
        reg0.5.bytes[0 << 2] = reg0.5.bytes[0 << 2];
        if (reg0.5.length <= 0) {
        }
        if (reg0.5.bytes[0 << 2] <= 0) {
          // stop@2829
          reg0.4.stop();
        }
      };
    } else {
      // isOfType@387
      if (isOfType(success.2, ent.b.$Station)) {
        var st = success.2;
        // adminEnterInstance@16977
        success.3.adminEnterInstance(st, success.0.instance, null);
      }
    }
  }
  // get_game@8357
  // toggleWindow@13704
}

static function <none>(_: other) {
  // onTeleport@15926
  reg0.1.onTeleport(reg0.0, false);
}

static function <none>(_: other) {
  // onTeleport@15926
  reg0.1.onTeleport(reg0.0, true);
}

static function <none>(_: other) {
  // onExpand@15929
  reg0.2.onExpand(reg0.1.obj, reg0.0.subs, false);
}

static function <none>(a: other, b: other): Int {
  if (b.label > a.label) {
    return -1;
  }
  return 1;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(i1: other, i2: other): Int {
  // dyn_compare@16406
  return dyn_compare(i1.id, i2.id);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(a: other, b: other): Int {
  if (b.label > a.label) {
    return -1;
  }
  return 1;
}

static function <none>(a: other, b: other): Int {
  if (b.label > a.label) {
    return -1;
  }
  return 1;
}

static function <none>(a: other, b: other): Int {
  if (b.label > a.label) {
    return -1;
  }
  return 1;
}

