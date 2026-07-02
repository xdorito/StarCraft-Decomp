// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class Game extends hxd.App {
  var mode: other;
  var host: mpman.net.Host;
  var state: st.GameState;
  var me: st.Player;
  var shake: gfx.CameraShakes;
  var ui: ui.GameUI;
  var cache: h3d.prim.ModelCache;
  var globalEvents: hxd.WaitEvent;
  var ctrl: ui.input.BaseController;
  var shipCtrl: ui.input.ship.ShipController;
  var persoCtrl: ui.input.persona.PersonaController;
  var physics: logic.CollisionManager;
  var audioContext: logic.AudioContext;
  var allNpcs: haxe.ds.StringMap;
  var preloading: Bool;
  var fx: gfx.FxManager;
  var ambiance: rfx.AmbianceManager;
  var bench: lib.Benchmark;
  var computeStatic: Bool;
  var planetPropsLibrary: h3d.scene.BatchLibrary;
  var baseLibrary: h3d.scene.BatchLibrary;
  var shipLibrary: h3d.scene.BatchLibrary;
  var params: other;
  var world: logic.gen.WorldLoader;
  var debugShapeManager: lib.debug.DebugShapeManager;
  var varWatcherView: shiro.debug.VarWatcherView;
  var sceneInspector: shiro.debug.SceneInspector;
  var batchInspector: shiro.debug.BatchInspector;
  var toAlive: hl.types.ArrayObj;
  var allStates: hl.types.ArrayObj;
  var allEntities: hl.types.ArrayObj;
  var worldEntities: hl.types.ArrayObj;
  var keyDowns: haxe.ds.IntMap;
  var lastSystem: ent.System;
  var lastInstanceID: Int;
  var lastPlanet: ent.Planet;
  var lastCheckPos: h3d.VectorImpl;
  var lastCheckMoving: Float;
  var latestPingTime: Float;
  var latestSentPings: hl.types.ArrayBytes_Float;
  var timeReference: Float;
  var nextRT: Float;
  var lastLiveEvent: Float;
  var commands: hl.types.ArrayObj;
  var hotkeys: hl.types.ArrayObj;
  var cursorLocked: other;
  var needSyncWorld: Bool;
  var autoReconnect: Bool;
  var status: other;
  var hasFocus: Bool;
  var lockCheckWorld: Bool;
  var cells: hl.types.ArrayObj;
  var discovery: logic.ClientLocalDiscovery;
  var resolution: hl.types.ArrayObj;
  var speedLevels: hl.types.ArrayBytes_Float;
  var curSpeed: Int;
  var savedPosOrient: other;
  var rpcThrottler: lib.RpcThrottler;
  static var onOutOfMem_FIRST: Bool;
  static var reportLeak_REPORTED: Bool;
  static var _inst: Game;

  static function get_inst(): Game {
    return $Game._inst;
  }

  static function formatKeyName(s: <none>): <none> {
    if (s != null) {
    }
    // __add__@21
    // __add__@21
    return "<key>[" + $Texts.ui_not_assigned + "]</key>";
  }

  static function __constructor__(params: Game, _: other) {
    this.curSpeed = 4;
    // alloc_bytes@14396
    alloc_bytes(72)[0 << 3] = 0;
    0++;
    alloc_bytes(72)[0 << 3] = 0.1;
    0++;
    alloc_bytes(72)[0 << 3] = 0.25;
    0++;
    alloc_bytes(72)[0 << 3] = 0.5;
    0++;
    alloc_bytes(72)[0 << 3] = 1;
    0++;
    alloc_bytes(72)[0 << 3] = 1.5;
    0++;
    alloc_bytes(72)[0 << 3] = 2;
    0++;
    alloc_bytes(72)[0 << 3] = 4;
    0++;
    alloc_bytes(72)[0 << 3] = 8;
    0++;
    // allocF64@57
    this.speedLevels = allocF64(alloc_bytes(72), 9);
    // alloc_array@333
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 2] = 1366;
    0++;
    alloc_bytes(8)[0 << 2] = 768;
    0++;
    // allocI32@53
    alloc_array([missing expr], 4)[0] = allocI32(alloc_bytes(8), 2);
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 2] = 1920;
    0++;
    alloc_bytes(8)[0 << 2] = 1080;
    0++;
    // allocI32@53
    alloc_array([missing expr], 4)[1] = allocI32(alloc_bytes(8), 2);
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 2] = 2560;
    0++;
    alloc_bytes(8)[0 << 2] = 1440;
    0++;
    // allocI32@53
    alloc_array([missing expr], 4)[2] = allocI32(alloc_bytes(8), 2);
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 2] = 3840;
    0++;
    alloc_bytes(8)[0 << 2] = 2160;
    0++;
    // allocI32@53
    alloc_array([missing expr], 4)[3] = allocI32(alloc_bytes(8), 2);
    // <none>@334
    this.resolution = <none>(alloc_array([missing expr], 4));
    // alloc_array@333
    // <none>@334
    this.cells = <none>(alloc_array([missing expr], 0));
    this.lockCheckWorld = false;
    this.autoReconnect = false;
    this.needSyncWorld = false;
    // alloc_array@333
    // <none>@334
    this.hotkeys = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.commands = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocF64@57
    this.latestSentPings = allocF64(alloc_bytes(0), 0);
    this.lastCheckMoving = -1000000000;
    this.keyDowns = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.worldEntities = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.allEntities = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.allStates = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.toAlive = <none>(alloc_array([missing expr], 0));
    this.computeStatic = false;
    this.preloading = false;
    this.params = params;
    // closure : <none>@14397
    this.rpcThrottler = new lib.RpcThrottler@2378(this.<none>);
    // __constructor__@2510
    __constructor__(this);
  }

  static function getKeyNameFromInputKind(inputKind: <none>): <none> {
    // getKeyCode@14394
    var keyCode = getKeyCode(inputKind, null);
    // getKeyName@14395
    if (getKeyName(keyCode) != null) {
    }
    // __add__@21
    // __add__@21
    return "<key>[" + $Texts.ui_not_assigned + "]</key>";
  }

  static function onOutOfMem() {
    if (!$Game.onOutOfMem_FIRST) {
    }
    if ($Main.PREFS.trackGpuAlloc) {
      $Game.onOutOfMem_FIRST = false;
      var mem = h3d.$Engine.CURRENT.mem;
      var save = null;
      if ($Main.PREFS.trackGpuAlloc) {
        // allocStats@2688
        var stats = mem.allocStats();
        // allocStatsFormat@14282
        // ofString@368
        save = {data: ofString(allocStatsFormat(stats), null), filename: "gpudump.txt"};
      }
      // stats@2687
      if (false == null) {
      }
      if (true) {
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "GPU Memory full");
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
      }
      shiro.online.$Log.maxErrorCount = 10;
      if (reg19 == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), "GPU Memory full", false, new dynobj@10325(), save, null);
      if (!true) {
        shiro.online.$Log.errorCount--;
        shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
      }
      $Main.PREFS.trackGpuAlloc = !$Main.PREFS.trackGpuAlloc;
      savePrefs();
    }
    // thrown@23
    throw thrown("Out of GPU memory")
  }

  static function set_inst(v: Game): Game {
    $Game._inst = v;
    return v;
  }

  function get_game(): Game {
    return this;
  }

  function get_ship(): ent.Ship {
    return this.me.currentShip;
  }

  function get_controller(): ent.MovingObject {
    if (this.me.currentShip != null) {
      return this.me.currentShip;
    }
    return this.me.persona;
  }

  function get_currentInput(): ui.input.Input {
    if (this.ctrl != null) {
      return this.ctrl.currentInput;
    }
    return null;
  }

  function init() {
    // closure : onOutOfMem@4912
    this.engine.mem.errorOutOfMemory = () -> {
      if (!$Game.onOutOfMem_FIRST) {
      }
      if ($Main.PREFS.trackGpuAlloc) {
        $Game.onOutOfMem_FIRST = false;
        var mem = h3d.$Engine.CURRENT.mem;
        var save = null;
        if ($Main.PREFS.trackGpuAlloc) {
          // allocStats@2688
          var stats = mem.allocStats();
          // allocStatsFormat@14282
          // ofString@368
          save = {data: ofString(allocStatsFormat(stats), null), filename: "gpudump.txt"};
        }
        // stats@2687
        if (false == null) {
        }
        if (true) {
          // __add__@21
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 101;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace("[ERROR] " + "GPU Memory full");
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
        }
        shiro.online.$Log.maxErrorCount = 10;
        if (reg19 == null) {
        }
        // fillExtra@14389
        fillExtra(new dynobj@10325());
        // aggregate@14390
        aggregate("stats.errors.sum", 1);
        // logError@14303
        logError("spacecraft", getVersion(), "GPU Memory full", false, new dynobj@10325(), save, null);
        if (!true) {
          shiro.online.$Log.errorCount--;
          shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
        }
        $Main.PREFS.trackGpuAlloc = !$Main.PREFS.trackGpuAlloc;
        savePrefs();
      }
      // thrown@23
      throw thrown("Out of GPU memory")
    };
    if (this.params.reconnect) {
    }
    this.status = [unknown enum variant];
    this.params.reconnect = false;
    this.cache = get().modelCache;
    this.mode = Game(this);
    // set_value@14402
    $Game._inst = this;
    this.globalEvents = new hxd.WaitEvent@1124();
    this.ui = new ui.GameUI@2223();
    this.fx = new gfx.FxManager@2339();
    this.ambiance = new rfx.AmbianceManager@2340(this.s3d);
    initQualityPrefs();
    // applyWindowChanges@14404
    applyWindowChanges(this);
    this.s2d.ctx.defaultSmooth = true;
    if (this.s3d == null) {
    } else {
      if (this.s3d. == null) {
        this.s3d. = this.s3d;
      }
    }
    // removeScene@3063
    this.sevents.removeScene(this.s3d);
    if (new VirtualScene@10365(this) == null) {
    } else {
      if (new VirtualScene@10365(this). == null) {
        new VirtualScene@10365(this). = new VirtualScene@10365(this);
      }
    }
    // addScene@3062
    this.sevents.addScene(new VirtualScene@10365(this), null);
    if ($Main.PREFS.soundDebug) {
      if (get_isAdmin()) {
        shiro.audio.$SoundObject.DEBUG = $Main.PREFS.soundDebug;
      }
    }
    // initBatchLibraries@4923
    this.initBatchLibraries();
    this.physics = new logic.CollisionManager@1987();
    // loadWorld@4928
    this.loadWorld();
    // connect@4938
    this.connect();
    // initRender@4929
    this.initRender();
    this.debugShapeManager = new lib.debug.DebugShapeManager@2349(this);
  }

  function initBatchLibraries() {
    // disposeBatchLibraries@4924
    this.disposeBatchLibraries();
    this.planetPropsLibrary = new h3d.scene.BatchLibrary@1196(false, null);
    this.baseLibrary = new h3d.scene.BatchLibrary@1196(null, null);
    this.shipLibrary = new h3d.scene.BatchLibrary@1196(null, null);
    if ($Main.PREFS.shipBatching) {
      while ($Data.item.all.length > 0) {
        reg14++;
        if ($Data.item.all.length <= 0) {
          var item = null;
        }
        item = $Data.item.all.array[0];
        // get_type@1433
        // isTypeMatching@14417
        if (isTypeMatching(get_type(item), "ShipElement")) {
          if (item.visual.model != null) {
            // load@11797
            // toPrefab@11790
            var p = hxd.res.$Loader.currentInstance.load(item.visual.model).toPrefab().reloadedVersion();
            var obj = new h3d.scene.Object@653(null);
            // fromObject3D@14418
            // getMeshes@3905
            while (obj.getMeshes(null).length > 0) {
              if (obj.getMeshes(null).length <= 0) {
                var m = null;
              }
              m = obj.getMeshes(null).array[0];
              0++;
              // check@14
              if (h3d.prim.$HMDModel.check(m.primitive)) {
                var hmd = m.primitive;
              }
              hmd = null;
              if (hmd != null) {
                // addModel@5844
                this.shipLibrary.addModel(hmd);
              }
            }
          }
        }
      }
    }
  }

  function disposeBatchLibraries() {
    if (this.planetPropsLibrary != null) {
      // dispose@5845
      this.planetPropsLibrary.dispose();
    }
    this.planetPropsLibrary = null;
    if (this.baseLibrary != null) {
      // dispose@5845
      this.baseLibrary.dispose();
    }
    this.baseLibrary = null;
    if (this.shipLibrary != null) {
      // dispose@5845
      this.shipLibrary.dispose();
    }
    this.shipLibrary = null;
  }

  function gotoServer(addr: <none>, _: <none>) {
    this.params.sid = sid;
    this.params.serverId = addr;
    this.status = [unknown enum variant];
  }

  function netEvent(value: <none>, _: other) {
    // isDebug@14255
    if (!$Main.CNX.isDebug()) {
      // alloc_array@333
      alloc_array([missing expr], 4)[0] = this.params.region;
      alloc_array([missing expr], 4)[1] = this.params.realmId;
      alloc_array([missing expr], 4)[2] = this.params.sid;
      alloc_array([missing expr], 4)[3] = id;
      // <none>@334
      // join@61
      var path = <none>(alloc_array([missing expr], 4)).join(".");
      if (value == null) {
        // __add__@21
        // set@14419
        set(path + ".sum", 1);
      } else {
        // set@14419
        set(path, value);
      }
    }
  }

  function switchServer() {
    if (this.status != [unknown enum variant]) {
      return;
    }
    if (this.params.reconnect) {
      return;
    }
    this.params.reconnect = true;
    // closure : <none>@14420
    // delay@2867
  }

  function loadWorld() {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var lookupPrefab = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = lookupPrefab;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@14425
    if (lookupPrefab.length <= 0) {
      // __expand@84
      lookupPrefab.__expand(0);
    }
    lookupPrefab.array[0] = (p: other, _: hrt.prefab.Prefab) -> {
      // getCdbType@4796
      if (reg1.getCdbType() == "element") {
        var inf = reg1.props;
        // check@14
        var npc = if (prefab.$Npc.check(reg1)) {
          reg1;
        } else {
          null;
        };
        if (npc != null) {
          // set@533
          p.1.allNpcs.set(inf.id, npc);
        }
      }
      if (reg1._children != null) {
      }
      if (hrt.prefab.$Prefab.NULL_CHILDREN != null) {
        if (reg1._children != null) {
        }
      }
      var c = new haxe.iterators.ArrayIterator@8845(reg17);
      while (c.hasNext()) {
        c = c.next();
        if (p.0.length <= 0) {
        }
        p.0.array[0](c);
      }
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    var addRec = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = lookupPrefab;
    // closure capture
    <construct0>().1 = addRec;
    // closure : <none>@14464
    if (addRec.length <= 0) {
      // __expand@84
      addRec.__expand(0);
    }
    addRec.array[0] = (path: other, _: <none>) -> {
      // load@14468
      while (load(reg1).entry.<field7>().l > load(reg1).entry.<field7>().i) {
        reg8++;
        load(reg1).entry.<field7>().i = reg8;
        if (load(reg1).entry.<field7>().a.length <= load(reg1).entry.<field7>().i) {
          var f = null;
        }
        f = load(reg1).entry.<field7>().a.array[load(reg1).entry.<field7>().i];
        if (f.<field8>()) {
          if (path.1.length <= 0) {
          }
          // __add__@21
          // __add__@21
          path.1.array[0](reg1 + "/" + f.name);
          continue;
        }
        // get_extension@3432
        if (f.get_extension() == "prefab") {
          // load@14468
          // to@11792
          var p = load(f.<field10>()).to(hrt.prefab.$Resource).reloadedVersion();
          if (path.0.length <= 0) {
          }
          path.0.array[0](p);
        }
      }
    };
    this.allNpcs = new haxe.ds.StringMap@137();
    if (addRec.length <= 0) {
    }
    addRec.array[0]("content");
  }

  function initRender() {
    var renderer = new gfx.Renderer@10392();
    // set_renderer@3967
    renderer.isMainRenderer = true;
    // initSpacecraftGlobals@14517
    renderer.initSpacecraftGlobals();
    // syncAmbiance@13120
    this.ambiance.syncAmbiance();
    clearCache();
  }

  function render(_: h3d.Engine) {
    if (this.computeStatic) {
      while (this.worldEntities.length > 0) {
        if (this.worldEntities.length <= 0) {
          e = null;
        }
        e = this.worldEntities.array[0];
        0++;
        e.<field71>();
      }
      // computeStatic@3978
      this.s3d.computeStatic();
      this.computeStatic = false;
      while (this.worldEntities.length > 0) {
        if (this.worldEntities.length <= 0) {
          e = null;
        }
        e = this.worldEntities.array[0];
        0++;
        e.<field71>();
      }
    }
    // processAmbianceEffects@13128
    this.ambiance.processAmbianceEffects();
    // render@2517
    this.render(e);
    // removeAmbianceEffects@13129
    this.ambiance.removeAmbianceEffects();
    if (this.bench != null) {
      // end@13102
      this.bench.end();
    }
    if (null == null) {
    } else {
      // closure : <none>@14762
    }
    // getWindow@13701
    var profileWin = this.ui.getWindow(ui.win.debug.$ProfileInfo, null.<none>);
    if (profileWin != null) {
      if (profileWin.fpsGraph != null) {
        // end@14746
        profileWin.fpsGraph.end();
      }
    }
  }

  function getCell(y: Float, z: Float, _: Float): gfx.Cell {
    // math_floor@619
    var X = math_floor(x / 1000);
    // math_floor@619
    var Y = math_floor(y / 1000);
    // math_floor@619
    var Z = math_floor(z / 1000);
    while (this.cells.length > 0) {
      if (this.cells.length <= 0) {
        var cell = null;
      }
      cell = this.cells.array[0];
      0++;
      // compare@12259
      if (cell.compare(X, Y, Z)) {
        return cell;
      }
    }
    cell = new gfx.Cell@10358(this.s3d, X, Y, Z);
    return cell;
  }

  function setSceneCursor(y: Float, lock: Float, _: Bool) {
    if (lock) {
      // setMousePos@3060
      this.sevents.setMousePos(x, y);
      // setCursorPos@2968
      getInstance().setCursorPos(x, y, null);
      if (this.cursorLocked != null) {
        this.cursorLocked.x = x;
        this.cursorLocked.y = y;
        return;
      }
      this.cursorLocked = {x: x, y: y};
    } else {
      if (this.cursorLocked != null) {
        // setCursorPos@2968
        getInstance().setCursorPos(this.cursorLocked.x, this.cursorLocked.y, null);
        this.cursorLocked = null;
      }
    }
  }

  function getTime(): Float {
    return this.state.time;
  }

  function log(pos: <none>, _: other) {
    // __add__@21
    trace("[GAME] " + str);
  }

  function onResize() {
    // onResize@13710
    this.ui.onResize();
  }

  function onCdbReload() {
    reload();
    // onCdbReload@13694
    this.ui.onCdbReload();
    onCdbReload();
    onCdbReload();
    clearCache();
    if (this.ctrl != null) {
      this.ctrl.currentPlanet();
      // onCdbReload@13511
      this.shipCtrl.onCdbReload();
      // onCdbReload@13180
      this.persoCtrl.onCdbReload();
    }
    while (this.allStates.length > 0) {
      if (this.allStates.length <= 0) {
        var s = null;
      }
      s = this.allStates.array[0];
      0++;
      s.<field30>();
    }
  }

  function getConnectWin(_: other): ui.win.ConnectingDialog {
    create = if (create == null) {
      true;
    } else {
      create;
    };
    if (null == null) {
    } else {
      // closure : <none>@14781
    }
    // getWindow@13701
    var cnx = this.ui.getWindow(ui.win.$ConnectingDialog, null.<none>);
    if (cnx == null) {
      if (create) {
        cnx = new ui.win.ConnectingDialog@10411();
      }
    }
    return cnx;
  }

  function connect() {
    this.params.reconnect = false;
    // getConnectWin@4937
    var sid = this.params.serverId;
    this.host = new mpman.net.Host@2194();
    if (sid == null) {
    }
    // __add__@21
    new dynobj@10325()["fileName"] = "src/Game.hx";
    new dynobj@10325()["lineNumber"] = 405;
    new dynobj@10325()["className"] = "Game";
    new dynobj@10325()["methodName"] = "connect";
    trace("Connecting to server " + sid);
    // closure : <none>@14782
    this.host.onInvalidSignature = reg1.<none>;
    sid = reg13;
    // getPlatform@14801
    if (getPlatform(sid).constructorIndex == 15) {
      var ids = getPlatform(sid).0;
      while (ids.length > 0) {
        if (ids.length <= 0) {
          var id = null;
        }
        id = ids.array[0];
        0++;
        // getPlatform@14801
        switch (getPlatform(id).constructorIndex) {
          case 1:
            // hasSysArg@14208
            if (hasSysArg("steam")) {
              sid = id;
              break;
            }
          case 9:
            // hasSysArg@14208
            if (hasSysArg("ws")) {
              sid = sid;
              break;
            }
        }
      }
    }
    // closure : <none>@14802
    // isDebug@14255
    // connect@13061
    this.host.connect(sid, this.<none>, $Main.CNX.isDebug());
    // closure : <none>@14806
    if (this.<none> == null) {
    } else {
      // closure : <none>@14807
    }
    this.host.onMessage = this.<none>.<none>;
    // closure : <none>@14808
    this.host.onFullSync = this.<none>;
    // closure : <none>@14813
    this.host.onUnregister = this.<none>;
  }

  function ping() {
    // push@166
    // sendMessage@5259
    this.host.sendMessage([unknown enum variant], null);
  }

  function syncWorldData() {
    // loadForPlayer@12665
    this.world.loadForPlayer(this.me);
  }

  function throttle(key: st.State, callb: Int, _: Function): Bool {
    if (this.rpcThrottler.scope) {
      this.rpcThrottler.scope = false;
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Throttle within throttle not supported");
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
      logError("spacecraft", getVersion(), "Throttle within throttle not supported", false, new dynobj@10325(), null, null);
    }
    this.rpcThrottler.scope = true;
    this.rpcThrottler.scopeKey = key;
    if (!this.rpcThrottler.allowSend) {
    }
    if (st.__host == null) {
      if (callb()) {
        // onRPC@4988
        this.rpcThrottler.onRPC(st);
      }
    } else {
      st.__host = null;
      if (callb()) {
        // onRPC@4988
        this.rpcThrottler.onRPC(st);
      }
      st.__host = st.__host;
    }
    this.rpcThrottler.scope = false;
    return false;
  }

  function initWorld() {
    this.world = new logic.gen.WorldLoader@2209(null);
    // syncWorldData@4940
    this.syncWorldData();
    this.shipCtrl = new ui.input.ship.ShipController@2289();
    this.persoCtrl = new ui.input.persona.PersonaController@2324();
    this.discovery = new logic.ClientLocalDiscovery@2377();
    this.shake = new gfx.CameraShakes@2215();
    // getCurrentController@4970
    this.ctrl = this.getCurrentController();
    // closure : onEvent@4961
    // addEventListener@3964
    this.s3d.addEventListener(this.onEvent);
    if ($Main.PREFS.fov != null) {
    }
    this.s3d.camera.fovY = $Const.CameraFov;
    // closure : onGlobalEvent@4960
    // addEventTarget@2960
    getInstance().addEventTarget(this.onGlobalEvent);
    this.nextRT = this.state.time;
    this.audioContext = new logic.AudioContext@2338();
    this.computeStatic = true;
    // checkWorld@4964
    this.checkWorld();
    // clientRegularUpdate@12886
    this.state.missionManager.clientRegularUpdate(0);
    // init@13725
    this.ui.init();
    // parseHotkeys@4976
    this.parseHotkeys();
    // syncControllers@4971
    this.syncControllers(true);
    this.status = [unknown enum variant];
  }

  function dispose() {
    // dispose@2520
    this.dispose();
    // dispose@13684
    this.ui.dispose();
    // dispose@13154
    this.fx.dispose();
    if (this.host != null) {
      // dispose@13063
      this.host.dispose();
    }
    // disposeBatchLibraries@4924
    this.disposeBatchLibraries();
    var win = getInstance();
    // set_mouseMode@2979
    // closure : onGlobalEvent@4960
    // removeEventTarget@2961
    win.removeEventTarget(this.onGlobalEvent);
    if (this.audioContext != null) {
      // dispose@13167
      this.audioContext.dispose();
    }
    // stopAll@14814
    stopAll(null, null);
    if (this.sceneInspector != null) {
      // dispose@12491
      this.sceneInspector.dispose();
      this.sceneInspector = null;
    }
    if (this.batchInspector != null) {
      // dispose@12284
      this.batchInspector.dispose();
      this.batchInspector = null;
    }
    if (this.varWatcherView != null) {
      // dispose@12567
      this.varWatcherView.dispose();
      this.varWatcherView = null;
    }
    // alloc_array@333
    // <none>@334
    this.cells = <none>(alloc_array([missing expr], 0));
    if ($Game._inst == this) {
      $Game._inst = null;
    }
  }

  function getAmbiance(): hrt.prefab.Resource {
    // isOfType@387
    if (isOfType(this.ctrl, ui.input.editor.$EditorController)) {
      // loadCache@11798
      return get_loader().loadCache("prefabs/lighting/hangar.prefab", hrt.prefab.$Resource);
    }
    if (this.ctrl != null) {
      if (this.ctrl.currentInput()) {
        // getCurrentBuilding@4959
        var building = this.getCurrentBuilding();
        if (building != null) {
        }
        if (null != null) {
          return null;
        }
        // loadCache@11798
        return get_loader().loadCache("prefabs/lighting/interior.prefab", hrt.prefab.$Resource);
      }
    }
    // loadCache@11798
    return get_loader().loadCache("prefabs/lighting/space.prefab", hrt.prefab.$Resource);
  }

  function isShipEditor(): Bool {
    // isOfType@387
    return isOfType(this.ctrl, ui.input.editor.$EditorController);
  }

  function isInterior(): Bool {
    if (this.ctrl != null) {
    }
    if (this.ctrl.currentInput()) {
    }
    return false;
  }

  function isDocked(_: ent.Building): Bool {
    // check@14
    var sta = if (ent.b.$Station.check(b)) {
      b;
    } else {
      null;
    };
    if (sta == null) {
      return false;
    }
    if (this.ctrl != null) {
      if (this.ctrl == this.shipCtrl) {
        if (this.shipCtrl.ship != null) {
          // isDocked@9048
        }
      }
    }
    if (this.shipCtrl.ship.isDocked(sta)) {
    }
    return false;
  }

  function getIconKeyCode(_: <none>): <none> {
    // getIconInput@15758
    // getKeyCode@4949
    return this.getKeyCode(getIconInput(iconKind), null);
  }

  function getKeyCode(keyName: <none>, _: <none>): <none> {
    if (inputKind != null) {
      // getKeyNameFromInputKind@4914
      return getKeyNameFromInputKind(inputKind);
    }
    // resolve@551
    var sk = $Data.skill.resolve(keyName, true, true);
    if (sk != null) {
      // getInput@13873
      var input = this.ui.skillBar.getInput(sk.id);
      if (input != null) {
        // getKeyNameFromInputKind@4914
        var k = getKeyNameFromInputKind(input);
        if (sk.id == "Mine") {
          k = $Texts.ctrl_alt_mouse({key: k, mouse: "LeftMouseButton"});
        }
        return k;
      }
    }
    // resolve@551
    input = $Data.input.resolve(keyName, true, true);
    if (input != null) {
      // getKeyCode@4949
      return this.getKeyCode(input.id, null);
    }
    if (null != null) {
    }
    // __add__@21
    // __add__@21
    return "<key>[" + $Texts.ui_not_assigned + "]</key>";
  }

  function isPressed(force: <none>, _: other): Bool {
    force = if (force == null) {
      false;
    } else {
      force;
    };
    if (act == "Action") {
      if (!force) {
        if (null == null) {
        } else {
          // closure : <none>@15766
        }
        // getWindow@13701
        if (this.ui.getWindow(ui.win.$Intercom, null.<none>) != null) {
          return false;
        }
      }
    }
    // isPressed@15767
    return isPressed(act);
  }

  function isDown(_: <none>): Bool {
    // isDown@15768
    return isDown(act);
  }

  function isReleased(_: <none>): Bool {
    // isReleased@15769
    return isReleased(act);
  }

  function getEntity(f: hl.Class, outsideWorld: Function, _: other): ent.Entity {
    outsideWorld = if (outsideWorld == null) {
      false;
    } else {
      outsideWorld;
    };
    if (outsideWorld) {
    }
    while (this.worldEntities.length > 0) {
      if (this.worldEntities.length <= 0) {
        var e = null;
      }
      e = this.worldEntities.array[0];
      0++;
      // check@14
      if (cl.check(e)) {
        e = e;
      }
      e = null;
      if (e == null) {
        continue;
      }
      if (f(e)) {
        return e;
      }
    }
    return null;
  }

  function getEntities(f: hl.Class, outsideWorld: Function, _: other): hl.types.ArrayObj {
    outsideWorld = if (outsideWorld == null) {
      false;
    } else {
      outsideWorld;
    };
    // alloc_array@333
    // <none>@334
    var arr = <none>(alloc_array([missing expr], 0));
    if (outsideWorld) {
    }
    while (this.worldEntities.length > 0) {
      if (this.worldEntities.length <= 0) {
        var e = null;
      }
      e = this.worldEntities.array[0];
      0++;
      // check@14
      if (cl.check(e)) {
        e = e;
      }
      e = null;
      if (e == null) {
        continue;
      }
      if (f != null) {
      }
      if (f(e)) {
        // push@64
      }
    }
    return arr;
  }

  function getStates(f: hl.Class, _: Function): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var arr = <none>(alloc_array([missing expr], 0));
    while (this.allStates.length > 0) {
      if (this.allStates.length <= 0) {
        var s = null;
      }
      s = this.allStates.array[0];
      0++;
      // check@14
      if (cl.check(s)) {
        var st = s;
      }
      st = null;
      if (st != null) {
        if (f != null) {
        }
        if (f(st)) {
          // push@64
        }
      }
    }
    return arr;
  }

  function getPlanet(_: <none>): ent.Planet {
    if (this.state.quadrant.sectors == null) {
    }
    while (this.state.quadrant.sectors.array.length > 0) {
      reg9++;
      if (this.state.quadrant.sectors.array.length <= 0) {
        var sec = null;
      }
      sec = this.state.quadrant.sectors.array.array[0];
      if (sec.systems == null) {
      }
      while (sec.systems.array.length > 0) {
        reg10++;
        if (sec.systems.array.length <= 0) {
          var sys = null;
        }
        sys = sec.systems.array.array[0];
        if (sys.planets == null) {
        }
        while (sys.planets.array.length > 0) {
          reg16++;
          if (sys.planets.array.length <= 0) {
            var p = null;
          }
          p = sys.planets.array.array[0];
          if (p.<field86>() == pName) {
            return p;
          }
        }
      }
    }
    return null;
  }

  function getSystem(_: <none>): ent.System {
    if (this.state.quadrant.sectors == null) {
    }
    while (this.state.quadrant.sectors.array.length > 0) {
      reg9++;
      if (this.state.quadrant.sectors.array.length <= 0) {
        var sec = null;
      }
      sec = this.state.quadrant.sectors.array.array[0];
      if (sec.systems == null) {
      }
      while (sec.systems.array.length > 0) {
        reg10++;
        if (sec.systems.array.length <= 0) {
          var sys = null;
        }
        sys = sec.systems.array.array[0];
        // getName@5534
        if (sys.getName() == sysName) {
          return sys;
        }
      }
    }
    return null;
  }

  function getBuilding(sysName: <none>, _: <none>): ent.Building {
    // getSystem@4957
    var system = this.getSystem(sysName);
    if (system == null) {
      return null;
    }
    if (system.buildings == null) {
    }
    while (system.buildings.array.length > 0) {
      reg11++;
      if (system.buildings.array.length <= 0) {
        var b = null;
      }
      b = system.buildings.array.array[0];
      if (b.inf.id == null) {
      }
      // __add__@21
      if (b.inf.id + "" == bname) {
        return b;
      }
    }
    return null;
  }

  function getCurrentBuilding(): ent.Building {
    if (this.me.currentShip != null) {
    }
    if (this.me.persona != this.me.persona) {
      return null;
    }
    switch (this.me.persona.location.constructorIndex) {
      case 0:
        return null;
        var st = this.me.persona.location.0;
        return st;
        return null;
        var b = this.me.persona.location.0;
        return b;
    }
    return null;
  }

  function onGlobalEvent(_: hxd.Event) {
    switch (e.kind.constructorIndex) {
      case 8:
        if (this.ui != null) {
          // getFocus@3074
          if (this.sevents.getFocus() == null) {
            // exists@2581
            if (!this.keyDowns.exists(e.keyCode)) {
              // set@2579
              this.keyDowns.set(e.keyCode, true);
              // onGlobalKey@13715
              this.ui.onGlobalKey(e);
            }
          }
        }
      case 9:
        // remove@2582
    }
  }

  function onEvent(_: hxd.Event) {
    if (this.ctrl != null) {
    }
  }

  function reportLeak(arr: <none>, _: hl.types.ArrayDyn) {
    if ($Game.reportLeak_REPORTED) {
      return;
    }
    $Game.reportLeak_REPORTED = true;
    // debugGetAllStatesBreakdown@4963
    var names = this.debugGetAllStatesBreakdown();
    // __add__@21
    // __add__@21
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "Possible " + name + " leak detected");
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
    logError("spacecraft", getVersion(), "Possible " + name + " leak detected", false, new dynobj@10325(), null, null);
  }

  function debugGetAllStatesBreakdown(): hl.types.ArrayObj {
    var m = new haxe.ds.StringMap@137();
    while (this.allStates.length > 0) {
      if (this.allStates.length <= 0) {
        var s = null;
      }
      s = this.allStates.array[0];
      0++;
      // getClass@15771
      // getClassName@15770
      var name = getClassName(getClass(s));
      // get@532
      // set@533
      m.set(name, m.get(name) + 1);
    }
    // alloc_array@333
    // <none>@334
    if (m == null) {
    } else {
      if (m. == null) {
        m. = m;
      }
    }
    while (reg19.keys().hasNext()) {
      var k = reg19.keys().next();
      var n = m.get(k);
      // push@64
    }
    var values = <none>(alloc_array([missing expr], 0));
    // closure : <none>@15772
    if ((n1: other, n2: other) -> {
      return n1.n - n2.n;
    } == null) {
    } else {
      // closure : <none>@15773
    }
    // sort@68
    values.sort((n1: other, n2: other) -> {
      return n1.n - n2.n;
    }.<none>);
    // alloc_array@333
    // <none>@334
    var names = <none>(alloc_array([missing expr], 0));
    while (values.length > 0) {
      if (values.length <= 0) {
        var v = null;
      }
      v = values.array[0];
      0++;
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // push@64
    }
    return names;
  }

  function checkWorld() {
    if (this.lockCheckWorld) {
      return;
    }
    var sync = this.needSyncWorld;
    // makeAlive@13059
    this.host.makeAlive();
    if (this.toAlive.length > 0) {
      sync = true;
    }
    if (this.me.currentShip != null) {
    }
    if (this.me.persona.cinematicSystem != null) {
    }
    if (this.lastSystem == this.me.persona.currentSystem) {
      if (this.me.currentShip != null) {
      }
      if (this.lastInstanceID != this.me.persona.instanceID) {
      }
    }
    if (true) {
      sync = true;
    }
    if (!sync) {
    }
    if (this.lastPlanet != null) {
      if (this.me.currentShip != null) {
      } else {
        // getCurrentPlanet@10092
      }
      if (this.me.persona.getCurrentPlanet() == null) {
      }
    }
    if (false) {
      sync = true;
    }
    if (!sync) {
      if (this.me.currentShip != null) {
      } else {
        // getCurrentPlanet@10092
      }
      if (this.lastPlanet == this.me.persona.getCurrentPlanet()) {
        if (this.me.currentShip != null) {
        } else {
          // getCurrentPlanet@10092
        }
        if (this.me.persona.getCurrentPlanet() != null) {
        }
      }
    }
    if (false) {
      if (this.me.currentShip != null) {
      }
      var _this.x = this.me.persona.x;
      var _this.y = this.me.persona.y;
      var _this.z = this.me.persona.z;
      var checkDistance = $Const.SyncWorldCheckDistance;
      if (this.lastCheckPos != null) {
      }
    }
    if (true) {
      sync = true;
    }
    if (!sync) {
      this.lastCheckMoving = this.state.time;
      // closure : <none>@15774
      if ((e: ent.MovingObject) -> {
        if (e.wasSynchronized) {
          if (e.stateFlags && 2 != 0) {
          }
        }
        if (e.y() != false) {
        }
        return false;
      } == null) {
      } else {
        // closure : <none>@15775
      }
      // getEntity@4953
      var changed = this.getEntity(ent.$MovingObject, (e: ent.MovingObject) -> {
        if (e.wasSynchronized) {
          if (e.stateFlags && 2 != 0) {
          }
        }
        if (e.y() != false) {
        }
        return false;
      }.<none>, true);
      if (changed != null) {
        sync = true;
      }
    }
    if (sync) {
      // syncWorld@4965
      this.syncWorld();
    }
  }

  function syncWorld() {
    this.needSyncWorld = false;
    if (this.me.currentShip != null) {
    }
    if (this.me.persona.cinematicSystem != null) {
    }
    if (this.lastSystem != this.me.persona.currentSystem) {
      if (this.me.currentShip != null) {
      }
      if (this.me.persona.cinematicSystem != null) {
      }
      this.lastSystem = this.me.persona.currentSystem;
      this.discovery = new logic.ClientLocalDiscovery@2377();
      if (null == null) {
      } else {
        // closure : <none>@15776
      }
      // getEntities@4954
      while (this.getEntities(ent.$System, null.<none>, null).length > 0) {
        if (this.getEntities(ent.$System, null.<none>, null).length <= 0) {
          var e = null;
        }
        e = this.getEntities(ent.$System, null.<none>, null).array[0];
        0++;
        // dispose@5371
        e.dispose();
      }
    }
    if (this.me.currentShip != null) {
    }
    this.lastCheckPos = new h3d.VectorImpl@664(this.me.persona.x, this.me.persona.y, this.me.persona.z);
    if (this.me.currentShip != null) {
    }
    this.lastInstanceID = this.me.persona.instanceID;
    if (this.me.currentShip != null) {
    } else {
      // getCurrentPlanet@10092
    }
    this.lastPlanet = this.me.persona.getCurrentPlanet();
    while (this.toAlive.length > 0) {
      // shift@66
      var st = this.toAlive.shift();
      if (st.stateFlags && 1 != 0) {
        // string@388
        // __add__@21
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Duplicate state " + string(st));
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
        logError("spacecraft", getVersion(), "Duplicate state " + string(st), false, new dynobj@10325(), null, null);
      }
      st.stateFlags = st.stateFlags || 1;
      st.<field27>();
      // push@64
      // check@14
      if (ent.$Entity.check(st)) {
        e = st;
      }
      e = null;
      if (e != null) {
        // push@64
      }
    }
    // alloc_array@333
    // <none>@334
    var toInit = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    var toDispose = <none>(alloc_array([missing expr], 0));
    while (this.allStates.length > 0) {
      if (this.allStates.length <= 0) {
        var s = null;
      }
      s = this.allStates.array[0];
      0++;
      if (s.stateFlags && 2 != 0) {
        if (!s.<field25>()) {
          // push@64
        }
      }
    }
    while (toDispose.length > 0) {
      if (toDispose.length <= 0) {
        e = null;
      }
      e = toDispose.array[0];
      0++;
      e.<field26>();
    }
    while (this.allStates.length > 0) {
      if (this.allStates.length <= 0) {
        st = null;
      }
      st = this.allStates.array[0];
      0++;
      if (st.stateFlags && 2 == 0) {
        if (st.<field25>()) {
          // push@64
        }
      }
    }
    if (this.allStates.length > 30000) {
      // reportLeak@4962
      this.reportLeak("States", this.allStates);
    }
    if (this.allEntities.length > 30000) {
      // reportLeak@4962
      this.reportLeak("Entities", this.allEntities);
    }
    if (this.worldEntities.length > 30000) {
      // reportLeak@4962
      this.reportLeak("WorldEntities", this.worldEntities);
    }
    if (toInit.length == 0) {
      if (toDispose.length == 0) {
        return;
      }
    }
    // initGroup@5332
    initGroup(toInit, true, this.physics);
    while (this.worldEntities.length > 0) {
      if (this.worldEntities.length <= 0) {
        e = null;
      }
      e = this.worldEntities.array[0];
      0++;
      // configEntity@4984
      this.configEntity(e);
    }
    this.physics.dirty = true;
    this.preloading = $Main.PREFS.preload;
    if ($Main.PREFS.preload) {
      // alloc_array@333
      // <none>@334
      var toLoad = <none>(alloc_array([missing expr], 0));
      if (this.me.currentShip != null) {
      }
      var system = if (this.me.persona.cinematicSystem != null) {
        this.me.persona.cinematicSystem;
      } else {
        this.me.persona.currentSystem;
      };
      while (this.allEntities.length > 0) {
        if (this.allEntities.length <= 0) {
          e = null;
        }
        e = this.allEntities.array[0];
        0++;
        if (e.<field45>() == system) {
          if (e.stateFlags && 4 == 0) {
            e.stateFlags = e.stateFlags || 4;
            // push@64
          }
        }
      }
      if (toLoad.length > 0) {
        // run@15777
        new lib.Preload@10458().run(toLoad, [unknown enum variant]);
      }
      this.preloading = false;
    }
  }

  function measure(_: <none>) {
    if (this.bench != null) {
      // measure@13105
      this.bench.measure(id);
    }
  }

  function hasLockedSequence(): Bool {
    var ship = if (this.me != null) {
      this.me.lastShip;
    } else {
      null;
    };
    if (ship != null) {
      if (ship.sequence != null) {
        return true;
      }
    }
    if (this.ctrl != null) {
    }
    if (null != null) {
    }
    if (null) {
      return true;
    }
    if (null == null) {
    } else {
      // closure : <none>@15789
    }
    // getWindow@13701
    if (this.ui.getWindow(ui.win.$Confirm, null.<none>) != null) {
      return true;
    }
    return false;
  }

  function setCustomController(_: ui.input.BaseController) {
    if (this.ctrl != ctrl) {
      if (this.ctrl != null) {
        this.ctrl.defaultInput();
      }
    }
    this.ctrl = ctrl;
    ctrl.game();
    // check@14
    if (ui.input.$FreecamController.check(ctrl)) {
    }
    if (null != null) {
      return;
    }
    // syncAmbiance@13120
    this.ambiance.syncAmbiance();
  }

  function unsetCustomController(_: ui.input.BaseController) {
    if (this.ctrl != ctrl) {
      return;
    }
    if (this.ctrl != null) {
      this.ctrl.defaultInput();
    }
    this.ctrl = null;
    // syncControllers@4971
    this.syncControllers(null);
  }

  function getCurrentController(): ui.input.BaseController {
    if (this.me == null) {
      return this.persoCtrl;
    }
    switch (this.me.persona.location.constructorIndex) {
      default:
        return this.persoCtrl;
        if (this.me.currentShip == null) {
          if (this.ctrl == this.persoCtrl) {
            return this.persoCtrl;
          }
        }
        return this.shipCtrl;
        var room = this.me.persona.location.1;
        if (room && 63 == 62) {
          if (this.me.currentShip != null) {
            return this.shipCtrl;
          }
        }
        return this.persoCtrl;
        if (this.me.currentShip != null) {
          return this.shipCtrl;
        }
        return this.persoCtrl;
    }
  }

  function syncControllers(_: other) {
    if (!force) {
      if (this.ctrl != this.persoCtrl) {
        if (this.ctrl != this.shipCtrl) {
          if (this.ctrl != null) {
            return;
          }
        }
      }
    }
    // getCurrentController@4970
    var tctrl = this.getCurrentController();
    if (tctrl == this.ctrl) {
    }
    if (force) {
      var prev = this.ctrl;
      this.ctrl = tctrl;
      if (prev != null) {
        prev.defaultInput();
      }
      if (prev == this.persoCtrl) {
        if (this.ctrl == this.shipCtrl) {
          if (!force) {
            new dynobj@10325()["lock"] = false;
            // startTransition@13176
            this.ctrl.startTransition(1.5, new dynobj@10325());
          }
        }
      }
      this.ctrl.game();
      // syncAmbiance@13120
      this.ambiance.syncAmbiance();
    }
  }

  function setFov(_: Float) {
    if ($Main.PREFS.fov != null) {
    }
    if (fov == $Const.CameraFov) {
      return;
    }
    $Main.PREFS.fov = fov;
    savePrefs();
    this.s3d.camera.fovY = fov;
    if (this.me.currentShip != null) {
      if (this.shipCtrl != null) {
        // init@13600
        this.shipCtrl.cam.init();
      }
    }
  }

  function runCommand(_: other) {
    if (cmd.waiting) {
      return;
    }
    cmd.lastSend = this.state.time;
    cmd.waiting = true;
    // closure : <none>@15797
    cmd.onRun(cmd.<none>);
  }

  function startCommand(delay: Function, _: other): other {
    if (delay != null) {
    }
    // push@64
    // runCommand@4973
    this.runCommand({delay: 0.2, lastSend: 0, onRun: onRun, waiting: false});
    return {delay: 0.2, lastSend: 0, onRun: onRun, waiting: false};
  }

  function stopCommand(_: other) {
    // remove@74
  }

  function parseHotkeys() {
    // resize@83
    this.hotkeys.resize(0);
    // set@533
    new haxe.ds.StringMap@137().set("CTRL", 17);
    // set@533
    new haxe.ds.StringMap@137().set("ALT", 18);
    // set@533
    new haxe.ds.StringMap@137().set("SHIFT", 16);
    var validModifiers = new haxe.ds.StringMap@137();
    try {
      // getContent@15798
      var file = getContent("debugCommands.txt");
    }
    if (true) {
      file = "";
    } else {
      throw [missing expr]
    }
    // alloc_array@333
    // <none>@334
    // split@7
    while (file.split("
").length > 0) {
      if (file.split("
").length <= 0) {
      }
      0++;
      // trim@15799
      // push@64
    }
    var debugCommands = <none>(alloc_array([missing expr], 0));
    while (debugCommands.length > 0) {
      if (debugCommands.length <= 0) {
        var command = null;
      }
      command = debugCommands.array[0];
      0++;
      // split@7
      var c = command.split(" ");
      var hotkey = null;
      if (c.length <= c.length - 1) {
      }
      // startsWith@15800
      if (startsWith(c.array[c.length - 1], "[")) {
        // pop@63
        // toUpperCase@0
        hotkey = c.pop().toUpperCase();
        // join@61
        command = c.join(" ");
      }
      if (hotkey != null) {
        if (c.length <= 0) {
        }
        // exists@14168
        if (this.ui.console.exists(c.array[0])) {
          // substr@8
          var sanitized = hotkey.substr(1, hotkey.length - 2);
          // split@7
          var keys = sanitized.split("+");
          var len = keys.length;
          if (len != 0) {
          }
          if (len > 2) {
            // thrown@23
            throw thrown("Unsupported hotkey")
          }
          if (len == 2) {
            if (keys.length <= 0) {
            }
            // exists@534
            if (!validModifiers.exists(keys.array[0])) {
              // thrown@23
              throw thrown("Invalid modifier")
            }
            if (keys.length <= 0) {
            }
            // get@532
            var mod = validModifiers.get(keys.array[0]);
            if (keys.length <= 1) {
            }
            // charCodeAt@3
            // push@64
          }
          new dynobj@10325()["command"] = command;
          if (keys.length <= 0) {
          }
          // charCodeAt@3
          new dynobj@10325()["keyCode"] = keys.array[0].charCodeAt(0);
          // push@64
        }
      }
    }
  }

  function update(_: Float) {
    try {
      // doUpdate@4978
      this.doUpdate(dt);
    }
    // caught@2493
    // string@388
    // exceptionStack@14810
    new dynobj@10325()["rawStack"] = exceptionStack(null);
    if (true == null) {
    }
    if (true) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + string(caught([missing expr]).__exceptionMessage()));
      if (new dynobj@10325() != null) {
      }
      if (null != null) {
      }
      // toString@14286
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 102;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace(toString(callStack()));
    }
    shiro.online.$Log.maxErrorCount = 10;
    if (new dynobj@10325() == null) {
    }
    // fillExtra@14389
    fillExtra(new dynobj@10325());
    // aggregate@14390
    aggregate("stats.errors.sum", 1);
    // logError@14303
    logError("spacecraft", getVersion(), string(caught([missing expr]).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
    if (!true) {
      shiro.online.$Log.errorCount--;
      shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
    }
    if (false) {
      // thrown@23
      throw thrown(caught([missing expr]).__exceptionMessage())
    }
  }

  function doUpdate(_: Float) {
    // update@4986
    this.rpcThrottler.update(dt);
    if (this.state != null) {
      dt = dt * this.state.gameSpeed;
      this.rpcThrottler.syncTime = this.state.throttleTime;
    }
    if (this.status != [unknown enum variant]) {
      if (this.status != [unknown enum variant]) {
        // updateUI@13727
        this.ui.updateUI(dt);
        // update@10279
        this.globalEvents.update(dt);
        return;
      }
    }
    if (null == null) {
    } else {
      // closure : <none>@14762
    }
    // getWindow@13701
    var profileWin = this.ui.getWindow(ui.win.debug.$ProfileInfo, null.<none>);
    if (profileWin != null) {
      if (profileWin.fpsGraph != null) {
        // begin@14745
        profileWin.fpsGraph.begin();
      }
    }
    if (this.bench != null) {
      // begin@13099
      this.bench.begin(null);
    }
    var now = sys_time();
    if (this.timeReference != 0) {
      var frameDt = now - this.timeReference * this.state.gameSpeed;
      this.state.time = this.state.time + frameDt;
    }
    // update@10279
    this.globalEvents.update(dt);
    if (this.isDisposed) {
      return;
    }
    var RT = 0.25;
    while ([no condition]) {
      this.nextRT = this.nextRT + RT;
    }
    while (this.worldEntities.length > 0) {
      if (this.worldEntities.length <= 0) {
        var e = null;
      }
      e = this.worldEntities.array[0];
      0++;
      try {
        e.<field60>(RT);
      }
      // caught@2493
      // string@388
      // exceptionStack@14810
      new dynobj@10325()["rawStack"] = exceptionStack(null);
      if (true == null) {
      }
      if (true) {
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + string(caught(this.worldEntities.array[0]).__exceptionMessage()));
        if (new dynobj@10325() != null) {
        }
        if (null != null) {
        }
        // toString@14286
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 102;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace(toString(callStack()));
      }
      shiro.online.$Log.maxErrorCount = 10;
      if (new dynobj@10325() == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), string(caught(this.worldEntities.array[0]).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
      if (!true) {
        shiro.online.$Log.errorCount--;
        shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
      }
      if (false) {
        // thrown@23
        throw thrown(caught(this.worldEntities.array[0]).__exceptionMessage())
      }
    }
    // clientRegularUpdate@12886
    this.state.missionManager.clientRegularUpdate(RT);
    // netEvent@4926
    this.netEvent("live", null);
    // netEvent@4926
    this.netEvent("ping", this.latestPingTime * 1000);
    // ping@4939
    this.ping();
    this.lastLiveEvent = now;
    this.timeReference = now;
    // checkWorld@4964
    this.checkWorld();
    // update@12784
    this.state.update(dt);
    while (this.worldEntities.length > 0) {
      if (this.worldEntities.length <= 0) {
        e = null;
      }
      e = this.worldEntities.array[0];
      0++;
      try {
        e.<field70>(dt);
      }
      // caught@2493
      // string@388
      // exceptionStack@14810
      new dynobj@10325()["rawStack"] = exceptionStack(null);
      if (true == null) {
      }
      if (true) {
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + string(caught(this.worldEntities.array[0]).__exceptionMessage()));
        if (new dynobj@10325() != null) {
        }
        if (null != null) {
        }
        // toString@14286
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 102;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace(toString(callStack()));
      }
      shiro.online.$Log.maxErrorCount = 10;
      if (new dynobj@10325() == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), string(caught(this.worldEntities.array[0]).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
      if (!true) {
        shiro.online.$Log.errorCount--;
        shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
      }
      if (false) {
        // thrown@23
        throw thrown(caught(this.worldEntities.array[0]).__exceptionMessage())
      }
      e.<field71>();
    }
    if (this.shipCtrl.ship != null) {
    }
    if (null == null) {
      // syncControllers@4971
      this.syncControllers(null);
    }
    // update@14194
    this.shake.update(dt);
    this.ctrl.debug(dt);
    // updateCameraTransition@13179
    this.ctrl.updateCameraTransition(dt);
    // update@4123
    this.s3d.camera.update();
    if ($Main.PREFS.fov != null) {
      this.s3d.camera.fovY = $Main.PREFS.fov;
    }
    // update@12645
    this.debugShapeManager.update(dt);
    while (this.state.systems.length > 0) {
      if (this.state.systems.length <= 0) {
        var s = null;
      }
      s = this.state.systems.array[0];
      0++;
      if (this.ctrl != null) {
        if (this.ctrl.currentInput()) {
        }
      }
      // reposition@5556
      s.reposition(!false, dt);
    }
    // flush@5287
    this.host.flush();
    // getFocus@3074
    if (this.sevents.getFocus() != null) {
      this.hasFocus = true;
    } else {
      if (this.hasFocus) {
        // isPressed@15801
        if (isPressed(13)) {
          if (hxd.$Key.keyPressed.length <= 13) {
            // __expand@332
            hxd.$Key.keyPressed.__expand(13);
          }
          hxd.$Key.keyPressed.bytes[13 << 2]--;
          hxd.$Key.keyPressed.bytes[13 << 2] = hxd.$Key.keyPressed.bytes[13 << 2];
        }
        // isPressed@15801
        if (isPressed(108)) {
          if (hxd.$Key.keyPressed.length <= 108) {
            // __expand@332
            hxd.$Key.keyPressed.__expand(108);
          }
          hxd.$Key.keyPressed.bytes[108 << 2]--;
          hxd.$Key.keyPressed.bytes[108 << 2] = hxd.$Key.keyPressed.bytes[108 << 2];
        }
      }
      // updateKeys@4979
      this.updateKeys(dt);
      this.hasFocus = false;
    }
    // updateUI@13727
    this.ui.updateUI(dt);
    // update@13155
    this.fx.update(dt);
    // update@13119
    this.ambiance.update(dt);
    if ($Main.PREFS.slowDown) {
      // sys_sleep@486
      sys_sleep(0.06666666666666667);
    }
    if (this.bench != null) {
      var offset = 0;
      if (this.ui.console.tf != null) {
        // hasFocus@12345
      }
      if (null) {
        offset = offset + this.ui.console.height;
      }
      this.bench.posChanged = true;
      this.bench.x = 0;
      this.bench.posChanged = true;
      this.bench.y = this.s2d.height - this.bench.height - offset;
    }
    while (this.commands.length > 0) {
      if (this.commands.length <= 0) {
        var cmd = null;
      }
      cmd = this.commands.array[0];
      0++;
      // runCommand@4973
      this.runCommand(cmd);
    }
    if (this.me.currentShip != null) {
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
    } else {
      // thrown@23
      throw thrown("Can't access game on server")
    }
    // math_sqrt@15808
    var dist = math_sqrt(this.s3d.camera.pos.x - this.me.persona.x + get_value(st.$State.CURRENT_MODE).0.s3d.x * this.s3d.camera.pos.x - this.me.persona.x + get_value(st.$State.CURRENT_MODE).0.s3d.x + this.s3d.camera.pos.y - this.me.persona.y + get_value(st.$State.CURRENT_MODE).0.s3d.y * this.s3d.camera.pos.y - this.me.persona.y + get_value(st.$State.CURRENT_MODE).0.s3d.y + this.s3d.camera.pos.z - this.me.persona.z + get_value(st.$State.CURRENT_MODE).0.s3d.z * this.s3d.camera.pos.z - this.me.persona.z + get_value(st.$State.CURRENT_MODE).0.s3d.z);
    // setCameraListenerPosition@15809
    setCameraListenerPosition(this.s3d.camera, dist * $Const.AudioCameraDistanceRatio, null);
    // update@15810
    update(dt);
    // isDead@6975
    if (this.me.isDead()) {
      // hasLockedSequence@4967
      if (!this.hasLockedSequence()) {
        // getInput@13171
        if (this.ctrl.getInput(ui.input.$DeathInput) == null) {
          this.ctrl.debugBox(new ui.input.DeathInput@10474());
        }
      }
    }
    if (this.batchInspector != null) {
      // update@12285
      this.batchInspector.update(dt);
    }
    if (this.status != [unknown enum variant]) {
      // flush@4990
      this.rpcThrottler.flush();
    }
  }

  function updateKeys(_: Float) {
    if (this.ui.console != null) {
      // isActive@14156
    }
    if (null) {
      return;
    }
    if (get_isAdmin()) {
      // handleAdminKeys@4981
      this.handleAdminKeys();
    }
    // isPressed@15801
    if (isPressed(121)) {
      // toggle@13724
      this.ui.toggle();
    }
    var closed = false;
    // isPressed@15801
    if (isPressed(27)) {
      // tryCloseWindow@4980
      closed = this.tryCloseWindow();
      if (!closed) {
        // handleEsc@13174
        closed = this.ctrl.handleEsc();
      }
    }
    if (null == null) {
    } else {
      // closure : <none>@15821
    }
    // getWindow@13701
    if (this.ui.getWindow(ui.win.menu.$KeyDialog, null.<none>) == null) {
    }
    if (hxd.$Timer.frameCount <= ui.win.menu.$KeyDialog.closedFrame + 1) {
      return;
    }
    // isPressed@4950
    if (this.isPressed("MouseRelease", null)) {
      // check@14
      if (ui.input.$MouseCapturedController.check(this.ctrl)) {
      }
      if (null != null) {
        // releaseMouse@13219
        null.releaseMouse();
      }
    }
    // hasLockedSequence@4967
    if (this.hasLockedSequence()) {
      return;
    }
    // isPressed@15801
    if (isPressed(13)) {
      while (this.ui.windows.length > 0) {
        var i = 0;
        i++;
        if (this.ui.windows.length <= this.ui.windows.length - i - 1) {
          var w = null;
        }
        w = this.ui.windows.array[this.ui.windows.length - i - 1];
        if (w.maxHeight()) {
          break;
        }
      }
    }
    var MenuWindow = ui.win.menu.$MenuWindow;
    if (null == null) {
    } else {
      // closure : <none>@15828
    }
    // getWindow@13701
    if (this.ui.getWindow(MenuWindow, null.<none>) == null) {
      // closure : <none>@15829
      // getWindow@13701
      if (this.ui.getWindow(ui.$Window, (w: ui.Window) -> {
        if (w.showUI && 64 != 0) {
        }
        return false;
      }) != null) {
        return;
      }
    }
    // isPressed@4950
    if (this.isPressed("MenuOpen", null)) {
      if (null == null) {
      } else {
        // closure : <none>@15828
      }
      // getWindow@13701
      var win = this.ui.getWindow(MenuWindow, null.<none>);
      if (win != null) {
        if (win != null) {
          if (win.parent != null) {
            win.parent.visible(win);
          }
        }
      } else {
        var latest = ui.win.menu.$MenuWindow.LATEST_WINDOW;
        if (latest != null) {
        }
        // toggleWindow@13704
      }
    }
    while (ui.win.menu.$MenuWindow.CONFIG.length > 0) {
      if (ui.win.menu.$MenuWindow.CONFIG.length <= 0) {
        var cfg = null;
      }
      cfg = ui.win.menu.$MenuWindow.CONFIG.array[0];
      0++;
      // getIconInput@15758
      var input = getIconInput(cfg.label);
      // isPressed@4950
      if (this.isPressed(input, null)) {
        // isDown@15802
        if (!isDown(17)) {
          // isMenuEnabled@15823
          if (isMenuEnabled(cfg.label)) {
            // getKeyCode@14394
            if (getKeyCode(input, null) == 27) {
              if (!closed) {
                // isDown@15802
              }
              if (isDown(16)) {
                continue;
              }
            }
            // openMenu@13728
            break;
          }
        }
      }
    }
    if (!this.me.solo) {
      // isPressed@4950
      if (this.isPressed("Chat", null)) {
        if (null == null) {
        } else {
          // closure : <none>@15855
        }
        // getWindow@13701
        win = this.ui.getWindow(ui.win.$ChatWindow, null.<none>);
        if (win == null) {
        }
      }
    }
    if (this.ctrl != null) {
      if (this.ctrl == this.persoCtrl) {
        // isInMenu@13726
        if (!this.ui.isInMenu()) {
          // isPressed@4950
          if (this.isPressed("EmoteSelector", null)) {
            if (null == null) {
            } else {
              // closure : <none>@15860
            }
            // getWindow@13701
            win = this.ui.getWindow(ui.win.$EmoteSelector, null.<none>);
            if (win == null) {
            }
          }
        }
      }
    }
  }

  function tryCloseWindow(): Bool {
    while (this.ui.windows.length > 0) {
      var i = 0;
      i++;
      if (this.ui.windows.length <= this.ui.windows.length - i - 1) {
        var w = null;
      }
      w = this.ui.windows.array[this.ui.windows.length - i - 1];
      if (w.maxWidth()) {
        return true;
      }
    }
    return false;
  }

  function handleAdminKeys() {
    // isDown@15802
    if (isDown(17)) {
      // isDown@15802
      if (isDown(16)) {
        // isPressed@15801
        if (isPressed(83)) {
          // adminSaveDB@12840
          this.state.adminSaveDB("serverdata.db", null);
        }
      }
      // isPressed@15801
      if (isPressed(73)) {
        // toggleWindow@13704
      }
      // isPressed@15801
      if (isPressed(80)) {
        // toggleWindow@13704
      }
      // isPressed@15801
      if (isPressed(79)) {
        // toggleWindow@13704
      }
    }
    // isPressed@15801
    if (isPressed(112)) {
      // toggleWindow@13704
    }
    // isPressed@15801
    if (isPressed(114)) {
      // toggleWindow@13704
      if (this.ui.toggleWindow(ui.win.debug.$DebugTeleportTo, null) != null) {
        // check@14
        if (ui.input.$MouseCapturedController.check(this.ctrl)) {
        }
        if (null != null) {
          // releaseMouse@13219
          null.releaseMouse();
        }
      }
    }
    // isPressed@15801
    if (isPressed(115)) {
      if (this.varWatcherView == null) {
        clearConfig();
        // loadConfig@15943
        loadConfig("debugwatch.config");
        this.varWatcherView = new shiro.debug.VarWatcherView@2351(this.s2d, this.ui.style);
      } else {
        // saveConfig@15944
        saveConfig(null);
        // dispose@12567
        this.varWatcherView.dispose();
        this.varWatcherView = null;
      }
    }
    if (this.varWatcherView != null) {
      // update@12566
      this.varWatcherView.update(0);
    }
    // isPressed@15801
    if (isPressed(117)) {
      // isPressed@15801
      if (isPressed(117)) {
        if (this.bench == null) {
          this.bench = new lib.Benchmark@2347(null);
          // add@3148
          this.s2d.add(this.bench, 10, null);
          // set_enable@13109
        } else {
          if (!this.bench.measureCpu) {
            this.bench.measureCpu = true;
          } else {
            // clear@13095
            this.bench.clear();
            if (this.bench != null) {
              if (this.bench.parent != null) {
                this.bench.parent.visible(this.bench);
              }
            }
            this.bench = null;
          }
        }
      }
    }
    // isPressed@15801
    if (isPressed(118)) {
      // isDown@15802
      if (isDown(16)) {
        if (this.batchInspector == null) {
          this.batchInspector = new shiro.debug.BatchInspector@2372(this.s3d, this.s2d, this.ui.style);
        } else {
          // dispose@12284
          this.batchInspector.dispose();
          this.batchInspector = null;
        }
      } else {
        if (this.sceneInspector == null) {
          this.sceneInspector = new shiro.debug.SceneInspector@2363(this.s3d, this.s2d, this.ui.style);
          // closure : <none>@15945
          this.sceneInspector.get3dActions = this.<none>;
        } else {
          // dispose@12491
          this.sceneInspector.dispose();
          this.sceneInspector = null;
        }
      }
    }
    if (this.sceneInspector != null) {
      // update@12490
      this.sceneInspector.update(0);
    }
    // isDown@15802
    if (isDown(36)) {
      if ($Main.PREFS.fov == null) {
        $Main.PREFS.fov = $Const.CameraFov;
      }
      $Main.PREFS.fov = $Main.PREFS.fov + 0.5;
    }
    // isDown@15802
    if (isDown(35)) {
      if ($Main.PREFS.fov == null) {
        $Main.PREFS.fov = $Const.CameraFov;
      }
      $Main.PREFS.fov = $Main.PREFS.fov - 0.5;
    }
    // isReleased@15804
    if (!isReleased(36)) {
      // isReleased@15804
    }
    if (isReleased(35)) {
      savePrefs();
    }
    // isPressed@15801
    if (isPressed(96)) {
      // runCommand@14150
      this.ui.console.runCommand("freecam");
    }
    // isReleased@15804
    if (isReleased(113)) {
      // toggleWindow@13704
    }
    // isPressed@15801
    if (isPressed(27)) {
      // isDown@15802
      if (isDown(16)) {
        this.autoReconnect = true;
        // adminReloadDB@12843
        this.state.adminReloadDB(null, null);
      }
    }
    // positionalRemapFromAzerty@15948
    // isPressed@15801
    if (isPressed(positionalRemapFromAzerty(192))) {
      // repeatLastCommand@14169
      this.ui.console.repeatLastCommand();
      // hide@14157
      this.ui.console.hide();
    }
    while (this.hotkeys.length > 0) {
      if (this.hotkeys.length <= 0) {
        var hotkey = null;
      }
      hotkey = this.hotkeys.array[0];
      0++;
      if (hotkey.mod != null) {
        // isDown@15802
        if (!isDown(hotkey.mod)) {
          var mod = false;
        }
      }
      mod = true;
      if (mod) {
        // isPressed@15801
        if (isPressed(hotkey.keyCode)) {
          // runCommand@14150
          this.ui.console.runCommand(hotkey.command);
        }
      }
    }
    // isDown@15802
    if (isDown(18)) {
      var res = null;
      // isPressed@15801
      if (isPressed(49)) {
        if (this.resolution.length <= 0) {
        }
        res = this.resolution.array[0];
      }
      // isPressed@15801
      if (isPressed(50)) {
        if (this.resolution.length <= 1) {
        }
        res = this.resolution.array[1];
      }
      // isPressed@15801
      if (isPressed(51)) {
        if (this.resolution.length <= 2) {
        }
        res = this.resolution.array[2];
      }
      // isPressed@15801
      if (isPressed(52)) {
        if (this.resolution.length <= 3) {
        }
        res = this.resolution.array[3];
      }
      if (res != null) {
        if (res.length <= 0) {
        }
        if (res.length <= 1) {
        }
        // setScreenSize@4982
        this.setScreenSize(res.bytes[0 << 2], res.bytes[0 << 2]);
      }
    }
  }

  function setScreenSize(h: Int, _: Int) {
    var win = getInstance();
    // resize@2965
    win.resize(w, h);
    // applyDisplay@2987
    win.applyDisplay();
    // center@3013
    win.window.center(null);
    if (this.ui.console != null) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // log@14164
      this.ui.console.log("Resolution = " + w + "x" + h, 15662848);
    }
  }

  function onPrefsChange() {
    while (this.worldEntities.length > 0) {
      if (this.worldEntities.length <= 0) {
        var e = null;
      }
      e = this.worldEntities.array[0];
      0++;
      // configEntity@4984
      this.configEntity(e);
    }
    if (this.ui != null) {
      // rebuildWindow@13705
      this.ui.rebuildWindow(ui.win.editor.$ShipEditor);
    }
    if (this.ui != null) {
      // rebuildWindow@13705
      this.ui.rebuildWindow(ui.win.debug.$DebugOptions);
    }
    // adminSyncPrefs@12839
    this.state.adminSyncPrefs();
  }

  function configEntity(_: ent.Entity) {
    if (e.interact != null) {
      // set_showDebug@3986
    }
    // debugCullingCollider@5382
    e.debugCullingCollider($Main.PREFS.showCulling);
  }

  function onContextLost() {
    // onContextLost@2514
    this.onContextLost();
    // thrown@23
    throw thrown("GPU context lost")
  }
}

class $Game extends hl.Class {
  var onOutOfMem_FIRST: Bool;
  var reportLeak_REPORTED: Bool;
  var _inst: Game;

  dynamic function get_inst(): Game {
    return $Game._inst;
  }

  dynamic function formatKeyName(): <none> {
    if (s != null) {
    }
    // __add__@21
    // __add__@21
    return "<key>[" + $Texts.ui_not_assigned + "]</key>";
  }

  dynamic function __constructor__(_: other) {
    this.curSpeed = 4;
    // alloc_bytes@14396
    alloc_bytes(72)[0 << 3] = 0;
    0++;
    alloc_bytes(72)[0 << 3] = 0.1;
    0++;
    alloc_bytes(72)[0 << 3] = 0.25;
    0++;
    alloc_bytes(72)[0 << 3] = 0.5;
    0++;
    alloc_bytes(72)[0 << 3] = 1;
    0++;
    alloc_bytes(72)[0 << 3] = 1.5;
    0++;
    alloc_bytes(72)[0 << 3] = 2;
    0++;
    alloc_bytes(72)[0 << 3] = 4;
    0++;
    alloc_bytes(72)[0 << 3] = 8;
    0++;
    // allocF64@57
    this.speedLevels = allocF64(alloc_bytes(72), 9);
    // alloc_array@333
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 2] = 1366;
    0++;
    alloc_bytes(8)[0 << 2] = 768;
    0++;
    // allocI32@53
    alloc_array([missing expr], 4)[0] = allocI32(alloc_bytes(8), 2);
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 2] = 1920;
    0++;
    alloc_bytes(8)[0 << 2] = 1080;
    0++;
    // allocI32@53
    alloc_array([missing expr], 4)[1] = allocI32(alloc_bytes(8), 2);
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 2] = 2560;
    0++;
    alloc_bytes(8)[0 << 2] = 1440;
    0++;
    // allocI32@53
    alloc_array([missing expr], 4)[2] = allocI32(alloc_bytes(8), 2);
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 2] = 3840;
    0++;
    alloc_bytes(8)[0 << 2] = 2160;
    0++;
    // allocI32@53
    alloc_array([missing expr], 4)[3] = allocI32(alloc_bytes(8), 2);
    // <none>@334
    this.resolution = <none>(alloc_array([missing expr], 4));
    // alloc_array@333
    // <none>@334
    this.cells = <none>(alloc_array([missing expr], 0));
    this.lockCheckWorld = false;
    this.autoReconnect = false;
    this.needSyncWorld = false;
    // alloc_array@333
    // <none>@334
    this.hotkeys = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.commands = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocF64@57
    this.latestSentPings = allocF64(alloc_bytes(0), 0);
    this.lastCheckMoving = -1000000000;
    this.keyDowns = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.worldEntities = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.allEntities = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.allStates = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.toAlive = <none>(alloc_array([missing expr], 0));
    this.computeStatic = false;
    this.preloading = false;
    this.params = params;
    // closure : <none>@14397
    this.rpcThrottler = new lib.RpcThrottler@2378(this.<none>);
    // __constructor__@2510
    __constructor__(this);
  }

  dynamic function getKeyNameFromInputKind(): <none> {
    // getKeyCode@14394
    var keyCode = getKeyCode(inputKind, null);
    // getKeyName@14395
    if (getKeyName(keyCode) != null) {
    }
    // __add__@21
    // __add__@21
    return "<key>[" + $Texts.ui_not_assigned + "]</key>";
  }

  dynamic function onOutOfMem() {
    if (!$Game.onOutOfMem_FIRST) {
    }
    if ($Main.PREFS.trackGpuAlloc) {
      $Game.onOutOfMem_FIRST = false;
      var mem = h3d.$Engine.CURRENT.mem;
      var save = null;
      if ($Main.PREFS.trackGpuAlloc) {
        // allocStats@2688
        var stats = mem.allocStats();
        // allocStatsFormat@14282
        // ofString@368
        save = {data: ofString(allocStatsFormat(stats), null), filename: "gpudump.txt"};
      }
      // stats@2687
      if (false == null) {
      }
      if (true) {
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "GPU Memory full");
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
      }
      shiro.online.$Log.maxErrorCount = 10;
      if (reg19 == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), "GPU Memory full", false, new dynobj@10325(), save, null);
      if (!true) {
        shiro.online.$Log.errorCount--;
        shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
      }
      $Main.PREFS.trackGpuAlloc = !$Main.PREFS.trackGpuAlloc;
      savePrefs();
    }
    // thrown@23
    throw thrown("Out of GPU memory")
  }

  dynamic function set_inst(): Game {
    $Game._inst = v;
    return v;
  }
}

class $VirtualScene extends hl.Class {

  dynamic function __constructor__(_: Game) {
    this.game = game;
  }
}

class VirtualScene {
  var game: Game;
  var : other;

  static function __constructor__(game: VirtualScene, _: Game) {
    this.game = game;
  }

  function setEvents(_: hxd.SceneEvents) {
    // setEvents@3963
    this.game.s3d.setEvents(s);
  }

  function handleEvent(last: hxd.Event, _: other): h3d.scene.Interactive {
    var lock = this.game.cursorLocked;
    if (lock != null) {
      e.relX = lock.x;
      e.relY = lock.y;
    }
    // handleEvent@3971
    return this.game.s3d.handleEvent(e, last);
  }

  function dispatchEvent(to: hxd.Event, _: other) {
    // dispatchEvent@3969
    this.game.s3d.dispatchEvent(e, to);
  }

  function dispatchListeners(_: hxd.Event) {
    // dispatchListeners@3966
    this.game.s3d.dispatchListeners(e);
  }

  function isInteractiveVisible(_: other): Bool {
    // isInteractiveVisible@3970
    return this.game.s3d.isInteractiveVisible(i);
  }
}

static function <none>(uid: Game, _: other): st.State {
  var o = if (uid.host != null) {
    // hi64get@14398
    hi64get(uid.host.ctx.refs, reg1);
  } else {
    null;
  };
  if (o == null) {
    return null;
  }
  // check@14
  if (st.$State.check(o)) {
  }
  return null;
}

static function <none>(_: Game) {
  // dispose@4943
  reg0.dispose();
  if (reg0.params.serverId == null) {
    new dynobj@10325()["fileName"] = "src/Game.hx";
    new dynobj@10325()["lineNumber"] = 268;
    new dynobj@10325()["className"] = "Game";
    new dynobj@10325()["methodName"] = "switchServer";
    // log@4934
    reg0.log("No server id, return to menu", new dynobj@10325());
    return;
  }
}

static function <none>(p: other, _: hrt.prefab.Prefab) {
  // getCdbType@4796
  if (reg1.getCdbType() == "element") {
    var inf = reg1.props;
    // check@14
    var npc = if (prefab.$Npc.check(reg1)) {
      reg1;
    } else {
      null;
    };
    if (npc != null) {
      // set@533
      p.1.allNpcs.set(inf.id, npc);
    }
  }
  if (reg1._children != null) {
  }
  if (hrt.prefab.$Prefab.NULL_CHILDREN != null) {
    if (reg1._children != null) {
    }
  }
  var c = new haxe.iterators.ArrayIterator@8845(reg17);
  while (c.hasNext()) {
    c = c.next();
    if (p.0.length <= 0) {
    }
    p.0.array[0](c);
  }
}

static function <none>(path: other, _: <none>) {
  // load@14468
  while (load(reg1).entry.<field7>().l > load(reg1).entry.<field7>().i) {
    reg8++;
    load(reg1).entry.<field7>().i = reg8;
    if (load(reg1).entry.<field7>().a.length <= load(reg1).entry.<field7>().i) {
      var f = null;
    }
    f = load(reg1).entry.<field7>().a.array[load(reg1).entry.<field7>().i];
    if (f.<field8>()) {
      if (path.1.length <= 0) {
      }
      // __add__@21
      // __add__@21
      path.1.array[0](reg1 + "/" + f.name);
      continue;
    }
    // get_extension@3432
    if (f.get_extension() == "prefab") {
      // load@14468
      // to@11792
      var p = load(f.<field10>()).to(hrt.prefab.$Resource).reloadedVersion();
      if (path.0.length <= 0) {
      }
      path.0.array[0](p);
    }
  }
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(_: Game) {
  // getConnectWin@4937
  var win = reg0.getConnectWin(null);
  // onError@14771
  win.onError($Texts.dlg_wrong_version);
  // disableReconnect@14772
  win.disableReconnect();
}

static function <none>(ok: Game, _: Bool) {
  if (!reg1) {
    if (ok.status == [unknown enum variant]) {
      return;
    }
    if (ok.status != [unknown enum variant]) {
    }
    var wasConnected = if (ok.status != [unknown enum variant]) {
      true;
    } else {
      false;
    };
    if (wasConnected) {
    }
    // netEvent@4926
    ok.netEvent("connectfail", null);
    ok.status = [unknown enum variant];
    // set_defaultCursor@3076
    // set_mouseMode@2979
    if (ok.autoReconnect) {
      // dispose@4943
      ok.dispose();
      // autoConnect@14273
      $Main.CNX.autoConnect(null, null);
      return;
    }
    if (wasConnected) {
    }
    new dynobj@10325()["fileName"] = "src/Game.hx";
    new dynobj@10325()["lineNumber"] = 440;
    new dynobj@10325()["className"] = "Game";
    new dynobj@10325()["methodName"] = "connect";
    trace("Connection failure");
    // getConnectWin@4937
    // onDisconnect@14770
    ok.getConnectWin(null).onDisconnect(wasConnected);
    return;
  }
  new dynobj@10325()["fileName"] = "src/Game.hx";
  new dynobj@10325()["lineNumber"] = 444;
  new dynobj@10325()["className"] = "Game";
  new dynobj@10325()["methodName"] = "connect";
  trace("Client connected");
  // netEvent@4926
  ok.netEvent("connected", null);
  if (ok.status != [unknown enum variant]) {
    // getConnectWin@4937
    if (ok.getConnectWin(null) != null) {
      // setMessage@14773
      ok.getConnectWin(null).setMessage($Texts.dlg_loading_game);
    }
  }
  // sendMessage@5259
  ok.host.sendMessage(Connect(ok.params.userId, get_isAdmin(), ok.params.realmId), null);
}

static function <none>(from: Game, msg: hxbit.NetworkClient, _: other) {
  switch (reg2.constructorIndex) {
    case 2:
      var t = reg2.0;
      from.timeReference = sys_time();
      from.state.time = t;
      from.nextRT = t;
    case 6:
      // shift@168
      from.latestPingTime = sys_time() - from.latestSentPings.shift();
    case 7:
      // dispose@13063
      from.host.dispose();
      // getConnectWin@4937
      var cnx = from.getConnectWin(null);
      // onError@14771
      cnx.onError($Texts.dlg_connect_wait);
      // lock@14777
      cnx.lock(20);
  }
}

static function <none>(_: Function, _: hxbit.NetworkClient, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(r: Game, _: Bool) {
  if (reg1) {
    // adminUnlocks@11516
    r.me.progress.adminUnlocks();
  }
}

static function <none>(_: other, _: Float): Bool {
  if (_.1 + 10 > hxd.$Timer.frameCount) {
    return false;
  }
  // sendMessage@5259
  _.0.host.sendMessage([unknown enum variant], null);
  // ping@4939
  _.0.ping();
  return true;
}

static function <none>(_: Game, _: other) {
  _.status = [unknown enum variant];
  while (_.toAlive.length > 0) {
    if (_.toAlive.length <= 0) {
      var s = null;
    }
    s = _.toAlive.array[0];
    0++;
    // check@14
    if (st.$GameState.check(s)) {
      var gs = s;
    }
    gs = null;
    if (gs != null) {
      _.state = gs;
      break;
    }
  }
  if (_.state.players == null) {
  }
  while (_.state.players.array.length > 0) {
    reg6++;
    if (_.state.players.array.length <= 0) {
      var p = null;
    }
    p = _.state.players.array.array[0];
    if (p.uid == _.params.userId) {
      _.me = p;
      if (_.me.currentShip != null) {
      }
      if (_.me.persona.cinematicSystem != null) {
      }
      _.lastSystem = _.me.persona.currentSystem;
      break;
    }
  }
  if (_.me == null) {
    if ($Main.CNX.takeover()) {
      if (_.state.players.array.length <= 0) {
      }
      _.me = _.state.players.array.array[0];
    }
  }
  if (_.me == null) {
    if (_.params.userId == null) {
    }
    // __add__@21
    // thrown@23
    throw thrown("Couldn't find player #" + _.params.userId)
  }
  if (_.me == null) {
  } else {
    if (_.me. == null) {
      _.me. = _.me;
    }
  }
  // set_ownerObject@5293
  if (get_isAdmin()) {
    if (get_hasAdmin()) {
      // closure : <none>@14809
      // setAdmin@7106
      _.me.setAdmin(true, _.<none>);
    }
  }
  try {
    // initWorld@4942
    _.initWorld();
  }
  // caught@2493
  // string@388
  // exceptionStack@14810
  new dynobj@10325()["rawStack"] = exceptionStack(null);
  if (true == null) {
  }
  if (true) {
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + string(caught(thrown("Couldn't find player #" + _.params.userId)).__exceptionMessage()));
    if (new dynobj@10325() != null) {
    }
    if (null != null) {
    }
    // toString@14286
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 102;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace(toString(callStack()));
  }
  shiro.online.$Log.maxErrorCount = 10;
  if (new dynobj@10325() == null) {
  }
  // fillExtra@14389
  fillExtra(new dynobj@10325());
  // aggregate@14390
  aggregate("stats.errors.sum", 1);
  // logError@14303
  logError("spacecraft", getVersion(), string(caught(thrown("Couldn't find player #" + _.params.userId)).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
  if (!true) {
    shiro.online.$Log.errorCount--;
    shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
  }
  if (false) {
    // thrown@23
    throw thrown(caught(thrown("Couldn't find player #" + _.params.userId)).__exceptionMessage())
  }
  if (_.status != [unknown enum variant]) {
    // dispose@13063
    _.host.dispose();
    // getConnectWin@4937
    // onError@14771
    _.getConnectWin(null).onError($Texts.dlg_init_error);
    return;
  }
  var frame = hxd.$Timer.frameCount;
  // closure capture
  <construct0>().0 = _;
  // closure capture
  <construct0>().1 = frame;
  // closure : <none>@14811
  // waitUntil@10278
  _.globalEvents.waitUntil((_: other, _: Float) -> {
    if (_.1 + 10 > hxd.$Timer.frameCount) {
      return false;
    }
    // sendMessage@5259
    _.0.host.sendMessage([unknown enum variant], null);
    // ping@4939
    _.0.ping();
    return true;
  });
  // getConnectWin@4937
  if (_.getConnectWin(false) != null) {
    if (_.getConnectWin(false) != null) {
      if (_.getConnectWin(false).parent != null) {
        _.getConnectWin(false).parent.visible(_.getConnectWin(false));
      }
    }
  }
  stopNetwork();
}

static function <none>(o: Game, _: other) {
  // check@14
  var e = if (ent.$Entity.check(reg1)) {
    reg1;
  } else {
    null;
  };
  if (e != null) {
  }
  if (o.status == [unknown enum variant]) {
    return;
  }
  e.sbounds();
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(n1: other, n2: other): Int {
  return n1.n - n2.n;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(e: ent.MovingObject): Bool {
  if (e.wasSynchronized) {
    if (e.stateFlags && 2 != 0) {
    }
  }
  if (e.y() != false) {
  }
  return false;
}

static function <none>(_: Function, _: ent.Entity): Bool {
  return reg0(reg1);
}

static function <none>(_: Function, _: ent.Entity): Bool {
  return reg0(reg1);
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(_: other) {
  reg0.waiting = false;
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(w: ui.Window): Bool {
  if (w.showUI && 64 != 0) {
  }
  return false;
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(_: other) {
  // getAbsPos@3919
  var p = new h3d.VectorImpl@664(reg0.0.getAbsPos()._41 - reg0.1.s3d.x, reg0.0.getAbsPos()._42 - reg0.1.s3d.y, reg0.0.getAbsPos()._43 - reg0.1.s3d.z);
  // setAdminFlag@15947
  if (reg0.1.me.currentShip != null) {
  }
  // adminSetPosition@8812
  reg0.1.me.persona.adminSetPosition(p);
}

static function <none>(obj: Game, _: h3d.scene.Object): hl.types.ArrayObj {
  // alloc_array@333
  // closure capture
  <construct0>().0 = reg1;
  // closure capture
  <construct0>().1 = obj;
  // closure : <none>@15946
  alloc_array([missing expr], 1)[0] = {f: (_: other) -> {
    // getAbsPos@3919
    var p = new h3d.VectorImpl@664(reg0.0.getAbsPos()._41 - reg0.1.s3d.x, reg0.0.getAbsPos()._42 - reg0.1.s3d.y, reg0.0.getAbsPos()._43 - reg0.1.s3d.z);
    // setAdminFlag@15947
    if (reg0.1.me.currentShip != null) {
    }
    // adminSetPosition@8812
    reg0.1.me.persona.adminSetPosition(p);
  }, name: "Teleport"};
  // <none>@334
  return <none>(alloc_array([missing expr], 1));
}

