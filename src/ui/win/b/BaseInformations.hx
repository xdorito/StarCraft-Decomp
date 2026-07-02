// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.b.$BuildingInfo extends hl.Class {
  var ref: domkit.CompBuildingInfo;

  dynamic function __constructor__(parent: ent.b.BaseBuilding, _: h2d.Object) {
    this.building = b;
    // __constructor__@8666
    __constructor__(this, parent);
    this.buildingName = null;
    this.buildingStatus = null;
    this.buildingPower = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("building-info", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("building-info", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "background"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "lalign";
    new dynobj@10325()["id"] = "buildingName";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.buildingName = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "malign";
    new dynobj@10325()["id"] = "buildingStatus";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.buildingStatus = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "ralign";
    new dynobj@10325()["id"] = "buildingPower";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.buildingPower = tmp.obj;
    // sync@19735
    this.sync(null);
  }
}

class ui.win.b.$PowerStorageInfo extends hl.Class {
  var ref: domkit.CompPowerStorageInfo;

  dynamic function __constructor__(parent: ent.b.PowerStorage, _: h2d.Object) {
    this.powerStorage = b;
    // __constructor__@8666
    __constructor__(this, parent);
    this.buildingName = null;
    this.batteryGauge = null;
    this.imgCharge = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("power-storage-info", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("power-storage-info", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "background"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "lalign";
    new dynobj@10325()["id"] = "buildingName";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.buildingName = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "lalign";
    new dynobj@10325()["id"] = "batteryGauge";
    // createNew@3842
    tmp = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.batteryGauge = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "imgCharge"});
    this.imgCharge = tmp.obj;
  }
}

class ui.win.b.BuildingInfo extends ui.comp.Element {
  var building: ent.b.BaseBuilding;
  var buildingName: ui.comp.FmtText;
  var buildingStatus: ui.comp.FmtText;
  var buildingPower: ui.comp.FmtText;
  static var ref: domkit.CompBuildingInfo;

  static function __constructor__(b: ui.win.b.BuildingInfo, parent: ent.b.BaseBuilding, _: h2d.Object) {
    this.building = b;
    // __constructor__@8666
    __constructor__(this, parent);
    this.buildingName = null;
    this.buildingStatus = null;
    this.buildingPower = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("building-info", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("building-info", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "background"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "lalign";
    new dynobj@10325()["id"] = "buildingName";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.buildingName = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "malign";
    new dynobj@10325()["id"] = "buildingStatus";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.buildingStatus = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "ralign";
    new dynobj@10325()["id"] = "buildingPower";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.buildingPower = tmp.obj;
    // sync@19735
    this.sync(null);
  }

  function sync(_: h2d.RenderContext) {
    if (ctx != null) {
      // sync@8661
      this.sync(ctx);
    }
    // getName@5656
    // set_text@8414
    if ($Texts.building_status_values.length <= this.building.<field111>().constructorIndex) {
    }
    // set_text@8414
    var usage = this.building.<field113>();
    var prod = this.building.<field114>();
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // get@532
    // __add__@21
    // set_text@8414
    // math_round@16697
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    // get@532
    // __add__@21
    // set_text@8414
    // get@532
    // __add__@21
    // set_text@8414
  }
}

class ui.win.b.PowerStorageInfo extends ui.comp.Element {
  var powerStorage: ent.b.PowerStorage;
  var buildingName: ui.comp.FmtText;
  var batteryGauge: ui.comp.ProgressBar;
  var imgCharge: h2d.Bitmap;
  static var ref: domkit.CompPowerStorageInfo;

  static function __constructor__(b: ui.win.b.PowerStorageInfo, parent: ent.b.PowerStorage, _: h2d.Object) {
    this.powerStorage = b;
    // __constructor__@8666
    __constructor__(this, parent);
    this.buildingName = null;
    this.batteryGauge = null;
    this.imgCharge = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("power-storage-info", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("power-storage-info", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "background"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "lalign";
    new dynobj@10325()["id"] = "buildingName";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.buildingName = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "lalign";
    new dynobj@10325()["id"] = "batteryGauge";
    // createNew@3842
    tmp = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.batteryGauge = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "imgCharge"});
    this.imgCharge = tmp.obj;
  }

  function sync(_: h2d.RenderContext) {
    if (ctx != null) {
      // sync@8661
      this.sync(ctx);
    }
    // getName@5656
    // set_text@8414
    // getAttribute@5722
    // set_max@8688
    // set_value@8689
    // string@388
    // setClassKind@3806
    this.imgCharge.dom.setClassKind("mode", string(this.powerStorage.chargeMode));
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.BuildingInfo {
  return new ui.win.b.BuildingInfo@12270(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.b.PowerStorageInfo {
  return new ui.win.b.PowerStorageInfo@17817(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

