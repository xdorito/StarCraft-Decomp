// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.GameUI extends ui.BaseUI {
  var game: Game;
  var console: ui.Console;
  var huds: ui.win.GlobalHuds;
  var missionView: ui.win.MissionView;
  var skillBar: ui.win.ship.SkillBar;
  var altimeter: ui.win.ship.Altimeter;
  var fluidGatherView: ui.win.ship.FluidGatherView;
  var batteryInfo: ui.win.ship.BatteryInfo;
  var alerts: ui.win.OverlayAlerts;
  var warning: ui.win.Warning;
  var movieBars: ui.win.MovieBars;
  var chat: ui.win.Chat;
  var pinnedItemsView: ui.win.PinnedItemsView;
  var pinnedItemsViewModal: ui.win.PinnedItemsView;
  var pinnedContractsView: ui.win.PinnedContractsView;
  var delayPopup: hl.types.ArrayObj;
  var hadMenuOpenLastUpdate: Bool;
  var playedIntercoms: haxe.ds.StringMap;
  static var playVO_EXTRA_PLAYED: Bool;
  static var MATCHER: EReg;

  static function __constructor__(_: ui.GameUI) {
    this.playedIntercoms = new haxe.ds.StringMap@137();
    this.hadMenuOpenLastUpdate = false;
    // alloc_array@333
    // <none>@334
    this.delayPopup = <none>(alloc_array([missing expr], 0));
    this.game = $Game._inst;
    this.chat = new ui.win.Chat@2247();
    // __constructor__@13721
    __constructor__(this, this.game.s2d);
  }

  function setCinematic(_: Bool) {
    if (active) {
      // fadeOut@10255
      this.skillBar.fadeOut();
      // show@13778
      this.movieBars.show();
    } else {
      // fadeIn@10256
      this.skillBar.fadeIn();
      // hide@13779
      this.movieBars.hide();
    }
  }

  function openEncyclopedia(_: st.ItemBase): Bool {
    // isItemKnown@15830
    if (!isItemKnown(item)) {
      return false;
    }
    // openMenu@13728
    // selectItem@15831
    selectItem(item);
    return true;
  }

  function toggle() {}

  function init() {
    this.console = new ui.Console@2225();
    this.huds = new ui.win.GlobalHuds@2226();
    this.missionView = new ui.win.MissionView@2253();
    this.pinnedItemsView = new ui.win.PinnedItemsView@2277();
    this.pinnedItemsViewModal = new ui.win.PinnedItemsView@2277();
    // addClass@3794
    this.pinnedItemsViewModal.dom.addClass("modal-view");
    this.pinnedContractsView = new ui.win.PinnedContractsView@2278();
    this.skillBar = new ui.win.ship.SkillBar@2254();
    this.altimeter = new ui.win.ship.Altimeter@2264();
    this.fluidGatherView = new ui.win.ship.FluidGatherView@2269();
    if ($Main.PREFS.batteryInfoActive) {
      this.batteryInfo = new ui.win.ship.BatteryInfo@2270();
    }
    this.alerts = new ui.win.OverlayAlerts@2272();
    this.warning = new ui.win.Warning@1125();
    this.movieBars = new ui.win.MovieBars@2276();
  }

  function isInMenu(): Bool {
    // closure : <none>@42378
    if ((w: ui.win.menu.MenuWindow) -> {
      return w.visible;
    } == null) {
    } else {
      // closure : <none>@15828
    }
    // getWindow@13701
    if (this.getWindow(ui.win.menu.$MenuWindow, (w: ui.win.menu.MenuWindow) -> {
      return w.visible;
    }.<none>) != null) {
    }
    return false;
  }

  function updateUI(_: Float) {
    // updateUI@13712
    this.updateUI(dt);
    if (this.skillBar == null) {
      return;
    }
    var flags = 0;
    while (this.windows.length > 0) {
      if (this.windows.length <= 0) {
        var w = null;
      }
      w = this.windows.array[0];
      0++;
      if (w.visible) {
        flags = flags || w.showUI;
      }
    }
    if (flags && 1 == 0) {
    }
    if (flags && 2 == 0) {
    }
    if (flags && 2 != 0) {
    }
    // set_visible@10235
    if (flags && 4 == 0) {
    }
    if (flags && 8 == 0) {
    }
    // set_visible@10235
    if (flags && 32 == 0) {
    }
    // set_visible@10235
    // isInMenu@13726
    var hasMenu = this.isInMenu();
    if (this.hadMenuOpenLastUpdate != hasMenu) {
      if (hasMenu) {
      }
      // playSfx@13683
      this.hadMenuOpenLastUpdate = hasMenu;
    }
  }

  function openMenu(allowToggle: hl.Class, _: other): ui.win.menu.MenuWindow {
    allowToggle = if (allowToggle == null) {
      false;
    } else {
      allowToggle;
    };
    if (null == null) {
    } else {
      // closure : <none>@15828
    }
    // getWindow@13701
    var prev = this.getWindow(ui.win.menu.$MenuWindow, null.<none>);
    if (prev != null) {
      if (prev.paddingBottom() == win) {
        if (allowToggle) {
          if (prev != null) {
            if (prev.parent != null) {
              prev.parent.visible(prev);
            }
          }
        }
        return prev;
      }
    }
    if (prev != null) {
      if (prev != null) {
        if (prev.parent != null) {
          prev.parent.visible(prev);
        }
      }
    }
    // toggleWindow@13704
    return this.toggleWindow(win, null);
  }

  function openGalaxyMap(_: ent.SpaceObject) {
    // openMenu@13728
    if (null == null) {
    } else {
      // closure : <none>@42277
    }
    // getWindow@13701
    // show@19068
    this.getWindow(ui.win.menu.galaxy.$Galaxy, null.<none>).show(target);
  }

  function openPermit(_: <none>) {
    if (null == null) {
    } else {
      // closure : <none>@21454
    }
    // getWindow@13701
    var win = this.getWindow(ui.win.menu.$Permits, null.<none>);
    var wasOpen = if (win != null) {
      true;
    } else {
      false;
    };
    if (win == null) {
      // openMenu@13728
      if (null == null) {
      } else {
        // closure : <none>@21454
      }
      // getWindow@13701
      win = this.getWindow(ui.win.menu.$Permits, null.<none>);
    }
    // get@532
    // focusPermit@21235
    win.focusPermit($Data.permit.byId.get(permit), !wasOpen);
  }

  function rebuildInventory() {
    if (null == null) {
    } else {
      // closure : <none>@42379
    }
    // getWindow@13701
    var win = this.getWindow(ui.win.menu.$PlayerInventory, null.<none>);
    if (win != null) {
      // rebuild@10243
      win.rebuild();
    }
  }

  function notifyDelta(count: <none>, _: Float) {
    // notifyDelta@13756
    this.pinnedItemsView.notifyDelta(kind, count);
    // notifyDelta@13756
    this.pinnedItemsViewModal.notifyDelta(kind, count);
  }

  function popItem(pos: st.ItemAmount, _: h2d.col.PointImpl) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = it;
    // <none>@334
    // popItems@13734
    this.popItems(<none>(alloc_array([missing expr], 1)), pos);
  }

  function popItems(pos: hl.types.ArrayObj, _: h2d.col.PointImpl) {
    // isEmpty@21686
    if (isEmpty(items)) {
      return;
    }
    // popup@13744
    this.popup(new ui.comp.ItemPopup@16067(items, null), pos);
    var i = new haxe.iterators.ArrayIterator@8845(items);
    while (i.hasNext()) {
      i = i.next();
      // getKind@6667
      // notifyDelta@13732
      this.notifyDelta(i.it.getKind(), i.count);
    }
  }

  function popDamage(pos: Float, _: h2d.col.PointImpl) {
    // popup@13744
    this.popup(new ui.comp.DamagePopup@13808(qty, null, null), pos);
  }

  function alert(msg: <none>, args: <none>, keep: Dynamic, kind: Function, _: other): ui.win.OverlayAlert {
    // formatError@19029
    // alertCustom@13737
    return alertCustom(this, formatError(InvalidAction(skill, msg, args)), null, keep, kind);
  }

  function alertCustom(duration: <none>, keep: other, kind: Function, _: other): ui.win.OverlayAlert {
    if (kind == null) {
    }
    // add@13786
    return add(this.alerts, msg, duration, keep, [unknown enum variant]);
  }

  function clearAlerts() {
    // clear@13782
    this.alerts.clear();
  }

  function warn(duration: <none>, keep: other, _: Function): ui.win.WarningElement {
    // add@10696
    return this.warning.add(msg, duration, keep);
  }

  function warnSkill(textKind: <none>, args: <none>, duration: Dynamic, keep: other, _: Function): ui.win.WarningElement {
    // formatError@19029
    // warn@13739
    return this.warn(formatError(InvalidAction(skill, textKind, args)), duration, keep);
  }

  function clearWarnings() {
    // clear@10697
    this.warning.clear();
  }

  function getCursorRay(y: other, absolute: other, _: other): h3d.col.Ray {
    absolute = if (absolute == null) {
      false;
    } else {
      absolute;
    };
    var s2d = this.game.s2d;
    var lock = this.game.cursorLocked;
    if (x != null) {
    } else {
      if (lock != null) {
      }
    }
    if (null != null) {
    } else {
      // get_mouseX@3177
    }
    x = s2d.get_mouseX() / this.game.s2d.viewportScaleX;
    if (y != null) {
    } else {
      if (lock != null) {
      }
    }
    if (null != null) {
    } else {
      // get_mouseY@3178
    }
    y = s2d.get_mouseY() / this.game.s2d.viewportScaleY;
    // rayFromScreen@4122
    var ray = rayFromScreen(this.game.s3d.camera, x, y, s2d.width, s2d.height);
    if (absolute) {
      ray.px = ray.px - this.game.s3d.x;
      ray.py = ray.py - this.game.s3d.y;
      ray.pz = ray.pz - this.game.s3d.z;
    }
    return ray;
  }

  function popText(pos: <none>, _: h2d.col.PointImpl): ui.comp.FmtText {
    // text@13708
    var textObj = this.text(txt, null);
    // addClass@3794
    textObj.dom.addClass("text-popup");
    // popup@13744
    this.popup(textObj, new h2d.col.PointImpl@447(this.game.s2d.width * 0.5, this.game.s2d.height * 0.25));
    return textObj;
  }

  function popup(pos: h2d.Object, _: h2d.col.PointImpl) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = obj;
    // <none>@334
    obj = <none>(alloc_array([missing expr], 1));
    if (pos == null) {
      pos = new h2d.col.PointImpl@447([missing expr], [missing expr]);
    }
    while (this.delayPopup.length > 0) {
      if (this.delayPopup.length <= 0) {
        var p = null;
      }
      p = this.delayPopup.array[0];
      0++;
      if (false) {
        if (obj.length <= 0) {
        }
        // push@64
        return;
      }
    }
    // alloc_array@333
    // <none>@334
    var ppos = {pos: pos, waiting: <none>(alloc_array([missing expr], 0))};
    // push@64
    // alloc_bytes@14396
    // allocF64@57
    var time = allocF64(alloc_bytes(0), 0);
    // closure capture
    <construct0>().0 = obj;
    // closure capture
    <construct0>().1 = pos;
    // closure capture
    <construct0>().2 = time;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@42380
    var popObj = (o: other, _: h2d.Object) -> {
      if (o.0.length <= 0) {
        // __expand@84
        o.0.__expand(0);
      }
      o.0.array[0] = reg1;
      if (o.0.length <= 0) {
      }
      var sz = o.0.array[0].parentContainer(null, null);
      // math_round@16697
      if (o.0.length <= 0) {
      }
      o.0.array[0].posChanged = true;
      if (o.0.length <= 0) {
      }
      o.0.array[0].x = math_round(o.1.x - sz.xMin + sz.xMax * 0.5);
      // math_round@16697
      if (o.0.length <= 0) {
      }
      o.0.array[0].posChanged = true;
      if (o.0.length <= 0) {
      }
      o.0.array[0].y = math_round(o.1.y - sz.yMax);
      if (o.0.length <= 0) {
      }
      o.3.rootPopups.x(o.0.array[0]);
      if (o.2.length <= 0) {
        // __expand@196
        o.2.__expand(0);
      }
      o.2.bytes[0 << 3] = 0;
      if (o.0.length <= 0) {
      }
      // check@14
      var it = if (ui.comp.$ItemPopup.check(o.0.array[0])) {
        o.0.array[0];
      } else {
        null;
      };
      if (it != null) {
        if (o.2.length <= 0) {
          // __expand@196
          o.2.__expand(0);
        }
        o.2.bytes[0 << 3] = o.2.bytes[0 << 3] - it.flows.length - 1;
      }
    };
    if (obj.length <= 0) {
    }
    popObj(obj.array[0]);
    // alloc_bytes@14396
    if (obj.length <= 0) {
    }
    alloc_bytes(8)[0 << 3] = obj.array[0].y;
    0++;
    // allocF64@57
    var y = allocF64(alloc_bytes(8), 1);
    // closure capture
    <construct0>().0 = obj;
    // closure capture
    <construct0>().1 = ppos;
    // closure capture
    <construct0>().2 = time;
    // closure capture
    <construct0>().3 = popObj;
    // closure capture
    <construct0>().4 = this;
    // closure capture
    <construct0>().5 = y;
    // closure : <none>@42381
    // waitUntil@10278
    this.game.globalEvents.waitUntil((dt: other, _: Float) -> {
      if (dt.5.length <= 0) {
        // __expand@196
        dt.5.__expand(0);
      }
      dt.5.bytes[0 << 3] = dt.5.bytes[0 << 3] - reg1 * 5;
      if (dt.5.length <= 0) {
      }
      // math_floor@619
      if (dt.0.length <= 0) {
      }
      dt.0.array[0].posChanged = true;
      if (dt.0.length <= 0) {
      }
      dt.0.array[0].y = math_floor(dt.5.bytes[0 << 3]);
      if (dt.2.length <= 0) {
        // __expand@196
        dt.2.__expand(0);
      }
      dt.2.bytes[0 << 3] = dt.2.bytes[0 << 3] + reg1;
      if (dt.2.length <= 0) {
      }
      if (dt.0.length <= 0) {
      }
      dt.0.array[0].alpha = dt.0.array[0].alpha - reg1 * 5;
      if (dt.0.length <= 0) {
      }
      if (dt.0.length <= 0) {
      }
      if (dt.0.array[0] != null) {
        if (dt.0.length <= 0) {
        }
        if (dt.0.array[0].parent != null) {
          if (dt.0.length <= 0) {
          }
          if (dt.0.length <= 0) {
          }
          dt.0.array[0].parent.visible(dt.0.array[0]);
        }
      }
      // pop@63
      var next = dt.1.waiting.pop();
      if (next == null) {
        // remove@74
        return true;
      }
      dt.3(next);
      return false;
    });
  }

  function playIntercom(id: <none>, isInit: <none>, _: other): Bool {
    isInit = if (isInit == null) {
      false;
    } else {
      isInit;
    };
    // get@532
    var il = this.playedIntercoms.get(mission);
    if (il == null) {
      // alloc_array@333
      // <none>@334
      il = <none>(alloc_array([missing expr], 0));
      // set@533
      this.playedIntercoms.set(mission, il);
    }
    // indexOf@75
    if (0 <= il.indexOf(id, null)) {
      return false;
    }
    // push@64
    if (isInit) {
      return false;
    }
    // get@532
    var inf = $Data.mission.byId.get(mission);
    while (inf.intercom.length > 0) {
      reg17++;
      if (inf.intercom.length <= 0) {
        var i = null;
      }
      i = inf.intercom.array[0];
      if (i.id == id) {
        // fromKind@1972
        // resolveMission@11400
        var m = this.game.me.progress.resolveMission(fromKind(mission));
        if (m == null) {
          var format = null;
        }
        // closure capture
        <construct0>().0 = m;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@42382
        format = (txt: other, _: <none>) -> {
          // formatText@12900
          return txt.1.game.state.missionManager.formatText(txt.0, reg1, null);
        };
        // closure capture
        <construct0>().0 = id;
        // closure capture
        <construct0>().1 = inf;
        // closure capture
        <construct0>().2 = i;
        // closure capture
        <construct0>().3 = this;
        // closure capture
        <construct0>().4 = format;
        // closure : <none>@42383
        // waitUntil@10278
        this.game.globalEvents.waitUntil((_: other, _: Float) -> {
          // isInMenu@13726
          if (!_.3.isInMenu()) {
            // hasLockedSequence@4967
          }
          if (_.3.game.hasLockedSequence()) {
            return false;
          }
          if (null == null) {
          } else {
            // closure : <none>@15766
          }
          // getWindow@13701
          var w = _.3.game.ui.getWindow(ui.win.$Intercom, null.<none>);
          if (w != null) {
            if (w != null) {
              if (w.parent != null) {
                w.parent.visible(w);
              }
            }
          }
          if (_.1.id == null) {
          }
          if (_.0 == null) {
          }
          return true;
        });
        return true;
      }
    }
    return false;
  }

  function playVO(id: <none>, event: <none>, _: <none>) {
    // get@532
    var e = this.game.allNpcs.get(npc);
    if (e == null) {
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Missing VO NPC #" + npc);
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
      logError("spacecraft", getVersion(), "Missing VO NPC #" + npc, false, new dynobj@10325(), null, null);
    }
    // alloc_array@333
    // <none>@334
    var dlg = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var extra = <none>(alloc_array([missing expr], 0));
    // __add__@21
    var idExtra = id + "Extra";
    while (e.props.dialog.length > 0) {
      reg31++;
      if (e.props.dialog.length <= 0) {
        var d = null;
      }
      d = e.props.dialog.array[0];
      // startsWith@15800
      if (startsWith(d.id, idExtra)) {
        // push@64
      }
      // startsWith@15800
      if (startsWith(d.id, id)) {
        // push@64
      }
    }
    if (dlg.length == 0) {
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Npc #" + npc + " has no dialog " + id);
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
      logError("spacecraft", getVersion(), "Npc #" + npc + " has no dialog " + id, false, new dynobj@10325(), null, null);
    }
    // random@386
    id = if (dlg.length <= random(dlg.length)) {
      null;
    } else {
      dlg.array[random(dlg.length)];
    };
    if (extra.length > 0) {
      // random@386
      if (random(20) == 0) {
        if (!ui.$GameUI.playVO_EXTRA_PLAYED) {
          ui.$GameUI.playVO_EXTRA_PLAYED = true;
          // random@386
          if (extra.length <= random(extra.length)) {
          }
          id = extra.array[random(extra.length)];
        }
      }
    }
    if (id == null) {
      return;
    }
    if (event == null) {
      // playSfx@13683
    }
    // __add__@21
    // __add__@21
    // set@533
    new haxe.ds.StringMap@137().set("DynamicKey", npc + "_" + id);
    if (event != null) {
    }
    // playSfx@13683
  }

  function getElements(parent: hl.types.ArrayObj, _: h2d.Object): hl.types.ArrayObj {
    // alloc_array@333
    // alloc_array@333
    // <none>@334
    alloc_array([missing expr], 1)[0] = <none>(alloc_array([missing expr], 0));
    // <none>@334
    var found = <none>(alloc_array([missing expr], 1));
    // shift@66
    var pattern = patterns.shift();
    // match@607
    if (!ui.$GameUI.MATCHER.match(pattern)) {
      // __add__@21
      // thrown@23
      throw thrown("Invalid pattern : " + pattern)
    }
    // matched@608
    var type = ui.$GameUI.MATCHER.matched(1);
    // matched@608
    var text = ui.$GameUI.MATCHER.matched(2);
    // matched@608
    var sidx = ui.$GameUI.MATCHER.matched(4);
    var idx = if (sidx == null) {
      -1;
    } else {
      // parseInt@389
      parseInt(sidx);
    };
    // closure capture
    <construct0>().0 = patterns;
    // closure capture
    <construct0>().1 = found;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@42384
    var match = (el: other, _: h2d.Object) -> {
      if (el.0.length > 0) {
        if (el.1.length <= 0) {
        }
        // copy@78
        // getElements@13747
        // concat@60
        if (el.1.length <= 0) {
          // __expand@84
          el.1.__expand(0);
        }
        el.1.array[0] = null.array[0].concat(el.2.getElements(el.0.copy(), reg1));
      } else {
        if (el.1.length <= 0) {
        }
        // push@64
      }
    };
    if (parent != null) {
    }
    // closure capture
    <construct0>().0 = type;
    // closure capture
    <construct0>().1 = text;
    // closure capture
    <construct0>().2 = match;
    // closure : <none>@42385
    if ((obj: other, _: h2d.Object) -> {
      // check@14
      if (h2d.$Object.check(reg1)) {
      }
      var el = null;
      if (el != null) {
      }
      if (null == null) {
        return;
      }
      if (obj.0 != null) {
        if (obj.0.length == 1) {
          // string_compare@2484
        }
      }
      if (string_compare(obj.0.bytes, "#", obj.0.length) != 0) {
        if (obj.0 != null) {
          if (obj.0.length == 1) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(obj.0.bytes, ".", obj.0.length) != 0) {
        if (reg4.dom.component.name == obj.1) {
          obj.2(el);
        }
      } else {
        // toString@18093
        if (toString(reg4.dom.id) == obj.1) {
          obj.2(el);
        }
        // getClasses@3790
        var cl = el.dom.getClasses().iterator();
        while (cl.hasNext()) {
          cl = cl.next();
          // toString@18093
          if (toString(cl) == obj.1) {
            obj.2(el);
            break;
          }
        }
      }
    } == null) {
    } else {
      // closure : <none>@42386
    }
    // findAll@3094
    if (idx != null) {
    }
    if (idx != -1) {
      // alloc_array@333
      if (found.length <= 0) {
      }
      if (found.array[0].length <= idx) {
      }
      alloc_array([missing expr], 1)[0] = found.array[0].array[idx];
      // <none>@334
      return <none>(alloc_array([missing expr], 1));
    }
    if (found.length <= 0) {
    }
    return found.array[0];
  }
}

class ui.$GameUI extends hl.Class {
  var playVO_EXTRA_PLAYED: Bool;
  var MATCHER: EReg;

  dynamic function __constructor__() {
    this.playedIntercoms = new haxe.ds.StringMap@137();
    this.hadMenuOpenLastUpdate = false;
    // alloc_array@333
    // <none>@334
    this.delayPopup = <none>(alloc_array([missing expr], 0));
    this.game = $Game._inst;
    this.chat = new ui.win.Chat@2247();
    // __constructor__@13721
    __constructor__(this, this.game.s2d);
  }
}

static function <none>(w: ui.win.menu.MenuWindow): Bool {
  return w.visible;
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(o: other, _: h2d.Object) {
  if (o.0.length <= 0) {
    // __expand@84
    o.0.__expand(0);
  }
  o.0.array[0] = reg1;
  if (o.0.length <= 0) {
  }
  var sz = o.0.array[0].parentContainer(null, null);
  // math_round@16697
  if (o.0.length <= 0) {
  }
  o.0.array[0].posChanged = true;
  if (o.0.length <= 0) {
  }
  o.0.array[0].x = math_round(o.1.x - sz.xMin + sz.xMax * 0.5);
  // math_round@16697
  if (o.0.length <= 0) {
  }
  o.0.array[0].posChanged = true;
  if (o.0.length <= 0) {
  }
  o.0.array[0].y = math_round(o.1.y - sz.yMax);
  if (o.0.length <= 0) {
  }
  o.3.rootPopups.x(o.0.array[0]);
  if (o.2.length <= 0) {
    // __expand@196
    o.2.__expand(0);
  }
  o.2.bytes[0 << 3] = 0;
  if (o.0.length <= 0) {
  }
  // check@14
  var it = if (ui.comp.$ItemPopup.check(o.0.array[0])) {
    o.0.array[0];
  } else {
    null;
  };
  if (it != null) {
    if (o.2.length <= 0) {
      // __expand@196
      o.2.__expand(0);
    }
    o.2.bytes[0 << 3] = o.2.bytes[0 << 3] - it.flows.length - 1;
  }
}

static function <none>(dt: other, _: Float): Bool {
  if (dt.5.length <= 0) {
    // __expand@196
    dt.5.__expand(0);
  }
  dt.5.bytes[0 << 3] = dt.5.bytes[0 << 3] - reg1 * 5;
  if (dt.5.length <= 0) {
  }
  // math_floor@619
  if (dt.0.length <= 0) {
  }
  dt.0.array[0].posChanged = true;
  if (dt.0.length <= 0) {
  }
  dt.0.array[0].y = math_floor(dt.5.bytes[0 << 3]);
  if (dt.2.length <= 0) {
    // __expand@196
    dt.2.__expand(0);
  }
  dt.2.bytes[0 << 3] = dt.2.bytes[0 << 3] + reg1;
  if (dt.2.length <= 0) {
  }
  if (dt.0.length <= 0) {
  }
  dt.0.array[0].alpha = dt.0.array[0].alpha - reg1 * 5;
  if (dt.0.length <= 0) {
  }
  if (dt.0.length <= 0) {
  }
  if (dt.0.array[0] != null) {
    if (dt.0.length <= 0) {
    }
    if (dt.0.array[0].parent != null) {
      if (dt.0.length <= 0) {
      }
      if (dt.0.length <= 0) {
      }
      dt.0.array[0].parent.visible(dt.0.array[0]);
    }
  }
  // pop@63
  var next = dt.1.waiting.pop();
  if (next == null) {
    // remove@74
    return true;
  }
  dt.3(next);
  return false;
}

static function <none>(txt: other, _: <none>): <none> {
  // formatText@12900
  return txt.1.game.state.missionManager.formatText(txt.0, reg1, null);
}

static function <none>(_: other, _: Float): Bool {
  // isInMenu@13726
  if (!_.3.isInMenu()) {
    // hasLockedSequence@4967
  }
  if (_.3.game.hasLockedSequence()) {
    return false;
  }
  if (null == null) {
  } else {
    // closure : <none>@15766
  }
  // getWindow@13701
  var w = _.3.game.ui.getWindow(ui.win.$Intercom, null.<none>);
  if (w != null) {
    if (w != null) {
      if (w.parent != null) {
        w.parent.visible(w);
      }
    }
  }
  if (_.1.id == null) {
  }
  if (_.0 == null) {
  }
  return true;
}

static function <none>(el: other, _: h2d.Object) {
  if (el.0.length > 0) {
    if (el.1.length <= 0) {
    }
    // copy@78
    // getElements@13747
    // concat@60
    if (el.1.length <= 0) {
      // __expand@84
      el.1.__expand(0);
    }
    el.1.array[0] = null.array[0].concat(el.2.getElements(el.0.copy(), reg1));
  } else {
    if (el.1.length <= 0) {
    }
    // push@64
  }
}

static function <none>(obj: other, _: h2d.Object) {
  // check@14
  if (h2d.$Object.check(reg1)) {
  }
  var el = null;
  if (el != null) {
  }
  if (null == null) {
    return;
  }
  if (obj.0 != null) {
    if (obj.0.length == 1) {
      // string_compare@2484
    }
  }
  if (string_compare(obj.0.bytes, "#", obj.0.length) != 0) {
    if (obj.0 != null) {
      if (obj.0.length == 1) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(obj.0.bytes, ".", obj.0.length) != 0) {
    if (reg4.dom.component.name == obj.1) {
      obj.2(el);
    }
  } else {
    // toString@18093
    if (toString(reg4.dom.id) == obj.1) {
      obj.2(el);
    }
    // getClasses@3790
    var cl = el.dom.getClasses().iterator();
    while (cl.hasNext()) {
      cl = cl.next();
      // toString@18093
      if (toString(cl) == obj.1) {
        obj.2(el);
        break;
      }
    }
  }
}

static function <none>(_: Function, _: h2d.Object): Dynamic {
  reg0(reg1);
  return null;
}

