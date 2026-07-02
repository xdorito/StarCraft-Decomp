// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.persona.$SolarPanelView extends hl.Class {
  var ref: domkit.CompSolarPanelView;

  dynamic function formatAngle(): <none> {
    angle = angle % 360;
    angle = angle + 360;
    // fmtPrecision@505
    var str = fmtPrecision(angle, null);
    // split@7
    // join@61
    return str.split(".").join("'");
  }

  dynamic function __constructor__(_: ent.b.SolarPanel) {
    this.solarPanel = sp;
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.input.persona.$SolarPanelOrientation extends hl.Class {

  dynamic function __constructor__(_: ent.b.SolarPanel) {
    this.ROTATION_SPEED_SYNC_THRESHOLD = 0.01;
    // lockBatch@5737
    sp.lockBatch(true);
    this.solarPanel = sp;
    // __constructor__@13505
    __constructor__(this);
    this.allowRotate = true;
    this.cameraFollowMode = [unknown enum variant];
    this.startArmRotation = this.solarPanel.armRotation;
    this.startBaseRotation = this.solarPanel.baseRotation;
    this.view = new ui.input.persona.SolarPanelView@19227(this.solarPanel);
  }
}

class ui.input.persona.SolarPanelView extends ui.Window {
  var solarPanel: ent.b.SolarPanel;
  var tiltValue: ui.comp.FmtText;
  var orientValue: ui.comp.FmtText;
  var energyProductionValue: ui.comp.FmtText;
  static var ref: domkit.CompSolarPanelView;

  static function formatAngle(angle: Float): <none> {
    angle = angle % 360;
    angle = angle + 360;
    // fmtPrecision@505
    var str = fmtPrecision(angle, null);
    // split@7
    // join@61
    return str.split(".").join("'");
  }

  static function __constructor__(sp: ui.input.persona.SolarPanelView, _: ent.b.SolarPanel) {
    this.solarPanel = sp;
    // __constructor__@10257
    __constructor__(this);
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    // formatAngle@27100
    // set_text@8414
    // formatAngle@27100
    // set_text@8414
    // fmtPrecision@505
    // __add__@21
    // getAttribute@5722
    // fmtPrecision@505
    // __add__@21
    // set_text@8414
  }

  function init() {
    // init@10236
    this.init();
    this.tiltValue = null;
    this.orientValue = null;
    this.energyProductionValue = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("solar-panel-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("solar-panel-view", null);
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
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // getName@5656
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "vertical-layout gbiglist"});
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
    new dynobj@10325()["id"] = "tiltValue";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tiltValue = tmp.obj;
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
    new dynobj@10325()["id"] = "orientValue";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.orientValue = tmp.obj;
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
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "values"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "value";
    new dynobj@10325()["id"] = "energyProductionValue";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.energyProductionValue = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "unit"});
    // get@532
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "help"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
  }
}

class ui.input.persona.SolarPanelOrientation extends ui.input.Input {
  var solarPanel: ent.b.SolarPanel;
  var startArmRotation: Float;
  var startBaseRotation: Float;
  var armRotationSpeed: Float;
  var baseRotationSpeed: Float;
  var view: ui.input.persona.SolarPanelView;
  var ROTATION_SPEED_SYNC_THRESHOLD: Float;

  static function __constructor__(sp: ui.input.persona.SolarPanelOrientation, _: ent.b.SolarPanel) {
    this.ROTATION_SPEED_SYNC_THRESHOLD = 0.01;
    // lockBatch@5737
    sp.lockBatch(true);
    this.solarPanel = sp;
    // __constructor__@13505
    __constructor__(this);
    this.allowRotate = true;
    this.cameraFollowMode = [unknown enum variant];
    this.startArmRotation = this.solarPanel.armRotation;
    this.startBaseRotation = this.solarPanel.baseRotation;
    this.view = new ui.input.persona.SolarPanelView@19227(this.solarPanel);
  }

  function update(_: Float) {
    // update@13504
    this.update(dt);
    // isPressed@4950
    if ($Game._inst.isPressed("Forward", null)) {
      // setArmRotationSpeed@27146
      this.solarPanel.setArmRotationSpeed(1);
    } else {
      // isReleased@4952
      if ($Game._inst.isReleased("Forward")) {
        // setArmRotationSpeed@27146
        this.solarPanel.setArmRotationSpeed(0);
      }
    }
    // isPressed@4950
    if ($Game._inst.isPressed("Backward", null)) {
      // setArmRotationSpeed@27146
      this.solarPanel.setArmRotationSpeed(-1);
    } else {
      // isReleased@4952
      if ($Game._inst.isReleased("Backward")) {
        // setArmRotationSpeed@27146
        this.solarPanel.setArmRotationSpeed(0);
      }
    }
    // isPressed@4950
    if ($Game._inst.isPressed("Left", null)) {
      // setBaseRotationSpeed@27145
      this.solarPanel.setBaseRotationSpeed(-1);
    } else {
      // isReleased@4952
      if ($Game._inst.isReleased("Left")) {
        // setBaseRotationSpeed@27145
        this.solarPanel.setBaseRotationSpeed(0);
      }
    }
    // isPressed@4950
    if ($Game._inst.isPressed("Right", null)) {
      // setBaseRotationSpeed@27145
      this.solarPanel.setBaseRotationSpeed(1);
    } else {
      // isReleased@4952
      if ($Game._inst.isReleased("Right")) {
        // setBaseRotationSpeed@27145
        this.solarPanel.setBaseRotationSpeed(0);
      }
    }
  }

  function doRemove() {
    // doRemove@13501
    this.doRemove();
    if (this.view != null) {
      if (this.view.parent != null) {
        this.view.parent.visible(this.view);
      }
    }
    // unlockBatch@5738
    this.solarPanel.unlockBatch();
    // setBaseRotationSpeed@27145
    this.solarPanel.setBaseRotationSpeed(0);
    // setArmRotationSpeed@27146
    this.solarPanel.setArmRotationSpeed(0);
    // setRotation@27147
    this.solarPanel.setRotation(this.solarPanel.currentBaseRotation, this.solarPanel.currentArmRotation);
  }
}

