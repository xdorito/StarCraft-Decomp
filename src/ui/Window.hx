// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.Window extends ui.comp.BaseElement {
  var group: other;
  var closeButton: ui.comp.Button;
  var modalBg: h2d.Flow;
  var showUI: Int;
  var event: hxd.WaitEvent;
  var hasCustomCamera: Bool;
  var windowContent: h2d.Flow;
  static var ref: domkit.CompWindow;

  dynamic function onClose() {}

  dynamic function onRebuild() {}

  static function __constructor__(_: ui.Window) {
    if (this.onRebuild == null) {
      // closure : onRebuild@10244
      this.onRebuild = this.onRebuild;
    }
    if (this.onClose == null) {
      // closure : onClose@10247
      this.onClose = this.onClose;
    }
    // __constructor__@8366
    __constructor__(this, null);
    this.event = new hxd.WaitEvent@1124();
    // push@64
    // set_group@10242
    this.init();
    // indexOf@75
    if (0 > ui.$BaseUI.current.windows.indexOf(this, null)) {
      return;
    }
    // addTitle@10238
    this.addTitle();
    this.update(0);
    this.regularUpdate(0);
    // isSmallWindow@13709
    // toggleClass@3797
    this.dom.toggleClass("small-window", ui.$BaseUI.current.isSmallWindow());
    // addClass@3794
    this.dom.addClass("styled");
  }

  function get_defaultStyle(): Bool {
    // hasClass@3791
    return this.dom.hasClass("styled");
  }

  function set_defaultStyle(_: Bool): Bool {
    // toggleClass@3797
    this.dom.toggleClass("styled", b);
    return b;
  }

  function get_enableClose(): Bool {
    if (this.closeButton != null) {
    }
    return false;
  }

  function set_enableClose(_: Bool): Bool {
    // get_enableClose@10231
    if (this.get_enableClose() != b) {
      if (b) {
        // addTitle@10238
        this.addTitle();
        // findTitleRec@10237
        var parent = this.findTitleRec(this);
        if (parent == null) {
          parent = this;
        }
        this.closeButton = new ui.comp.Button@1105("CloseWindow", null, null, parent);
        // closure : <none>@18838
      } else {
        if (this.closeButton != null) {
          if (this.closeButton.parent != null) {
            this.closeButton.parent.visible(this.closeButton);
          }
        }
        this.closeButton = null;
      }
    }
    return b;
  }

  function get_enableModal(): Bool {
    if (this.modalBg != null) {
    }
    return false;
  }

  function set_enableModal(_: Bool): Bool {
    // get_enableModal@10233
    if (this.get_enableModal() != b) {
      if (this.modalBg != null) {
        if (this.modalBg != null) {
          if (this.modalBg.parent != null) {
            this.modalBg.parent.visible(this.modalBg);
          }
        }
        this.modalBg = null;
      }
      if (b) {
        if (this.parent != null) {
          this.modalBg = new h2d.Flow@1073(null);
          // create@3841
          this.modalBg.dom = create("flow", this.modalBg, {class: "modal_bg"});
          // getChildIndex@3138
          this.parent.y(this.modalBg, this.parent.getChildIndex(this));
        }
      }
      // toggleClass@3797
      this.dom.toggleClass("modal", b);
    }
    return b;
  }

  function set_visible(_: Bool): Bool {
    if (this.modalBg != null) {
    }
    // set_visible@3102
    return this.set_visible(b);
  }

  function init() {
    this.windowContent = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("window", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("window", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "windowContent";
    new dynobj@10325()["id"] = "windowContent";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    var __contentRoot = tmp;
    this.windowContent = __contentRoot.obj;
    this.dom.contentRoot = __contentRoot.contentRoot;
  }

  function findTitleRec(_: h2d.Object): h2d.Object {
    while (cur.children.length > 0) {
      reg6++;
      if (cur.children.length <= 0) {
        var c = null;
      }
      c = cur.children.array[0];
      if (c.dom != null) {
        // hasClass@3791
        if (c.dom.hasClass("gtitle")) {
          return c;
        }
      }
      // findTitleRec@10237
      var v = this.findTitleRec(c);
      if (v != null) {
        return v;
      }
    }
    return null;
  }

  function addTitle() {
    // alloc_array@333
    // <none>@334
    var titles = <none>(alloc_array([missing expr], 0));
    while (this.dom.contentRoot.children.length > 0) {
      reg11++;
      if (this.dom.contentRoot.children.length <= 0) {
        var e = null;
      }
      e = this.dom.contentRoot.children.array[0];
      if (e.dom != null) {
        // hasClass@3791
        if (e.dom.hasClass("gtitle")) {
          // push@64
        }
      }
    }
    while (titles.length > 0) {
      if (titles.length <= 0) {
        var t = null;
      }
      t = titles.array[0];
      var i = 0;
      i++;
      // addChildAt@8323
      this.addChildAt(t, i);
    }
  }

  function set_windowGroup(_: other): other {
    if (g == null) {
      g = [unknown enum variant];
    }
    this.alpha = -1;
    // get_game@8357
    // closure capture
    <construct0>().0 = g;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@18839
    // wait@10277
    this.get_game().globalEvents.wait(0, (_: other) -> {
      if (reg0.1.alpha == -1) {
        reg0.1.alpha = 1;
      }
      if (reg0.1.group != reg0.0) {
        // set_group@10242
      }
    });
    return g;
  }

  function tryClose(): Bool {
    // get_enableClose@10231
    if (!this.get_enableClose()) {
      return false;
    }
    if (this.parent != null) {
      this.parent.visible(this);
    }
    return true;
  }

  function tryEnter(): Bool {
    return false;
  }

  function set_group(_: other): other {
    if (this.group == g) {
      return g;
    }
    this.group = g;
    // isRemoved@10248
    if (this.isRemoved()) {
      return g;
    }
    switch (g.constructorIndex) {
      case 0:
        // addChild@3103
        ui.$BaseUI.current.layout.windows.addChild(this);
      case 1:
        // addChild@3103
        ui.$BaseUI.current.layout.leftPanels.addChild(this);
      case 2:
        // addChild@3103
        ui.$BaseUI.current.layout.rightPanels.addChild(this);
      case 3:
        // addChild@3103
        ui.$BaseUI.current.layout.topWindows.addChild(this);
      case 4:
        // addChild@3103
        ui.$BaseUI.current.layout.overlay.addChild(this);
    }
    return g;
  }

  function rebuild() {
    // alloc_array@333
    // <none>@334
    this.bindList = <none>(alloc_array([missing expr], 0));
    // removeChildren@8328
    this.removeChildren();
    this.dom.contentRoot = this;
    this.init();
    // addTitle@10238
    this.addTitle();
    this.onRebuild();
    // set_group@10242
    if (this.closeButton != null) {
      // set_enableClose@10232
      // set_enableClose@10232
    }
  }

  function onRemove() {
    // onRemove@3108
    this.onRemove();
    // remove@74
    if (this.modalBg != null) {
      if (this.modalBg != null) {
        if (this.modalBg.parent != null) {
          this.modalBg.parent.visible(this.modalBg);
        }
      }
    }
    if (this.hasCustomCamera) {
      // get_game@8357
      // resetCustomCamera@13210
      this.get_game().ctrl.resetCustomCamera();
    }
    this.onClose();
  }

  function setCustomCamera(_: ui.input.CameraInfo) {
    // get_game@8357
    // setCustomCamera@13208
    this.get_game().ctrl.setCustomCamera(cameraInfo, null);
    this.hasCustomCamera = true;
  }

  function isRemoved(): Bool {
    // indexOf@75
    if (0 > ui.$BaseUI.current.windows.indexOf(this, null)) {
    }
    return false;
  }

  function onGlobalKey(_: hxd.Event): Bool {
    // get_enableModal@10233
    return this.get_enableModal();
  }

  function onResize() {}

  function update(_: Float) {
    // update@10279
    this.event.update(dt);
  }

  function regularUpdate(_: Float) {}

  function checkScriptParam(_: Dynamic): Bool {
    return false;
  }

  function registerCheckRebuild(_: Function): Dynamic {
    // __registerCheckRebuild@8361
    return this.__registerCheckRebuild(f, [missing expr]);
  }

  function fadeOut() {
    // hasClass@3791
    if (this.dom.hasClass("hide")) {
      return;
    }
    // addClass@3794
    this.dom.addClass("hide");
  }

  function fadeIn() {
    // hasClass@3791
    if (!this.dom.hasClass("hide")) {
      return;
    }
    // removeClass@3796
    this.dom.removeClass("hide");
  }
}

class ui.$Window extends hl.Class {
  var ref: domkit.CompWindow;

  dynamic function __constructor__() {
    if (this.onRebuild == null) {
      // closure : onRebuild@10244
      this.onRebuild = this.onRebuild;
    }
    if (this.onClose == null) {
      // closure : onClose@10247
      this.onClose = this.onClose;
    }
    // __constructor__@8366
    __constructor__(this, null);
    this.event = new hxd.WaitEvent@1124();
    // push@64
    // set_group@10242
    this.init();
    // indexOf@75
    if (0 > ui.$BaseUI.current.windows.indexOf(this, null)) {
      return;
    }
    // addTitle@10238
    this.addTitle();
    this.update(0);
    this.regularUpdate(0);
    // isSmallWindow@13709
    // toggleClass@3797
    this.dom.toggleClass("small-window", ui.$BaseUI.current.isSmallWindow());
    // addClass@3794
    this.dom.addClass("styled");
  }
}

class ui._Window.$UIState_Impl_ extends hl.Class {

  dynamic function set_panels(b: Bool): Bool {
    // from@19646
    // from@19646
    if (!b) {
    }
    return b;
  }

  dynamic function set_chat(b: Bool): Bool {
    // from@19646
    if (!b) {
    }
    return b;
  }

  dynamic function set_rightPanel(b: Bool): Bool {
    // from@19646
    if (!b) {
    }
    return b;
  }

  dynamic function set_missions(b: Bool): Bool {
    // from@19646
    if (!b) {
    }
    return b;
  }

  dynamic function set_all(b: Bool): Bool {
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    if (!b) {
    }
    return b;
  }

  dynamic function getFlags(): Int {
    return this;
  }

  dynamic function show(flags: Int, b: Bool): Bool {
    if (!b) {
    }
    return b;
  }

  dynamic function set_leftPanel(b: Bool): Bool {
    // from@19646
    if (!b) {
    }
    return b;
  }

  dynamic function set_allowMenu(b: Bool): Bool {
    // from@19646
    if (!b) {
    }
    return b;
  }

  dynamic function set_flightView(b: Bool): Bool {
    // from@19646
    if (!b) {
    }
    return b;
  }

  dynamic function set_skillsBar(b: Bool): Bool {
    // from@19646
    if (!b) {
    }
    return b;
  }
}

static function <none>(_: ui.Window) {
  if (reg0 != null) {
    if (reg0.parent != null) {
      reg0.parent.visible(reg0);
    }
  }
}

static function <none>(_: other) {
  if (reg0.1.alpha == -1) {
    reg0.1.alpha = 1;
  }
  if (reg0.1.group != reg0.0) {
    // set_group@10242
  }
}

static function <none>(o: ui.Window, v: Bool) {
  // set_enableClose@10232
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.Window, v: Bool) {
  // set_enableModal@10234
}

static function <none>(o: ui.Window, v: Bool) {
  // set_defaultStyle@10230
}

static function <none>(o: ui.Window, v: other) {
  // set_windowGroup@10239
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic, _: Float): Dynamic {
  return reg0(reg1, reg2, reg3);
}

