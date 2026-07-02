// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.$MenuWindow extends hl.Class {
  var LATEST_WINDOW: hl.Class;
  var CONFIG: hl.types.ArrayObj;
  var ref: domkit.CompMenuWindow;

  dynamic function isMenuEnabled(): Bool {
    // hideMenu@15822
    if (hideMenu(k)) {
      return false;
    }
    if (k == "MenuCorpo") {
      if ($Game._inst.me.nameRef.corpo == null) {
        // hasCompletedMission@11403
      }
      if (!$Game._inst.me.progress.hasCompletedMission("CorpoTraining")) {
      }
      return true;
    }
    if (k == "MenuShop") {
      if ($Game._inst.me.progress.softMoney <= 0) {
      }
      if ($Game._inst.me.progress.softShopLog.array.length <= 0) {
      }
      return true;
    }
    return true;
  }

  dynamic function __constructor__() {
    ui.win.menu.$MenuWindow.LATEST_WINDOW = this.getBaseWindow();
    if (null == null) {
    } else {
      // closure : <none>@15828
    }
    // getWindow@13701
    var current = ui.$BaseUI.current.getWindow(ui.win.menu.$MenuWindow, null.<none>);
    if (current != null) {
      // string@388
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Duplicate menu " + string(current) + "&" + string(this));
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
      logError("spacecraft", getVersion(), "Duplicate menu " + string(current) + "&" + string(this), false, new dynobj@10325(), null, null);
    }
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]);
    // __constructor__@10257
    __constructor__(this);
    // set_enableClose@10232
  }

  dynamic function hideMenu(): Bool {
    return false;
  }
}

class ui.win.menu.MenuWindow extends ui.Window {
  var forcedTitle: <none>;
  static var LATEST_WINDOW: hl.Class;
  static var CONFIG: hl.types.ArrayObj;
  static var ref: domkit.CompMenuWindow;

  static function isMenuEnabled(k: <none>): Bool {
    // hideMenu@15822
    if (hideMenu(k)) {
      return false;
    }
    if (k == "MenuCorpo") {
      if ($Game._inst.me.nameRef.corpo == null) {
        // hasCompletedMission@11403
      }
      if (!$Game._inst.me.progress.hasCompletedMission("CorpoTraining")) {
      }
      return true;
    }
    if (k == "MenuShop") {
      if ($Game._inst.me.progress.softMoney <= 0) {
      }
      if ($Game._inst.me.progress.softShopLog.array.length <= 0) {
      }
      return true;
    }
    return true;
  }

  static function __constructor__(_: ui.win.menu.MenuWindow) {
    ui.win.menu.$MenuWindow.LATEST_WINDOW = this.getBaseWindow();
    if (null == null) {
    } else {
      // closure : <none>@15828
    }
    // getWindow@13701
    var current = ui.$BaseUI.current.getWindow(ui.win.menu.$MenuWindow, null.<none>);
    if (current != null) {
      // string@388
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Duplicate menu " + string(current) + "&" + string(this));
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
      logError("spacecraft", getVersion(), "Duplicate menu " + string(current) + "&" + string(this), false, new dynobj@10325(), null, null);
    }
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]);
    // __constructor__@10257
    __constructor__(this);
    // set_enableClose@10232
  }

  static function hideMenu(k: <none>): Bool {
    return false;
  }

  function getBaseWindow(): hl.Class {
    // getClass@15771
    return getClass(this);
  }

  function init() {
    // init@10236
    reg1.init();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("menu-window", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("menu-window", null);
    }
    // get_game@8357
    if (reg1.get_game() != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "top-bar gtitle"});
      while (ui.win.menu.$MenuWindow.CONFIG.length > 0) {
        if (ui.win.menu.$MenuWindow.CONFIG.length <= 0) {
          var c = null;
        }
        c = ui.win.menu.$MenuWindow.CONFIG.array[0];
        0++;
        // hideMenu@15822
        if (hideMenu(c.label)) {
          continue;
        }
        if (ui.win.menu.$MenuWindow.LATEST_WINDOW == c.win) {
          var sel = true;
        }
        sel = false;
        if (c.label == "MenuCharacter") {
          // get_game@8357
          // getName@6895
          var text = reg1.get_game().me.getName();
        }
        // get@532
        text = $Data.icon.byId.get(c.label).text;
        if (sel) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title gh1"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          if (this.forcedTitle != null) {
          }
          // set_text@8414
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "key"});
          // get_game@8357
          // getIconKeyCode@4948
          // set_text@8414
        }
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = c.label;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // appendClasses@3805
        tmp.appendClasses(null, {menu: true, selected: sel});
        // isMenuEnabled@15823
        var __attrib = isMenuEnabled(c.label);
        // initStyle@3802
        tmp.initStyle("enable", __attrib);
        // closure capture
        <construct0>().0 = c;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@21088
        tmp.obj.onClick = (_: other) -> {
          // get_game@8357
          // openMenu@13728
        };
        // __add__@21
        // get_game@8357
        // getIconKeyCode@4948
        // __add__@21
        // set_tipText@8648
      }
    }
  }
}

static function <none>(_: other) {
  // get_game@8357
  // openMenu@13728
}

