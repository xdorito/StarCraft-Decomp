// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.$KeyDialog extends hl.Class {
  var closedFrame: Int;
  var ignoredKeys: hl.types.ArrayBytes_Int;
  var ref: domkit.CompKeyDialog;

  dynamic function __constructor__(onKey: <none>, _: Function) {
    this.onKeyCb = onKey;
    this.title = title;
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
    // closure : onWinEvent@15819
    // addEventTarget@2960
    getInstance().addEventTarget(this.onWinEvent);
  }
}

class ui.win.menu.$MainMenu extends hl.Class {
  var showShiroLogo_FIRST: Bool;
  var init_UI_SCALING: hl.types.ArrayObj;
  var REGIONS: hl.types.ArrayObj;
  var ref: domkit.CompMainMenu;

  dynamic function getMonitors(): hl.types.ArrayObj {
    var monitors = getMonitors();
    while (monitors.length > 0) {
      if (monitors.length <= 0) {
        var m = null;
      }
      m = monitors.array[0];
      0++;
      // split@7
      if (m.name.split("\\.\").length <= m.name.split("\\.\").length - 1) {
      }
      m.name = m.name.split("\\.\").array[m.name.split("\\.\").length - 1];
    }
    // alloc_array@333
    // <none>@334
    while (monitors.length > 0) {
      if (monitors.length <= 0) {
        m = null;
      }
      m = monitors.array[0];
      0++;
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  dynamic function __constructor__(_: hxd.App) {
    this.connecting = false;
    this.allowOffline = false;
    this.selectedFPS = -1;
    this.selectedResolution = -1;
    this.current = [unknown enum variant];
    if (app == null) {
      if ($Game._inst != null) {
        app = $Game._inst;
      }
    }
    if (app == null) {
      // thrown@23
      throw thrown("assert")
    }
    if (app == $Game._inst) {
    }
    // set_status@17642
    this.app = app;
    this.prevWindow = ui.win.menu.$MenuWindow.LATEST_WINDOW;
    // __constructor__@15824
    __constructor__(this);
  }

  dynamic function toLogVal(): Float {
    // math_log@624
    // math_log@624
    return math_log(v) / math_log(10) + 1;
  }

  dynamic function fromLogVal(): Float {
    // math_pow@620
    return math_pow(10, v - 1);
  }
}

class ui.win.menu.$KeybindComp extends hl.Class {
  var ref: domkit.CompKeybindComp;

  dynamic function __constructor__(parent: other, _: h2d.Object) {
    this.inputKind = action.id;
    // __constructor__@8666
    __constructor__(this, parent);
    var actionName = action.name;
    this.label = null;
    this.keyButton = null;
    this.resetButton = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("keybind-comp", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("keybind-comp", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "label"});
    this.label = tmp.obj;
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "keyButton"});
    this.keyButton = tmp.obj;
    // closure : onRebind@24397
    tmp.obj.onClick = this.onRebind;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "CancelIcon";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "resetButton"});
    this.resetButton = tmp.obj;
    // closure : onReset@24396
    tmp.obj.onClick = this.onReset;
    // updateValue@24398
    this.updateValue();
  }
}

class ui.win.menu.$KeybindListView extends hl.Class {
  var ref: domkit.CompKeybindListView;

  dynamic function __constructor__(_: h2d.Object) {
    // alloc_array@333
    // <none>@334
    var items = <none>(alloc_array([missing expr], 0));
    while ($Data.input.all.length > 0) {
      reg12++;
      if ($Data.input.all.length <= 0) {
        var i = null;
      }
      i = $Data.input.all.array[0];
      // push@64
    }
    // __constructor__@15518
    __constructor__(this, items, parent);
    // get@532
    // closure : <none>@24415
    if ((_: other) -> {
      return true;
    } == null) {
    } else {
      // closure : <none>@24416
    }
    // addCustomCategory@15484
    this.addCustomCategory($Data.icon.byId.get("InputCategory_All"), (_: other) -> {
      return true;
    }.<none>);
    // rebuild@15483
    this.rebuild();
  }
}

class ui.win.menu.$MenuButton extends hl.Class {
  var ref: domkit.CompMenuButton;

  dynamic function __constructor__(text: <none>, parent: <none>, _: h2d.Object) {
    if (this.onClick == null) {
      // closure : onClick@24506
      this.onClick = this.onClick;
    }
    // __constructor__@8366
    __constructor__(this, parent);
    if (ui.$BaseUI.current == null) {
      // thrown@23
      throw thrown("Missing UI")
    }
    this.bt = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("menu-button", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("menu-button", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = icon;
    alloc_array([missing expr], 2)[1] = text;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "bt"});
    this.bt = tmp.obj;
    // closure : <none>@25009
    tmp.obj.onClick = this.<none>;
    if (icon != null) {
      // toLowerCase@1
      // addClass@3794
      this.dom.addClass(icon.toLowerCase());
    }
  }
}

class ui.win.menu.$MenuOption extends hl.Class {
  var ref: domkit.CompMenuOption;

  dynamic function __constructor__(values: <none>, parent: hl.types.ArrayObj, _: h2d.Object) {
    if (this.onChange == null) {
      // closure : onChange@24527
      this.onChange = this.onChange;
    }
    // __constructor__@8366
    __constructor__(this, parent);
    // get@532
    var inf = $Data.icon.byId.get(icon);
    values = if (values != null) {
      values;
    } else {
      if (inf.desc != null) {
        // split@7
      }
      null;
    };
    this.select = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("menu-option", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("menu-option", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "option"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "label"});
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
    tmp = createNew("select", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "select"});
    this.select = tmp.obj;
    // closure : <none>@25012
    tmp.obj.onChange = this.<none>;
    while (values.length > 0) {
      if (values.length <= 0) {
        var v = null;
      }
      v = values.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
    }
  }
}

class ui.win.menu.KeyDialog extends ui.Window {
  var title: <none>;
  var onKeyCb: Function;
  var text: h2d.Flow;
  static var closedFrame: Int;
  static var ignoredKeys: hl.types.ArrayBytes_Int;
  static var ref: domkit.CompKeyDialog;

  static function __constructor__(title: ui.win.menu.KeyDialog, onKey: <none>, _: Function) {
    this.onKeyCb = onKey;
    this.title = title;
    // __constructor__@10257
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
    // closure : onWinEvent@15819
    // addEventTarget@2960
    getInstance().addEventTarget(this.onWinEvent);
  }

  function init() {
    // init@10236
    this.init();
    this.text = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("key-dialog", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("key-dialog", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gtitle gh1"});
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
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "text"});
    this.text = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
  }

  function onWinEvent(_: hxd.Event) {
    if (event.kind == [unknown enum variant]) {
      // contains@312
      if (!ui.win.menu.$KeyDialog.ignoredKeys.contains(event.keyCode)) {
        this.onKeyCb(event.keyCode);
        if (this.parent != null) {
          this.parent.visible(this);
        }
        ui.win.menu.$KeyDialog.closedFrame = hxd.$Timer.frameCount;
      }
    }
  }

  function onRemove() {
    // onRemove@10245
    this.onRemove();
    // closure : onWinEvent@15819
    // removeEventTarget@2961
    getInstance().removeEventTarget(this.onWinEvent);
  }
}

class ui.win.menu.MainMenu extends ui.win.menu.MenuWindow {
  var app: hxd.App;
  var prevWindow: hl.Class;
  var current: other;
  var sPrefs: other;
  var qPrefs: other;
  var resolutions: hl.types.ArrayObj;
  var framerates: hl.types.ArrayBytes_Int;
  var selectedResolution: Int;
  var selectedFPS: Int;
  var savedScale: other;
  var uiScales: hl.types.ArrayObj;
  var status: other;
  var userInfo: hl.types.ArrayObj;
  var quadrants: other;
  var friends: haxe.ds.StringMap;
  var allowOffline: Bool;
  var connecting: Bool;
  var quadrantSearch: <none>;
  var friendsQuadrants: Int;
  var shipSensSlider: ui.comp.SliderElt;
  var personaSensSlider: ui.comp.SliderElt;
  var fovSlider: ui.comp.SliderElt;
  var restartWarning: h2d.Flow;
  var globalSlider: ui.comp.SliderElt;
  var musicSlider: ui.comp.SliderElt;
  var ambientSlider: ui.comp.SliderElt;
  var sfxSlider: ui.comp.SliderElt;
  var voiceSlider: ui.comp.SliderElt;
  var quadrantFilter: h2d.TextInput;
  var savesContent: h2d.Flow;
  var demoHud: h2d.Flow;
  var fxlogo: h2d.Flow;
  static var showShiroLogo_FIRST: Bool;
  static var init_UI_SCALING: hl.types.ArrayObj;
  static var REGIONS: hl.types.ArrayObj;
  static var ref: domkit.CompMainMenu;

  static function getMonitors(): hl.types.ArrayObj {
    var monitors = getMonitors();
    while (monitors.length > 0) {
      if (monitors.length <= 0) {
        var m = null;
      }
      m = monitors.array[0];
      0++;
      // split@7
      if (m.name.split("\\.\").length <= m.name.split("\\.\").length - 1) {
      }
      m.name = m.name.split("\\.\").array[m.name.split("\\.\").length - 1];
    }
    // alloc_array@333
    // <none>@334
    while (monitors.length > 0) {
      if (monitors.length <= 0) {
        m = null;
      }
      m = monitors.array[0];
      0++;
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  static function __constructor__(app: ui.win.menu.MainMenu, _: hxd.App) {
    this.connecting = false;
    this.allowOffline = false;
    this.selectedFPS = -1;
    this.selectedResolution = -1;
    this.current = [unknown enum variant];
    if (app == null) {
      if ($Game._inst != null) {
        app = $Game._inst;
      }
    }
    if (app == null) {
      // thrown@23
      throw thrown("assert")
    }
    if (app == $Game._inst) {
    }
    // set_status@17642
    this.app = app;
    this.prevWindow = ui.win.menu.$MenuWindow.LATEST_WINDOW;
    // __constructor__@15824
    __constructor__(this);
  }

  static function toLogVal(v: Float): Float {
    // math_log@624
    // math_log@624
    return math_log(v) / math_log(10) + 1;
  }

  static function fromLogVal(v: Float): Float {
    // math_pow@620
    return math_pow(10, v - 1);
  }

  function get_cnx(): lib.Connect {
    return $Main.CNX;
  }

  function onRemove() {
    // onRemove@10245
    this.onRemove();
    if (ui.win.menu.$MenuWindow.LATEST_WINDOW == ui.win.menu.$MainMenu) {
      ui.win.menu.$MenuWindow.LATEST_WINDOW = this.prevWindow;
    }
  }

  function set_status(_: other): other {
    if (s == this.status) {
      return s;
    }
    if (this.status == [unknown enum variant]) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Reseting status after disposed");
      if (null != null) {
      }
      if (null != null) {
      }
      // toString@14286
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 102;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace(toString(callStack()));
      shiro.online.$Log.maxErrorCount = 10;
      if (null == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), "Reseting status after disposed", false, new dynobj@10325(), null, null);
      return this.status;
    }
    this.status = s;
    return s;
  }

  function getFriendsTip(_: hl.types.ArrayObj): ui.comp.FmtText {
    // get@532
    var text = $Data.icon.byId.get("QuadrantHasFriend").desc;
    // alloc_array@333
    // <none>@334
    var list = <none>(alloc_array([missing expr], 0));
    if (text != null) {
      // push@64
    }
    while (qf.length > 0) {
      if (qf.length <= 0) {
        var f = null;
      }
      f = qf.array[0];
      0++;
      // htmlEscape@16268
      // push@64
    }
    // join@61
    // text@13708
    return ui.$BaseUI.current.text(list.join("<br/>"), null);
  }

  function dispose() {
    this.app.sevents();
    // set_status@17642
  }

  function searchQuadrant() {
    // trim@15799
    this.quadrantSearch = trim(this.quadrantFilter.text);
    if (this.quadrantSearch == "") {
      this.quadrantSearch = null;
    }
    // rebuild@10243
    this.rebuild();
  }

  function getQuadrants(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    while (this.quadrants.realms.length > 0) {
      if (this.quadrants.realms.length <= 0) {
        var q = null;
      }
      q = this.quadrants.realms.array[0];
      0++;
      if (this.quadrantSearch != null) {
        // toLowerCase@1
        // toLowerCase@1
        // indexOf@5
      }
      if (0 <= q.id.toLowerCase().indexOf(this.quadrantSearch.toLowerCase(), null)) {
        // push@64
      }
    }
    var ql = <none>(alloc_array([missing expr], 0));
    var maxQuadrants = if (5 > 2 + this.friendsQuadrants) {
      5;
    } else {
      2 + this.friendsQuadrants;
    };
    if (ql.length > maxQuadrants) {
      if (this.quadrantSearch != null) {
      }
      if (3 > this.quadrantSearch.length) {
        // slice@67
        ql = ql.slice(0, maxQuadrants);
      }
    }
    return ql;
  }

  function getUserInfo(_: other): h2d.Flow {
    if (inf != null) {
    }
    if (null == null) {
      return null;
    }
    var tmp = null;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "user-info"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "region"});
    // field@15987
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "realm"});
    // toName@11722
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "system"});
    // set_text@8414
    return tmp.obj;
  }

  function init() {
    // init@15827
    reg1.init();
    if (this.current == [unknown enum variant]) {
      if ($Main.PREFS.region == null) {
        if (this.status != [unknown enum variant]) {
          this.current = [unknown enum variant];
        }
      }
    }
    if (this.current == [unknown enum variant]) {
      if (this.sPrefs == null) {
        // obj_copy@16411
        this.sPrefs = obj_copy(getScreenPrefs());
      }
      // initDisplay@17656
      reg1.initDisplay(null);
    } else {
      this.sPrefs = null;
    }
    if (this.current == [unknown enum variant]) {
      if (this.qPrefs == null) {
        // obj_copy@16411
        this.qPrefs = obj_copy(getQualityPrefs());
      }
    } else {
      this.qPrefs = null;
    }
    if (this.status == [unknown enum variant]) {
      // syncStatus@17653
      reg1.syncStatus();
      if (this.status != [unknown enum variant]) {
        // set_status@17642
      }
    }
    if (this.status == [unknown enum variant]) {
      if (this.current == [unknown enum variant]) {
        // set_status@17642
        if ($Main.PREFS.demo) {
          if (!this.allowOffline) {
            // exists@407
            if (exists("latest.db")) {
              this.allowOffline = true;
            }
          }
          if (!this.allowOffline) {
            // closure : <none>@24499
            // delay@2867
          }
        }
        // loadInfo@17650
        reg1.loadInfo();
      }
    }
    if (this.qPrefs != null) {
    }
    if (null != null) {
    }
    var isQualityCustom = if (null == 3) {
      true;
    } else {
      false;
    };
    var isDlssAvailable = true;
    var isDlssSupported = h3d.$Engine.CURRENT.driver.<field59>(null);
    var inGame = if (this.status == [unknown enum variant]) {
      true;
    } else {
      false;
    };
    var versionText = getVersionText();
    if (inGame) {
      // get_game@8357
      // __add__@21
      // __add__@21
      // get_game@8357
      // __add__@21
      // __add__@21
      versionText = versionText + " " + reg1.get_game().params.realmId + "@" + reg1.get_game().params.sid;
    }
    if ($Main.PREFS.region != null) {
      // __add__@21
      // __add__@21
      versionText = versionText + "-" + $Main.PREFS.region;
    }
    if (this.userInfo != null) {
    }
    var startInf = if (this.userInfo.length > 1) {
      null;
    } else {
      if (this.userInfo.length <= 0) {
        null;
      } else {
        this.userInfo.array[0];
      };
    };
    // alloc_array@333
    // <none>@334
    while (ui.win.menu.$MainMenu.init_UI_SCALING.length > 0) {
      if (ui.win.menu.$MainMenu.init_UI_SCALING.length <= 0) {
        var u = null;
      }
      u = ui.win.menu.$MainMenu.init_UI_SCALING.array[0];
      0++;
      // substr@8
      // parseFloat@390
      var s = parseFloat(u.substr(1, null));
      // isValidScaleUI@13711
      if (ui.$BaseUI.current.isValidScaleUI(s)) {
        // push@64
      }
    }
    this.uiScales = <none>(alloc_array([missing expr], 0));
    var offline = $Main.CNX.takeover();
    // getSaves@17649
    var saveFiles = reg1.getSaves();
    if (this.current == [unknown enum variant]) {
      if (saveFiles.length == 0) {
        // closure : <none>@24500
        // delay@2867
      }
    }
    this.shipSensSlider = null;
    this.personaSensSlider = null;
    this.fovSlider = null;
    this.restartWarning = null;
    this.globalSlider = null;
    this.musicSlider = null;
    this.ambientSlider = null;
    this.sfxSlider = null;
    this.voiceSlider = null;
    this.quadrantFilter = null;
    this.savesContent = null;
    this.demoHud = null;
    this.fxlogo = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("main-menu", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("main-menu", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "logo"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    if (this.current == [unknown enum variant]) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "menu"});
      if (this.status == [unknown enum variant]) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "StartMenuConnecting";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      }
      if (this.status == [unknown enum variant]) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "StartMenuShutdown";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        if (this.quadrants.shutdownEnd != null) {
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = this.quadrants.shutdownEnd * 1000;
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("timer", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
          // set_isRealTime@19985
          tmp.obj.autoRebuild = true;
        }
      }
      if (this.status == [unknown enum variant]) {
        if (startInf != null) {
          if (!offline) {
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = "StartMenuConnect";
            // <none>@334
            // alloc@626
            // createNew@3842
            tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
            // closure capture
            <construct0>().0 = startInf;
            // closure capture
            <construct0>().1 = reg1;
            // closure : <none>@24501
            tmp.obj.onClick = (_: other) -> {
              // onConnect@17670
              reg0.1.onConnect(reg0.0);
            };
            // closure capture
            <construct0>().0 = startInf;
            // closure capture
            <construct0>().1 = reg1;
            // closure : <none>@24509
            // set_getTip@24503
          }
        }
      }
      if (this.status == [unknown enum variant]) {
        if (!offline) {
        }
        if (saveFiles.length > 0) {
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = "PlayOffline";
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
          // closure capture
          <construct0>().0 = [unknown enum variant];
          // closure capture
          <construct0>().1 = reg1;
          // closure : <none>@24510
          tmp.obj.onClick = (_: other) -> {
            // goto@17654
            reg0.1.goto(reg0.0);
          };
        }
      }
      if (offline) {
        if (this.status == [unknown enum variant]) {
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = "StartMenuConnect";
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
          // closure capture
          <construct0>().0 = [unknown enum variant];
          // closure capture
          <construct0>().1 = reg1;
          // closure : <none>@24511
          tmp.obj.onClick = (_: other) -> {
            // goto@17654
            reg0.1.goto(reg0.0);
          };
        }
      }
      if (this.status == [unknown enum variant]) {
        if (startInf == null) {
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = "StartMenuConnect";
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
          // closure capture
          <construct0>().0 = [unknown enum variant];
          // closure capture
          <construct0>().1 = reg1;
          // closure : <none>@24512
          tmp.obj.onClick = (_: other) -> {
            // goto@17654
            reg0.1.goto(reg0.0);
          };
        }
      }
      if (this.status == [unknown enum variant]) {
      }
      if (this.quadrants.realms.length <= 0) {
      }
      if (this.status != [unknown enum variant]) {
        if (get_hasAdmin()) {
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = "StartMenuBegin";
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
          if (this.status != [unknown enum variant]) {
          }
          // appendClasses@3805
          tmp.appendClasses(null, {admin: false});
          // closure : chooseQuadrants@17669
          tmp.obj.onClick = reg1.chooseQuadrants;
        }
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "StartMenuOptions";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = [unknown enum variant];
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@24513
      tmp.obj.onClick = (_: other) -> {
        // goto@17654
        reg0.1.goto(reg0.0);
      };
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "StartMenuFeedback";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure : openFeedback@17675
      tmp.obj.onClick = reg1.openFeedback;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "StartMenuChangelog";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = null;
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@24514
      tmp.obj.onClick = (_: other) -> {
        // showChangeLog@17680
        reg0.1.showChangeLog(reg0.0);
      };
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "StartMenuCredits";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure : openCredits@17679
      tmp.obj.onClick = reg1.openCredits;
      if (inGame) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "StartMenuRespawn";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // closure : onRespawn@17676
        tmp.obj.onClick = reg1.onRespawn;
      }
      // alloc_array@333
      if (inGame) {
      }
      alloc_array([missing expr], 1)[0] = "StartMenuExit";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure : exit@17668
      tmp.obj.onClick = reg1.exit;
    }
    if (this.current == [unknown enum variant]) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "menu"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "StartMenuOptRegion";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = [unknown enum variant];
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@24515
      tmp.obj.onClick = (_: other) -> {
        // goto@17654
        reg0.1.goto(reg0.0);
      };
      if (this.status != [unknown enum variant]) {
      }
      // set_enable@24505
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "StartMenuOptLang";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = [unknown enum variant];
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@24516
      tmp.obj.onClick = (_: other) -> {
        // goto@17654
        reg0.1.goto(reg0.0);
      };
      if (this.status == [unknown enum variant]) {
      }
      if (!get_isAdmin()) {
      }
      // set_enable@24505
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "StartMenuOptGameplay";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = [unknown enum variant];
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@24517
      tmp.obj.onClick = (_: other) -> {
        // goto@17654
        reg0.1.goto(reg0.0);
      };
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "StartMenuOptKeyboard";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = [unknown enum variant];
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@24518
      tmp.obj.onClick = (_: other) -> {
        // goto@17654
        reg0.1.goto(reg0.0);
      };
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "StartMenuOptScreen";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = [unknown enum variant];
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@24519
      tmp.obj.onClick = (_: other) -> {
        // goto@17654
        reg0.1.goto(reg0.0);
      };
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "StartMenuOptQuality";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = [unknown enum variant];
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@24520
      tmp.obj.onClick = (_: other) -> {
        // goto@17654
        reg0.1.goto(reg0.0);
      };
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "StartMenuOptSound";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = [unknown enum variant];
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@24521
      tmp.obj.onClick = (_: other) -> {
        // goto@17654
        reg0.1.goto(reg0.0);
      };
      if (this.userInfo != null) {
      } else {
        // alloc_array@333
        // <none>@334
      }
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          var inf = null;
        }
        inf = <none>(alloc_array([missing expr], 0)).array[0];
        0++;
        if (!inGame) {
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = "StartMenuResetAccount";
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
          // closure capture
          <construct0>().0 = this;
          // closure capture
          <construct0>().1 = inf;
          // closure : <none>@24522
          tmp.obj.onClick = (_: other) -> {
            // resetAccount@17678
            reg0.0.resetAccount(reg0.1);
          };
          if (this.userInfo.length > 1) {
          }
          // set_tipText@24502
        }
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "Back";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = [unknown enum variant];
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@24523
      tmp.obj.onClick = (_: other) -> {
        // goto@17654
        reg0.1.goto(reg0.0);
      };
    }
    if (this.current == [unknown enum variant]) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "menu"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = $Texts.options_mouse_sensitivity_ship;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("slider-elt", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "shipSensSlider"});
      this.shipSensSlider = tmp.obj;
      // set_minValue@15624
      // set_maxValue@15626
      // toLogVal@16573
      // set_value@15621
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = $Texts.options_mouse_sensitivity_persona;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("slider-elt", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "personaSensSlider"});
      this.personaSensSlider = tmp.obj;
      // set_minValue@15624
      // set_maxValue@15626
      // toLogVal@16573
      // set_value@15621
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "OptionsGameplayShipInvertY";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-option", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      if ($Main.PREFS.invertYShip) {
      }
      // set_value@24524
      // closure : <none>@24530
      tmp.obj.onChange = (v: Int) -> {
        if (v == 1) {
        }
        $Main.PREFS.invertYShip = false;
        savePrefs();
      };
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "OptionsGameplayPersonaInvertY";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-option", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      if ($Main.PREFS.invertYPersona) {
      }
      // set_value@24524
      // closure : <none>@24531
      tmp.obj.onChange = (v: Int) -> {
        if (v == 1) {
        }
        $Main.PREFS.invertYPersona = false;
        savePrefs();
      };
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "OptionsGameplayCameraShakes";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-option", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      if ($Main.PREFS.camShakes) {
      }
      // set_value@24524
      // closure : <none>@24532
      tmp.obj.onChange = (v: Int) -> {
        if (v == 1) {
        }
        $Main.PREFS.camShakes = false;
        savePrefs();
      };
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "OptionsGameplayPersonaCamBob";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-option", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      if ($Main.PREFS.personaCameraBob) {
      }
      // set_value@24524
      // closure : <none>@24533
      tmp.obj.onChange = (v: Int) -> {
        if (v == 1) {
        }
        $Main.PREFS.personaCameraBob = false;
        savePrefs();
      };
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "OptionsGameplayPersonaDefaultRun";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-option", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      if ($Main.PREFS.personaDefaultRun) {
      }
      // set_value@24524
      // closure : <none>@24534
      tmp.obj.onChange = (v: Int) -> {
        if (v == 1) {
        }
        $Main.PREFS.personaDefaultRun = false;
        savePrefs();
      };
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "Back";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = [unknown enum variant];
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@24535
      tmp.obj.onClick = (_: other) -> {
        // goto@17654
        reg0.1.goto(reg0.0);
      };
    }
    if (this.current == [unknown enum variant]) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "menu keyboard-settings-cont"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "Back";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = [unknown enum variant];
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@24536
      tmp.obj.onClick = (_: other) -> {
        // goto@17654
        reg0.1.goto(reg0.0);
      };
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("keybind-list-view", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    }
    if (this.current == [unknown enum variant]) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "menu"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "OptionsScreenDisplayMode";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-option", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // set_value@24524
      // closure : <none>@24537
      tmp.obj.onChange = this.<none>;
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = "OptionsScreenMonitor";
      alloc_array([missing expr], 2)[1] = getMonitors();
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-option", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
      if (this.sPrefs.displayMode != 0) {
      }
      // set_enable@24526
      if (0 > this.sPrefs.monitorIndex) {
      }
      // set_value@24524
      // closure : onMonitorIndexChanged@17658
      tmp.obj.onChange = reg1.onMonitorIndexChanged;
      // alloc_array@333
      // <none>@334
      while (this.resolutions.length > 0) {
        if (this.resolutions.length <= 0) {
          var r = null;
        }
        r = this.resolutions.array[0];
        0++;
        // itos@24
        // __alloc__@16
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // push@64
      }
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = "OptionsScreenResolution";
      alloc_array([missing expr], 2)[1] = <none>(alloc_array([missing expr], 0));
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-option", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
      if (this.sPrefs.displayMode != 1) {
      }
      // set_enable@24526
      // set_value@24524
      // closure : onResolutionChanged@17659
      tmp.obj.onChange = reg1.onResolutionChanged;
      // alloc_array@333
      // <none>@334
      while (this.framerates.length > 0) {
        if (this.framerates.length <= 0) {
          var f = 0;
        }
        f = this.framerates.bytes[0 << 2];
        0++;
        // itos@24
        // __alloc__@16
        // __add__@21
        // push@64
      }
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = "OptionsScreenFramerate";
      alloc_array([missing expr], 2)[1] = <none>(alloc_array([missing expr], 0));
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-option", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
      // set_value@24524
      // closure : onFramerateChanged@17660
      tmp.obj.onChange = reg1.onFramerateChanged;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "OptionsScreenVSync";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-option", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      if (this.sPrefs.vsync) {
      }
      // set_value@24524
      // closure : <none>@24538
      tmp.obj.onChange = this.<none>;
      // alloc_array@333
      // <none>@334
      while (this.uiScales.length > 0) {
        if (this.uiScales.length <= 0) {
          s = null;
        }
        s = this.uiScales.array[0];
        0++;
        // push@64
      }
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = "OptionsScreenUIScaling";
      alloc_array([missing expr], 2)[1] = <none>(alloc_array([missing expr], 0));
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-option", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
      if ($Main.PREFS.scaleUI != null) {
      }
      // findUIScalingOptionIndex@17661
      // set_value@24524
      // closure : onUIScalingChanged@17662
      tmp.obj.onChange = reg1.onUIScalingChanged;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = $Texts.options_fov;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("slider-elt", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "fovSlider"});
      this.fovSlider = tmp.obj;
      // set_minValue@15624
      // set_maxValue@15626
      if ($Main.PREFS.fov != null) {
      }
      // set_value@15621
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "OptionsReset";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure : resetScreenPrefs@17664
      tmp.obj.onClick = reg1.resetScreenPrefs;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "OptionsApply";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure : applyScreenPrefs@17663
      tmp.obj.onClick = reg1.applyScreenPrefs;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "Cancel";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = [unknown enum variant];
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@24539
      tmp.obj.onClick = (_: other) -> {
        // goto@17654
        reg0.1.goto(reg0.0);
      };
    }
    if (this.current == [unknown enum variant]) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "menu"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "OptionsQualityMode";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-option", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // set_value@24524
      // closure : onQualityModeChanged@17665
      tmp.obj.onChange = reg1.onQualityModeChanged;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "OptionsQualityShadow";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-option", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // set_enable@24526
      // set_value@24524
      // closure : <none>@24540
      tmp.obj.onChange = this.<none>;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "OptionsQualityClouds";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-option", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // set_enable@24526
      // set_value@24524
      // closure : <none>@24541
      tmp.obj.onChange = this.<none>;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "OptionsQualityOcclusion";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-option", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // set_enable@24526
      // set_value@24524
      // closure : <none>@24542
      tmp.obj.onChange = this.<none>;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "OptionsQualityEnvironment";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-option", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // set_enable@24526
      // set_value@24524
      // closure : <none>@24543
      tmp.obj.onChange = this.<none>;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "OptionsQualityTexture";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-option", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // set_enable@24526
      // set_value@24524
      // closure : <none>@24544
      tmp.obj.onChange = this.<none>;
      if (isDlssAvailable) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "OptionsQualityDlss";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("menu-option", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // set_enable@24526
        // set_value@24524
        // closure : <none>@24545
        tmp.obj.onChange = this.<none>;
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "OptionsReset";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure : resetQualityPrefs@17667
      tmp.obj.onClick = reg1.resetQualityPrefs;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "OptionsApply";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure : applyQualityPrefs@17666
      tmp.obj.onClick = reg1.applyQualityPrefs;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "Cancel";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = [unknown enum variant];
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@24546
      tmp.obj.onClick = (_: other) -> {
        // goto@17654
        reg0.1.goto(reg0.0);
      };
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "restart-warning"});
      this.restartWarning = tmp.obj;
      var __attrib = gfx.$GraphicsControl.needRestart;
      // set_visible@18257
      set_visible(tmp.obj, __attrib);
      // initStyle@3802
      tmp.initStyle("visible", __attrib);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "menu-label warning"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
    }
    if (this.current == [unknown enum variant]) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "menu"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = $Texts.options_volume.global;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("slider-elt", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "globalSlider"});
      this.globalSlider = tmp.obj;
      tmp.obj.intValues = true;
      // set_maxValue@15626
      // set_value@15621
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = $Texts.options_volume.music;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("slider-elt", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "musicSlider"});
      this.musicSlider = tmp.obj;
      tmp.obj.intValues = true;
      // set_maxValue@15626
      // set_value@15621
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = $Texts.options_volume.ambient;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("slider-elt", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "ambientSlider"});
      this.ambientSlider = tmp.obj;
      tmp.obj.intValues = true;
      // set_maxValue@15626
      // set_value@15621
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = $Texts.options_volume.sfx;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("slider-elt", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "sfxSlider"});
      this.sfxSlider = tmp.obj;
      tmp.obj.intValues = true;
      // set_maxValue@15626
      // set_value@15621
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = $Texts.options_volume.voice;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("slider-elt", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "voiceSlider"});
      this.voiceSlider = tmp.obj;
      tmp.obj.intValues = true;
      // set_maxValue@15626
      // set_value@15621
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "Back";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = [unknown enum variant];
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@24547
      tmp.obj.onClick = (_: other) -> {
        // goto@17654
        reg0.1.goto(reg0.0);
      };
    }
    if (this.current == [unknown enum variant]) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "menu quadrants"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "desc"});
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
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "filter"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("input", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "quadrantFilter"});
      this.quadrantFilter = tmp.obj;
      if (this.quadrantSearch != null) {
      }
      // set_text@12331
      // closure : searchQuadrant@17645
      tmp.obj.onSubmit = reg1.searchQuadrant;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "Search";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure : searchQuadrant@17645
      tmp.obj.onClick = reg1.searchQuadrant;
      // getQuadrants@17646
      while (reg1.getQuadrants().length > 0) {
        if (reg1.getQuadrants().length <= 0) {
          var q = null;
        }
        q = reg1.getQuadrants().array[0];
        0++;
        if (this.friends != null) {
          // get@532
        }
        if (null != null) {
          var qf = null;
        }
        // alloc_array@333
        // <none>@334
        qf = <none>(alloc_array([missing expr], 0));
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = null;
        alloc_array([missing expr], 2)[1] = q.id;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
        // closure capture
        <construct0>().0 = q.id;
        // closure capture
        <construct0>().1 = reg1;
        // closure : <none>@24548
        tmp.obj.onClick = (_: other) -> {
          // selectQuadrant@17671
          reg0.1.selectQuadrant(reg0.0);
        };
        if (q.load != "black") {
        }
        // set_enable@24505
        if (q.load == "green") {
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = "QuadrantLoad0";
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        }
        if (q.load == "yellow") {
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = "QuadrantLoad1";
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        }
        if (q.load == "red") {
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = "QuadrantLoad2";
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        }
        if (q.load == "black") {
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = "QuadrantOverload";
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        }
        if (qf.length > 0) {
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = "QuadrantHasFriend";
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
          // closure capture
          <construct0>().0 = qf;
          // closure capture
          <construct0>().1 = reg1;
          // closure : <none>@24549
          tmp.obj.getTipContent = (_: other) -> {
            // getFriendsTip@17643
            return reg0.1.getFriendsTip(reg0.0);
          };
        }
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "Back";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = [unknown enum variant];
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@24550
      tmp.obj.onClick = (_: other) -> {
        // goto@17654
        reg0.1.goto(reg0.0);
      };
    }
    if (this.current == [unknown enum variant]) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "menu save";
      new dynobj@10325()["id"] = "savesContent";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.savesContent = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "desc"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      while (saveFiles.length > 0) {
        if (saveFiles.length <= 0) {
          s = null;
        }
        s = saveFiles.array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = null;
        if (s != null) {
        }
        alloc_array([missing expr], 2)[1] = $Texts.menu_default_save;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = reg105;
        // closure : <none>@24551
        tmp.obj.onClick = (_: other) -> {
          // selectSave@17673
          reg0.0.selectSave(reg0.1, null);
        };
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "Back";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = [unknown enum variant];
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@24552
      tmp.obj.onClick = (_: other) -> {
        // goto@17654
        reg0.1.goto(reg0.0);
      };
    }
    if (this.current == [unknown enum variant]) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "menu playquadrants"});
      while (this.userInfo.length > 0) {
        if (this.userInfo.length <= 0) {
          inf = null;
        }
        inf = this.userInfo.array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = null;
        alloc_array([missing expr], 2)[1] = inf.realm;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
        // closure capture
        <construct0>().0 = inf;
        // closure capture
        <construct0>().1 = reg1;
        // closure : <none>@24553
        tmp.obj.onClick = (_: other) -> {
          // onConnect@17670
          reg0.1.onConnect(reg0.0);
        };
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "StartMenuResetAccount";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = inf;
        // closure : <none>@24554
        tmp.obj.onClick = (_: other) -> {
          // resetAccount@17678
          reg0.0.resetAccount(reg0.1);
        };
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "Back";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = [unknown enum variant];
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@24555
      tmp.obj.onClick = (_: other) -> {
        // goto@17654
        reg0.1.goto(reg0.0);
      };
    }
    if (this.current == [unknown enum variant]) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "menu region"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "StartMenuCustomServer";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // set_enable@24505
      while (ui.win.menu.$MainMenu.REGIONS.length > 0) {
        if (ui.win.menu.$MainMenu.REGIONS.length <= 0) {
          r = null;
        }
        r = ui.win.menu.$MainMenu.REGIONS.array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = null;
        // field@15987
        alloc_array([missing expr], 2)[1] = field($Texts.regions, r.zone);
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
        // set_enable@24505
        if (r.available) {
        }
        // set_tipText@24502
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = r;
        // closure : <none>@24556
        tmp.obj.onClick = (_: other) -> {
          // selectRegion@17672
          reg0.0.selectRegion(reg0.1.zone, null);
        };
      }
      if ($Main.PREFS.region != null) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "Back";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // closure capture
        <construct0>().0 = [unknown enum variant];
        // closure capture
        <construct0>().1 = reg1;
        // closure : <none>@24557
        tmp.obj.onClick = (_: other) -> {
          // goto@17654
          reg0.1.goto(reg0.0);
        };
      }
    }
    if (this.current == [unknown enum variant]) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "menu lang"});
      while (getLangs().length > 0) {
        if (getLangs().length <= 0) {
          var l = null;
        }
        l = getLangs().array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = null;
        alloc_array([missing expr], 2)[1] = l.name;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
        // closure capture
        <construct0>().0 = l.code;
        // closure capture
        <construct0>().1 = reg1;
        // closure : <none>@24558
        tmp.obj.onClick = (_: other) -> {
          // selectLang@17674
          reg0.1.selectLang(reg0.0);
        };
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "Back";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("menu-button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure capture
      <construct0>().0 = [unknown enum variant];
      // closure capture
      <construct0>().1 = reg1;
      // closure : <none>@24559
      tmp.obj.onClick = (_: other) -> {
        // goto@17654
        reg0.1.goto(reg0.0);
      };
    }
    if ($Main.PREFS.demo) {
      if (this.current == [unknown enum variant]) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        new dynobj@10325()["class"] = "demoHud";
        new dynobj@10325()["id"] = "demoHud";
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
        this.demoHud = tmp.obj;
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh1"});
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
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "content"});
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
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "actions"});
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "DemoWishlist";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // closure : wishlist@22365
        tmp.obj.onClick = () -> {
          // openOverlay@16189
          openOverlay("https://store.steampowered.com/app/3276050/SpaceCraft/");
        };
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "DemoPlay";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // closure : <none>@24560
        tmp.obj.onClick = this.<none>;
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "bottom"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "copy"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "community"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "version"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "fxlogo";
    new dynobj@10325()["id"] = "fxlogo";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.fxlogo = tmp.obj;
    if (inGame) {
      // addClass@3794
      this.dom.addClass("game-menu");
    } else {
      // addClass@3794
      this.dom.addClass("start-menu");
    }
    if (this.current == [unknown enum variant]) {
      // closure : <none>@24561
      this.shipSensSlider.onChange = this.<none>;
      // closure : <none>@24562
      this.personaSensSlider.onChange = this.<none>;
    }
    if (this.current == [unknown enum variant]) {
      // closure : <none>@24563
      this.globalSlider.onChange = this.<none>;
      // closure : <none>@24564
      this.musicSlider.onChange = this.<none>;
      // closure : <none>@24565
      this.ambientSlider.onChange = this.<none>;
      // closure : <none>@24566
      this.sfxSlider.onChange = this.<none>;
      // closure : <none>@24567
      this.voiceSlider.onChange = this.<none>;
    }
    if ($Main.PREFS.demo) {
      // addClass@3794
      this.dom.addClass("demo");
    }
    // closure : <none>@24568
    // showShiroLogo@17652
    reg1.showShiroLogo(() -> {
    });
  }

  function getSaves(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var saves = <none>(alloc_array([missing expr], 0));
    try {
      // listDirectory@16314
    }
    // alloc_array@333
    // <none>@334
    while (<none>(alloc_array([missing expr], 0)).length > 0) {
      if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        var s = null;
      }
      s = <none>(alloc_array([missing expr], 0)).array[0];
      0++;
      // endsWith@16270
      if (endsWith(s, ".db")) {
        // substr@8
        // push@64
      }
    }
    // remove@74
    if (saves.remove("latest")) {
      // unshift@71
      saves.unshift(null);
    }
    return saves;
  }

  function loadInfo() {
    // closure : <none>@24569
    var error = this.<none>;
    // closure : <none>@24572
    var done = this.<none>;
    // closure capture
    <construct0>().0 = error;
    // closure capture
    <construct0>().1 = this;
    // closure capture
    <construct0>().2 = done;
    // closure : <none>@24573
    $Main.CNX.knownServers((ql: other, _: other) -> {
      if (ql.1.status == [unknown enum variant]) {
        return;
      }
      if (reg1 == null) {
        ql.0();
        return;
      }
      ql.1.quadrants = reg1;
      // closure : <none>@24574
      $Main.CNX.localServerID((inf: other, _: hl.types.ArrayObj) -> {
        if (inf.1.status == [unknown enum variant]) {
          return;
        }
        if (reg1 == null) {
          inf.0();
          return;
        }
        if (reg1.length > 1) {
          if (!get_hasAdmin()) {
            // alloc_array@333
            // <none>@334
            while (reg1.length > 0) {
              if (reg1.length <= 0) {
                var i = null;
              }
              i = reg1.array[0];
              0++;
              // push@64
            }
            // __add__@21
            new dynobj@10325()["fileName"] = "src/lib/Error.hx";
            new dynobj@10325()["lineNumber"] = 101;
            new dynobj@10325()["className"] = "lib.Error";
            new dynobj@10325()["methodName"] = "logError";
            trace("[ERROR] " + "Multiple realms");
            if (null != null) {
            }
            if (null != null) {
            }
            // toString@14286
            new dynobj@10325()["fileName"] = "src/lib/Error.hx";
            new dynobj@10325()["lineNumber"] = 102;
            new dynobj@10325()["className"] = "lib.Error";
            new dynobj@10325()["methodName"] = "logError";
            trace(toString(callStack()));
            shiro.online.$Log.maxErrorCount = 10;
            if (reg6 == null) {
            }
            // fillExtra@14389
            fillExtra(new dynobj@10325());
            // aggregate@14390
            aggregate("stats.errors.sum", 1);
            // logError@14303
            logError("spacecraft", getVersion(), "Multiple realms", false, new dynobj@10325(), null, null);
          }
        }
        inf.1.userInfo = reg1;
        if (reg1.length > 0) {
          if (!get_hasAdmin()) {
            inf.2();
            return;
          }
        }
        // closure : <none>@24575
        $Main.CNX.announceReady((fl: other, _: hl.types.ArrayObj) -> {
          if (reg1 != null) {
            fl.1.friends = new haxe.ds.StringMap@137();
            while (reg1.length > 0) {
              if (reg1.length <= 0) {
                var f = null;
              }
              f = reg1.array[0];
              0++;
              // get@532
              var q = fl.1.friends.get(f.quadrant);
              if (q == null) {
                // alloc_array@333
                // <none>@334
                q = <none>(alloc_array([missing expr], 0));
                // set@533
                fl.1.friends.set(f.quadrant, q);
              }
              // push@64
            }
            // reorderQuadrants@17651
            fl.1.reorderQuadrants();
          }
          fl.2();
        });
      }, null);
    });
  }

  function reorderQuadrants() {
    this.friendsQuadrants = 0;
    if (this.friends == null) {
    } else {
      if (this.friends. == null) {
        this.friends. = this.friends;
      }
    }
    while (reg5.keys().hasNext()) {
      var fl = this.friends.get(reg5.keys().next());
      var q = reg5.keys().next();
      var qinf = null;
      while (this.quadrants.realms.length > 0) {
        if (this.quadrants.realms.length <= 0) {
        }
        0++;
        if (this.quadrants.realms.array[0].id == q) {
          qinf = this.quadrants.realms.array[0];
          break;
        }
      }
      if (qinf != null) {
        // remove@74
        // unshift@71
        this.quadrants.realms.unshift(qinf);
        this.friendsQuadrants++;
        this.friendsQuadrants = this.friendsQuadrants;
      }
    }
  }

  function showShiroLogo(_: Function) {
    if (this.fxlogo != null) {
    }
    if (!ui.win.menu.$MainMenu.showShiroLogo_FIRST) {
      onEnd();
      return;
    }
    ui.win.menu.$MainMenu.showShiroLogo_FIRST = false;
    if (this.status == [unknown enum variant]) {
      return;
    }
    var int = new h2d.Interactive@1075(5000, 5000, this, null);
    var fx = [missing expr];
    // closure capture
    <construct0>().0 = onEnd;
    // closure capture
    <construct0>().1 = int;
    // closure capture
    <construct0>().2 = fx;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@24576
  }

  function syncStatus() {
    if (!get_hasAdmin()) {
      if (this.quadrants.shutdownEnd != null) {
        if (this.quadrants.shutdownEnd != null) {
          // getTime@418
          if (this.quadrants.shutdownStart != null) {
          }
          if (this.quadrants.shutdownStart != null) {
            // getTime@418
            // set_status@17642
            return;
          }
        }
      }
      if (this.quadrants.shutdownStart != null) {
        if (this.quadrants.shutdownStart != null) {
          // getTime@418
          if (this.quadrants.shutdownEnd != null) {
          }
          if (this.quadrants.shutdownEnd != null) {
            // getTime@418
            // set_status@17642
            return;
          }
        }
      }
    }
    if (this.userInfo != null) {
    }
    if (this.userInfo.length == 0) {
    }
    // set_status@17642
  }

  function goto(_: other) {
    this.current = g;
    // rebuild@10243
    this.rebuild();
  }

  function getDisplaySettings(): hl.types.ArrayObj {
    var window = getInstance();
    if (getMonitors().length <= this.sPrefs.monitorIndex) {
      this.sPrefs.monitorIndex = 0;
    }
    if (0 > this.sPrefs.monitorIndex) {
      // get_currentMonitorIndex@2993
    }
    // getDisplaySettings@2990
    return window.getDisplaySettings(this.sPrefs.monitorIndex);
  }

  function initDisplay(_: other) {
    fallback = if (fallback == null) {
      false;
    } else {
      fallback;
    };
    var window = getInstance();
    // getDisplaySettings@17655
    var displaySettings = this.getDisplaySettings();
    // alloc_array@333
    // <none>@334
    this.resolutions = <none>(alloc_array([missing expr], 0));
    // get_width@2973
    var curW = window.get_width();
    // get_height@2974
    var curH = window.get_height();
    while (displaySettings.length > 0) {
      if (displaySettings.length <= 0) {
        var d = null;
      }
      d = displaySettings.array[0];
      0++;
      var add = true;
      while (this.resolutions.length > 0) {
        if (this.resolutions.length <= 0) {
          var r = null;
        }
        r = this.resolutions.array[0];
        0++;
        if (r.width == d.width) {
          if (r.height == d.height) {
            add = false;
            break;
          }
        }
      }
      if (add) {
        // push@64
        if (this.selectedResolution == -1) {
          if (d.width == curW) {
            if (d.height == curH) {
              this.selectedResolution = this.resolutions.length - 1;
            }
          }
        }
      }
    }
    if (this.resolutions.length == 0) {
      this.sPrefs.monitorIndex = 0;
      if (!fallback) {
        // initDisplay@17656
        this.initDisplay(true);
      } else {
        // string@388
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "No resolution found for " + string(getMonitors()) + "@" + this.sPrefs.monitorIndex);
        if (null != null) {
        }
        if (null != null) {
        }
        // toString@14286
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 102;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace(toString(callStack()));
        shiro.online.$Log.maxErrorCount = 10;
        if (null == null) {
        }
        // fillExtra@14389
        fillExtra(new dynobj@10325());
        // aggregate@14390
        aggregate("stats.errors.sum", 1);
        // logError@14303
        logError("spacecraft", getVersion(), "No resolution found for " + string(getMonitors()) + "@" + this.sPrefs.monitorIndex, false, new dynobj@10325(), null, null);
      }
    }
    // refreshFramerates@17657
    this.refreshFramerates();
  }

  function refreshFramerates() {
    // alloc_bytes@14396
    // allocI32@53
    this.framerates = allocI32(alloc_bytes(0), 0);
    if (0 <= this.selectedResolution) {
    }
    var r = if (this.resolutions.length <= 0) {
      null;
    } else {
      this.resolutions.array[0];
    };
    if (r == null) {
      return;
    }
    // getDisplaySettings@17655
    var displaySettings = this.getDisplaySettings();
    while (displaySettings.length > 0) {
      if (displaySettings.length <= 0) {
        var d = null;
      }
      d = displaySettings.array[0];
      0++;
      if (d.width == r.width) {
        if (d.height == r.height) {
          // push@302
        }
      }
    }
    // closure : <none>@24577
    while (true) {
      while (this.framerates.length - 1 > 0) {
        reg10++;
        if (this.framerates.length <= 0) {
        }
        if (this.framerates.length <= 0 + 1) {
        }
        if (this.framerates.length <= 0) {
        }
        if (this.framerates.length <= 0 + 1) {
        }
        if (this.framerates.length <= 0) {
          // __expand@332
          this.framerates.__expand(0);
        }
        this.framerates.bytes[0 << 2] = this.framerates.bytes[0 << 2];
        if (this.framerates.length <= 0 + 1) {
          // __expand@332
          this.framerates.__expand(0 + 1);
        }
        this.framerates.bytes[0 + 1 << 2] = this.framerates.bytes[0 << 2];
      }
    }
    if (0 <= this.selectedFPS) {
    }
    if (this.framerates.length <= this.selectedFPS) {
      // indexOf@314
      this.selectedFPS = this.framerates.indexOf(this.sPrefs.framerate, null);
    }
    if (0 > this.selectedFPS) {
      this.selectedFPS = 0;
    }
  }

  function onMonitorIndexChanged(_: Int) {
    if (this.sPrefs.monitorIndex == v) {
      return;
    }
    this.sPrefs.monitorIndex = v;
    this.selectedResolution = 0;
    this.selectedFPS = -1;
    // getDisplaySettings@2990
    var newDisplaySettings = getInstance().getDisplaySettings(v);
    // alloc_array@333
    // <none>@334
    var newResolutions = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocI32@53
    var newFramerates = allocI32(alloc_bytes(0), 0);
    while (newDisplaySettings.length > 0) {
      if (newDisplaySettings.length <= 0) {
        var d = null;
      }
      d = newDisplaySettings.array[0];
      0++;
      while (newResolutions.length > 0) {
        if (newResolutions.length <= 0) {
        }
        0++;
        if (d.width == newResolutions.array[0].width) {
          if (d.height == newResolutions.array[0].height) {
            break;
          }
        }
      }
      if (!true) {
        // push@64
      }
      // indexOf@314
      if (0 > newFramerates.indexOf(d.framerate, null)) {
        // push@302
      }
    }
    // getCurrentDisplaySetting@2989
    var bestMatch = getInstance().getCurrentDisplaySetting(v, true);
    if (bestMatch != null) {
      while (reg17.length > 0) {
        var i = 0;
        i++;
        if (reg17.length <= i) {
          var res = null;
        }
        res = reg17.array[i];
        if (res.width == bestMatch.width) {
          if (res.height == bestMatch.height) {
            this.selectedResolution = i;
            break;
          }
        }
      }
      // indexOf@314
      var nFPS = newFramerates.indexOf(bestMatch.framerate, null);
      if (0 <= nFPS) {
        this.selectedFPS = nFPS;
      }
    }
    // rebuild@10243
    this.rebuild();
  }

  function onResolutionChanged(_: Int) {
    this.selectedResolution = v;
    if (this.resolutions.length <= v) {
    }
    this.sPrefs.resolution = this.resolutions.array[v];
    // refreshFramerates@17657
    this.refreshFramerates();
    // rebuild@10243
    this.rebuild();
  }

  function onFramerateChanged(_: Int) {
    this.selectedFPS = v;
    if (this.framerates.length <= v) {
    }
    this.sPrefs.framerate = this.framerates.bytes[v << 2];
    // rebuild@10243
    this.rebuild();
  }

  function findUIScalingOptionIndex(_: Float): Int {
    while (this.uiScales.length > 0) {
      if (this.uiScales.length <= 0) {
        var s = null;
      }
      s = this.uiScales.array[0];
      var i = 0;
      i++;
      if (s.scale == scale) {
        return i;
      }
    }
    while (this.uiScales.length > 0) {
      if (this.uiScales.length <= 0) {
        s = null;
      }
      s = this.uiScales.array[0];
      i = 0;
      i++;
      if (s.scale == 1) {
        return i;
      }
    }
    return 0;
  }

  function onUIScalingChanged(_: Int) {
    if (this.uiScales.length <= v) {
    }
    var scale = this.uiScales.array[v].scale;
    this.savedScale = scale;
  }

  function applyScreenPrefs() {
    if (0 <= this.selectedResolution) {
      if (this.sPrefs.displayMode == 2) {
        if (this.resolutions.length <= this.selectedResolution) {
        }
        this.sPrefs.resolution = this.resolutions.array[this.selectedResolution];
      }
    }
    if (0 <= this.selectedFPS) {
      if (this.framerates.length <= this.selectedFPS) {
      }
      this.sPrefs.framerate = this.framerates.bytes[0 << 2];
    }
    $Main.PREFS.screenPrefs = this.sPrefs;
    if (this.savedScale != null) {
    }
    $Main.PREFS.scaleUI = 1;
    // get_game@8357
    if (this.get_game() != null) {
      // get_game@8357
      // get_value@15620
      // setFov@4972
      this.get_game().setFov(this.fovSlider.get_value());
    } else {
      // get_value@15620
      $Main.PREFS.fov = this.fovSlider.get_value();
    }
    savePrefs();
    // applyWindowChanges@14404
    applyWindowChanges(this.app);
    // goto@17654
    this.goto([unknown enum variant]);
  }

  function resetScreenPrefs() {
    this.sPrefs = getDefaultScreenPrefs();
    $Main.PREFS.screenPrefs = getDefaultScreenPrefs();
    $Main.PREFS.scaleUI = 1;
    // get_game@8357
    if (this.get_game() != null) {
      // get_game@8357
      // setFov@4972
      this.get_game().setFov($Const.CameraFov);
    } else {
      $Main.PREFS.fov = $Const.CameraFov;
    }
    savePrefs();
    // rebuild@10243
    this.rebuild();
  }

  function onQualityModeChanged(_: Int) {
    this.qPrefs.mode = v;
    if (this.qPrefs != null) {
    }
    if (null != null) {
    }
    if (null != 3) {
      // getDefaultQualityPrefs@15963
      this.qPrefs = getDefaultQualityPrefs(v);
    }
    // rebuild@10243
    this.rebuild();
  }

  function applyQualityPrefs() {
    if ($Main.PREFS.qualityPrefs != null) {
    }
    if (null != null) {
    }
    if (null != this.qPrefs.textureQuality) {
      gfx.$GraphicsControl.needRestart = this.restartWarning.name(true);
    }
    $Main.PREFS.qualityPrefs = this.qPrefs;
    savePrefs();
  }

  function resetQualityPrefs() {
    // getDefaultQualityPrefs@15963
    this.qPrefs = getDefaultQualityPrefs(null);
    $Main.PREFS.qualityPrefs = getDefaultQualityPrefs(null);
    savePrefs();
    // rebuild@10243
    this.rebuild();
  }

  function exit() {
    if ($Game._inst != null) {
      // closure : <none>@24578
      var onExit = this.<none>;
      onExit();
      return;
    }
    // sys_exit@402
    sys_exit(0);
  }

  function chooseQuadrants() {
    if (this.quadrants == null) {
      return;
    }
    // goto@17654
    this.goto([unknown enum variant]);
  }

  function onConnect(_: other) {
    if (this.connecting) {
      return;
    }
    this.connecting = true;
    // closure : <none>@24579
    // connect@14272
    $Main.CNX.connect(inf, this.<none>);
  }

  function selectQuadrant(_: <none>) {
    // toName@11722
    // closure capture
    <construct0>().0 = id;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@24580
  }

  function selectRegion(confirm: <none>, _: other) {
    confirm = if (confirm == null) {
      false;
    } else {
      confirm;
    };
    if (id == "off") {
      if (!confirm) {
        // closure capture
        <construct0>().0 = id;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@24581
        // confirm@13690
        return;
      }
    }
    $Main.PREFS.region = id;
    savePrefs();
    // initConnect@14203
    initConnect(null);
    if (this.parent != null) {
      this.parent.visible(this);
    }
  }

  function selectSave(confirm: <none>, _: other) {
    confirm = if (confirm == null) {
      false;
    } else {
      confirm;
    };
    if (id != null) {
      if (!confirm) {
        var i = 2;
        while (exists("save/offline_old" + i + ".db", [unknown enum variant])) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          // exists@16311
          reg9++;
        }
        // itos@24
        // __alloc__@16
        // __add__@21
        var backup = "offline_old" + reg9;
        // closure capture
        <construct0>().0 = id;
        // closure capture
        <construct0>().1 = backup;
        // closure capture
        <construct0>().2 = this;
        // closure : <none>@24582
        // confirm@13690
        return;
      }
    }
    if (!$Main.CNX.takeover()) {
      // initConnect@14203
      initConnect(true);
      // closure capture
      <construct0>().0 = id;
      // closure capture
      <construct0>().1 = confirm;
      // closure capture
      <construct0>().2 = reg4;
      // closure : <none>@24583
      $Main.CNX.localServerID((inf: other, _: hl.types.ArrayObj) -> {
        inf.2.userInfo = reg1;
        // selectSave@17673
        inf.2.selectSave(inf.0, inf.1);
      }, null);
      return;
    }
    // removeChildren@8328
    this.savesContent.removeChildren();
    // selectSave@16423
    $Main.CNX.selectSave(id);
    if (this.userInfo.length <= 0) {
    }
    // onConnect@17670
    reg4.onConnect(this.userInfo.array[0]);
  }

  function selectLang(_: <none>) {
    $Main.PREFS.lang = id;
    // langInit@14211
    langInit(true);
    savePrefs();
    // goto@17654
    this.goto([unknown enum variant]);
  }

  function openFeedback() {}

  function onRespawn() {
    // tryClose@10240
    // get_game@8357
    var persona = this.get_game().me.persona;
    if (persona != null) {
      // getMaxHealth@10050
      // takeDamages@10022
      persona.takeDamages(persona.getMaxHealth());
    }
  }

  function applyVolume(v: <none>, _: Float) {
    // setField@15989
    setField($Main.PREFS.volume, name, v);
    setVolumes();
    savePrefs();
  }

  function resetAccount(_: other) {
    // closure : <none>@24584
    var doReset = (sid: <none>, cb: Function) -> {
      if (sid == null) {
        cb(false);
        return;
      }
      var host = new mpman.net.Host@2194();
      if (sid == null) {
      }
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/ui/win/menu/MainMenu.hx";
      new dynobj@10325()["lineNumber"] = 879;
      new dynobj@10325()["className"] = "ui.win.menu.MainMenu";
      new dynobj@10325()["methodName"] = "resetAccount";
      trace("Connecting to server " + sid + " for a reset account");
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = false;
      // <none>@334
      var done = <none>(alloc_array([missing expr], 1));
      // closure capture
      <construct0>().0 = cb;
      // closure capture
      <construct0>().1 = host;
      // closure capture
      <construct0>().2 = done;
      // closure : <none>@24585
      // isDebug@14255
      // connect@13061
      host.connect(reg10, (ok: other, _: Bool) -> {
        if (!reg1) {
          if (ok.2.length <= 0) {
          }
          ok.0(ok.2.array[0]);
          return;
        }
        // sendMessage@5259
        ok.1.sendMessage([unknown enum variant], null);
        if (ok.2.length <= 0) {
          // __expand@84
          ok.2.__expand(0);
        }
        ok.2.array[0] = true;
      }, $Main.CNX.isDebug());
    };
    // closure capture
    <construct0>().0 = doReset;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@24586
    // resolveServer@14263
    $Main.CNX.resolveServer(userInfo, (_: other, sid: <none>, _: <none>) -> {
      // closure : <none>@24587
      _.0(reg2, (ok: other, _: Bool) -> {
        if (ok.1.status == [unknown enum variant]) {
          return;
        }
        if (reg1) {
        }
        // closure : <none>@24588
        // message@13689
      });
    });
  }

  function openCredits() {}

  function showChangeLog(_: Function) {
    // closure : <none>@24589
    var onLoaded = optDisplay.<none>;
    // closure : <none>@24591
    // retreiveChangelog@24590
    retreiveChangelog("spacecraft", onLoaded, (e: Dynamic) -> {
      new dynobj@10325()["fileName"] = "src/ui/win/menu/MainMenu.hx";
      new dynobj@10325()["lineNumber"] = 913;
      new dynobj@10325()["className"] = "ui.win.menu.MainMenu";
      new dynobj@10325()["methodName"] = "showChangeLog";
      trace("Failed to retreive changelog");
    });
  }
}

class ui.win.menu.KeybindComp extends ui.comp.Element {
  var inputKind: <none>;
  var label: ui.comp.FmtText;
  var keyButton: ui.comp.Button;
  var resetButton: ui.comp.Button;
  static var ref: domkit.CompKeybindComp;

  static function __constructor__(action: ui.win.menu.KeybindComp, parent: other, _: h2d.Object) {
    this.inputKind = action.id;
    // __constructor__@8666
    __constructor__(this, parent);
    var actionName = action.name;
    this.label = null;
    this.keyButton = null;
    this.resetButton = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("keybind-comp", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("keybind-comp", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "label"});
    this.label = tmp.obj;
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "keyButton"});
    this.keyButton = tmp.obj;
    // closure : onRebind@24397
    tmp.obj.onClick = this.onRebind;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "CancelIcon";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "resetButton"});
    this.resetButton = tmp.obj;
    // closure : onReset@24396
    tmp.obj.onClick = this.onReset;
    // updateValue@24398
    this.updateValue();
  }

  function onReset() {
    // setKeyCode@24400
    setKeyCode(this.inputKind, -1);
    save();
    // updateValue@24398
    this.updateValue();
  }

  function onRebind() {
    // closure : <none>@24402
  }

  function updateValue() {
    // getKeyNameFromInputKind@4914
    // set_text@10293
    // isKeySet@24403
    // set_enable@8663
  }
}

class ui.win.menu.KeybindListView extends ui.comp.FilteredView {
  static var ref: domkit.CompKeybindListView;

  static function __constructor__(parent: ui.win.menu.KeybindListView, _: h2d.Object) {
    // alloc_array@333
    // <none>@334
    var items = <none>(alloc_array([missing expr], 0));
    while ($Data.input.all.length > 0) {
      reg12++;
      if ($Data.input.all.length <= 0) {
        var i = null;
      }
      i = $Data.input.all.array[0];
      // push@64
    }
    // __constructor__@15518
    __constructor__(this, items, parent);
    // get@532
    // closure : <none>@24415
    if ((_: other) -> {
      return true;
    } == null) {
    } else {
      // closure : <none>@24416
    }
    // addCustomCategory@15484
    this.addCustomCategory($Data.icon.byId.get("InputCategory_All"), (_: other) -> {
      return true;
    }.<none>);
    // rebuild@15483
    this.rebuild();
  }

  function buildItem(_: Dynamic): ui.comp.Element {
    var item = _tmp_item;
    return new ui.win.menu.KeybindComp@16122(item, null);
  }

  function buildFilterButton(_: Dynamic): ui.comp.Button {
    var cat = _tmp_cat;
    var tmp = null;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = cat.id;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // getCategoryName@24409
    // set_tipText@8648
    return tmp.obj;
  }

  function getCategoryName(_: Dynamic): <none> {
    var cat = _tmp_cat;
    return cat.text;
  }

  function getCategory(_: Dynamic): Dynamic {
    var item = _tmp_item;
    switch (item.category) {
      case 0:
        // get@532
        return $Data.icon.byId.get("InputCategory_General");
        // get@532
        return $Data.icon.byId.get("InputCategory_Persona");
        // get@532
        return $Data.icon.byId.get("InputCategory_Ship");
        // get@532
        return $Data.icon.byId.get("InputCategory_ShipEditor");
        // get@532
        return $Data.icon.byId.get("InputCategory_SkillBar");
    }
    return null;
  }

  function getCategoryFilter(_: Dynamic): Function {
    var cat = _tmp_cat;
    // closure capture
    <construct0>().0 = cat;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@24417
    if ((item: other, _: other) -> {
      if (item.0.id != "AllStorages") {
        // getCategory@24410
      }
      if (item.1.getCategory(reg1) != item.0) {
      }
      return true;
    } == null) {
    } else {
      // closure : <none>@24416
    }
    return (item: other, _: other) -> {
      if (item.0.id != "AllStorages") {
        // getCategory@24410
      }
      if (item.1.getCategory(reg1) != item.0) {
      }
      return true;
    }.<none>;
  }

  function sortCategory(_tmp_b: Dynamic, _: Dynamic): Int {
    var a = _tmp_a;
    var b = _tmp_b;
    if (a.id == b.id) {
      return 0;
    }
    if (a.id == "InputCategory_All") {
      return -1;
    }
    if (b.id == "InputCategory_All") {
      return 1;
    }
    if (b.text > a.text) {
      return -1;
    }
    return 1;
  }

  function init() {
    // init@15489
    this.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("keybind-list-view", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("keybind-list-view", null);
    }
  }
}

class ui.win.menu.MenuButton extends ui.comp.BaseElement {
  var bt: ui.comp.Button;
  static var ref: domkit.CompMenuButton;

  dynamic function onClick() {}

  static function __constructor__(icon: ui.win.menu.MenuButton, text: <none>, parent: <none>, _: h2d.Object) {
    if (this.onClick == null) {
      // closure : onClick@24506
      this.onClick = this.onClick;
    }
    // __constructor__@8366
    __constructor__(this, parent);
    if (ui.$BaseUI.current == null) {
      // thrown@23
      throw thrown("Missing UI")
    }
    this.bt = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("menu-button", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("menu-button", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = icon;
    alloc_array([missing expr], 2)[1] = text;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "bt"});
    this.bt = tmp.obj;
    // closure : <none>@25009
    tmp.obj.onClick = this.<none>;
    if (icon != null) {
      // toLowerCase@1
      // addClass@3794
      this.dom.addClass(icon.toLowerCase());
    }
  }

  function set_tipText(_: <none>): <none> {
    // set_tipText@8648
    return this.bt.set_tipText(v);
  }

  function set_getTip(_: Function): Function {
    this.bt.getTipContent = v;
    return v;
  }

  function get_enable(): Bool {
    return this.bt.enable;
  }

  function set_enable(_: Bool): Bool {
    // set_enable@8663
    return this.bt.set_enable(b);
  }
}

class ui.win.menu.MenuOption extends ui.comp.BaseElement {
  var enable: Bool;
  var select: ui.comp.Select;
  static var ref: domkit.CompMenuOption;

  dynamic function onChange(_: Int) {}

  static function __constructor__(icon: ui.win.menu.MenuOption, values: <none>, parent: hl.types.ArrayObj, _: h2d.Object) {
    if (this.onChange == null) {
      // closure : onChange@24527
      this.onChange = this.onChange;
    }
    // __constructor__@8366
    __constructor__(this, parent);
    // get@532
    var inf = $Data.icon.byId.get(icon);
    values = if (values != null) {
      values;
    } else {
      if (inf.desc != null) {
        // split@7
      }
      null;
    };
    this.select = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("menu-option", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("menu-option", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "option"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "label"});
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
    tmp = createNew("select", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "select"});
    this.select = tmp.obj;
    // closure : <none>@25012
    tmp.obj.onChange = this.<none>;
    while (values.length > 0) {
      if (values.length <= 0) {
        var v = null;
      }
      v = values.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
    }
  }

  function get_value(): Int {
    return this.select.index;
  }

  function set_value(_: Int): Int {
    // set_index@18921
    return this.select.set_index(v);
  }

  function set_enable(_: Bool): Bool {
    // toggleClass@3797
    this.dom.toggleClass("disabled", !b);
    // set_enable@8663
    return this.select.set_enable(b);
  }
}

static function <none>(k: ui.win.menu.KeybindComp, _: Int) {
  // getKeyCode@14394
  if (getKeyCode(k.inputKind, null) != reg1) {
    // setKeyCode@24400
    setKeyCode(k.inputKind, reg1);
    save();
    // updateValue@24398
    k.updateValue();
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.KeybindComp {
  return new ui.win.menu.KeybindComp@16122(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: other): Bool {
  return true;
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

static function <none>(item: other, _: other): Bool {
  if (item.0.id != "AllStorages") {
    // getCategory@24410
  }
  if (item.1.getCategory(reg1) != item.0) {
  }
  return true;
}

static function <none>(_: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.KeybindListView {
  return new ui.win.menu.KeybindListView@16131(parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: ui.win.menu.MainMenu) {
  if (reg0.status == [unknown enum variant]) {
    reg0.allowOffline = true;
    if (reg0.current == [unknown enum variant]) {
      // rebuild@10243
      reg0.rebuild();
    }
  }
}

static function <none>(_: ui.win.menu.MainMenu) {
  // selectSave@17673
  reg0.selectSave(null, null);
}

static function <none>(_: other) {
  // onConnect@17670
  reg0.1.onConnect(reg0.0);
}

static function <none>(_: other): h2d.Flow {
  // getUserInfo@17647
  return reg0.1.getUserInfo(reg0.0);
}

static function <none>(_: other) {
  // goto@17654
  reg0.1.goto(reg0.0);
}

static function <none>(_: other) {
  // goto@17654
  reg0.1.goto(reg0.0);
}

static function <none>(_: other) {
  // goto@17654
  reg0.1.goto(reg0.0);
}

static function <none>(_: other) {
  // goto@17654
  reg0.1.goto(reg0.0);
}

static function <none>(_: other) {
  // showChangeLog@17680
  reg0.1.showChangeLog(reg0.0);
}

static function <none>(_: other) {
  // goto@17654
  reg0.1.goto(reg0.0);
}

static function <none>(_: other) {
  // goto@17654
  reg0.1.goto(reg0.0);
}

static function <none>(_: other) {
  // goto@17654
  reg0.1.goto(reg0.0);
}

static function <none>(_: other) {
  // goto@17654
  reg0.1.goto(reg0.0);
}

static function <none>(_: other) {
  // goto@17654
  reg0.1.goto(reg0.0);
}

static function <none>(_: other) {
  // goto@17654
  reg0.1.goto(reg0.0);
}

static function <none>(_: other) {
  // goto@17654
  reg0.1.goto(reg0.0);
}

static function <none>(_: other) {
  // resetAccount@17678
  reg0.0.resetAccount(reg0.1);
}

static function <none>(_: other) {
  // goto@17654
  reg0.1.goto(reg0.0);
}

static function <none>(v: Int) {
  if (v == 1) {
  }
  $Main.PREFS.invertYShip = false;
  savePrefs();
}

static function <none>(v: Int) {
  if (v == 1) {
  }
  $Main.PREFS.invertYPersona = false;
  savePrefs();
}

static function <none>(v: Int) {
  if (v == 1) {
  }
  $Main.PREFS.camShakes = false;
  savePrefs();
}

static function <none>(v: Int) {
  if (v == 1) {
  }
  $Main.PREFS.personaCameraBob = false;
  savePrefs();
}

static function <none>(v: Int) {
  if (v == 1) {
  }
  $Main.PREFS.personaDefaultRun = false;
  savePrefs();
}

static function <none>(_: other) {
  // goto@17654
  reg0.1.goto(reg0.0);
}

static function <none>(_: other) {
  // goto@17654
  reg0.1.goto(reg0.0);
}

static function <none>(v: ui.win.menu.MainMenu, _: Int) {
  v.sPrefs.displayMode = reg1;
  // rebuild@10243
  v.rebuild();
}

static function <none>(v: ui.win.menu.MainMenu, _: Int) {
  if (reg1 == 1) {
  }
  v.sPrefs.vsync = false;
}

static function <none>(_: other) {
  // goto@17654
  reg0.1.goto(reg0.0);
}

static function <none>(v: ui.win.menu.MainMenu, _: Int) {
  v.qPrefs.shadows = reg1;
}

static function <none>(v: ui.win.menu.MainMenu, _: Int) {
  v.qPrefs.clouds = reg1;
}

static function <none>(v: ui.win.menu.MainMenu, _: Int) {
  v.qPrefs.ambientOcclusion = reg1;
}

static function <none>(v: ui.win.menu.MainMenu, _: Int) {
  v.qPrefs.environmentDetails = reg1;
}

static function <none>(v: ui.win.menu.MainMenu, _: Int) {
  v.qPrefs.textureQuality = reg1;
}

static function <none>(v: ui.win.menu.MainMenu, _: Int) {
  v.qPrefs.dlssMode = reg1;
}

static function <none>(_: other) {
  // goto@17654
  reg0.1.goto(reg0.0);
}

static function <none>(_: other) {
  // goto@17654
  reg0.1.goto(reg0.0);
}

static function <none>(_: other) {
  // selectQuadrant@17671
  reg0.1.selectQuadrant(reg0.0);
}

static function <none>(_: other): ui.comp.FmtText {
  // getFriendsTip@17643
  return reg0.1.getFriendsTip(reg0.0);
}

static function <none>(_: other) {
  // goto@17654
  reg0.1.goto(reg0.0);
}

static function <none>(_: other) {
  // selectSave@17673
  reg0.0.selectSave(reg0.1, null);
}

static function <none>(_: other) {
  // goto@17654
  reg0.1.goto(reg0.0);
}

static function <none>(_: other) {
  // onConnect@17670
  reg0.1.onConnect(reg0.0);
}

static function <none>(_: other) {
  // resetAccount@17678
  reg0.0.resetAccount(reg0.1);
}

static function <none>(_: other) {
  // goto@17654
  reg0.1.goto(reg0.0);
}

static function <none>(_: other) {
  // selectRegion@17672
  reg0.0.selectRegion(reg0.1.zone, null);
}

static function <none>(_: other) {
  // goto@17654
  reg0.1.goto(reg0.0);
}

static function <none>(_: other) {
  // selectLang@17674
  reg0.1.selectLang(reg0.0);
}

static function <none>(_: other) {
  // goto@17654
  reg0.1.goto(reg0.0);
}

static function <none>(_: ui.win.menu.MainMenu) {}

static function <none>(_: ui.win.menu.MainMenu) {
  // get_value@15620
  // fromLogVal@16572
  $Main.PREFS.sensitivityShip = fromLogVal(reg0.shipSensSlider.get_value());
  savePrefs();
}

static function <none>(_: ui.win.menu.MainMenu) {
  // get_value@15620
  // fromLogVal@16572
  $Main.PREFS.sensitivityPersona = fromLogVal(reg0.personaSensSlider.get_value());
  savePrefs();
}

static function <none>(_: ui.win.menu.MainMenu) {
  // get_value@15620
  // applyVolume@17677
  reg0.applyVolume("global", reg0.globalSlider.get_value() / 100);
}

static function <none>(_: ui.win.menu.MainMenu) {
  // get_value@15620
  // applyVolume@17677
  reg0.applyVolume("music", reg0.musicSlider.get_value() / 100);
}

static function <none>(_: ui.win.menu.MainMenu) {
  // get_value@15620
  // applyVolume@17677
  reg0.applyVolume("ambient", reg0.ambientSlider.get_value() / 100);
}

static function <none>(_: ui.win.menu.MainMenu) {
  // get_value@15620
  // applyVolume@17677
  reg0.applyVolume("sfx", reg0.sfxSlider.get_value() / 100);
}

static function <none>(_: ui.win.menu.MainMenu) {
  // get_value@15620
  // applyVolume@17677
  reg0.applyVolume("voice", reg0.voiceSlider.get_value() / 100);
}

static function <none>() {}

static function <none>(_: ui.win.menu.MainMenu) {
  if (reg0.status != [unknown enum variant]) {
    return;
  }
  // set_status@17642
  // rebuild@10243
  reg0.rebuild();
}

static function <none>(_: ui.win.menu.MainMenu) {
  // closure : <none>@24571
  // delay@2867
}

static function <none>(_: ui.win.menu.MainMenu) {
  var msg = $Texts.dlg_couldnt_connect;
  if (getLang() == "ru") {
    if ($Main.PREFS.region != "zh") {
      // __add__@21
      msg = msg + "<br/><br/>Информация для игроков из России: мы знаем, что некоторые из вас испытывают проблемы с подключением к нашим европейским серверам (EU) из-за неполадок с международным интернет-соединением. Мы уже работаем над решением. Тем временем, по сообщениям некоторых игроков, им удаётся подключиться через китайский регион (China). Если это поможет решить вашу проблему, рекомендуем попробовать этот вариант.";
    }
  }
  // closure : <none>@24570
  // message@13689
}

static function <none>(_: ui.win.menu.MainMenu) {
  // syncStatus@17653
  reg0.syncStatus();
  if (reg0.current == [unknown enum variant]) {
    // rebuild@10243
    reg0.rebuild();
  }
}

static function <none>(fl: other, _: hl.types.ArrayObj) {
  if (reg1 != null) {
    fl.1.friends = new haxe.ds.StringMap@137();
    while (reg1.length > 0) {
      if (reg1.length <= 0) {
        var f = null;
      }
      f = reg1.array[0];
      0++;
      // get@532
      var q = fl.1.friends.get(f.quadrant);
      if (q == null) {
        // alloc_array@333
        // <none>@334
        q = <none>(alloc_array([missing expr], 0));
        // set@533
        fl.1.friends.set(f.quadrant, q);
      }
      // push@64
    }
    // reorderQuadrants@17651
    fl.1.reorderQuadrants();
  }
  fl.2();
}

static function <none>(inf: other, _: hl.types.ArrayObj) {
  if (inf.1.status == [unknown enum variant]) {
    return;
  }
  if (reg1 == null) {
    inf.0();
    return;
  }
  if (reg1.length > 1) {
    if (!get_hasAdmin()) {
      // alloc_array@333
      // <none>@334
      while (reg1.length > 0) {
        if (reg1.length <= 0) {
          var i = null;
        }
        i = reg1.array[0];
        0++;
        // push@64
      }
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Multiple realms");
      if (null != null) {
      }
      if (null != null) {
      }
      // toString@14286
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 102;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace(toString(callStack()));
      shiro.online.$Log.maxErrorCount = 10;
      if (reg6 == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), "Multiple realms", false, new dynobj@10325(), null, null);
    }
  }
  inf.1.userInfo = reg1;
  if (reg1.length > 0) {
    if (!get_hasAdmin()) {
      inf.2();
      return;
    }
  }
  // closure : <none>@24575
  $Main.CNX.announceReady((fl: other, _: hl.types.ArrayObj) -> {
    if (reg1 != null) {
      fl.1.friends = new haxe.ds.StringMap@137();
      while (reg1.length > 0) {
        if (reg1.length <= 0) {
          var f = null;
        }
        f = reg1.array[0];
        0++;
        // get@532
        var q = fl.1.friends.get(f.quadrant);
        if (q == null) {
          // alloc_array@333
          // <none>@334
          q = <none>(alloc_array([missing expr], 0));
          // set@533
          fl.1.friends.set(f.quadrant, q);
        }
        // push@64
      }
      // reorderQuadrants@17651
      fl.1.reorderQuadrants();
    }
    fl.2();
  });
}

static function <none>(ql: other, _: other) {
  if (ql.1.status == [unknown enum variant]) {
    return;
  }
  if (reg1 == null) {
    ql.0();
    return;
  }
  ql.1.quadrants = reg1;
  // closure : <none>@24574
  $Main.CNX.localServerID((inf: other, _: hl.types.ArrayObj) -> {
    if (inf.1.status == [unknown enum variant]) {
      return;
    }
    if (reg1 == null) {
      inf.0();
      return;
    }
    if (reg1.length > 1) {
      if (!get_hasAdmin()) {
        // alloc_array@333
        // <none>@334
        while (reg1.length > 0) {
          if (reg1.length <= 0) {
            var i = null;
          }
          i = reg1.array[0];
          0++;
          // push@64
        }
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Multiple realms");
        if (null != null) {
        }
        if (null != null) {
        }
        // toString@14286
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 102;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace(toString(callStack()));
        shiro.online.$Log.maxErrorCount = 10;
        if (reg6 == null) {
        }
        // fillExtra@14389
        fillExtra(new dynobj@10325());
        // aggregate@14390
        aggregate("stats.errors.sum", 1);
        // logError@14303
        logError("spacecraft", getVersion(), "Multiple realms", false, new dynobj@10325(), null, null);
      }
    }
    inf.1.userInfo = reg1;
    if (reg1.length > 0) {
      if (!get_hasAdmin()) {
        inf.2();
        return;
      }
    }
    // closure : <none>@24575
    $Main.CNX.announceReady((fl: other, _: hl.types.ArrayObj) -> {
      if (reg1 != null) {
        fl.1.friends = new haxe.ds.StringMap@137();
        while (reg1.length > 0) {
          if (reg1.length <= 0) {
            var f = null;
          }
          f = reg1.array[0];
          0++;
          // get@532
          var q = fl.1.friends.get(f.quadrant);
          if (q == null) {
            // alloc_array@333
            // <none>@334
            q = <none>(alloc_array([missing expr], 0));
            // set@533
            fl.1.friends.set(f.quadrant, q);
          }
          // push@64
        }
        // reorderQuadrants@17651
        fl.1.reorderQuadrants();
      }
      fl.2();
    });
  }, null);
}

static function <none>(_: other) {
  if (reg0.2 != null) {
    if (reg0.2.parent != null) {
      reg0.2.parent.visible(reg0.2);
    }
  }
  reg0.0();
  if (reg0.1 != null) {
    if (reg0.1.parent != null) {
      reg0.1.parent.visible(reg0.1);
    }
  }
}

static function <none>(f: Int): Float {
  return f;
}

static function <none>(_: ui.win.menu.MainMenu) {
  // get_game@8357
  // dispose@4943
  reg0.get_game().dispose();
}

static function <none>(b: ui.win.menu.MainMenu, _: Bool) {
  if (reg1) {
    // dispose@17644
    b.dispose();
  } else {
    b.connecting = false;
    // closure : rebuild@10243
    // message@13689
  }
}

static function <none>(b: other, _: Bool) {
  if (reg1) {
    var inf = null;
    while (b.1.userInfo.length > 0) {
      if (b.1.userInfo.length <= 0) {
        var i = null;
      }
      i = b.1.userInfo.array[0];
      0++;
      if (i.realm == b.0) {
        inf = i;
        break;
      }
    }
    if (inf != null) {
    } else {
      // selectQuadrant@14264
    }
    // onConnect@17670
    b.1.onConnect($Main.CNX.selectQuadrant(b.0));
  }
}

static function <none>(_: other) {
  // selectRegion@17672
  reg0.1.selectRegion(reg0.0, true);
}

static function <none>(_: other) {
  try {
    // __add__@21
    // __add__@21
    // read@16309
    // write@16312
    write("save/" + reg0.1 + ".db", read("save/latest.db", [unknown enum variant]), [unknown enum variant], null);
  }
  // __add__@21
  // __add__@21
  // read@16309
  // write@16312
  write("save/latest.db", read("save/" + reg0.0 + ".db", [unknown enum variant]), [unknown enum variant], null);
  // selectSave@17673
  reg0.2.selectSave(null, true);
}

static function <none>(inf: other, _: hl.types.ArrayObj) {
  inf.2.userInfo = reg1;
  // selectSave@17673
  inf.2.selectSave(inf.0, inf.1);
}

static function <none>(ok: other, _: Bool) {
  if (!reg1) {
    if (ok.2.length <= 0) {
    }
    ok.0(ok.2.array[0]);
    return;
  }
  // sendMessage@5259
  ok.1.sendMessage([unknown enum variant], null);
  if (ok.2.length <= 0) {
    // __expand@84
    ok.2.__expand(0);
  }
  ok.2.array[0] = true;
}

static function <none>(sid: <none>, cb: Function) {
  if (sid == null) {
    cb(false);
    return;
  }
  var host = new mpman.net.Host@2194();
  if (sid == null) {
  }
  // __add__@21
  // __add__@21
  new dynobj@10325()["fileName"] = "src/ui/win/menu/MainMenu.hx";
  new dynobj@10325()["lineNumber"] = 879;
  new dynobj@10325()["className"] = "ui.win.menu.MainMenu";
  new dynobj@10325()["methodName"] = "resetAccount";
  trace("Connecting to server " + sid + " for a reset account");
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = false;
  // <none>@334
  var done = <none>(alloc_array([missing expr], 1));
  // closure capture
  <construct0>().0 = cb;
  // closure capture
  <construct0>().1 = host;
  // closure capture
  <construct0>().2 = done;
  // closure : <none>@24585
  // isDebug@14255
  // connect@13061
  host.connect(reg10, (ok: other, _: Bool) -> {
    if (!reg1) {
      if (ok.2.length <= 0) {
      }
      ok.0(ok.2.array[0]);
      return;
    }
    // sendMessage@5259
    ok.1.sendMessage([unknown enum variant], null);
    if (ok.2.length <= 0) {
      // __expand@84
      ok.2.__expand(0);
    }
    ok.2.array[0] = true;
  }, $Main.CNX.isDebug());
}

static function <none>(_: other) {
  if (reg0.1.status == [unknown enum variant]) {
    return;
  }
  if (reg0.1 != null) {
    if (reg0.1.parent != null) {
      reg0.1.parent.visible(reg0.1);
    }
  }
}

static function <none>(ok: other, _: Bool) {
  if (ok.1.status == [unknown enum variant]) {
    return;
  }
  if (reg1) {
  }
  // closure : <none>@24588
  // message@13689
}

static function <none>(_: other, sid: <none>, _: <none>) {
  // closure : <none>@24587
  _.0(reg2, (ok: other, _: Bool) -> {
    if (ok.1.status == [unknown enum variant]) {
      return;
    }
    if (reg1) {
    }
    // closure : <none>@24588
    // message@13689
  });
}

static function <none>(log: Function, _: <none>) {
  if (log != null) {
  }
  if (log(reg1)) {
    // message@13689
    // set_isLarge@15785
  }
}

static function <none>(e: Dynamic) {
  new dynobj@10325()["fileName"] = "src/ui/win/menu/MainMenu.hx";
  new dynobj@10325()["lineNumber"] = 913;
  new dynobj@10325()["className"] = "ui.win.menu.MainMenu";
  new dynobj@10325()["methodName"] = "showChangeLog";
  trace("Failed to retreive changelog");
}

static function <none>(_: ui.win.menu.MenuButton) {
  reg0.onClick();
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.MenuButton {
  return new ui.win.menu.MenuButton@16288(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(v: ui.win.menu.MenuOption, _: Int) {
  v.onChange(reg1);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.MenuOption {
  return new ui.win.menu.MenuOption@16291(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

