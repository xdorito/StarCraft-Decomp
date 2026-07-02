// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.debug.$DebugPlanet extends hl.Class {
  var ref: domkit.CompDebugPlanet;

  dynamic function __constructor__() {
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
  }
}

class ui.win.debug.$DebugPlanetContent extends hl.Class {

  dynamic function __constructor__(parent: ent.Planet, _: h2d.Object) {
    this.planet = planet;
    // __constructor__@8666
    __constructor__(this, parent);
    this.init();
  }
}

class ui.win.debug.$DebugPlanetSpaceBases extends hl.Class {
  var ref: domkit.CompDebugPlanetSpaceBases;

  dynamic function __constructor__(parent: ent.Planet, _: h2d.Object) {
    // __constructor__@22195
    __constructor__(this, planet, parent);
  }
}

class ui.win.debug.$DebugPlanetResources extends hl.Class {
  var ref: domkit.CompDebugPlanetResources;

  dynamic function __constructor__(parent: ent.Planet, _: h2d.Object) {
    this.group = true;
    // __constructor__@22195
    __constructor__(this, planet, parent);
  }
}

class ui.win.debug.$DebugResourceItem extends hl.Class {
  var ref: domkit.CompDebugResourceItem;

  dynamic function __constructor__(info: <none>, parent: other, _: h2d.Object) {
    if (this.onPoiClick == null) {
      // closure : onPoiClick@22212
      this.onPoiClick = this.onPoiClick;
    }
    // __constructor__@8666
    __constructor__(reg5, parent);
    this.count = null;
    // alloc_array@333
    // <none>@334
    this.poiContainer = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.pois = <none>(alloc_array([missing expr], 0));
    this.button = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-resource-item", reg5, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-resource-item", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "res"});
    if (res == null) {
    }
    // __add__@21
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "count";
    new dynobj@10325()["id"] = "count";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.count = tmp.obj;
    // itos@24
    // __alloc__@16
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // set_text@8414
    while (info.places.length > 0) {
      var i = 0;
      i++;
      if (i == 0) {
        var classes = "not-poi-count";
      }
      classes = "poi-count";
      if (info.places.length <= i) {
      }
      if (info.places.array[i].count == 0) {
        var count = "";
      }
      if (info.places.length <= i) {
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      count = "" + info.places.array[i].count;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "poiContainer"});
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "pois"});
      // push@64
      // set_text@8414
      // appendClasses@3805
      tmp.appendClasses(classes, null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "button"});
    this.button = tmp.obj;
    // set_text@10293
    if (info.totalCount > 0) {
    }
    this.count.alpha = 0;
    var sum = 0;
    while (info.places.length > 0) {
      i = 0;
      i++;
      if (info.places.length <= i) {
      }
      sum = sum + info.places.array[i].count;
      if (this.poiContainer.length <= i) {
      }
      if (info.places.length <= i) {
      }
      // toggleClass@3797
      this.poiContainer.array[i].dom.toggleClass("error", info.places.array[i].error);
      if (this.pois.length <= i) {
      }
      if (info.places.length <= i) {
      }
      // toggleClass@3797
      this.pois.array[i].dom.toggleClass("discovered", info.places.array[i].discovered);
      if (i == 0) {
        continue;
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // resolve@551
      var bgInf = $Data.resource.resolve("ColorPOI" + i - 1 % 5 + 1, null, null);
      if (bgInf.color != null) {
        // get_data@17864
        if (get_data(bgInf.color).colors.length <= 0) {
        }
        if (this.pois.length <= i) {
        }
      }
    }
    if (sum != info.totalCount) {
    }
    while (this.poiContainer.length > 0) {
      i = 0;
      i++;
      if (this.poiContainer.length <= i) {
      }
      // closure capture
      <construct0>().0 = i;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@22230
    }
  }
}

class ui.win.debug.$DebugSpaceBaseContent extends hl.Class {
  var ref: domkit.CompDebugSpaceBaseContent;

  dynamic function __constructor__(parent: ent.SpaceBase, _: h2d.Object) {
    this.spaceBase = spaceBase;
    // __constructor__@8666
    __constructor__(this, parent);
    var buildings = spaceBase.buildings;
    if (spaceBase != null) {
    }
    if (null != null) {
    }
    var networks = if (null != null) {
      null;
    } else {
      // alloc_array@333
      // <none>@334
      <none>(alloc_array([missing expr], 0));
    };
    // getRoutes@17501
    var routes = spaceBase.droneSystem.getRoutes(null, null, null);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-space-base-content", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-space-base-content", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "header"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // getName@17154
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "options"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@10293
    // closure : teleport@22221
    tmp.obj.onClick = this.teleport;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "buildingsSection"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "buildings"});
    if (buildings == null) {
    }
    while (buildings.array.length > 0) {
      reg34++;
      if (buildings.array.length <= 0) {
        var b = null;
      }
      b = buildings.array.array[0];
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // getBuildingInfo@22222
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "networksSection"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "networksContainer"});
    while (networks.length > 0) {
      if (networks.length <= 0) {
        var n = null;
      }
      n = networks.array[0];
      var i = 0;
      i++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "network"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "network-stats"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // ftos@618
      // __alloc__@16
      // __add__@21
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // ftos@618
      // __alloc__@16
      // __add__@21
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // ftos@618
      // __alloc__@16
      // __add__@21
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // ftos@618
      // __alloc__@16
      // __add__@21
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // ftos@618
      // __alloc__@16
      // __add__@21
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "network-power-storages"});
      while (n.powerStorages.length > 0) {
        if (n.powerStorages.length <= 0) {
          var powerStorage = null;
        }
        powerStorage = n.powerStorages.array[0];
        0++;
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // closure capture
        <construct0>().0 = powerStorage;
        // closure capture
        <construct0>().1 = tmp;
        // closure : <none>@22268
        // registerBind@8360
        this.registerBind((_: other) -> {
          // getName@5656
          // __add__@21
          // __add__@21
          // ftos@618
          // __alloc__@16
          // __add__@21
          // set_text@8414
        });
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "dronesSection"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "routes"});
    while (routes.length > 0) {
      if (routes.length <= 0) {
        var r = null;
      }
      r = routes.array[0];
      var rIdx = 0;
      rIdx++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "route"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // getName@5656
      // __add__@21
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // getName@5656
      // __add__@21
      // set_text@8414
    }
  }
}

class ui.win.debug.$DebugSpaceBaseItem extends hl.Class {
  var ref: domkit.CompDebugSpaceBaseItem;

  dynamic function __constructor__(parent: ent.SpaceBase, _: h2d.Object) {
    this.spaceBase = spaceBase;
    // __constructor__@8666
    __constructor__(this, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-space-base-item", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-space-base-item", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // getName@17154
    // set_text@8414
  }
}

class ui.win.debug.DebugPlanet extends ui.Window {
  var planet: ent.Planet;
  var content: h2d.Flow;
  static var ref: domkit.CompDebugPlanet;

  static function __constructor__(_: ui.win.debug.DebugPlanet) {
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
  }

  function init() {
    // init@10236
    this.init();
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
      // get_game@8357
      this.planet = this.get_game().me.currentShip.planet;
    } else {
      // get_game@8357
      // getCurrentPlanet@10092
      this.planet = this.get_game().me.persona.getCurrentPlanet();
    }
    var seed = if (this.planet != null) {
      this.planet.__uid;
    } else {
      null;
    };
    this.content = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-planet", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-planet", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    if (seed == null) {
    } else {
      // string@388
    }
    // __add__@21
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tabs"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@10293
    // closure : showResources@15910
    tmp.obj.onClick = this.showResources;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@10293
    // closure : showSpaceBases@15909
    tmp.obj.onClick = this.showSpaceBases;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@10293
    // closure : showPlanetInfo@15911
    tmp.obj.onClick = this.showPlanetInfo;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "content";
    new dynobj@10325()["id"] = "content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.content = tmp.obj;
    if (this.planet != null) {
      // showResources@15910
      this.showResources();
    }
  }

  function showSpaceBases() {
    // removeChildren@8328
    this.content.removeChildren();
  }

  function showResources() {
    // removeChildren@8328
    this.content.removeChildren();
  }

  function showPlanetInfo() {
    if (this.planet == null) {
      return;
    }
    // removeChildren@8328
    this.content.removeChildren();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var copyRec = <none>(alloc_array([missing expr], 1));
    // closure : <none>@22206
    if (copyRec.length <= 0) {
      // __expand@84
      copyRec.__expand(0);
    }
    copyRec.array[0] = copyRec.<none>;
    var t = new h2d.Text@1108(get(), this.content);
    if (copyRec.length <= 0) {
    }
    // print@16673
  }
}

class ui.win.debug.DebugPlanetContent extends ui.comp.Element {
  var planet: ent.Planet;

  static function __constructor__(planet: ui.win.debug.DebugPlanetContent, parent: ent.Planet, _: h2d.Object) {
    this.planet = planet;
    // __constructor__@8666
    __constructor__(this, parent);
    this.init();
  }

  function init() {}
}

class ui.win.debug.DebugPlanetSpaceBases extends ui.win.debug.DebugPlanetContent {
  var leftContent: h2d.Flow;
  var rightContent: h2d.Flow;
  static var ref: domkit.CompDebugPlanetSpaceBases;

  static function __constructor__(planet: ui.win.debug.DebugPlanetSpaceBases, parent: ent.Planet, _: h2d.Object) {
    // __constructor__@22195
    __constructor__(this, planet, parent);
  }

  function selectSpaceBase(_: ent.SpaceBase) {
    // removeChildren@8328
    this.rightContent.removeChildren();
  }

  function init() {
    // init@22194
    this.init();
    var spaceBases = if (this.planet != null) {
      if (this.planet.spaceBases == null) {
        null;
      } else {
        this.planet.spaceBases.array;
      };
    } else {
      null;
    };
    if (spaceBases != null) {
    } else {
      // alloc_array@333
      // <none>@334
      spaceBases = <none>(alloc_array([missing expr], 0));
    }
    this.leftContent = null;
    this.rightContent = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-planet-space-bases", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-planet-space-bases", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "leftContent"});
    this.leftContent = tmp.obj;
    while (spaceBases.length > 0) {
      if (spaceBases.length <= 0) {
        var s = null;
      }
      s = spaceBases.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = s;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("debug-space-base-item", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = s;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@22225
      tmp.obj.onClick = (_: other) -> {
        // selectSpaceBase@22196
        reg0.1.selectSpaceBase(reg0.0);
      };
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "rightContent"});
    this.rightContent = tmp.obj;
    if (spaceBases.length > 0) {
      if (spaceBases.length <= 0) {
      }
      // selectSpaceBase@22196
      this.selectSpaceBase(spaceBases.array[0]);
    }
  }
}

class ui.win.debug.DebugPlanetResources extends ui.win.debug.DebugPlanetContent {
  var resources: hl.types.ArrayObj;
  var group: Bool;
  static var ref: domkit.CompDebugPlanetResources;

  static function __constructor__(planet: ui.win.debug.DebugPlanetResources, parent: ent.Planet, _: h2d.Object) {
    this.group = true;
    // __constructor__@22195
    __constructor__(this, planet, parent);
  }

  function init() {
    // init@22194
    reg1.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-planet-resources", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-planet-resources", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    if (this.group) {
    }
    // set_text@10293
    // closure : toggleGroup@22201
    tmp.obj.onClick = reg1.toggleGroup;
    if (this.planet == null) {
      return;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // thrown@23
      throw thrown("Calling client-only API on server")
    }
    if (this.planet.res.clientResources != null) {
    }
    if (this.planet.res.resources == null) {
      // alloc_array@333
      // <none>@334
    }
    if (this.planet.res.clientResources != null) {
    } else {
      // alloc_array@333
      // <none>@334
    }
    this.resources = <none>(alloc_array([missing expr], 0));
    if (this.group) {
      // getPOIs@8054
      var pois = this.planet.res.getPOIs();
      var resMap = new haxe.ds.StringMap@137();
      while (this.resources.length > 0) {
        if (this.resources.length <= 0) {
          var r = null;
        }
        r = this.resources.array[0];
        0++;
        // exists@534
        if (!resMap.exists(r.<field86>())) {
          // alloc_array@333
          // <none>@334
          var arr = <none>(alloc_array([missing expr], 0));
          var i = 0;
          while (pois.length + 1 > i) {
            i++;
            // push@64
          }
          var ri = {availableCount: 0, places: arr, totalCount: 0};
          // set@533
          resMap.set(r.<field86>(), ri);
        }
        // get@532
        ri = resMap.get(r.<field86>());
        ri.totalCount++;
        ri.totalCount = ri.totalCount;
        // isEmpty@8191
        if (!r.isEmpty()) {
          ri.availableCount = ri.availableCount + 1;
        }
        // getPoiIndex@8170
        var poiIdx = r.getPoiIndex();
        if (poiIdx != null) {
          if (ri.places.length <= poiIdx + 1) {
          }
          ri.places.array[poiIdx + 1].count++;
          ri.places.array[poiIdx + 1].count = ri.places.array[poiIdx + 1].count;
        }
        if (ri.places.length <= 0) {
        }
        ri.places.array[0].count++;
        ri.places.array[0].count = ri.places.array[0].count;
      }
      if (resMap == null) {
      } else {
        if (resMap. == null) {
        }
      }
      while (new haxe.iterators.MapKeyValueIterator@12961(resMap).hasNext()) {
        r = new haxe.iterators.MapKeyValueIterator@12961(resMap).next().key;
        var m = new haxe.iterators.MapKeyValueIterator@12961(resMap).next().value;
        while (m.places.length > 1) {
          i = 1;
          i++;
          if (m.places.length <= i) {
          }
          if (m.places.array[i].count == 0) {
            continue;
          }
          if (m.places.length <= i) {
          }
          // get_game@8357
          // hasFoundResourceOnPlanet@11330
          m.places.array[i].discovered = reg1.get_game().me.progress.hasFoundResourceOnPlanet(this.planet, r);
          // getList@8064
          // getMainResource@22209
          // indexOf@75
          if (m.places.length <= i) {
          }
          if (this.planet.res.getList(i - 1, null, null).indexOf(getMainResource(r), null) == -1) {
          }
          m.places.array[i].error = false;
        }
      }
      // alloc_array@333
      // <none>@334
      var sorted = <none>(alloc_array([missing expr], 0));
      if (resMap == null) {
      } else {
        if (resMap. == null) {
        }
      }
      while (new haxe.iterators.MapKeyValueIterator@12961(resMap).hasNext()) {
        r = new haxe.iterators.MapKeyValueIterator@12961(resMap).next().key;
        i = new haxe.iterators.MapKeyValueIterator@12961(resMap).next().value;
        // push@64
      }
      // closure : <none>@22210
      if ((a: other, b: other) -> {
        if (b.kind > a.kind) {
          return -1;
        }
        return 1;
      } == null) {
      } else {
        // closure : <none>@22211
      }
      // sort@68
      sorted.sort((a: other, b: other) -> {
        if (b.kind > a.kind) {
          return -1;
        }
        return 1;
      }.<none>);
      while (sorted.length > 0) {
        if (sorted.length <= 0) {
          var e = null;
        }
        e = sorted.array[0];
        0++;
        var item = new ui.win.debug.DebugResourceItem@14052(e.kind, e.info, reg1);
        // closure capture
        <construct0>().0 = e;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@22215
        item.button.onClick = (_: other) -> {
          // teleportRandom@22202
          reg0.1.teleportRandom(reg0.0.kind, null);
        };
        // closure capture
        <construct0>().0 = e;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@22216
        item.onPoiClick = (index: other, _: Int) -> {
          // teleportRandom@22202
          index.1.teleportRandom(index.0.kind, reg1);
        };
      }
    } else {
      while (this.resources.length > 0) {
        if (this.resources.length <= 0) {
          r = null;
        }
        r = this.resources.array[0];
        0++;
        // alloc_array@333
        // <none>@334
        item = new ui.win.debug.DebugResourceItem@14052(r.<field86>(), {availableCount: 0, places: <none>(alloc_array([missing expr], 0)), totalCount: 0}, reg1);
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = r;
        // closure : <none>@22217
        item.button.onClick = (_: other) -> {
          // teleport@22203
          reg0.0.teleport(reg0.1);
        };
      }
    }
  }

  function toggleGroup() {
    this.group = !this.group;
    // removeChildren@8328
    this.removeChildren();
    // init@22200
    this.init();
  }

  function teleportRandom(poiIndex: <none>, _: other) {
    // alloc_array@333
    // <none>@334
    var res = <none>(alloc_array([missing expr], 0));
    if (poiIndex != null) {
      if (poiIndex != null) {
      }
      var idx = if (poiIndex == -1) {
        null;
      } else {
        poiIndex;
      };
      // alloc_array@333
      // <none>@334
      res = <none>(alloc_array([missing expr], 0));
      while (this.resources.length > 0) {
        if (this.resources.length <= 0) {
        }
        0++;
        if (this.resources.array[0].<field86>() == kind) {
          // getPoiIndex@8170
          if (this.resources.array[0].getPoiIndex() == idx) {
            // push@64
          }
        }
      }
    } else {
      // alloc_array@333
      // <none>@334
      res = <none>(alloc_array([missing expr], 0));
      while (this.resources.length > 0) {
        if (this.resources.length <= 0) {
        }
        0++;
        if (this.resources.array[0].<field86>() == kind) {
          // push@64
        }
      }
    }
    if (res.length > 0) {
      if (null == null) {
        // random@386
      } else {
        null.seed = 36969 * null.seed && 65535 + null.seed >> 16;
        null.seed2 = 18000 * null.seed2 && 65535 + null.seed2 >> 16;
      }
      if (res.length <= null.seed << 16 + null.seed2 && 1073741823 % res.length) {
      }
      // teleport@22203
      this.teleport(res.array[null.seed << 16 + null.seed2 && 1073741823 % res.length]);
    }
  }

  function teleport(_: ent.PlanetResource) {
    var pos = if (res.planet.<field92>()) {
      new h3d.VectorImpl@664(res.x, res.y, res.z);
    } else {
      // get_game@8357
      if (this.get_game().me.currentShip == null) {
      }
      // getSnappedTerrainPositionFromPos@22218
      getSnappedTerrainPositionFromPos(new h3d.VectorImpl@664(res.x, res.y, res.z), res.planet, 50);
    };
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
    }
    // adminSetPosition@8812
    this.get_game().me.persona.adminSetPosition(pos);
  }
}

class ui.win.debug.DebugResourceItem extends ui.comp.Element {
  var count: ui.comp.FmtText;
  var poiContainer: hl.types.ArrayObj;
  var pois: hl.types.ArrayObj;
  var button: ui.comp.Button;
  static var ref: domkit.CompDebugResourceItem;

  dynamic function onPoiClick(_: Int) {}

  static function __constructor__(res: ui.win.debug.DebugResourceItem, info: <none>, parent: other, _: h2d.Object) {
    if (this.onPoiClick == null) {
      // closure : onPoiClick@22212
      this.onPoiClick = this.onPoiClick;
    }
    // __constructor__@8666
    __constructor__(reg5, parent);
    this.count = null;
    // alloc_array@333
    // <none>@334
    this.poiContainer = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.pois = <none>(alloc_array([missing expr], 0));
    this.button = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-resource-item", reg5, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-resource-item", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "res"});
    if (res == null) {
    }
    // __add__@21
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "count";
    new dynobj@10325()["id"] = "count";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.count = tmp.obj;
    // itos@24
    // __alloc__@16
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // set_text@8414
    while (info.places.length > 0) {
      var i = 0;
      i++;
      if (i == 0) {
        var classes = "not-poi-count";
      }
      classes = "poi-count";
      if (info.places.length <= i) {
      }
      if (info.places.array[i].count == 0) {
        var count = "";
      }
      if (info.places.length <= i) {
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      count = "" + info.places.array[i].count;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "poiContainer"});
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "pois"});
      // push@64
      // set_text@8414
      // appendClasses@3805
      tmp.appendClasses(classes, null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "button"});
    this.button = tmp.obj;
    // set_text@10293
    if (info.totalCount > 0) {
    }
    this.count.alpha = 0;
    var sum = 0;
    while (info.places.length > 0) {
      i = 0;
      i++;
      if (info.places.length <= i) {
      }
      sum = sum + info.places.array[i].count;
      if (this.poiContainer.length <= i) {
      }
      if (info.places.length <= i) {
      }
      // toggleClass@3797
      this.poiContainer.array[i].dom.toggleClass("error", info.places.array[i].error);
      if (this.pois.length <= i) {
      }
      if (info.places.length <= i) {
      }
      // toggleClass@3797
      this.pois.array[i].dom.toggleClass("discovered", info.places.array[i].discovered);
      if (i == 0) {
        continue;
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // resolve@551
      var bgInf = $Data.resource.resolve("ColorPOI" + i - 1 % 5 + 1, null, null);
      if (bgInf.color != null) {
        // get_data@17864
        if (get_data(bgInf.color).colors.length <= 0) {
        }
        if (this.pois.length <= i) {
        }
      }
    }
    if (sum != info.totalCount) {
    }
    while (this.poiContainer.length > 0) {
      i = 0;
      i++;
      if (this.poiContainer.length <= i) {
      }
      // closure capture
      <construct0>().0 = i;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@22230
    }
  }
}

class ui.win.debug.DebugSpaceBaseContent extends ui.comp.Element {
  var spaceBase: ent.SpaceBase;
  static var ref: domkit.CompDebugSpaceBaseContent;

  static function __constructor__(spaceBase: ui.win.debug.DebugSpaceBaseContent, parent: ent.SpaceBase, _: h2d.Object) {
    this.spaceBase = spaceBase;
    // __constructor__@8666
    __constructor__(this, parent);
    var buildings = spaceBase.buildings;
    if (spaceBase != null) {
    }
    if (null != null) {
    }
    var networks = if (null != null) {
      null;
    } else {
      // alloc_array@333
      // <none>@334
      <none>(alloc_array([missing expr], 0));
    };
    // getRoutes@17501
    var routes = spaceBase.droneSystem.getRoutes(null, null, null);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-space-base-content", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-space-base-content", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "header"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // getName@17154
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "options"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@10293
    // closure : teleport@22221
    tmp.obj.onClick = this.teleport;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "buildingsSection"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "buildings"});
    if (buildings == null) {
    }
    while (buildings.array.length > 0) {
      reg34++;
      if (buildings.array.length <= 0) {
        var b = null;
      }
      b = buildings.array.array[0];
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // getBuildingInfo@22222
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "networksSection"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "networksContainer"});
    while (networks.length > 0) {
      if (networks.length <= 0) {
        var n = null;
      }
      n = networks.array[0];
      var i = 0;
      i++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "network"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "network-stats"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // ftos@618
      // __alloc__@16
      // __add__@21
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // ftos@618
      // __alloc__@16
      // __add__@21
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // ftos@618
      // __alloc__@16
      // __add__@21
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // ftos@618
      // __alloc__@16
      // __add__@21
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // ftos@618
      // __alloc__@16
      // __add__@21
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "network-power-storages"});
      while (n.powerStorages.length > 0) {
        if (n.powerStorages.length <= 0) {
          var powerStorage = null;
        }
        powerStorage = n.powerStorages.array[0];
        0++;
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // closure capture
        <construct0>().0 = powerStorage;
        // closure capture
        <construct0>().1 = tmp;
        // closure : <none>@22268
        // registerBind@8360
        this.registerBind((_: other) -> {
          // getName@5656
          // __add__@21
          // __add__@21
          // ftos@618
          // __alloc__@16
          // __add__@21
          // set_text@8414
        });
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "dronesSection"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "routes"});
    while (routes.length > 0) {
      if (routes.length <= 0) {
        var r = null;
      }
      r = routes.array[0];
      var rIdx = 0;
      rIdx++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "route"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // getName@5656
      // __add__@21
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // getName@5656
      // __add__@21
      // set_text@8414
    }
  }

  function teleport() {
    // get_game@8357
    if (this.get_game().me.currentShip == null) {
    }
    // getSnappedTerrainPositionFromPos@22218
    var pos = getSnappedTerrainPositionFromPos(new h3d.VectorImpl@664(this.spaceBase.x, this.spaceBase.y, this.spaceBase.z), this.spaceBase.planet, 50);
    // get_game@8357
    if (this.get_game().me.currentShip != null) {
    }
    // adminSetPosition@8812
    this.get_game().me.persona.adminSetPosition(pos);
  }

  function getBuildingInfo(_: ent.b.BaseBuilding): <none> {
    // alloc_array@333
    // <none>@334
    var networkNames = <none>(alloc_array([missing expr], 0));
    if (this.spaceBase != null) {
    }
    if (null != null) {
    }
    if (null != null) {
    } else {
      // alloc_array@333
      // <none>@334
    }
    while (<none>(alloc_array([missing expr], 0)).length > 0) {
      if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        var n = null;
      }
      n = <none>(alloc_array([missing expr], 0)).array[0];
      var i = 0;
      i++;
      // contains@73
      if (n.allBuildings.contains(b)) {
        // itos@24
        // __alloc__@16
        // __add__@21
        // push@64
      }
    }
    // getName@5656
    // __add__@21
    // __add__@21
    // join@61
    // __add__@21
    // __add__@21
    var text = "" + b.getName() + " [" + networkNames.join(", ") + "]";
    return text;
  }
}

static function <none>(o: hl.types.ArrayObj, _: Dynamic): Dynamic {
  // typeof@15985
  if (typeof(reg1) != [unknown enum variant]) {
    // isOfType@387
    if (isOfType(reg1, hl.types.$ArrayBase)) {
      var arr = reg1;
      // alloc_array@333
      // <none>@334
      // alloc@626
      while (arr.get_length() > 0) {
        // get_length@552
        var v = arr.array(0);
        0++;
        if (o.length <= 0) {
        }
        // push@559
      }
      return alloc(<none>(alloc_array([missing expr], 0)), true);
    }
    return reg1;
  }
  var r = new dynobj@10325();
  // fields@15986
  while (fields(reg1).length > 0) {
    if (fields(reg1).length <= 0) {
      var f = null;
    }
    f = fields(reg1).array[0];
    0++;
    // field@15987
    v = field(reg1, f);
    if (v == null) {
      continue;
    }
    if (o.length <= 0) {
    }
    // setField@15989
    setField(r, f, o.array[0](v));
  }
  return r;
}

static function <none>(a: other, b: other): Int {
  if (b.kind > a.kind) {
    return -1;
  }
  return 1;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  // teleportRandom@22202
  reg0.1.teleportRandom(reg0.0.kind, null);
}

static function <none>(index: other, _: Int) {
  // teleportRandom@22202
  index.1.teleportRandom(index.0.kind, reg1);
}

static function <none>(_: other) {
  // teleport@22203
  reg0.0.teleport(reg0.1);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugPlanetResources {
  return new ui.win.debug.DebugPlanetResources@14026(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  // selectSpaceBase@22196
  reg0.1.selectSpaceBase(reg0.0);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugPlanetSpaceBases {
  return new ui.win.debug.DebugPlanetSpaceBases@14025(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  reg0.1.onPoiClick(reg0.0 - 1);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugResourceItem {
  return new ui.win.debug.DebugResourceItem@14052(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugSpaceBaseContent {
  return new ui.win.debug.DebugSpaceBaseContent@14060(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugSpaceBaseItem {
  return new ui.win.debug.DebugSpaceBaseItem@14064(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

