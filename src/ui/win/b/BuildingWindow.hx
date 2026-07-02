// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.b.$PowerInfo extends hl.Class {
  var ref: domkit.CompPowerInfo;

  dynamic function __constructor__(parent: ent.b.BaseBuilding, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    this.building = b;
    this.status = null;
    this.statusVal = null;
    this.production = null;
    this.productionVal = null;
    this.consumption = null;
    this.consumptionVal = null;
    this.toggle = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("power-info", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("power-info", null);
    }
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "status";
    new dynobj@10325()["id"] = "status";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.status = tmp.obj;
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "values"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "status-val"});
    this.statusVal = tmp.obj;
    if (this.building.<field116>()) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "production";
      new dynobj@10325()["id"] = "production";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.production = tmp.obj;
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "values"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "production-val";
      new dynobj@10325()["id"] = "production-val";
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.productionVal = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unit"});
      // set_text@8414
    }
    if (!this.building.<field116>()) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "consumption";
      new dynobj@10325()["id"] = "consumption";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.consumption = tmp.obj;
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "values"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "consumption-val";
      new dynobj@10325()["id"] = "consumption-val";
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.consumptionVal = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unit"});
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup ignition"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "toggle"});
    this.toggle = tmp.obj;
    // closure : doToggle@19746
    this.toggle.onClick = this.doToggle;
    // closure : <none>@25979
    // registerBind@8360
    this.registerBind(this.<none>);
  }
}

class ui.win.b.$BuildingWindow extends hl.Class {
  var ref: domkit.CompBuildingWindow;

  dynamic function __constructor__(_: ent.b.BaseBuilding) {
    this.showBaseRecap = true;
    this.showPowerInfo = true;
    this.building = b;
    // __constructor__@10257
    __constructor__(this);
    // set_enableClose@10232
    // set_enableModal@10234
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]);
    // getTargetCameraInfo@5634
    var cameraInfo = this.building.getTargetCameraInfo("InteractionCamera");
    if (cameraInfo != null) {
      // setCustomCamera@10246
      this.setCustomCamera(cameraInfo);
    }
  }
}

class ui.win.b.BuildingWindow extends ui.Window {
  var building: ent.b.BaseBuilding;
  var showPowerInfo: Bool;
  var showBaseRecap: Bool;
  var recap: ui.win.b.BaseRecapView;
  var inventoryCont: h2d.Flow;
  var subtitleCont: h2d.Flow;
  var powerInfo: ui.win.b.PowerInfo;
  static var ref: domkit.CompBuildingWindow;

  static function __constructor__(b: ui.win.b.BuildingWindow, _: ent.b.BaseBuilding) {
    this.showBaseRecap = true;
    this.showPowerInfo = true;
    this.building = b;
    // __constructor__@10257
    __constructor__(this);
    // set_enableClose@10232
    // set_enableModal@10234
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]);
    // getTargetCameraInfo@5634
    var cameraInfo = this.building.getTargetCameraInfo("InteractionCamera");
    if (cameraInfo != null) {
      // setCustomCamera@10246
      this.setCustomCamera(cameraInfo);
    }
  }

  function init() {
    // init@10236
    this.init();
    // getName@5656
    var title = this.building.getName();
    var subtitle = this.getSubtitle();
    var b = this.building;
    this.inventoryCont = null;
    this.subtitleCont = null;
    this.powerInfo = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("building-window", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("building-window", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow left-win"});
    if (title != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh1 gtitle"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
    }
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
    new dynobj@10325()["class"] = "gwincontent";
    new dynobj@10325()["id"] = "inventoryCont";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.inventoryCont = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow right-win"});
    if (subtitle != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "gh2";
      new dynobj@10325()["id"] = "subtitle-cont";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.subtitleCont = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwincontent"});
    if (this.showPowerInfo) {
      if (!b.<field116>()) {
      }
      if (b.<field115>()) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = b;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("power-info", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "powerInfo"});
        this.powerInfo = tmp.obj;
      }
    }
    this.dom.contentRoot = tmp.contentRoot;
    if (this.recap == null) {
      if (this.showBaseRecap) {
        this.recap = new ui.win.b.BaseRecapView@11682(null, b, null);
      }
    }
  }

  function onRemove() {
    if (this.recap != null) {
      if (this.recap.parent != null) {
        this.recap.parent.visible(this.recap);
      }
    }
    // onRemove@10245
    this.onRemove();
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    if (this.building != null) {
      // isRemoved@5414
    }
    if (this.building.isRemoved()) {
      if (this.parent != null) {
        this.parent.visible(this);
      }
    }
  }

  function createInventoryComp(): ui.comp.Storage {
    if ([missing expr].me.storage == null) {
    } else {
      if ([missing expr].me.storage. == null) {
      }
    }
    return new ui.comp.Storage@10498([missing expr].me.storage, this.inventoryCont);
  }

  function getSubtitle(): <none> {
    // getName@5656
    return this.building.getName();
  }
}

class ui.win.b.PowerInfo extends ui.comp.BaseElement {
  var building: ent.b.BaseBuilding;
  var status: h2d.Flow;
  var statusVal: ui.comp.FmtText;
  var production: h2d.Flow;
  var productionVal: ui.comp.FmtText;
  var consumption: h2d.Flow;
  var consumptionVal: ui.comp.FmtText;
  var toggle: ui.comp.Button;
  static var ref: domkit.CompPowerInfo;

  static function __constructor__(b: ui.win.b.PowerInfo, parent: ent.b.BaseBuilding, _: h2d.Object) {
    // __constructor__@8366
    __constructor__(this, parent);
    this.building = b;
    this.status = null;
    this.statusVal = null;
    this.production = null;
    this.productionVal = null;
    this.consumption = null;
    this.consumptionVal = null;
    this.toggle = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("power-info", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("power-info", null);
    }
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "status";
    new dynobj@10325()["id"] = "status";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.status = tmp.obj;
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "values"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "status-val"});
    this.statusVal = tmp.obj;
    if (this.building.<field116>()) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "production";
      new dynobj@10325()["id"] = "production";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.production = tmp.obj;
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "values"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "production-val";
      new dynobj@10325()["id"] = "production-val";
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.productionVal = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unit"});
      // set_text@8414
    }
    if (!this.building.<field116>()) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "consumption";
      new dynobj@10325()["id"] = "consumption";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.consumption = tmp.obj;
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "values"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "consumption-val";
      new dynobj@10325()["id"] = "consumption-val";
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.consumptionVal = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unit"});
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup ignition"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "toggle"});
    this.toggle = tmp.obj;
    // closure : doToggle@19746
    this.toggle.onClick = this.doToggle;
    // closure : <none>@25979
    // registerBind@8360
    this.registerBind(this.<none>);
  }

  function doToggle() {
    // check@14
    if (ent.$SpaceBase.check(this.building.parentState)) {
    }
    if (null != null) {
    }
    if (null != null) {
    }
    if (!null) {
      // check@14
      if (ent.$SpaceBase.check(this.building.parentState)) {
      }
      if (null != null) {
        // isOverBuildLimit@17170
      }
      if (null != null) {
      }
      if (null) {
      }
    }
    if (true) {
      return;
    }
    if (this.building.network == null) {
      if (this.building.<field115>()) {
        return;
      }
    }
    // rpcEnable@5790
    this.building.rpcEnable(!this.building.enabled, null);
  }
}

static function <none>(_: ui.win.b.PowerInfo) {
  if (reg0.building == null) {
    return;
  }
  var s = reg0.building.<field111>();
  if ($Texts.building_status_values.length <= s.constructorIndex) {
  }
  // set_text@8414
  switch (s.constructorIndex) {
    default:
      // setClassKind@3806
      reg0.dom.setClassKind("mode", "warning");
    case 5:
      // setClassKind@3806
      reg0.dom.setClassKind("mode", "normal");
    case 1:
      // setClassKind@3806
      reg0.dom.setClassKind("mode", "error");
    case 10:
      var text = s.0;
      var severity = s.1;
      if (severity == 0) {
      } else {
        if (severity == 1) {
        }
      }
      // setClassKind@3806
      reg0.dom.setClassKind("mode", "error");
      // set_text@8414
  }
  if (reg0.building.<field116>()) {
    // ftos@618
    // __alloc__@16
    // __add__@21
    // set_text@8414
  } else {
    if (reg0.building.network != null) {
    }
    if (null != null) {
    }
    // toggleClass@3797
    reg0.consumption.dom.toggleClass("warning", false);
    var power = reg0.building.<field113>();
    // isWorking@5755
    if (reg0.building.isWorking()) {
      // ftos@618
      // __alloc__@16
      // __add__@21
      // ftos@618
      // __alloc__@16
      // __add__@21
    } else {
      // ftos@618
      // __alloc__@16
      // __add__@21
    }
    // set_text@8414
  }
  if (reg0.building.enabled) {
  }
  // set_text@10293
  // check@14
  if (ent.$SpaceBase.check(reg0.building.parentState)) {
  }
  if (null != null) {
  }
  if (null != null) {
  }
  if (!null) {
    // check@14
    if (ent.$SpaceBase.check(reg0.building.parentState)) {
    }
    if (null != null) {
      // isOverBuildLimit@17170
    }
    if (null != null) {
    }
    if (null) {
    }
  }
  // set_enable@8663
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.PowerInfo {
  return new ui.win.b.PowerInfo@12277(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

