// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.OverlayAlerts extends ui.Window {
  var activeAlerts: hl.types.ArrayObj;
  var alertPool: hl.types.ArrayObj;
  var regionColor: Int;
  var messages: hl.types.ArrayObj;
  var current: other;
  var centerPivot: h2d.Flow;
  var centerContent: h2d.Flow;
  var region: h2d.Flow;
  var regionText: ui.comp.FmtText;
  var messageCont: h2d.Flow;
  var messageText: ui.comp.FmtText;
  var messageCusto: ui.comp.CustoButton;
  var instanceCountdown: h2d.Flow;
  var instanceInfoText: ui.comp.FmtText;
  var instanceLoot: h2d.Flow;
  var instanceLootTxt: ui.comp.FmtText;
  static var ref: domkit.CompOverlayAlerts;

  dynamic function onAfterReflow() {
    if (this.region.visible) {
      if (this.region.background != null) {
        this.region.background.color.x = this.regionColor >> 16 && 255 / 255;
        this.region.background.color.y = this.regionColor >> 8 && 255 / 255;
        this.region.background.color.z = this.regionColor && 255 / 255;
        this.region.background.color.w = this.regionColor >> 24 / 255;
      }
    }
  }

  static function __constructor__(_: ui.win.OverlayAlerts) {
    if (this.onAfterReflow == null) {
      // closure : onAfterReflow@13790
      this.onAfterReflow = this.onAfterReflow;
    }
    this.current = null;
    // alloc_array@333
    // <none>@334
    this.messages = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.alertPool = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.activeAlerts = <none>(alloc_array([missing expr], 0));
    // __constructor__@10257
    __constructor__(this);
    // hideAll@13787
    this.hideAll();
  }

  function clear() {
    var i = this.activeAlerts.length;
    while (i > 0) {
      reg4--;
      if (this.activeAlerts.length <= reg4) {
        var alert = null;
      }
      alert = this.activeAlerts.array[reg4];
      // removeAlert@13785
      this.removeAlert(alert);
    }
  }

  function getAlert(kind: <none>, _: other): ui.win.OverlayAlert {
    while (this.activeAlerts.length > 0) {
      if (this.activeAlerts.length <= 0) {
        var a = null;
      }
      a = this.activeAlerts.array[0];
      0++;
      if (a.text.text == str) {
        if (a.kind == kind) {
          return a;
        }
      }
    }
    return null;
  }

  function allocAlert(): ui.win.OverlayAlert {
    if (this.alertPool.length > 0) {
      // pop@63
      return this.alertPool.pop();
    }
    return new ui.win.OverlayAlert@12518(this, null);
  }

  function removeAlert(_: ui.win.OverlayAlert) {
    // remove@74
    // push@64
    if (alert != null) {
      if (alert.parent != null) {
        alert.parent.visible(alert);
      }
    }
  }

  function add(duration: <none>, keep: other, kind: Function, _: other): ui.win.OverlayAlert {
    if (kind == null) {
    }
    // getAlert@13783
    var alert = this.getAlert(msg, [unknown enum variant]);
    if (alert != null) {
      // refresh@13807
      alert.refresh();
      return alert;
    }
    // allocAlert@13784
    alert = this.allocAlert();
    // set@13805
    set(alert, [unknown enum variant], msg, duration, keep);
    // addChild@3103
    this.centerContent.addChild(alert);
    // push@64
    return alert;
  }

  function hideAll() {
    // set_text@8414
  }

  function message(msg: <none>, dur: <none>, onDisplay: other, custo: Function, _: <none>) {
    dur = if (dur == null) {
      0;
    } else {
      dur;
    };
    if (dur == 0) {
      dur = $Const.DiscoveryHudDuration;
    }
    // push@64
  }

  function setRegion(color: <none>, _: Int) {
    // set_text@8414
    this.regionColor = color || -16777216;
  }

  function clearRegion() {}

  function update(_: Float) {
    // update@10251
    this.update(dt);
    var i = this.activeAlerts.length;
    while (i > 0) {
      reg6--;
      if (this.activeAlerts.length <= reg6) {
        var alert = null;
      }
      alert = this.activeAlerts.array[reg6];
      // needRemove@13806
      if (alert.needRemove()) {
        // removeAlert@13785
        this.removeAlert(alert);
      }
    }
    if (this.current != null) {
      var stamp = sys_time();
      var fadeIn = stamp - this.current.start / 1;
      var stop = this.current.start + this.current.dur;
      var fadeOut = stop - stamp / 1;
      this.current = null;
      // set_text@8414
    } else {
      this.messageCont.alpha = fadeOut;
      this.messageCont.alpha = fadeIn;
    }
    if (this.messages.length > 0) {
      // get_game@8357
      // hasLockedSequence@4967
      if (!this.get_game().hasLockedSequence()) {
        // get_game@8357
        if (null == null) {
        } else {
          // closure : <none>@18950
        }
        // getWindow@13701
        if (this.get_game().ui.getWindow(ui.win.$Dialog, null.<none>) == null) {
          // shift@66
          var disc = this.messages.shift();
          var start = sys_time();
          this.messageCont.alpha = 0;
          // set_text@8414
          if (disc.custo != null) {
          }
          // set_visible@3102
          if (disc.custo != null) {
            // set_custo@13796
          }
          // setClassKind@3806
          this.messageCont.dom.setClassKind("kind", disc.kind);
          this.current = {dur: disc.dur, start: sys_time()};
          if (disc.onDisplay != null) {
            disc.onDisplay();
          }
        }
      }
    }
    if (this.messageText.text != "") {
    }
    // get_game@8357
    if (this.get_game().me.persona.location != null) {
      // get_game@8357
      if (this.get_game().me.persona.location.constructorIndex == 3) {
        var b = this.get_game().me.persona.location.0;
        if (b.state.constructorIndex == 1) {
          // getLootStatus@9583
          var loot = b.getLootStatus();
          if (loot.max > 0) {
          }
          if (loot.max <= loot.count) {
          }
          // toggleClass@3797
          this.instanceLoot.dom.toggleClass("all", false);
          // set_text@8414
        }
      }
    }
  }

  function init() {
    // init@10236
    this.init();
    this.centerPivot = null;
    this.centerContent = null;
    this.region = null;
    this.regionText = null;
    this.messageCont = null;
    this.messageText = null;
    this.messageCusto = null;
    this.instanceCountdown = null;
    this.instanceInfoText = null;
    this.instanceLoot = null;
    this.instanceLootTxt = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("overlay-alerts", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("overlay-alerts", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "centerPivot";
    new dynobj@10325()["id"] = "centerPivot";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.centerPivot = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "centerContent";
    new dynobj@10325()["id"] = "centerContent";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.centerContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "region";
    new dynobj@10325()["id"] = "region";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.region = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "bg"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "regionText"});
    this.regionText = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "messages"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "messageCont";
    new dynobj@10325()["id"] = "messageCont";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.messageCont = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "messageText"});
    this.messageText = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("custo-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "messageCusto"});
    this.messageCusto = tmp.obj;
    var __attrib = false;
    // initStyle@3802
    tmp.initStyle("enable", __attrib);
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "instanceCountdown";
    new dynobj@10325()["id"] = "instanceCountdown";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.instanceCountdown = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "instanceInfoText";
    new dynobj@10325()["id"] = "instanceInfoText";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.instanceInfoText = tmp.obj;
    // getSkillText@20775
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "instanceLoot";
    new dynobj@10325()["id"] = "instanceLoot";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.instanceLoot = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "InstanceLootRecap";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "instanceLootTxt";
    new dynobj@10325()["id"] = "instanceLootTxt";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.instanceLootTxt = tmp.obj;
  }
}

class ui.win.$OverlayAlert extends hl.Class {
  var ref: domkit.CompOverlayAlert;

  dynamic function __constructor__(parent: ui.win.OverlayAlerts, _: h2d.Object) {
    this.window = win;
    // __constructor__@8666
    __constructor__(this, parent);
    this.text = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("overlay-alert", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("overlay-alert", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "text"});
    this.text = tmp.obj;
  }
}

class ui.win.$OverlayAlerts extends hl.Class {
  var ref: domkit.CompOverlayAlerts;

  dynamic function __constructor__() {
    if (this.onAfterReflow == null) {
      // closure : onAfterReflow@13790
      this.onAfterReflow = this.onAfterReflow;
    }
    this.current = null;
    // alloc_array@333
    // <none>@334
    this.messages = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.alertPool = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.activeAlerts = <none>(alloc_array([missing expr], 0));
    // __constructor__@10257
    __constructor__(this);
    // hideAll@13787
    this.hideAll();
  }
}

class ui.win.OverlayAlert extends ui.comp.Element {
  var keepFunc: Function;
  var displayTime: Float;
  var duration: other;
  var kind: other;
  var window: ui.win.OverlayAlerts;
  var text: ui.comp.FmtText;
  static var ref: domkit.CompOverlayAlert;

  static function __constructor__(win: ui.win.OverlayAlert, parent: ui.win.OverlayAlerts, _: h2d.Object) {
    this.window = win;
    // __constructor__@8666
    __constructor__(this, parent);
    this.text = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("overlay-alert", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("overlay-alert", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "text"});
    this.text = tmp.obj;
  }

  function get_msg(): <none> {
    return this.text.text;
  }

  function set_msg(_: <none>): <none> {
    // set_text@8414
    return this.text.set_text(v);
  }

  function set(msg: other, duration: <none>, keep: other, _: Function) {
    // set_text@8414
    this.duration = duration;
    this.keepFunc = keep;
    // get_game@8357
    this.displayTime = this.get_game().state.time;
    if (this.kind != null) {
      // enumConstructor@16378
      // toLowerCase@1
      // removeClass@3796
      this.dom.removeClass(enumConstructor(this.kind).toLowerCase());
    }
    this.kind = kind;
    // enumConstructor@16378
    // toLowerCase@1
    // addClass@3794
    this.dom.addClass(enumConstructor(kind).toLowerCase());
  }

  function needRemove(): Bool {
    if (this.keepFunc != null) {
      return this.keepFunc();
    }
    // get_game@8357
    if (this.duration != null) {
    }
    return false;
  }

  function refresh() {
    // get_game@8357
    this.displayTime = this.get_game().state.time;
  }

  function keep() {
    // closure : <none>@25213
    this.keepFunc = () -> {
      return false;
    };
  }

  function stop() {
    // removeAlert@13785
    this.window.removeAlert(this);
  }
}

static function <none>(): Bool {
  return false;
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.OverlayAlert {
  return new ui.win.OverlayAlert@12518(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

