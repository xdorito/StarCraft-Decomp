// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ship.ResourcesInfos extends ui.comp.BaseElement {
  var unidentified: ent.PlanetResource;
  var unidentifiedDeposit: ent.PlanetResource;
  var nodeInfos: ui.win.ship.DiscoverableInfos;
  var depositInfos: ui.win.ship.DiscoverableInfos;
  var graviteInfos: ui.win.ship.GraviteInfos;
  static var ref: domkit.CompResourcesInfos;

  static function filterNodes(r: <none>): Bool {
    // get@532
    var inf = $Data.resource.byId.get(r);
    if (inf.props.depositItem == null) {
    }
    return false;
  }

  static function filterDeposits(r: <none>): Bool {
    // get@532
    var inf = $Data.resource.byId.get(r);
    if (inf.props.depositItem != null) {
    }
    return false;
  }

  static function __constructor__(parent: ui.win.ship.ResourcesInfos, _: h2d.Object) {
    // make@23864
    this.unidentified = make("Unidentified", null, null);
    // make@23864
    this.unidentifiedDeposit = make("UnidentifiedDeposit", null, null);
    // __constructor__@8366
    __constructor__(this, parent);
    this.nodeInfos = null;
    this.depositInfos = null;
    this.graviteInfos = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("resources-infos", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("resources-infos", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("discoverable-infos", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "nodeInfos"});
    this.nodeInfos = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("discoverable-infos", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "depositInfos"});
    this.depositInfos = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("gravite-infos", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "graviteInfos"});
    this.graviteInfos = tmp.obj;
  }

  function update(_: ent.Planet) {
    if (planet != null) {
      // get_game@8357
      if (this.get_game().me.currentShip != null) {
        // get_game@8357
        // getAltitude@5502
      }
    }
    if (this.get_game().me.currentShip.getAltitude() != null) {
      // getMaxAltitude@25146
    }
    // set_visible@3102
    if (this.visible) {
      // closure : filterNodes@14141
      // update@14138
      this.nodeInfos.update(planet, this.unidentified, (r: <none>) -> {
        // get@532
        var inf = $Data.resource.byId.get(r);
        if (inf.props.depositItem == null) {
        }
        return false;
      });
      // closure : filterDeposits@14142
      // update@14138
      this.depositInfos.update(planet, this.unidentifiedDeposit, (r: <none>) -> {
        // get@532
        var inf = $Data.resource.byId.get(r);
        if (inf.props.depositItem != null) {
        }
        return false;
      });
      // update@14135
      this.graviteInfos.update(planet);
    }
  }
}

class ui.win.ship.DiscoverableInfos extends ui.comp.BaseElement {
  var icon: ui.comp.BeaconIcon;
  var night: ui.comp.Icon;
  var counter: ui.comp.FmtText;
  static var ref: domkit.CompDiscoverableInfos;

  static function __constructor__(parent: ui.win.ship.DiscoverableInfos, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    this.icon = null;
    this.night = null;
    this.counter = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("discoverable-infos", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("discoverable-infos", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("beacon-icon", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icon"});
    this.icon = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Night";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "night"});
    this.night = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "counter"});
    this.counter = tmp.obj;
  }

  function update(unidentified: ent.Planet, filterFunc: ent.PlanetResource, _: Function) {
    var currentPoiIdx = -1;
    // getPOIs@8054
    while (planet.res.getPOIs().length > 0) {
      if (planet.res.getPOIs().length <= 0) {
        var poi = null;
      }
      poi = planet.res.getPOIs().array[0];
      var poiIdx = 0;
      poiIdx++;
      // get_game@8357
      // get_system@5483
      if (this.get_game().me.currentShip.rotateZ() != planet.get_system()) {
        // get_system@5483
        // get_system@5483
        // get_system@5483
      }
      // math_sqrt@15808
      var _this.x = this.get_game().me.currentShip.rotateZ().x - planet.get_system().x - planet.x * 1 / math_sqrt(0);
      var _this.y = this.get_game().me.currentShip.rotateZ().y - planet.get_system().y - planet.y * 1 / math_sqrt(0);
      var _this.z = this.get_game().me.currentShip.rotateZ().z - planet.get_system().z - planet.z * 1 / math_sqrt(0);
      // math_sqrt@15808
      var ppos.x = poi.pos.x - planet.x * 1 / math_sqrt(0);
      var ppos.y = poi.pos.y - planet.y * 1 / math_sqrt(0);
      var ppos.z = poi.pos.z - planet.z * 1 / math_sqrt(0);
      // math_acos@16705
      var distanceInRadians = math_acos(_this.x * ppos.x + _this.y * ppos.y + _this.z * ppos.z);
      currentPoiIdx = poiIdx;
      break;
    }
    if (0 <= currentPoiIdx) {
      var count = 0;
      // alloc_array@333
      // <none>@334
      // getList@8064
      while (planet.res.getList(currentPoiIdx, null, null).length > 0) {
        if (planet.res.getList(currentPoiIdx, null, null).length <= 0) {
        }
        0++;
        if (filterFunc(planet.res.getList(currentPoiIdx, null, null).array[0])) {
          // push@64
        }
      }
      var currentPoiRes = <none>(alloc_array([missing expr], 0));
      while (currentPoiRes.length > 0) {
        if (currentPoiRes.length <= 0) {
          var r = null;
        }
        r = currentPoiRes.array[0];
        0++;
        // get_game@8357
        // hasFoundResourceOnPlanet@11330
        if (this.get_game().me.progress.hasFoundResourceOnPlanet(planet, r)) {
          count++;
        }
      }
      if (currentPoiRes.length > count) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // set_text@8414
        // set_visible@3102
        // set_visible@3102
        // set_kind@8701
        // set_discovered@8704
        return;
      }
    }
    count = 0;
    var countNotInPoi = 0;
    var countNight = 0;
    // alloc_array@333
    // <none>@334
    // getList@8064
    while (planet.res.getList(null, null, null).length > 0) {
      if (planet.res.getList(null, null, null).length <= 0) {
      }
      0++;
      if (filterFunc(planet.res.getList(null, null, null).array[0])) {
        // push@64
      }
    }
    var allRes = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    // getList@8064
    while (planet.res.getList(null, true, null).length > 0) {
      if (planet.res.getList(null, true, null).length <= 0) {
      }
      0++;
      if (filterFunc(planet.res.getList(null, true, null).array[0])) {
        // push@64
      }
    }
    var notInPoisRes = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    // getList@8064
    while (planet.res.getList(null, false, true).length > 0) {
      if (planet.res.getList(null, false, true).length <= 0) {
      }
      0++;
      if (filterFunc(planet.res.getList(null, false, true).array[0])) {
        // push@64
      }
    }
    var nightRes = <none>(alloc_array([missing expr], 0));
    while (allRes.length > 0) {
      if (allRes.length <= 0) {
        r = null;
      }
      r = allRes.array[0];
      0++;
      // get_game@8357
      // hasFoundResourceOnPlanet@11330
      if (!this.get_game().me.progress.hasFoundResourceOnPlanet(planet, r)) {
        continue;
      }
      // indexOf@75
      if (0 <= notInPoisRes.indexOf(r, null)) {
        countNotInPoi++;
      }
      // indexOf@75
      if (0 <= nightRes.indexOf(r, null)) {
        countNight++;
      }
      count++;
    }
    if (countNotInPoi == notInPoisRes.length) {
      if (allRes.length > count) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // set_text@8414
        // set_visible@3102
        // set_visible@3102
        // set_kind@8701
        // set_discovered@8704
        return;
      }
    }
    var unidentifiedCount = allRes.length - count;
    // itos@24
    // __alloc__@16
    // __add__@21
    // set_text@8414
    if (reg62 > 0) {
    }
    // set_visible@3102
    if (nightRes.length > 0) {
      if (nightRes.length != countNight) {
      }
    }
    if (countNotInPoi + nightRes.length == notInPoisRes.length) {
    }
    // set_visible@3102
    // set_kind@8701
    // set_discovered@8704
  }
}

class ui.win.ship.GraviteInfos extends ui.comp.BaseElement {
  var daySideGravite: h2d.Flow;
  var daySideText: ui.comp.FmtText;
  var nightSideGravite: h2d.Flow;
  var nightSideText: ui.comp.FmtText;
  static var ref: domkit.CompGraviteInfos;

  static function __constructor__(parent: ui.win.ship.GraviteInfos, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    this.daySideGravite = null;
    this.daySideText = null;
    this.nightSideGravite = null;
    this.nightSideText = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("gravite-infos", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("gravite-infos", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gravite-side";
    new dynobj@10325()["id"] = "day-side-gravite";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.daySideGravite = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Gravite";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("resource-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "day-side-text"});
    this.daySideText = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gravite-side";
    new dynobj@10325()["id"] = "night-side-gravite";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.nightSideGravite = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Gravite";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("resource-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Night";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "night-side-text"});
    this.nightSideText = tmp.obj;
  }

  function update(_: ent.Planet) {
    if (planet != null) {
      // get_game@8357
      if (this.get_game().me.currentShip != null) {
        // hasExternalTool@8894
      }
    }
    // set_visible@3102
    if (this.visible) {
      // get_game@8357
      // getPlanetDiscovery@11319
      var disc = this.get_game().me.progress.getPlanetDiscovery(planet, null);
      var day.disc = 0;
      var day.max = 0;
      var night.disc = 0;
      var night.max = 0;
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        // thrown@23
        throw thrown("Calling client-only API on server")
      }
      if (planet.res.clientResources != null) {
      }
      if (planet.res.resources == null) {
        // alloc_array@333
        // <none>@334
      }
      while (planet.res.clientResources.length > 0) {
        if (planet.res.clientResources.length <= 0) {
          var r = null;
        }
        r = planet.res.clientResources.array[0];
        0++;
        // isType@8195
        if (!r.isType(1)) {
          continue;
        }
        // getOrbitCoordinates@5495
        var coord = planet.getOrbitCoordinates(r);
        var light = planet.<field93>(coord.lat, coord.lon, coord.alt);
        var ri = r.index;
        day.max++;
        if (disc != null) {
          // indexOf@314
          if (0 <= disc.uniqueResIds.indexOf(ri, null)) {
          }
        }
        if (null) {
          day.disc++;
        }
        night.max++;
        if (disc != null) {
          // indexOf@314
          if (0 <= disc.uniqueResIds.indexOf(ri, null)) {
          }
        }
        if (null) {
          night.disc++;
        }
      }
      if (day.max == 0) {
        if (night.max == 0) {
          // set_visible@3102
          return;
        }
      }
      if (day.max > 0) {
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
      if (night.max > 0) {
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
    }
  }
}

class ui.win.ship.$GraviteInfos extends hl.Class {
  var ref: domkit.CompGraviteInfos;

  dynamic function __constructor__(_: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    this.daySideGravite = null;
    this.daySideText = null;
    this.nightSideGravite = null;
    this.nightSideText = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("gravite-infos", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("gravite-infos", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gravite-side";
    new dynobj@10325()["id"] = "day-side-gravite";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.daySideGravite = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Gravite";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("resource-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "day-side-text"});
    this.daySideText = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gravite-side";
    new dynobj@10325()["id"] = "night-side-gravite";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.nightSideGravite = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Gravite";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("resource-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Night";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "night-side-text"});
    this.nightSideText = tmp.obj;
  }
}

class ui.win.ship.$ResourcesInfos extends hl.Class {
  var ref: domkit.CompResourcesInfos;

  dynamic function filterNodes(): Bool {
    // get@532
    var inf = $Data.resource.byId.get(r);
    if (inf.props.depositItem == null) {
    }
    return false;
  }

  dynamic function filterDeposits(): Bool {
    // get@532
    var inf = $Data.resource.byId.get(r);
    if (inf.props.depositItem != null) {
    }
    return false;
  }

  dynamic function __constructor__(_: h2d.Object) {
    // make@23864
    this.unidentified = make("Unidentified", null, null);
    // make@23864
    this.unidentifiedDeposit = make("UnidentifiedDeposit", null, null);
    // __constructor__@8366
    __constructor__(this, parent);
    this.nodeInfos = null;
    this.depositInfos = null;
    this.graviteInfos = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("resources-infos", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("resources-infos", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("discoverable-infos", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "nodeInfos"});
    this.nodeInfos = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("discoverable-infos", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "depositInfos"});
    this.depositInfos = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("gravite-infos", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "graviteInfos"});
    this.graviteInfos = tmp.obj;
  }
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.DiscoverableInfos {
  return new ui.win.ship.DiscoverableInfos@2234(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.GraviteInfos {
  return new ui.win.ship.GraviteInfos@2235(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.ResourcesInfos {
  return new ui.win.ship.ResourcesInfos@2233(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

