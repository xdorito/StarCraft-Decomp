// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.galaxy.$PlanetOverlay extends hl.Class {
  var ref: domkit.CompPlanetOverlay;

  dynamic function getPoiResources(poiIndex: Int): hl.types.ArrayObj {
    // getList@8064
    var res = planet.res.getList(poiIndex, null, null);
    // sortResourcesByDensity@19204
    return sortResourcesByDensity(planet, res);
  }

  dynamic function getPlanetResourcesAndDeposits(): other {
    // alloc_array@333
    // <none>@334
    // alloc_array@333
    // <none>@334
    var res = {deposits: <none>(alloc_array([missing expr], 0)), resources: <none>(alloc_array([missing expr], 0))};
    // getList@8064
    while (planet.res.getList(null, null, null).length > 0) {
      if (planet.res.getList(null, null, null).length <= 0) {
        var r = null;
      }
      r = planet.res.getList(null, null, null).array[0];
      0++;
      // get@532
      var data = $Data.resource.byId.get(r);
      // get_depositItem@1340
      if (get_depositItem(data.props) != null) {
        var isDeposit = true;
      }
      isDeposit = false;
      if (isDeposit) {
        // push@64
      }
      // push@64
    }
    // sortResourcesByDensity@19204
    res.resources = sortResourcesByDensity(planet, res.resources);
    // sortResourcesByDensity@19204
    res.deposits = sortResourcesByDensity(planet, res.deposits);
    return res;
  }

  dynamic function __constructor__(galaxyMap: ui.win.menu.galaxy.GalaxyBody, parent: ui.win.menu.galaxy.Galaxy, _: h2d.Object) {
    this.galaxyMap = galaxyMap;
    // __constructor__@8666
    __constructor__(reg4, parent);
    this.beaconHud = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("planet-overlay", reg4, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("planet-overlay", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "beacon-hud"});
    this.beaconHud = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = body;
    alloc_array([missing expr], 2)[1] = galaxyMap.currentMode;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("galaxy-body-detail", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // check@14
    if (ent.$Planet.check(body.sp)) {
    }
    this.planet = null;
    // get_game@8357
    // isDiscovered@11312
    var isPlanetDiscovered = reg4.get_game().me.progress.isDiscovered(this.planet);
    if (this.poleMarker != null) {
      // clear@4446
      this.poleMarker.clear();
      if (this.poleMarker != null) {
        if (this.poleMarker.parent != null) {
          // removeChild@3915
          this.poleMarker.parent.removeChild(this.poleMarker);
        }
      }
    }
    if (!this.planet.<field92>()) {
      this.poleMarker = new lib.DebugGraphics@2350(body.obj, null);
      // setPassName@3465
      this.poleMarker.material.passes.setPassName("afterTonemapping");
      // setBlendMode@3467
      this.poleMarker.material.passes.setBlendMode([unknown enum variant]);
      // lineStyle@4447
      this.poleMarker.lineStyle(10, 14314080, null);
      // drawCircle@12661
      drawCircle(this.poleMarker, new h3d.VectorImpl@664(0, 0, [missing expr]), new h3d.VectorImpl@664(0, 0, 1), 3000, 10);
      // lineStyle@4447
      this.poleMarker.lineStyle(10, 75740145, null);
      // drawCircle@12661
      drawCircle(this.poleMarker, new h3d.VectorImpl@664(0, 0, -[missing expr]), new h3d.VectorImpl@664(0, 0, -1), 3000, 10);
    }
    if (!isPlanetDiscovered) {
      return;
    }
    // get_game@8357
    if (reg4.get_game().me.lastShip.planet == this.planet) {
      // get_game@8357
      var lastShip = reg4.get_game().me.lastShip;
      new dynobj@10325()["position"] = new h3d.VectorImpl@664(lastShip.x, lastShip.y, lastShip.z);
      // get_game@8357
      new dynobj@10325()["beacon"] = Ship(reg4.get_game().me.lastShip);
      new dynobj@10325()["discovered"] = true;
      new dynobj@10325()["location"] = this.planet;
      // get_game@8357
      // getName@6895
      new dynobj@10325()["title"] = reg4.get_game().me.getName();
      new dynobj@10325()["worldBeacon"] = true;
      var data = new dynobj@10325();
      this.player = new ui.win.menu.galaxy.Beacon@11766(data, galaxyMap, body.obj, galaxyMap.scene.scene.s2d, this.beaconHud);
    }
    while (<none>(alloc_array([missing expr], 2)).length > 0) {
      if (<none>(alloc_array([missing expr], 2)).length <= 0) {
        var poi = null;
      }
      poi = <none>(alloc_array([missing expr], 2)).array[0];
      var poiIdx = 0;
      poiIdx++;
      new dynobj@10325()["beacon"] = POI(this.planet, poiIdx);
      new dynobj@10325()["position"] = poi.pos;
      new dynobj@10325()["location"] = this.planet;
      new dynobj@10325()["title"] = reg4.get_game().me.getName();
      new dynobj@10325()["discovered"] = true;
      data = new dynobj@10325();
      if ([missing expr].length > 0) {
        while ([missing expr].length > 0) {
          if ([missing expr].length <= 0) {
            var res = null;
          }
          res = [missing expr].array[0];
          0++;
          if (true) {
          }
          new dynobj@10325()["r"] = "Unknown";
        }
      }
    }
    while (<none>(alloc_array([missing expr], 2)).length > 0) {
      if (<none>(alloc_array([missing expr], 2)).length <= 0) {
        var b = null;
      }
      b = <none>(alloc_array([missing expr], 2)).array[0];
      0++;
      if (b.exploitableDeposits.map == null) {
      }
      if (b.exploitableDeposits.map. == null) {
      }
      while (new haxe.iterators.MapKeyValueIterator@12961(b.exploitableDeposits.map).hasNext()) {
        var kind = new haxe.iterators.MapKeyValueIterator@12961(b.exploitableDeposits.map).next().key;
        var count = new haxe.iterators.MapKeyValueIterator@12961(b.exploitableDeposits.map).next().value;
        new dynobj@10325()["r"] = kind;
        new dynobj@10325()["q"] = 0;
        new dynobj@10325()["max"] = count;
        var entry = new dynobj@10325();
        while (new haxe.iterators.MapKeyValueIterator@12961(b.exploitableDeposits.map).hasNext()) {
        }
      }
      new dynobj@10325()["position"] = new h3d.VectorImpl@664(b.x, b.y, b.z);
      new dynobj@10325()["beacon"] = Building([missing expr]);
      new dynobj@10325()["location"] = this.planet;
      new dynobj@10325()["discovered"] = true;
      new dynobj@10325()["owner"] = [missing expr];
      new dynobj@10325()["title"] = kind;
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // getMaxBuildPoints@17169
      // itos@24
      // __alloc__@16
      // __add__@21
      alloc_array([missing expr], 2)[0] = {label: $Texts.building_build_points, value: "" + [missing expr] + " / " + b.getMaxBuildPoints(null)};
      new dynobj@10325()["subInfos"] = [missing expr];
      new dynobj@10325()["resourceList"] = {list: [missing expr], title: $Texts.galaxy_deposits};
      data = new dynobj@10325();
      while ([missing expr].length > 0) {
        if ([missing expr].length <= 0) {
          var ship = null;
        }
        ship = [missing expr].array[0];
        0++;
        // getName@8993
      }
    }
    if (this.planet.res.instances != null) {
      if (this.planet.res.instances == null) {
      }
      while (this.planet.res.instances.array.length > 0) {
        if (this.planet.res.instances.array.length <= 0) {
          var i = null;
        }
        i = this.planet.res.instances.array.array[0];
        var iIdx = 0;
        iIdx++;
        new dynobj@10325()["position"] = new h3d.VectorImpl@664(i.x, i.y, i.z);
        new dynobj@10325()["beacon"] = Building(i);
        new dynobj@10325()["location"] = this.planet;
        new dynobj@10325()["discovered"] = true;
        new dynobj@10325()["title"] = [missing expr].name;
        data = new dynobj@10325();
        if (true) {
          if ([missing expr] != null) {
          }
          if ([missing expr]) {
            if ([missing expr] == null) {
              var isFinished = true;
            }
          }
          isFinished = false;
          if (isFinished) {
          }
          alloc_array([missing expr], 2)[0] = {label: $Texts.building_status, value: $Texts.galaxy_accessible};
        }
      }
    }
    // closure : <none>@23856
    if (this.<none> == null) {
    } else {
      // closure : <none>@23743
    }
    while (this.planet.res.instances.array.length > 0) {
      if (this.planet.res.instances.array.length <= 0) {
        b = null;
      }
      b = this.planet.res.instances.array.array[0];
      0++;
      if (b.kind == null) {
      }
      if (true) {
      }
      new dynobj@10325()["position"] = new h3d.VectorImpl@664(b.target.x, b.target.y, b.target.z);
      new dynobj@10325()["beacon"] = Resource([missing expr]);
      new dynobj@10325()["location"] = this.planet;
      new dynobj@10325()["discovered"] = true;
      new dynobj@10325()["title"] = "BaliseBeacon";
      data = new dynobj@10325();
    }
  }

  dynamic function sortResourcesByDensity(resources: hl.types.ArrayObj): hl.types.ArrayObj {
    var progress = $Game._inst.me.progress;
    // isDiscovered@11312
    if (!progress.isDiscovered(planet)) {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    }
    // alloc_array@333
    // <none>@334
    var res = <none>(alloc_array([missing expr], 0));
    while (resources.length > 0) {
      if (resources.length <= 0) {
        var r = null;
      }
      r = resources.array[0];
      0++;
      // getCountOfKind@8065
      var c = planet.res.getCountOfKind(r);
      // push@64
    }
    // closure : <none>@23854
    if ((p1: other, p2: other) -> {
      return p2.count - p1.count;
    } == null) {
    } else {
      // closure : <none>@23855
    }
    // sort@68
    res.sort((p1: other, p2: other) -> {
      return p2.count - p1.count;
    }.<none>);
    // alloc_array@333
    // <none>@334
    while (res.length > 0) {
      if (res.length <= 0) {
        r = null;
      }
      r = res.array[0];
      0++;
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }
}

class ui.win.menu.galaxy.$PlanetInspector extends hl.Class {
  var ref: domkit.CompPlanetInspector;

  dynamic function __constructor__(data: ent.Planet, parent: other, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.head = null;
    this.icon = null;
    this.title = null;
    this.discoveredCont = null;
    this.discovered = null;
    this.owner = null;
    this.subInfoRight = null;
    this.list = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("planet-inspector", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("planet-inspector", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwincontent"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gh2";
    new dynobj@10325()["id"] = "head";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.head = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = data.beacon;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("beacon-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "icon"});
    this.icon = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "title"});
    this.title = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "discovered-cont";
    new dynobj@10325()["id"] = "discovered-cont";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.discoveredCont = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "discovered"});
    this.discovered = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gh3";
    new dynobj@10325()["id"] = "owner";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.owner = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    if (data.subInfos != null) {
      while (data.subInfos.length > 0) {
        if (data.subInfos.length <= 0) {
          var info = null;
        }
        info = data.subInfos.array[0];
        0++;
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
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
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "sub-info-right"});
        this.subInfoRight = tmp.obj;
        // set_text@8414
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("list", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "list"});
    this.list = tmp.obj;
    if (data.discovered != null) {
    }
    if (data.discovered == false) {
    }
    // set_text@8414
    if (data.discovered != null) {
    }
    if (data.discovered != null) {
      if (data.discovered) {
      }
      // set_text@8414
    }
    if (data.owner != null) {
    }
    if (data.owner != null) {
      if (data.owner.singlePlayer != null) {
      }
    }
    if (data.resourceList != null) {
    }
    if (data.resourceList.list.length > 0) {
    }
    // set_visible@3102
    if (this.list.visible) {
      // set_title@19210
      // fillResources@19212
      this.list.fillResources(planet, data.resourceList.list);
    }
  }
}

class ui.win.menu.galaxy.$WhiteNoise extends hl.Class {
  var SRC: <none>;
  var _SHADER: hxsl.SharedShader;
  var _MODULE: <none>;

  dynamic function __constructor__() {
    // __constructor__@3459
    __constructor__(this);
  }
}

class ui.win.menu.galaxy.PlanetOverlay extends ui.comp.Element {
  var galaxyMap: ui.win.menu.galaxy.Galaxy;
  var poleMarker: lib.DebugGraphics;
  var player: ui.win.menu.galaxy.Beacon;
  var planet: ent.Planet;
  var beaconHud: ui.comp.Element;
  static var ref: domkit.CompPlanetOverlay;

  static function getPoiResources(planet: ent.Planet, poiIndex: Int): hl.types.ArrayObj {
    // getList@8064
    var res = planet.res.getList(poiIndex, null, null);
    // sortResourcesByDensity@19204
    return sortResourcesByDensity(planet, res);
  }

  static function getPlanetResourcesAndDeposits(planet: ent.Planet): other {
    // alloc_array@333
    // <none>@334
    // alloc_array@333
    // <none>@334
    var res = {deposits: <none>(alloc_array([missing expr], 0)), resources: <none>(alloc_array([missing expr], 0))};
    // getList@8064
    while (planet.res.getList(null, null, null).length > 0) {
      if (planet.res.getList(null, null, null).length <= 0) {
        var r = null;
      }
      r = planet.res.getList(null, null, null).array[0];
      0++;
      // get@532
      var data = $Data.resource.byId.get(r);
      // get_depositItem@1340
      if (get_depositItem(data.props) != null) {
        var isDeposit = true;
      }
      isDeposit = false;
      if (isDeposit) {
        // push@64
      }
      // push@64
    }
    // sortResourcesByDensity@19204
    res.resources = sortResourcesByDensity(planet, res.resources);
    // sortResourcesByDensity@19204
    res.deposits = sortResourcesByDensity(planet, res.deposits);
    return res;
  }

  static function __constructor__(body: ui.win.menu.galaxy.PlanetOverlay, galaxyMap: ui.win.menu.galaxy.GalaxyBody, parent: ui.win.menu.galaxy.Galaxy, _: h2d.Object) {
    this.galaxyMap = galaxyMap;
    // __constructor__@8666
    __constructor__(reg4, parent);
    this.beaconHud = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("planet-overlay", reg4, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("planet-overlay", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "beacon-hud"});
    this.beaconHud = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = body;
    alloc_array([missing expr], 2)[1] = galaxyMap.currentMode;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("galaxy-body-detail", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // check@14
    if (ent.$Planet.check(body.sp)) {
    }
    this.planet = null;
    // get_game@8357
    // isDiscovered@11312
    var isPlanetDiscovered = reg4.get_game().me.progress.isDiscovered(this.planet);
    if (this.poleMarker != null) {
      // clear@4446
      this.poleMarker.clear();
      if (this.poleMarker != null) {
        if (this.poleMarker.parent != null) {
          // removeChild@3915
          this.poleMarker.parent.removeChild(this.poleMarker);
        }
      }
    }
    if (!this.planet.<field92>()) {
      this.poleMarker = new lib.DebugGraphics@2350(body.obj, null);
      // setPassName@3465
      this.poleMarker.material.passes.setPassName("afterTonemapping");
      // setBlendMode@3467
      this.poleMarker.material.passes.setBlendMode([unknown enum variant]);
      // lineStyle@4447
      this.poleMarker.lineStyle(10, 14314080, null);
      // drawCircle@12661
      drawCircle(this.poleMarker, new h3d.VectorImpl@664(0, 0, [missing expr]), new h3d.VectorImpl@664(0, 0, 1), 3000, 10);
      // lineStyle@4447
      this.poleMarker.lineStyle(10, 75740145, null);
      // drawCircle@12661
      drawCircle(this.poleMarker, new h3d.VectorImpl@664(0, 0, -[missing expr]), new h3d.VectorImpl@664(0, 0, -1), 3000, 10);
    }
    if (!isPlanetDiscovered) {
      return;
    }
    // get_game@8357
    if (reg4.get_game().me.lastShip.planet == this.planet) {
      // get_game@8357
      var lastShip = reg4.get_game().me.lastShip;
      new dynobj@10325()["position"] = new h3d.VectorImpl@664(lastShip.x, lastShip.y, lastShip.z);
      // get_game@8357
      new dynobj@10325()["beacon"] = Ship(reg4.get_game().me.lastShip);
      new dynobj@10325()["discovered"] = true;
      new dynobj@10325()["location"] = this.planet;
      // get_game@8357
      // getName@6895
      new dynobj@10325()["title"] = reg4.get_game().me.getName();
      new dynobj@10325()["worldBeacon"] = true;
      var data = new dynobj@10325();
      this.player = new ui.win.menu.galaxy.Beacon@11766(data, galaxyMap, body.obj, galaxyMap.scene.scene.s2d, this.beaconHud);
    }
    while (<none>(alloc_array([missing expr], 2)).length > 0) {
      if (<none>(alloc_array([missing expr], 2)).length <= 0) {
        var poi = null;
      }
      poi = <none>(alloc_array([missing expr], 2)).array[0];
      var poiIdx = 0;
      poiIdx++;
      new dynobj@10325()["beacon"] = POI(this.planet, poiIdx);
      new dynobj@10325()["position"] = poi.pos;
      new dynobj@10325()["location"] = this.planet;
      new dynobj@10325()["title"] = reg4.get_game().me.getName();
      new dynobj@10325()["discovered"] = true;
      data = new dynobj@10325();
      if ([missing expr].length > 0) {
        while ([missing expr].length > 0) {
          if ([missing expr].length <= 0) {
            var res = null;
          }
          res = [missing expr].array[0];
          0++;
          if (true) {
          }
          new dynobj@10325()["r"] = "Unknown";
        }
      }
    }
    while (<none>(alloc_array([missing expr], 2)).length > 0) {
      if (<none>(alloc_array([missing expr], 2)).length <= 0) {
        var b = null;
      }
      b = <none>(alloc_array([missing expr], 2)).array[0];
      0++;
      if (b.exploitableDeposits.map == null) {
      }
      if (b.exploitableDeposits.map. == null) {
      }
      while (new haxe.iterators.MapKeyValueIterator@12961(b.exploitableDeposits.map).hasNext()) {
        var kind = new haxe.iterators.MapKeyValueIterator@12961(b.exploitableDeposits.map).next().key;
        var count = new haxe.iterators.MapKeyValueIterator@12961(b.exploitableDeposits.map).next().value;
        new dynobj@10325()["r"] = kind;
        new dynobj@10325()["q"] = 0;
        new dynobj@10325()["max"] = count;
        var entry = new dynobj@10325();
        while (new haxe.iterators.MapKeyValueIterator@12961(b.exploitableDeposits.map).hasNext()) {
        }
      }
      new dynobj@10325()["position"] = new h3d.VectorImpl@664(b.x, b.y, b.z);
      new dynobj@10325()["beacon"] = Building([missing expr]);
      new dynobj@10325()["location"] = this.planet;
      new dynobj@10325()["discovered"] = true;
      new dynobj@10325()["owner"] = [missing expr];
      new dynobj@10325()["title"] = kind;
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // getMaxBuildPoints@17169
      // itos@24
      // __alloc__@16
      // __add__@21
      alloc_array([missing expr], 2)[0] = {label: $Texts.building_build_points, value: "" + [missing expr] + " / " + b.getMaxBuildPoints(null)};
      new dynobj@10325()["subInfos"] = [missing expr];
      new dynobj@10325()["resourceList"] = {list: [missing expr], title: $Texts.galaxy_deposits};
      data = new dynobj@10325();
      while ([missing expr].length > 0) {
        if ([missing expr].length <= 0) {
          var ship = null;
        }
        ship = [missing expr].array[0];
        0++;
        // getName@8993
      }
    }
    if (this.planet.res.instances != null) {
      if (this.planet.res.instances == null) {
      }
      while (this.planet.res.instances.array.length > 0) {
        if (this.planet.res.instances.array.length <= 0) {
          var i = null;
        }
        i = this.planet.res.instances.array.array[0];
        var iIdx = 0;
        iIdx++;
        new dynobj@10325()["position"] = new h3d.VectorImpl@664(i.x, i.y, i.z);
        new dynobj@10325()["beacon"] = Building(i);
        new dynobj@10325()["location"] = this.planet;
        new dynobj@10325()["discovered"] = true;
        new dynobj@10325()["title"] = [missing expr].name;
        data = new dynobj@10325();
        if (true) {
          if ([missing expr] != null) {
          }
          if ([missing expr]) {
            if ([missing expr] == null) {
              var isFinished = true;
            }
          }
          isFinished = false;
          if (isFinished) {
          }
          alloc_array([missing expr], 2)[0] = {label: $Texts.building_status, value: $Texts.galaxy_accessible};
        }
      }
    }
    // closure : <none>@23856
    if (this.<none> == null) {
    } else {
      // closure : <none>@23743
    }
    while (this.planet.res.instances.array.length > 0) {
      if (this.planet.res.instances.array.length <= 0) {
        b = null;
      }
      b = this.planet.res.instances.array.array[0];
      0++;
      if (b.kind == null) {
      }
      if (true) {
      }
      new dynobj@10325()["position"] = new h3d.VectorImpl@664(b.target.x, b.target.y, b.target.z);
      new dynobj@10325()["beacon"] = Resource([missing expr]);
      new dynobj@10325()["location"] = this.planet;
      new dynobj@10325()["discovered"] = true;
      new dynobj@10325()["title"] = "BaliseBeacon";
      data = new dynobj@10325();
    }
  }

  static function sortResourcesByDensity(planet: ent.Planet, resources: hl.types.ArrayObj): hl.types.ArrayObj {
    var progress = $Game._inst.me.progress;
    // isDiscovered@11312
    if (!progress.isDiscovered(planet)) {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    }
    // alloc_array@333
    // <none>@334
    var res = <none>(alloc_array([missing expr], 0));
    while (resources.length > 0) {
      if (resources.length <= 0) {
        var r = null;
      }
      r = resources.array[0];
      0++;
      // getCountOfKind@8065
      var c = planet.res.getCountOfKind(r);
      // push@64
    }
    // closure : <none>@23854
    if ((p1: other, p2: other) -> {
      return p2.count - p1.count;
    } == null) {
    } else {
      // closure : <none>@23855
    }
    // sort@68
    res.sort((p1: other, p2: other) -> {
      return p2.count - p1.count;
    }.<none>);
    // alloc_array@333
    // <none>@334
    while (res.length > 0) {
      if (res.length <= 0) {
        r = null;
      }
      r = res.array[0];
      0++;
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function onRemove() {
    // onRemove@3108
    this.onRemove();
    if (this.poleMarker != null) {
      if (this.poleMarker.flags && 32 != 0) {
        // clear@4446
        this.poleMarker.clear();
      }
    }
  }

  function update(_: Float) {
    // get_game@8357
    var ship = this.get_game().me.lastShip;
    if (this.player != null) {
      if (ship != null) {
        var shipPos = new h3d.VectorImpl@664(ship.x, ship.y, ship.z);
        this.player.data.position = shipPos;
        // getLocalUp@5499
        this.player.data.forwardPosition = new h3d.VectorImpl@664(shipPos.x + ship.rotateUpZ * ship.rotateX - ship.rotateUpX * ship.rotateZ * ship.getLocalUp().z - ship.rotateUpX * ship.rotateY - ship.rotateUpY * ship.rotateX * ship.getLocalUp().y * 10000, shipPos.y + ship.rotateUpX * ship.rotateY - ship.rotateUpY * ship.rotateX * ship.getLocalUp().x - ship.rotateUpY * ship.rotateZ - ship.rotateUpZ * ship.rotateY * ship.getLocalUp().z * 10000, shipPos.z + ship.rotateUpY * ship.rotateZ - ship.rotateUpZ * ship.rotateY * ship.getLocalUp().y - ship.rotateUpZ * ship.rotateX - ship.rotateUpX * ship.rotateZ * ship.getLocalUp().x * 10000);
      }
    }
  }
}

static function <none>(p1: other, p2: other): Int {
  return p2.count - p1.count;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(b: ui.win.menu.galaxy.PlanetOverlay, _: st.ItemBeacon): Bool {
  if (reg1.target == b.planet) {
    // hasLocation@7312
  }
  if (reg1.hasLocation()) {
  }
  return false;
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.galaxy.PlanetInspector {
  return new ui.win.menu.galaxy.PlanetInspector@11781(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.galaxy.PlanetOverlay {
  return new ui.win.menu.galaxy.PlanetOverlay@11765(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

