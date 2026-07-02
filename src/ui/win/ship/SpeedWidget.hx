// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.ship.SpeedWidget extends ui.comp.Element {
  var progress: Float;
  var boostProgress: Float;
  var thrustControl: Float;
  var direction: Int;
  var leftControl: ui.comp.ProgressWidget;
  var leftSpeed: ui.comp.ProgressWidget;
  var leftBoost: ui.comp.ProgressWidget;
  var thrustHelp: ui.comp.FmtText;
  var thrustValue: ui.comp.FmtText;
  var rightControl: ui.comp.ProgressWidget;
  var rightSpeed: ui.comp.ProgressWidget;
  var rightBoost: ui.comp.ProgressWidget;
  var directionCont: ui.comp.Element;
  static var ref: domkit.CompSpeedWidget;

  static function __constructor__(parent: ui.win.ship.SpeedWidget, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.leftControl = null;
    this.leftSpeed = null;
    this.leftBoost = null;
    this.thrustHelp = null;
    this.thrustValue = null;
    this.rightControl = null;
    this.rightSpeed = null;
    this.rightBoost = null;
    this.directionCont = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("speed-widget", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("speed-widget", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "top"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "left"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "control";
    new dynobj@10325()["id"] = "leftControl";
    // createNew@3842
    tmp = createNew("progress-widget", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.leftControl = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "speed";
    new dynobj@10325()["id"] = "leftSpeed";
    // createNew@3842
    tmp = createNew("progress-widget", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.leftSpeed = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "boost";
    new dynobj@10325()["id"] = "leftBoost";
    // createNew@3842
    tmp = createNew("progress-widget", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.leftBoost = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "label"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "thrustHelp"});
    this.thrustHelp = tmp.obj;
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "thrustValue"});
    this.thrustValue = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "right"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "control";
    new dynobj@10325()["id"] = "rightControl";
    // createNew@3842
    tmp = createNew("progress-widget", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.rightControl = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "speed";
    new dynobj@10325()["id"] = "rightSpeed";
    // createNew@3842
    tmp = createNew("progress-widget", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.rightSpeed = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "boost";
    new dynobj@10325()["id"] = "rightBoost";
    // createNew@3842
    tmp = createNew("progress-widget", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.rightBoost = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "bot"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "left-deco"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "direction";
    new dynobj@10325()["id"] = "directionCont";
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.directionCont = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "bg"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "backward-arrow"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "resource"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "forward-arrow"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "right-deco"});
    // updateProgress@13997
    this.updateProgress();
    // updateClasses@13998
    this.updateClasses();
    // closure : <none>@27312
    var makeTip = (iconKind: <none>) -> {
      // get@532
      var inf = $Data.icon.byId.get(iconKind);
      return new ui.comp.tip.TitleTip@2945([missing expr], inf.text, inf.desc, null);
    };
    // closure : <none>@27313
    this.directionCont.getTipContent = makeTip.<none>;
  }

  function set_progress(_: Float): Float {
    if (this.progress != v) {
      this.progress = v;
      // updateProgress@13997
      this.updateProgress();
    }
    return v;
  }

  function set_boostProgress(_: Float): Float {
    v = if (this.boostProgress != v) {
      this.boostProgress = v;
      if (v != 0) {
      }
      // set_visible@3102
      if (v != 0) {
      }
      // set_visible@3102
      0;
    } else {
      v = 1;
      v;
    };
    // ceilProgress@13939
    this.leftBoost.ceilProgress(v);
    // ceilProgress@13939
    this.rightBoost.ceilProgress(v);
    return v;
  }

  function set_thrustControl(_: Float): Float {
    v = if (this.thrustControl != v) {
      this.thrustControl = v;
      0;
    } else {
      v = 1;
      v;
    };
    // ceilProgress@13939
    this.leftControl.ceilProgress(v);
    // ceilProgress@13939
    this.rightControl.ceilProgress(v);
    return v;
  }

  function set_direction(_: Int): Int {
    if (this.direction != v) {
      this.direction = v;
      // updateClasses@13998
      this.updateClasses();
    }
    return v;
  }

  function updateProgress() {
    // get_game@8357
    if (this.get_game().me.currentShip == null) {
      return;
    }
    var v = 0;
    v = 1;
    v = this.progress;
    // ceilProgress@13939
    this.leftSpeed.ceilProgress(v);
    // ceilProgress@13939
    this.rightSpeed.ceilProgress(v);
    // get_game@8357
    // get_game@8357
    // math_sqrt@15808
    var percentage = this.get_game().me.currentShip.thrust * 100 + 0.00001;
    // get_game@8357
    var isMax = true;
    isMax = false;
    if (isMax) {
    } else {
      if (percentage > 99) {
      }
      // string@388
      // lpad@2504
    }
    // set_text@8414
    // toggleClass@3797
    this.thrustValue.dom.toggleClass("max", isMax);
    // get_game@8357
    if (!isMax) {
    }
    // set_visible@3102
    // toggleClass@3797
    this.directionCont.dom.toggleClass("max", isMax);
  }

  function updateClasses() {
    if (this.direction == 1) {
    }
    // toggleClass@3797
    this.directionCont.dom.toggleClass("forward", false);
    if (this.direction == -1) {
    }
    // toggleClass@3797
    this.directionCont.dom.toggleClass("backward", false);
    if (this.direction == 0) {
    }
    // toggleClass@3797
    this.directionCont.dom.toggleClass("stall", false);
  }
}

class ui.win.ship.$SpeedWidget extends hl.Class {
  var ref: domkit.CompSpeedWidget;

  dynamic function __constructor__(_: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.leftControl = null;
    this.leftSpeed = null;
    this.leftBoost = null;
    this.thrustHelp = null;
    this.thrustValue = null;
    this.rightControl = null;
    this.rightSpeed = null;
    this.rightBoost = null;
    this.directionCont = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("speed-widget", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("speed-widget", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "top"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "left"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "control";
    new dynobj@10325()["id"] = "leftControl";
    // createNew@3842
    tmp = createNew("progress-widget", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.leftControl = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "speed";
    new dynobj@10325()["id"] = "leftSpeed";
    // createNew@3842
    tmp = createNew("progress-widget", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.leftSpeed = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "boost";
    new dynobj@10325()["id"] = "leftBoost";
    // createNew@3842
    tmp = createNew("progress-widget", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.leftBoost = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "label"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "thrustHelp"});
    this.thrustHelp = tmp.obj;
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "thrustValue"});
    this.thrustValue = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "right"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "control";
    new dynobj@10325()["id"] = "rightControl";
    // createNew@3842
    tmp = createNew("progress-widget", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.rightControl = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "speed";
    new dynobj@10325()["id"] = "rightSpeed";
    // createNew@3842
    tmp = createNew("progress-widget", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.rightSpeed = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "boost";
    new dynobj@10325()["id"] = "rightBoost";
    // createNew@3842
    tmp = createNew("progress-widget", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.rightBoost = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "bot"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "left-deco"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "direction";
    new dynobj@10325()["id"] = "directionCont";
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.directionCont = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "bg"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "backward-arrow"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "resource"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "forward-arrow"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "right-deco"});
    // updateProgress@13997
    this.updateProgress();
    // updateClasses@13998
    this.updateClasses();
    // closure : <none>@27312
    var makeTip = (iconKind: <none>) -> {
      // get@532
      var inf = $Data.icon.byId.get(iconKind);
      return new ui.comp.tip.TitleTip@2945([missing expr], inf.text, inf.desc, null);
    };
    // closure : <none>@27313
    this.directionCont.getTipContent = makeTip.<none>;
  }
}

static function <none>(iconKind: <none>): ui.comp.tip.TitleTip {
  // get@532
  var inf = $Data.icon.byId.get(iconKind);
  return new ui.comp.tip.TitleTip@2945([missing expr], inf.text, inf.desc, null);
}

static function <none>(_: Function): h2d.Object {
  return reg0("Speed_Gauge_Icon");
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.ship.SpeedWidget {
  return new ui.win.ship.SpeedWidget@2263(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

