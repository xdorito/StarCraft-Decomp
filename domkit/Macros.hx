// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ship.$HeatWidget extends hl.Class {
  var ref: domkit.CompHeatWidget;

  dynamic function __constructor__(_: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.tempText = null;
    this.gaugeLayout = null;
    this.iconDecorativeL = null;
    this.gauge = null;
    this.iconDecorativeR = null;
    this.iconsLayout = null;
    this.iconOverheatL = null;
    this.barLimitL = null;
    this.iconCenter = null;
    this.barLimitR = null;
    this.iconOverheatR = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("heat-widget", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("heat-widget", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "temperatureCont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "tempText";
    new dynobj@10325()["id"] = "tempText";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tempText = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "horizontal-layout";
    new dynobj@10325()["id"] = "gauge-layout";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.gaugeLayout = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icon-decorative-l"});
    this.iconDecorativeL = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("progress-widget", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "gauge"});
    this.gauge = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icon-decorative-r"});
    this.iconDecorativeR = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "horizontal-layout";
    new dynobj@10325()["id"] = "icons-layout";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.iconsLayout = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "TemperatureHeat";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "icon-overheat-l"});
    this.iconOverheatL = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "bar-limit-l"});
    this.barLimitL = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icon-center"});
    this.iconCenter = tmp.obj;
    // get@532
    // getTile@13707
    var __attrib = ui.$BaseUI.current.getTile($Data.icon.byId.get("PermitReady").icon);
    // set_src@18779
    set_src(tmp.obj, __attrib);
    // initStyle@3802
    tmp.initStyle("src", __attrib);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "bar-limit-r"});
    this.barLimitR = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "TemperatureHeat";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "icon-overheat-r"});
    this.iconOverheatR = tmp.obj;
  }
}

class ui.win.ship.$HazardWidget extends hl.Class {
  var ref: domkit.CompHazardWidget;

  dynamic function __constructor__(_: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.gaugeLayout = null;
    this.iconDecorativeL = null;
    this.gauge = null;
    this.iconDecorativeR = null;
    this.iconsLayout = null;
    this.barLimit2L = null;
    this.barLimit1L = null;
    this.iconCenter = null;
    this.barLimit1R = null;
    this.barLimit2R = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("hazard-widget", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("hazard-widget", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "horizontal-layout";
    new dynobj@10325()["id"] = "gauge-layout";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.gaugeLayout = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "small-bar";
    new dynobj@10325()["id"] = "icon-decorative-l";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.iconDecorativeL = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("progress-widget", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "gauge"});
    this.gauge = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "small-bar";
    new dynobj@10325()["id"] = "icon-decorative-r";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.iconDecorativeR = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "horizontal-layout";
    new dynobj@10325()["id"] = "icons-layout";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.iconsLayout = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "small-bar";
    new dynobj@10325()["id"] = "bar-limit-2-l";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.barLimit2L = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "small-bar";
    new dynobj@10325()["id"] = "bar-limit-1-l";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.barLimit1L = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "icon-center"});
    this.iconCenter = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "small-bar";
    new dynobj@10325()["id"] = "bar-limit-1-r";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.barLimit1R = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "small-bar";
    new dynobj@10325()["id"] = "bar-limit-2-r";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.barLimit2R = tmp.obj;
  }
}

class ui.win.ship.$DiscoverableInfos extends hl.Class {
  var ref: domkit.CompDiscoverableInfos;

  dynamic function __constructor__(_: h2d.Object) {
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
}

class ui.comp.$Layout extends hl.Class {
  var ref: domkit.CompLayout;

  dynamic function __constructor__(_: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    this.windows = null;
    this.topWindows = null;
    this.leftPanels = null;
    this.rightPanels = null;
    this.overlay = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("layout", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("layout", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "windows"});
    this.windows = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "topWindows"});
    this.topWindows = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "leftPanels"});
    this.leftPanels = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "rightPanels"});
    this.rightPanels = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "overlay"});
    this.overlay = tmp.obj;
  }
}

class ui.win.persona.$HealthGauge extends hl.Class {
  var ref: domkit.CompHealthGauge;

  dynamic function __constructor__(_: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.gauge = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("health-gauge", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("health-gauge", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "gauge"});
    this.gauge = tmp.obj;
  }
}

class ui.comp.b.CapsuleStorageHeader extends ui.comp.StorageCapacities {
  var capsule: ent.b.Capsule;
  var timer: ui.comp.Timer;
  static var ref: domkit.CompCapsuleStorageHeader;

  static function __constructor__(capsule: ui.comp.b.CapsuleStorageHeader, parent: ent.b.Capsule, _: h2d.Object) {
    this.capsule = capsule;
    if (capsule.storage == null) {
    } else {
      if (capsule.storage. == null) {
        capsule.storage. = capsule.storage;
      }
    }
    // __constructor__@19980
    __constructor__(this, capsule.storage, parent);
  }

  function init() {
    // init@19981
    this.init();
    this.timer = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("capsule-storage-header", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("capsule-storage-header", null);
    }
    // alloc_array@333
    // get_endTime@19921
    alloc_array([missing expr], 1)[0] = this.capsule.get_endTime();
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("timer", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "timer"});
    this.timer = tmp.obj;
  }
}

class ui.win.UnlockedRecipes extends ui.Window {
  var unlocks: hl.types.ArrayObj;
  var recipes: h2d.Flow;
  static var ref: domkit.CompUnlockedRecipes;

  static function __constructor__(permit: ui.win.UnlockedRecipes, _: other) {
    // getUnlocks@16552
    this.unlocks = getUnlocks(permit, null);
    // __constructor__@10257
    __constructor__(this);
    if (this.unlocks.length == 0) {
      if (this.parent != null) {
        this.parent.visible(this);
      }
    } else {
      // get_game@8357
      // closure : <none>@27492
      // wait@10277
      this.get_game().globalEvents.wait(0, this.<none>);
    }
  }

  function init() {
    // init@10236
    this.init();
    this.recipes = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("unlocked-recipes", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("unlocked-recipes", null);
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
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "first"});
    if ($Texts.ui_unlocked_recipes.length <= 0) {
    }
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    if ($Texts.ui_unlocked_recipes.length <= 1) {
    }
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "recipes";
    new dynobj@10325()["id"] = "recipes";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.recipes = tmp.obj;
    while (this.unlocks.length > 0) {
      if (this.unlocks.length <= 0) {
        var u = null;
      }
      u = this.unlocks.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = u;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("permit-unlock", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      tmp.obj.showTip = false;
    }
  }
}

class ui.win.TextNotification extends ui.win.Notification {
  var text: ui.comp.FmtText;
  static var ref: domkit.CompTextNotification;

  static function __constructor__(text: ui.win.TextNotification, _: <none>) {
    // __constructor__@24422
    __constructor__(this);
    // set_text@8414
  }

  function init() {
    // init@24425
    this.init();
    this.text = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("text-notification", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("text-notification", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "text"});
    this.text = tmp.obj;
  }
}

class domkit.Macros {
}

static function <none>(_: other) {
  // getName@5656
  // __add__@21
  // __add__@21
  // ftos@618
  // __alloc__@16
  // __add__@21
  // set_text@8414
}

