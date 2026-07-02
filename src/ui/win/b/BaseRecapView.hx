// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.b.$BaseRecapView extends hl.Class {
  var ref: domkit.CompBaseRecapView;

  dynamic function __constructor__(curB: ent.Element, newB: ent.b.BaseBuilding, _: st.ItemBase) {
    // get_game@8357
    // getLocalBase@6910
    this.spaceBase = this.get_game().me.getLocalBase();
    if (this.spaceBase == null) {
      return;
    }
    this.curBuilding = curB;
    this.newBuilding = newB;
    // __constructor__@10257
    __constructor__(this);
    // getName@17154
    // set_text@8414
    // set_lineSpacing@8379
    if (this.newBuilding != null) {
      // getKind@6667
    }
    if (null == "B_Connector") {
      // connectTo@18981
      this.connectTo(null);
    } else {
      if (this.newBuilding != null) {
        var helpStr = $Texts.building_help_adjust_rotation;
        // hasBuildingFlag@6659
        if (!this.newBuilding.hasBuildingFlag(4)) {
          // __add__@21
          // __add__@21
          helpStr = helpStr + "
" + $Texts.building_help_adjust_level;
        }
        // setHelpInfo@18980
        this.setHelpInfo(helpStr, null);
      }
    }
    // regularUpdate@18978
    this.regularUpdate(0);
  }
}

class ui.win.b.BaseRecapView extends ui.Window {
  var spaceBase: ent.SpaceBase;
  var curBuilding: ent.b.BaseBuilding;
  var newBuilding: st.ItemBase;
  var base_name: ui.comp.FmtText;
  var buildCostRow: h2d.Flow;
  var buildPoints: ui.comp.FmtText;
  var decoCostRow: h2d.Flow;
  var decoPoints: ui.comp.FmtText;
  var energyConsumption: ui.comp.FmtText;
  var techXP: ui.comp.FmtText;
  var help: h2d.Flow;
  var helpIcon: ui.comp.Icon;
  var helpText: ui.comp.FmtText;
  static var ref: domkit.CompBaseRecapView;

  static function __constructor__(elt: ui.win.b.BaseRecapView, curB: ent.Element, newB: ent.b.BaseBuilding, _: st.ItemBase) {
    // get_game@8357
    // getLocalBase@6910
    this.spaceBase = this.get_game().me.getLocalBase();
    if (this.spaceBase == null) {
      return;
    }
    this.curBuilding = curB;
    this.newBuilding = newB;
    // __constructor__@10257
    __constructor__(this);
    // getName@17154
    // set_text@8414
    // set_lineSpacing@8379
    if (this.newBuilding != null) {
      // getKind@6667
    }
    if (null == "B_Connector") {
      // connectTo@18981
      this.connectTo(null);
    } else {
      if (this.newBuilding != null) {
        var helpStr = $Texts.building_help_adjust_rotation;
        // hasBuildingFlag@6659
        if (!this.newBuilding.hasBuildingFlag(4)) {
          // __add__@21
          // __add__@21
          helpStr = helpStr + "
" + $Texts.building_help_adjust_level;
        }
        // setHelpInfo@18980
        this.setHelpInfo(helpStr, null);
      }
    }
    // regularUpdate@18978
    this.regularUpdate(0);
  }

  function regularUpdate(_: Float) {
    // regularUpdate@10252
    this.regularUpdate(dt);
    if (this.spaceBase == null) {
      return;
    }
    if (this.newBuilding != null) {
    }
    var bCost = if (null != null) {
      null;
    } else {
      0;
    };
    if (this.newBuilding != null) {
    }
    var dCost = if (null != null) {
      null;
    } else {
      0;
    };
    if (this.newBuilding != null) {
      if (bCost <= 0) {
      }
    }
    if (dCost == 0) {
      // getAttribute@17130
      var total = this.spaceBase.getAttribute("BuildPointsCost") + bCost;
      // getMaxBuildPoints@17169
      // string@388
      // __add__@21
      if (bCost > 0) {
        if (total > this.spaceBase.getMaxBuildPoints(null)) {
          // __add__@21
          // __add__@21
        } else {
          // __add__@21
          // __add__@21
        }
      }
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
    }
    if (this.newBuilding != null) {
    }
    if (dCost > 0) {
      // getAttribute@17130
      total = this.spaceBase.getAttribute("DecoPointsCost") + dCost;
      // getAttribute@17130
      // string@388
      // __add__@21
      if (dCost > 0) {
        if (total > this.spaceBase.getAttribute("MaxDecoPoints")) {
          // __add__@21
          // __add__@21
        } else {
          // __add__@21
          // __add__@21
        }
      }
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
    }
    // getEnergyConsumption@17158
    // itos@24
    // __alloc__@16
    // __add__@21
    // getEnergyProduction@17159
    // itos@24
    // __alloc__@16
    // __add__@21
    // set_text@8414
    // getAttribute@17130
    var maxXP = this.spaceBase.getAttribute("MaxTechXP");
    var totXP = if (this.spaceBase.totalTechXP > maxXP) {
      maxXP;
    } else {
      this.spaceBase.totalTechXP;
    };
    var availXP = this.spaceBase.totalTechXP - this.spaceBase.claimedTechXP;
    // itos@24
    // __alloc__@16
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    var str = totXP + " / " + totXP;
    if (availXP > 0) {
      // __add__@21
      // __add__@21
      str = $Texts.building_exp_avail({count: availXP}) + " " + str;
    }
    // set_text@8414
    // checkBaseProblems@18979
    this.checkBaseProblems();
  }

  function checkBaseProblems() {
    var bSum = if (this.newBuilding != null) {
      // getAttribute@17130
      this.spaceBase.getAttribute("BuildPointsCost") + this.newBuilding.<field9>("BuildPointsCost", null, null);
    } else {
      // getAttribute@17130
      this.spaceBase.getAttribute("BuildPointsCost");
    };
    // getMaxBuildPoints@17169
    // toggleClass@3797
    this.buildPoints.dom.toggleClass("error", false);
    var dSum = if (this.newBuilding != null) {
      // getAttribute@17130
      this.spaceBase.getAttribute("DecoPointsCost") + this.newBuilding.<field9>("DecoPointsCost", null, null);
    } else {
      // getAttribute@17130
      this.spaceBase.getAttribute("DecoPointsCost");
    };
    // getAttribute@17130
    // toggleClass@3797
    this.decoPoints.dom.toggleClass("error", false);
    // getEnergyConsumption@17158
    // getEnergyProduction@17159
    // toggleClass@3797
    this.energyConsumption.dom.toggleClass("warning", false);
  }

  function setHelpInfo(icon: <none>, _: <none>) {
    // setClasses@3804
    this.helpText.dom.setClasses(null, {connected: false, waitConnect: false});
    // set_text@8414
    if (icon != null) {
      // set@10261
      this.helpIcon.set(icon);
    }
    if (icon != null) {
    }
    // set_visible@3102
    if (text != "") {
    }
  }

  function connectTo(_: ent.b.BaseBuilding) {
    if (b == null) {
    } else {
      // getName@5656
    }
    if (b == null) {
    }
    // setHelpInfo@18980
    this.setHelpInfo($Texts.building_help_connect_to({building: b.getName()}), "LeftClick");
    if (b != null) {
    }
    // toggleClass@3797
    this.helpText.dom.toggleClass("connected", false);
    if (b == null) {
    }
    // toggleClass@3797
    this.helpText.dom.toggleClass("waitConnect", false);
  }

  function init() {
    // init@10236
    this.init();
    this.base_name = null;
    this.buildCostRow = null;
    this.buildPoints = null;
    this.decoCostRow = null;
    this.decoPoints = null;
    this.energyConsumption = null;
    this.techXP = null;
    this.help = null;
    this.helpIcon = null;
    this.helpText = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("base-recap-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("base-recap-view", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "title";
    new dynobj@10325()["id"] = "base_name";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.base_name = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "vertical-layout gbiglist"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "row";
    new dynobj@10325()["id"] = "buildCostRow";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.buildCostRow = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "value";
    new dynobj@10325()["id"] = "buildPoints";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.buildPoints = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "row";
    new dynobj@10325()["id"] = "decoCostRow";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.decoCostRow = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "value";
    new dynobj@10325()["id"] = "decoPoints";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.decoPoints = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "row"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "value";
    new dynobj@10325()["id"] = "energyConsumption";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.energyConsumption = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "row"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "value";
    new dynobj@10325()["id"] = "techXP";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.techXP = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "help";
    new dynobj@10325()["id"] = "help";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.help = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "help-icon"});
    this.helpIcon = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "help-text"});
    this.helpText = tmp.obj;
  }
}

