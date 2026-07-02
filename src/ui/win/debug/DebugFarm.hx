// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.debug.$DebugFarm extends hl.Class {
  var ref: domkit.CompDebugFarm;

  dynamic function __constructor__(_: ent.b.Farm) {
    this.farm = f;
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
  }

  dynamic function toTempText(): <none> {
    switch (temp) {
      default:
        return "";
        return $Texts.building_farm_temperature.farm_cold;
        return $Texts.building_farm_temperature.farm_temperate;
        return $Texts.building_farm_temperature.farm_warm;
        return $Texts.building_farm_temperature.farm_hot;
    }
  }

  dynamic function toLightText(): <none> {
    switch (light) {
      default:
        return "";
        return $Texts.building_farm_light.farm_uv;
        return $Texts.building_farm_light.farm_natural;
        return $Texts.building_farm_light.farm_dark;
    }
  }
}

class ui.win.debug.$DebugZone extends hl.Class {
  var ref: domkit.CompDebugZone;

  dynamic function __constructor__(zoneId: ent.b.Farm, parent: Int, _: h2d.Object) {
    this.hideEmptyPlots = true;
    this.farm = farm;
    this.zoneId = zoneId;
    // __constructor__@15474
    __constructor__(this, parent);
  }
}

class ui.win.debug.DebugFarm extends ui.Window {
  var farm: ent.b.Farm;
  var selectedZoneId: Int;
  var tempSetting: ui.comp.FmtText;
  var tempReal: ui.comp.FmtText;
  var lightSetting: ui.comp.FmtText;
  var lightReal: ui.comp.FmtText;
  static var ref: domkit.CompDebugFarm;

  static function __constructor__(f: ui.win.debug.DebugFarm, _: ent.b.Farm) {
    this.farm = f;
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
  }

  static function toTempText(temp: Int): <none> {
    switch (temp) {
      default:
        return "";
        return $Texts.building_farm_temperature.farm_cold;
        return $Texts.building_farm_temperature.farm_temperate;
        return $Texts.building_farm_temperature.farm_warm;
        return $Texts.building_farm_temperature.farm_hot;
    }
  }

  static function toLightText(light: Int): <none> {
    switch (light) {
      default:
        return "";
        return $Texts.building_farm_light.farm_uv;
        return $Texts.building_farm_light.farm_natural;
        return $Texts.building_farm_light.farm_dark;
    }
  }

  function init() {
    // init@10236
    this.init();
    this.tempSetting = null;
    this.tempReal = null;
    this.lightSetting = null;
    this.lightReal = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-farm", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-farm", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh1 gtitle"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // getName@5656
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup temp"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "line"});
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
    new dynobj@10325()["id"] = "tempSetting";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tempSetting = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "line"});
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
    new dynobj@10325()["id"] = "tempReal";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tempReal = tmp.obj;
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup light"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "line"});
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
    new dynobj@10325()["id"] = "lightSetting";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.lightSetting = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "line"});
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
    new dynobj@10325()["id"] = "lightReal";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.lightReal = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "buttons"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = "Zone 0";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // closure capture
    <construct0>().0 = 0;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@21919
    tmp.obj.onClick = (_: other) -> {
      // selectZone@21816
      reg0.1.selectZone(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = "Zone 1";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // closure capture
    <construct0>().0 = 1;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@21920
    tmp.obj.onClick = (_: other) -> {
      // selectZone@21816
      reg0.1.selectZone(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = "Zone 2";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // closure capture
    <construct0>().0 = 2;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@21921
    tmp.obj.onClick = (_: other) -> {
      // selectZone@21816
      reg0.1.selectZone(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = "Zone 3";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // closure capture
    <construct0>().0 = 3;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@21922
    tmp.obj.onClick = (_: other) -> {
      // selectZone@21816
      reg0.1.selectZone(reg0.0);
    };
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "zones"});
    if (this.farm.zones == null) {
    }
    while (this.farm.zones.array.length > 0) {
      if (this.farm.zones.array.length <= 0) {
        var z = null;
      }
      z = this.farm.zones.array.array[0];
      var i = 0;
      i++;
      if (i == this.selectedZoneId) {
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = this.farm;
        alloc_array([missing expr], 2)[1] = i;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("debug-zone", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
      }
    }
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    // toTempText@21811
    // set_text@8414
    // toTempText@21811
    // set_text@8414
    // toLightText@21812
    // set_text@8414
    // toLightText@21812
    // set_text@8414
  }

  function selectZone(_: Int) {
    this.selectedZoneId = id;
    // rebuild@10243
    this.rebuild();
  }
}

class ui.win.debug.DebugZone extends ui.comp.DynElement {
  var farm: ent.b.Farm;
  var zoneId: Int;
  var hideEmptyPlots: Bool;
  var liquidProgress: ui.comp.FmtText;
  var supplementsProgress: hl.types.ArrayObj;
  var plantName: hl.types.ArrayObj;
  var duration: hl.types.ArrayObj;
  var durationFruit: hl.types.ArrayObj;
  var durationExtra: hl.types.ArrayObj;
  var durationDeath: hl.types.ArrayObj;
  var progress: hl.types.ArrayObj;
  var progressFruit: hl.types.ArrayObj;
  var progressExtra: hl.types.ArrayObj;
  var progressDeath: hl.types.ArrayObj;
  static var ref: domkit.CompDebugZone;

  static function __constructor__(farm: ui.win.debug.DebugZone, zoneId: ent.b.Farm, parent: Int, _: h2d.Object) {
    this.hideEmptyPlots = true;
    this.farm = farm;
    this.zoneId = zoneId;
    // __constructor__@15474
    __constructor__(this, parent);
  }

  function init() {
    // init@15471
    reg1.init();
    var zone = if (this.farm.zones.array.length <= this.zoneId) {
      null;
    } else {
      this.farm.zones.array.array[this.zoneId];
    };
    this.liquidProgress = null;
    // alloc_array@333
    // <none>@334
    this.supplementsProgress = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.plantName = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.duration = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.durationFruit = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.durationExtra = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.durationDeath = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.progress = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.progressFruit = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.progressExtra = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.progressDeath = <none>(alloc_array([missing expr], 0));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-zone", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-zone", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3 header"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = "Hide Empty Plots";
    alloc_array([missing expr], 2)[1] = this.hideEmptyPlots;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("checkbox", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // closure : toggleHideEmptyPlots@22327
    tmp.obj.onChange = reg1.toggleHideEmptyPlots;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh4"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup settings"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "line"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    if (zone.liquid != null) {
    } else {
      if ("EmptyInventory" == null) {
      } else {
        // getCache@17608
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = getCache("EmptyInventory");
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "mid"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["id"] = "liquidProgress";
    new dynobj@10325()["class"] = "right";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.liquidProgress = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "line"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "values mid"});
    if (zone.supplements == null) {
    }
    while (zone.supplements.array.length > 0) {
      reg8++;
      if (zone.supplements.array.length <= 0) {
        var s = null;
      }
      s = zone.supplements.array.array[0];
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = s;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "values right"});
    if (zone.supplements == null) {
    }
    while (zone.supplements.array.length > 0) {
      reg8++;
      if (zone.supplements.array.length <= 0) {
        s = null;
      }
      s = zone.supplements.array.array[0];
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "supplementsProgress"});
      // push@64
    }
    if (zone.plots == null) {
    }
    while (zone.plots.array.length > 0) {
      if (zone.plots.array.length <= 0) {
        var p = null;
      }
      p = zone.plots.array.array[0];
      var i = 0;
      i++;
      // get@2273
      var plant = get(p.plant);
      // alloc_bytes@14396
      // allocI32@53
      var pos.row = allocI32(alloc_bytes(0), 0);
      // alloc_bytes@14396
      // allocI32@53
      var pos.col = allocI32(alloc_bytes(0), 0);
      if (pos.row.length <= 0) {
        // __expand@332
        pos.row.__expand(0);
      }
      pos.row.bytes[0 << 2] = i / ent.b.$PlotZone.PLOT_COL_COUNT;
      if (pos.col.length <= 0) {
        // __expand@332
        pos.col.__expand(0);
      }
      pos.col.bytes[0 << 2] = i % ent.b.$PlotZone.PLOT_COL_COUNT;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "plot-content"});
      if (this.hideEmptyPlots) {
        if (plant.id == "EmptyPlot") {
          var __attrib = false;
        }
      }
      __attrib = true;
      // set_visible@18257
      set_visible(tmp.obj, __attrib);
      // initStyle@3802
      tmp.initStyle("visible", __attrib);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh4"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (pos.row.length <= 0) {
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      if (pos.col.length <= 0) {
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup plot"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "plantName"});
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "duration"});
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "durationFruit"});
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "durationExtra"});
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "durationDeath"});
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "progress"});
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "progressFruit"});
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "progressExtra"});
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "progressDeath"});
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "actions"});
      if (plant.id != "EmptyPlot") {
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = null;
        alloc_array([missing expr], 2)[1] = "Remove";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = pos.row;
        // closure capture
        <construct0>().2 = pos.col;
        // closure : <none>@22348
        tmp.obj.onClick = (_: other) -> {
          if (reg0.1.length <= 0) {
          }
          if (reg0.2.length <= 0) {
          }
          // onRemoveButtonClick@22329
          reg0.0.onRemoveButtonClick(reg0.1.bytes[0 << 2], reg0.2.bytes[0 << 2]);
        };
      }
      if (plant.props.grownVariants != null) {
      }
      // alloc_array@333
      // <none>@334
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        reg52++;
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          var v = null;
        }
        v = <none>(alloc_array([missing expr], 0)).array[0];
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = null;
        // get_plant@2370
        alloc_array([missing expr], 2)[1] = get_plant(v).name;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = v;
        // closure capture
        <construct0>().2 = pos.row;
        // closure capture
        <construct0>().3 = pos.col;
        // closure : <none>@22349
        tmp.obj.onClick = (_: other) -> {
          if (reg0.2.length <= 0) {
          }
          if (reg0.3.length <= 0) {
          }
          // onGrowButtonClick@22328
          reg0.0.onGrowButtonClick(reg0.2.bytes[0 << 2], reg0.3.bytes[0 << 2], reg0.1.plant);
        };
      }
    }
    // closure : refreshValues@22326
    // registerBind@8360
    reg1.registerBind(reg1.refreshValues);
  }

  function refreshValues() {
    var zone = if (this.farm.zones.array.length <= this.zoneId) {
      null;
    } else {
      this.farm.zones.array.array[this.zoneId];
    };
    if (zone.consumedLiquid != null) {
    }
    if (null != null) {
    }
    // fmt@504
    // set_text@8414
    if (zone.supplements == null) {
    }
    while (zone.supplements.array.length > 0) {
      if (zone.supplements.array.length <= 0) {
      }
      reg6++;
      var i = 0;
      var s = zone.supplements.array.array[0];
      var cur = null;
      if (zone.consumedSupplements == null) {
      }
      while (zone.consumedSupplements.array.length > 0) {
        reg29++;
        if (zone.consumedSupplements.array.length <= 0) {
        }
        if (zone.consumedSupplements.array.array[0].item.inf(s)) {
          cur = zone.consumedSupplements.array.array[0];
          break;
        }
      }
      if (cur != null) {
      }
      if (this.supplementsProgress.length <= i) {
      }
      if (null != null) {
      }
      // fmt@504
      // set_text@8414
    }
    if (zone.plots == null) {
    }
    while (zone.plots.array.length > 0) {
      if (zone.plots.array.length <= 0) {
        var p = null;
      }
      p = zone.plots.array.array[0];
      i = 0;
      i++;
      // get@2273
      var plant = get(p.plant);
      if (this.plantName.length <= i) {
      }
      // set_text@8414
      if (this.duration.length <= i) {
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
      if (this.durationFruit.length <= i) {
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
      if (this.durationExtra.length <= i) {
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
      if (this.durationDeath.length <= reg28) {
      }
      // ftos@618
      // __alloc__@16
      // __add__@21
      // set_text@8414
      if (this.progress.length <= reg28) {
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
      if (this.progressFruit.length <= reg28) {
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
      if (this.progressExtra.length <= reg28) {
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
      if (this.progressDeath.length <= reg28) {
      }
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
      if (plant.props.flags && 1 << 3 != 0) {
        var isSeed = true;
      }
      isSeed = false;
      if (this.durationFruit.length <= reg28) {
      }
      // set_visible@3102
      if (this.durationExtra.length <= reg28) {
      }
      // set_visible@3102
      if (this.progressFruit.length <= reg28) {
      }
      // set_visible@3102
      if (this.progressExtra.length <= reg28) {
      }
      // set_visible@3102
    }
  }

  function toggleHideEmptyPlots(_: Bool) {
    this.hideEmptyPlots = b;
    // rebuild@15473
    this.rebuild();
  }

  function onGrowButtonClick(col: Int, kind: Int, _: <none>) {
    // closure : <none>@22350
    // adminSetPlant@21898
    adminSetPlant(this.farm, this.zoneId, row, col, kind, this.<none>);
  }

  function onRemoveButtonClick(col: Int, _: Int) {
    // closure : <none>@22351
    // adminSetPlant@21898
    adminSetPlant(this.farm, this.zoneId, row, col, "EmptyPlot", this.<none>);
  }
}

static function <none>(_: other) {
  // selectZone@21816
  reg0.1.selectZone(reg0.0);
}

static function <none>(_: other) {
  // selectZone@21816
  reg0.1.selectZone(reg0.0);
}

static function <none>(_: other) {
  // selectZone@21816
  reg0.1.selectZone(reg0.0);
}

static function <none>(_: other) {
  // selectZone@21816
  reg0.1.selectZone(reg0.0);
}

static function <none>(_: other) {
  if (reg0.1.length <= 0) {
  }
  if (reg0.2.length <= 0) {
  }
  // onRemoveButtonClick@22329
  reg0.0.onRemoveButtonClick(reg0.1.bytes[0 << 2], reg0.2.bytes[0 << 2]);
}

static function <none>(_: other) {
  if (reg0.2.length <= 0) {
  }
  if (reg0.3.length <= 0) {
  }
  // onGrowButtonClick@22328
  reg0.0.onGrowButtonClick(reg0.2.bytes[0 << 2], reg0.3.bytes[0 << 2], reg0.1.plant);
}

static function <none>(b: ui.win.debug.DebugZone, _: Bool) {
  if (reg1) {
    // rebuild@15473
    b.rebuild();
  }
}

static function <none>(b: ui.win.debug.DebugZone, _: Bool) {
  if (reg1) {
    // rebuild@15473
    b.rebuild();
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugZone {
  return new ui.win.debug.DebugZone@14240(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

