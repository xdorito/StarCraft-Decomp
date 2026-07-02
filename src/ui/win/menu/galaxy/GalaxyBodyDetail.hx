// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.galaxy.$GalaxyBodyDetail extends hl.Class {
  var ref: domkit.CompGalaxyBodyDetail;

  dynamic function __constructor__(mode: ui.win.menu.galaxy.GalaxyBody, parent: other, _: h2d.Object) {
    this.body = body;
    // __constructor__@8666
    __constructor__(this, parent);
    this.headerName = null;
    this.headerSub = null;
    this.sector = null;
    this.sectorName = null;
    this.level = null;
    this.levelValue = null;
    this.distance = null;
    this.distanceValue = null;
    this.graviteInfos = null;
    this.owner = null;
    this.listsContainer = null;
    this.conditionsList = null;
    this.resourcesList = null;
    this.depositsList = null;
    this.stationsList = null;
    this.basesList = null;
    this.floorsList = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("galaxy-body-detail", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("galaxy-body-detail", null);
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
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "header-name"});
    this.headerName = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "header-sub"});
    this.headerSub = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gh3 line";
    new dynobj@10325()["id"] = "sector";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.sector = tmp.obj;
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
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "sector-name"});
    this.sectorName = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gh3 line";
    new dynobj@10325()["id"] = "level";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.level = tmp.obj;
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
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "level-value"});
    this.levelValue = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gh3 line";
    new dynobj@10325()["id"] = "distance";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.distance = tmp.obj;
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
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "distance-value"});
    this.distanceValue = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("gravite-infos", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "graviteInfos"});
    this.graviteInfos = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gh3 line";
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
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "lists-container"});
    this.listsContainer = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.galaxy_conditions;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("list", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "conditions-list"});
    this.conditionsList = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.galaxy_resources;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("list", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "resources-list"});
    this.resourcesList = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.galaxy_deposits;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("list", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "deposits-list"});
    this.depositsList = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.galaxy_stations;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("list", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "stations-list"});
    this.stationsList = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.corpo_bases;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("list", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "bases-list"});
    this.basesList = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.galaxy_floors;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("list", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "floors-list"});
    this.floorsList = tmp.obj;
    if (mode != null) {
      switch (mode.constructorIndex) {
        case 0:
          // addClass@3794
          this.dom.addClass("galaxy");
        case 1:
          // addClass@3794
          this.dom.addClass("system");
        case 2:
          // addClass@3794
          this.dom.addClass("planet");
      }
    }
    // set_visible@3102
    // set_visible@3102
    // set_visible@3102
    // set_visible@3102
    // set_visible@3102
    // set_visible@3102
    // set_visible@3102
    // get_isDiscovered@23852
    if (this.get_isDiscovered()) {
    }
    // set_text@8414
    // get_system@23849
    if (this.get_system() != null) {
      // get_system@23849
      // getIdentifier@5549
      // set_text@8414
      // get_game@8357
      // get_system@23849
      // isSectorDiscovered@11313
      if (this.get_game().me.progress.isSectorDiscovered(this.get_system().sector)) {
        // get_system@23849
        // getName@11646
      }
      // set_text@8414
      var sectorLevel = 0;
      // get_system@23849
      if (this.get_system().sector.inf.props.requirements != null) {
        // get_system@23849
        while (this.get_system().sector.inf.props.requirements.length > 0) {
          reg39++;
          if (this.get_system().sector.inf.props.requirements.length <= 0) {
            var r = null;
          }
          r = this.get_system().sector.inf.props.requirements.array[0];
          if (r.attribute == "Exploration") {
            sectorLevel = r.level;
            break;
          }
        }
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
      // get_game@8357
      // getAttributeLevel@11332
      if (reg38 > this.get_game().me.progress.getAttributeLevel("Exploration")) {
        // addClass@3794
        this.level.dom.addClass("bad");
      }
      // get_game@8357
      if (this.get_game().me.currentShip != null) {
      }
      var curSystem = if (this.get_game().me.persona.cinematicSystem != null) {
        this.get_game().me.persona.cinematicSystem;
      } else {
        this.get_game().me.persona.currentSystem;
      };
      // get_system@23849
      if (curSystem != this.get_system()) {
        // get_system@23849
        // rawDistance@5420
        var dist = $Const.DISTANCE_TO_NANOPARSEC * curSystem.rawDistance(this.get_system());
        // fmtDistance@514
        // set_text@8414
      }
      // get_isDiscovered@23852
      if (this.get_isDiscovered()) {
        // fillBases@23845
        this.fillBases();
        // fillStations@23846
        this.fillStations();
        // fillConditions@23842
        this.fillConditions();
      }
    }
    // get_planet@23850
    if (this.get_planet() != null) {
      // get_game@8357
      // get_planet@23850
      // isDiscovered@11312
      if (this.get_game().me.progress.isDiscovered(this.get_planet())) {
        // get_planet@23850
        // getPlanetResourcesAndDeposits@19203
        var res = getPlanetResourcesAndDeposits(this.get_planet());
        // fillResources@23843
        this.fillResources(res.resources);
        // fillDeposits@23844
        this.fillDeposits(res.deposits);
      }
      // fillBases@23845
      this.fillBases();
      // fillConditions@23842
      this.fillConditions();
      // get_planet@23850
      // update@14135
      this.graviteInfos.update(this.get_planet());
      // get_isDiscovered@23852
      if (this.get_isDiscovered()) {
        // get_planet@23850
      }
      // set_text@8414
      // get_planet@23850
      if (!this.get_planet().<field92>()) {
        // check@14
        var planetObj = if (prefab.planet.$PlanetObject.check(body.obj)) {
          body.obj;
        } else {
          null;
        };
        if (planetObj.heightManager == null) {
          // createHeightManager@7376
          planetObj.createHeightManager();
        }
        // getWaterCoverageFactor@7724
        var waterCoverageFactor = planetObj.heightManager.getWaterCoverageFactor(planetObj);
        var waterCoveragePercentage = waterCoverageFactor * 100;
      }
      // set_text@8414
    }
    // get_station@23851
    if (this.get_station() != null) {
      // set_text@8414
      // get_isDiscovered@23852
      if (this.get_isDiscovered()) {
        // fillFloors@23847
        this.fillFloors();
      }
    }
  }
}

class ui.win.menu.galaxy.GalaxyBodyDetail extends ui.comp.Element {
  var body: ui.win.menu.galaxy.GalaxyBody;
  var headerName: ui.comp.FmtText;
  var headerSub: ui.comp.FmtText;
  var sector: h2d.Flow;
  var sectorName: ui.comp.FmtText;
  var level: h2d.Flow;
  var levelValue: ui.comp.FmtText;
  var distance: h2d.Flow;
  var distanceValue: ui.comp.FmtText;
  var graviteInfos: ui.win.ship.GraviteInfos;
  var owner: h2d.Flow;
  var listsContainer: h2d.Flow;
  var conditionsList: ui.win.menu.galaxy.List;
  var resourcesList: ui.win.menu.galaxy.List;
  var depositsList: ui.win.menu.galaxy.List;
  var stationsList: ui.win.menu.galaxy.List;
  var basesList: ui.win.menu.galaxy.List;
  var floorsList: ui.win.menu.galaxy.List;
  static var ref: domkit.CompGalaxyBodyDetail;

  static function __constructor__(body: ui.win.menu.galaxy.GalaxyBodyDetail, mode: ui.win.menu.galaxy.GalaxyBody, parent: other, _: h2d.Object) {
    this.body = body;
    // __constructor__@8666
    __constructor__(this, parent);
    this.headerName = null;
    this.headerSub = null;
    this.sector = null;
    this.sectorName = null;
    this.level = null;
    this.levelValue = null;
    this.distance = null;
    this.distanceValue = null;
    this.graviteInfos = null;
    this.owner = null;
    this.listsContainer = null;
    this.conditionsList = null;
    this.resourcesList = null;
    this.depositsList = null;
    this.stationsList = null;
    this.basesList = null;
    this.floorsList = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("galaxy-body-detail", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("galaxy-body-detail", null);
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
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "header-name"});
    this.headerName = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "header-sub"});
    this.headerSub = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gh3 line";
    new dynobj@10325()["id"] = "sector";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.sector = tmp.obj;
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
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "sector-name"});
    this.sectorName = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gh3 line";
    new dynobj@10325()["id"] = "level";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.level = tmp.obj;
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
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "level-value"});
    this.levelValue = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gh3 line";
    new dynobj@10325()["id"] = "distance";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.distance = tmp.obj;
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
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "distance-value"});
    this.distanceValue = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("gravite-infos", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "graviteInfos"});
    this.graviteInfos = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gh3 line";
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
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "lists-container"});
    this.listsContainer = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.galaxy_conditions;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("list", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "conditions-list"});
    this.conditionsList = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.galaxy_resources;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("list", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "resources-list"});
    this.resourcesList = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.galaxy_deposits;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("list", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "deposits-list"});
    this.depositsList = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.galaxy_stations;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("list", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "stations-list"});
    this.stationsList = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.corpo_bases;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("list", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "bases-list"});
    this.basesList = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = $Texts.galaxy_floors;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("list", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "floors-list"});
    this.floorsList = tmp.obj;
    if (mode != null) {
      switch (mode.constructorIndex) {
        case 0:
          // addClass@3794
          this.dom.addClass("galaxy");
        case 1:
          // addClass@3794
          this.dom.addClass("system");
        case 2:
          // addClass@3794
          this.dom.addClass("planet");
      }
    }
    // set_visible@3102
    // set_visible@3102
    // set_visible@3102
    // set_visible@3102
    // set_visible@3102
    // set_visible@3102
    // set_visible@3102
    // get_isDiscovered@23852
    if (this.get_isDiscovered()) {
    }
    // set_text@8414
    // get_system@23849
    if (this.get_system() != null) {
      // get_system@23849
      // getIdentifier@5549
      // set_text@8414
      // get_game@8357
      // get_system@23849
      // isSectorDiscovered@11313
      if (this.get_game().me.progress.isSectorDiscovered(this.get_system().sector)) {
        // get_system@23849
        // getName@11646
      }
      // set_text@8414
      var sectorLevel = 0;
      // get_system@23849
      if (this.get_system().sector.inf.props.requirements != null) {
        // get_system@23849
        while (this.get_system().sector.inf.props.requirements.length > 0) {
          reg39++;
          if (this.get_system().sector.inf.props.requirements.length <= 0) {
            var r = null;
          }
          r = this.get_system().sector.inf.props.requirements.array[0];
          if (r.attribute == "Exploration") {
            sectorLevel = r.level;
            break;
          }
        }
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
      // get_game@8357
      // getAttributeLevel@11332
      if (reg38 > this.get_game().me.progress.getAttributeLevel("Exploration")) {
        // addClass@3794
        this.level.dom.addClass("bad");
      }
      // get_game@8357
      if (this.get_game().me.currentShip != null) {
      }
      var curSystem = if (this.get_game().me.persona.cinematicSystem != null) {
        this.get_game().me.persona.cinematicSystem;
      } else {
        this.get_game().me.persona.currentSystem;
      };
      // get_system@23849
      if (curSystem != this.get_system()) {
        // get_system@23849
        // rawDistance@5420
        var dist = $Const.DISTANCE_TO_NANOPARSEC * curSystem.rawDistance(this.get_system());
        // fmtDistance@514
        // set_text@8414
      }
      // get_isDiscovered@23852
      if (this.get_isDiscovered()) {
        // fillBases@23845
        this.fillBases();
        // fillStations@23846
        this.fillStations();
        // fillConditions@23842
        this.fillConditions();
      }
    }
    // get_planet@23850
    if (this.get_planet() != null) {
      // get_game@8357
      // get_planet@23850
      // isDiscovered@11312
      if (this.get_game().me.progress.isDiscovered(this.get_planet())) {
        // get_planet@23850
        // getPlanetResourcesAndDeposits@19203
        var res = getPlanetResourcesAndDeposits(this.get_planet());
        // fillResources@23843
        this.fillResources(res.resources);
        // fillDeposits@23844
        this.fillDeposits(res.deposits);
      }
      // fillBases@23845
      this.fillBases();
      // fillConditions@23842
      this.fillConditions();
      // get_planet@23850
      // update@14135
      this.graviteInfos.update(this.get_planet());
      // get_isDiscovered@23852
      if (this.get_isDiscovered()) {
        // get_planet@23850
      }
      // set_text@8414
      // get_planet@23850
      if (!this.get_planet().<field92>()) {
        // check@14
        var planetObj = if (prefab.planet.$PlanetObject.check(body.obj)) {
          body.obj;
        } else {
          null;
        };
        if (planetObj.heightManager == null) {
          // createHeightManager@7376
          planetObj.createHeightManager();
        }
        // getWaterCoverageFactor@7724
        var waterCoverageFactor = planetObj.heightManager.getWaterCoverageFactor(planetObj);
        var waterCoveragePercentage = waterCoverageFactor * 100;
      }
      // set_text@8414
    }
    // get_station@23851
    if (this.get_station() != null) {
      // set_text@8414
      // get_isDiscovered@23852
      if (this.get_isDiscovered()) {
        // fillFloors@23847
        this.fillFloors();
      }
    }
  }

  function fillConditions() {
    // alloc_array@333
    // <none>@334
    var attributes = <none>(alloc_array([missing expr], 0));
    // get_system@23849
    if (this.get_system() != null) {
      // get_system@23849
      // getAttributes@5547
      attributes = this.get_system().getAttributes(null);
    } else {
      // get_planet@23850
      if (this.get_planet() != null) {
        // alloc_array@333
        // <none>@334
        // get_planet@23850
        while (this.get_planet().inf.attributes.length > 0) {
          reg13++;
          if (this.get_planet().inf.attributes.length <= 0) {
            var a = null;
          }
          a = this.get_planet().inf.attributes.array[0];
          // get_attribute@1418
          // push@64
        }
        attributes = <none>(alloc_array([missing expr], 0));
        // get_planet@23850
        // isTemperate@7231
        if (this.get_planet().isTemperate()) {
          // get_planet@23850
          // hasAttribute@7213
          if (!this.get_planet().hasAttribute("PlanetTemperate")) {
            // get_planet@23850
            if (!this.get_planet().<field92>()) {
              // get@532
              // push@64
            }
          }
        }
      }
    }
    // alloc_array@333
    // <none>@334
    var conditionsElements = <none>(alloc_array([missing expr], 0));
    while (attributes.length > 0) {
      if (attributes.length <= 0) {
        a = null;
      }
      a = attributes.array[0];
      0++;
      if (a.props.flags && 1 << 0 == 0) {
      }
      if (a.icon == null) {
        continue;
      }
      new dynobj@10325()["text"] = a.name;
      // getTile@13707
      new dynobj@10325()["icon"] = ui.$BaseUI.current.getTile(a.icon);
      // push@64
    }
    // fill@19211
    this.conditionsList.fill(conditionsElements);
    if (conditionsElements.length > 0) {
    }
    // set_visible@3102
  }

  function fillResources(_: hl.types.ArrayObj) {
    // alloc_array@333
    // <none>@334
    var resourcesElements = <none>(alloc_array([missing expr], 0));
    // get_planet@23850
    // getList@8064
    var notInPoisRes = this.get_planet().res.getList(null, true, null);
    // get_planet@23850
    // getList@8064
    var nightRes = this.get_planet().res.getList(null, false, true);
    // get_planet@23850
    // getSize@7218
    // math_pow@620
    var planetDensity = 0.1 / 12.566370614359172 * math_pow(this.get_planet().getSize() / $Const.PlanetReferenceSize, 2);
    while (resources.length > 0) {
      if (resources.length <= 0) {
        var r = null;
      }
      r = resources.array[0];
      0++;
      // get_game@8357
      // get_planet@23850
      // hasFoundResourceOnPlanet@11330
      var found = this.get_game().me.progress.hasFoundResourceOnPlanet(this.get_planet(), r);
      if (found) {
        var rview = r;
      }
      rview = "Unknown";
      // alloc_bytes@14396
      // allocI32@53
      var pl = allocI32(alloc_bytes(0), 0);
      // indexOf@75
      if (0 > notInPoisRes.indexOf(rview, null)) {
        if (rview == "Unknown") {
          // push@302
          break;
        }
        // get_planet@23850
        // getPOIs@8054
        while (this.get_planet().res.getPOIs().length > 0) {
          if (this.get_planet().res.getPOIs().length <= 0) {
            var poi = null;
          }
          poi = this.get_planet().res.getPOIs().array[0];
          var poiIdx = 0;
          poiIdx++;
          // get_planet@23850
          // getList@8064
          // contains@73
          if (!this.get_planet().res.getList(poiIdx, null, null).contains(rview)) {
            continue;
          }
          // push@302
        }
      }
      // get_game@8357
      // get_planet@23850
      // isPlanetExplored@11324
      if (this.get_game().me.progress.isPlanetExplored(this.get_planet())) {
        // get_planet@23850
        // getCountOfKind@8065
        var count = this.get_planet().res.getCountOfKind(rview) * planetDensity;
      }
      count = null;
      if (pl.length > 0) {
        var pois = pl;
      }
      pois = null;
      new dynobj@10325()["r"] = rview;
      new dynobj@10325()["q"] = count;
      new dynobj@10325()["pois"] = pois;
      // indexOf@75
      if (0 <= nightRes.indexOf(rview, null)) {
      }
      new dynobj@10325()["nightOnly"] = false;
      // push@64
    }
    // get_planet@23850
    // fillResources@19212
    this.resourcesList.fillResources(this.get_planet(), resourcesElements);
    if (resourcesElements.length > 0) {
    }
    // set_visible@3102
  }

  function fillDeposits(_: hl.types.ArrayObj) {
    // alloc_array@333
    // <none>@334
    var depositsElements = <none>(alloc_array([missing expr], 0));
    while (deposits.length > 0) {
      if (deposits.length <= 0) {
        var r = null;
      }
      r = deposits.array[0];
      0++;
      // get_game@8357
      // get_planet@23850
      // hasFoundResourceOnPlanet@11330
      if (this.get_game().me.progress.hasFoundResourceOnPlanet(this.get_planet(), r)) {
        r = r;
      }
      r = "Unknown";
      new dynobj@10325()["r"] = r;
      // push@64
    }
    // get_planet@23850
    // fillResources@19212
    this.depositsList.fillResources(this.get_planet(), depositsElements);
    if (depositsElements.length > 0) {
    }
    // set_visible@3102
  }

  function fillBases() {
    // alloc_array@333
    // <none>@334
    var bases = <none>(alloc_array([missing expr], 0));
    // get_planet@23850
    if (this.get_planet() != null) {
      // get_game@8357
      // get_planet@23850
      // getBases@6909
      bases = this.get_game().me.getBases(this.get_planet());
    } else {
      // get_system@23849
      if (this.get_system() != null) {
        // alloc_array@333
        // <none>@334
        // get_game@8357
        // getBases@6909
        while (this.get_game().me.getBases(null).length > 0) {
          if (this.get_game().me.getBases(null).length <= 0) {
            var b = null;
          }
          b = this.get_game().me.getBases(null).array[0];
          0++;
          // get_system@5483
          // get_system@23849
          if (b.get_system() == this.get_system()) {
            // push@64
          }
        }
        bases = <none>(alloc_array([missing expr], 0));
      }
    }
    // alloc_array@333
    // <none>@334
    var basesElements = <none>(alloc_array([missing expr], 0));
    while (bases.length > 0) {
      if (bases.length <= 0) {
        b = null;
      }
      b = bases.array[0];
      0++;
      // get_owner@17122
      if (b.get_owner().singlePlayer != null) {
        var owner = new ui.comp.PlayerTag@11793(b.get_owner().singlePlayer, null, null);
      }
      owner = new ui.comp.CorpoTag@11794(b.get_owner(), null);
      // getName@17154
      new dynobj@10325()["text"] = b.getName();
      // get@532
      // getTile@13707
      new dynobj@10325()["icon"] = ui.$BaseUI.current.getTile($Data.icon.byId.get("Base").icon);
      new dynobj@10325()["props"] = owner;
      // push@64
    }
    // get_isDiscovered@23852
    if (this.get_isDiscovered()) {
      // get_planet@23850
      if (this.get_planet() != null) {
        // get_planet@23850
        // clientGetResources@7216
        while (this.get_planet().clientGetResources("BaliseInstance").length > 0) {
          if (this.get_planet().clientGetResources("BaliseInstance").length <= 0) {
            var r = null;
          }
          r = this.get_planet().clientGetResources("BaliseInstance").array[0];
          0++;
          // getInstanceEntrance@8179
          b = r.getInstanceEntrance();
          if (b != null) {
            // getName@9645
            // getIcon@9646
            // getTile@13707
            // push@64
          }
        }
      }
    }
    // fill@19211
    this.basesList.fill(basesElements);
    if (basesElements.length != 0) {
    }
    // set_visible@3102
  }

  function fillStations() {
    // alloc_array@333
    // <none>@334
    var stations = <none>(alloc_array([missing expr], 0));
    // get_system@23849
    if (this.get_system().buildings == null) {
    }
    while (this.get_system().buildings.array.length > 0) {
      reg11++;
      if (this.get_system().buildings.array.length <= 0) {
        var b = null;
      }
      b = this.get_system().buildings.array.array[0];
      // check@14
      if (ent.b.$Station.check(b)) {
        var s = b;
      }
      s = null;
      if (s != null) {
        // get_game@8357
        // isDiscovered@11312
        if (this.get_game().me.progress.isDiscovered(s)) {
          // push@64
        }
      }
    }
    // alloc_array@333
    // <none>@334
    var stationsElements = <none>(alloc_array([missing expr], 0));
    while (stations.length > 0) {
      if (stations.length <= 0) {
        s = null;
      }
      s = stations.array[0];
      0++;
      var owner = new ui.comp.CorpoTag@11794(s.owner, null);
      // getName@5656
      new dynobj@10325()["text"] = s.getName();
      new dynobj@10325()["textColor"] = $Const.Station_TextColor;
      // getTile@13707
      new dynobj@10325()["icon"] = ui.$BaseUI.current.getTile(s.inf.icon);
      new dynobj@10325()["props"] = owner;
      // push@64
    }
    // fill@19211
    this.stationsList.fill(stationsElements);
    if (stationsElements.length != 0) {
    }
    // set_visible@3102
  }

  function fillFloors() {
    // alloc_array@333
    // <none>@334
    var floorsElements = <none>(alloc_array([missing expr], 0));
    // get_station@23851
    // getStationFloors@23848
    while (this.getStationFloors(this.get_station()).length > 0) {
      if (this.getStationFloors(this.get_station()).length <= 0) {
        var f = null;
      }
      f = this.getStationFloors(this.get_station()).array[0];
      0++;
      new dynobj@10325()["text"] = f.name;
      // push@64
    }
    // fill@19211
    this.floorsList.fill(floorsElements);
    if (floorsElements.length != 0) {
    }
    // set_visible@3102
  }

  function getStationFloors(_: ent.b.Station): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var floors = <none>(alloc_array([missing expr], 0));
    while (station.soInf.props.floors.length > 0) {
      reg10++;
      if (station.soInf.props.floors.length <= 0) {
        var f = null;
      }
      f = station.soInf.props.floors.array[0];
      // get_instance@781
      var inst = get_instance(f);
      if (inst.props.flags && 1 << 0 != 0) {
        continue;
      }
      if (inst.type == 1) {
        // get_game@8357
        // isInstanceComplete@11397
        if (this.get_game().me.progress.isInstanceComplete(inst.id)) {
          // get_finishedInstance@838
          if (get_finishedInstance(inst.props) == null) {
            continue;
          }
        }
      }
      // push@64
    }
    return floors;
  }

  function get_system(): ent.System {
    // check@14
    if (ent.$System.check(this.body.sp)) {
    }
    return null;
  }

  function get_planet(): ent.Planet {
    // check@14
    if (ent.$Planet.check(this.body.sp)) {
    }
    return null;
  }

  function get_station(): ent.b.Station {
    // check@14
    if (ent.b.$Station.check(this.body.sp)) {
    }
    return null;
  }

  function get_isDiscovered(): Bool {
    // get_game@8357
    // isDiscovered@11312
    return this.get_game().me.progress.isDiscovered(this.body.sp);
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.galaxy.GalaxyBodyDetail {
  return new ui.win.menu.galaxy.GalaxyBodyDetail@15603(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

