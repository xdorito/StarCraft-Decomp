// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class $Main extends hl.Class {
  var PREFS: other;
  var MONGO_DB: <none>;
  var CNX: lib.Connect;
  var _LC: hl.types.ArrayObj;
  var tag: other;
  var STATIC_DB: shiro.db.DatabaseFile;

  dynamic function connectDB(): shiro.db.Database {
    // split@7
    var parts = url.split("://");
    if (2 > parts.length) {
      // __add__@21
      // thrown@23
      throw thrown("Invalid database URL " + url)
    }
    var file = if (parts.length <= 1) {
      null;
    } else {
      parts.array[1];
    };
    var db = null;
    if (parts.length <= 0) {
    }
    if (parts.array[0] != null) {
      if (parts.array[0].length == 4) {
        // string_compare@2484
      }
    }
    if (string_compare(parts.array[0].bytes, "file", parts.array[0].length) != 0) {
      if (parts.array[0] != null) {
        if (parts.array[0].length == 5) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(parts.array[0].bytes, "multi", parts.array[0].length) != 0) {
      if (parts.array[0] != null) {
        if (parts.array[0].length == 5) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(parts.array[0].bytes, "mysql", parts.array[0].length) != 0) {
      // __add__@21
      // thrown@23
      throw thrown("Invalid database URL " + url)
      if ($Main.STATIC_DB != null) {
      }
      if ($Main.STATIC_DB.file != file) {
        $Main.STATIC_DB = new DatabaseFile@10597(file, "expiredata.csv");
      }
      db = $Main.STATIC_DB;
    } else {
      // shift@66
      // join@61
      // split@7
      var all = parts.join("://").split("|");
      // alloc_array@333
      // <none>@334
      while (all.length > 0) {
        if (all.length <= 0) {
          url = null;
        }
        url = all.array[0];
        0++;
        // connectDB@14218
        // push@64
      }
      db = new shiro.db.DatabaseMulti@10599(<none>(alloc_array([missing expr], 0)), null);
      var r = new EReg@256("^([^:]+):([^@]+)@([^:]+):([0-9]+)/([A-Za-z0-9_]+)$", "");
      // match@607
      if (!r.match(file)) {
        // __add__@21
        // thrown@23
        throw thrown("Invalid Mysql URL " + url)
      }
      // thrown@23
      throw thrown("Mysql not activated")
    }
    // closure : <none>@16661
    db.onFatalError = (msg: <none>) -> {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + msg);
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
      logError("spacecraft", getVersion(), msg, false, new dynobj@10325(), null, null);
      // println@454
      println("*** DB FATAL ERROR, EXIT SERVER ***");
      // sys_sleep@486
      sys_sleep(5);
      // sys_exit@402
      sys_exit(1);
    };
    return db;
  }

  dynamic function get_isAdmin(): Bool {
    if ($Main.PREFS.admin != null) {
      if ($Main._LC == null) {
        // alloc_array@333
        // compilerDecrypt@395
        // __add__@21
        // encode@403
        alloc_array([missing expr], 1)[0] = encode(getUser().id + compilerDecrypt("UxNqaACoUEYRVozClACozQCzGwCRjhhMzAjoUhhMlxCINqCzxgXqGQCGPMToVQhPWMMqaazwlYYjnEhlgFCojYTmzgNoR"));
        // <none>@334
        $Main._LC = <none>(alloc_array([missing expr], 1));
      }
      if ($Main._LC.length <= 0) {
      }
      if ($Main.PREFS.admin == $Main._LC.array[0]) {
      }
      return false;
    }
    return false;
  }

  dynamic function checkAlive() {
    // toString@10
    // getSysArg@14207
    var user = getSysArg("user", localhost().toString());
    // getSysArg@14207
    var pass = getSysArg("pass", null);
    // getSysArg@14207
    var serverID = getSysArg("serverid", null);
    if (serverID == null) {
      new dynobj@10325()["fileName"] = "src/Main.hx";
      new dynobj@10325()["lineNumber"] = 465;
      new dynobj@10325()["className"] = "Main";
      new dynobj@10325()["methodName"] = "checkAlive";
      trace("Missing --serverid");
      // sys_exit@402
      sys_exit(1);
    }
    if (serverID != null) {
      // charAt@2
      // indexOf@5
      if (0 > mpman._UserID.$UserID_Impl_.PF_CHARS.indexOf(serverID.charAt(0), null)) {
        // __add__@21
        // __add__@21
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("Invalid identifier " + serverID + " (not in " + mpman._UserID.$UserID_Impl_.PF_CHARS + ")")
      }
    }
    var host = new mpman.net.Host@2194();
    // getSysArg@14207
    // parseInt@389
    var timeout = parseInt(getSysArg("timeout", "30"));
    // getMPManConfig@14258
    // setProtocol@16032
    setProtocol(MPMan($Main.CNX.getMPManConfig()), null);
    // setPlatform@16033
    setPlatform(DevAuth(user, pass));
    // closure : <none>@16518
    // connect@13061
    host.connect(serverID, host.<none>, null);
    // closure : <none>@16520
    // delay@2867
  }

  dynamic function forceReloadDB() {
    $Main.STATIC_DB = null;
  }

  dynamic function _main() {
    hxbit.$NetworkHost.VERSION = $Const.NETWORK_VERSION;
    // hasSysArg@14208
    if (!hasSysArg("console")) {
      ui_close_console();
    }
    // hasSysArg@14208
    if (hasSysArg("clientversion")) {
      // print@453
      print($Const.VERSION);
      return;
    }
    // hasSysArg@14208
    if (hasSysArg("checkalive")) {
      checkAlive();
      return;
    }
    // hasSysArg@14208
    if (hasSysArg("verbose")) {
      $Main.PREFS.serverLog = true;
      mpman.net.$Connection.LOG = true;
    }
    // hasSysArg@14208
    if (hasSysArg("prefs")) {
      // getSysArg@14207
      var prefs = getSysArg("prefs", null);
      // split@7
      while (prefs.split(",").length > 0) {
        if (prefs.split(",").length <= 0) {
          var p = null;
        }
        p = prefs.split(",").array[0];
        0++;
        // split@7
        var parts = p.split("=");
        if (parts.length != 2) {
          continue;
        }
        if (parts.length <= 0) {
          var key = null;
        }
        key = parts.array[0];
        if (parts.length <= 1) {
          var value = null;
        }
        value = parts.array[1];
        // field@15987
        var oldVal = field($Main.PREFS, key);
        if (oldVal == null) {
          continue;
        }
        // isOfType@387
        if (isOfType(oldVal, $String)) {
          // setField@15989
          setField($Main.PREFS, key, value);
        }
        // isOfType@387
        if (isOfType(oldVal, hl.BaseType)) {
          if (value == "true") {
          }
          // setField@15989
          setField($Main.PREFS, key, false);
        }
        // isOfType@387
        if (isOfType(oldVal, hl.BaseType)) {
          // parseInt@389
          // setField@15989
          setField($Main.PREFS, key, parseInt(value));
        }
        // isOfType@387
        if (isOfType(oldVal, hl.BaseType)) {
          // parseFloat@390
          // setField@15989
          setField($Main.PREFS, key, parseFloat(value));
        }
        // __add__@21
        // __add__@21
        // __add__@21
        new dynobj@10325()["fileName"] = "src/Main.hx";
        new dynobj@10325()["lineNumber"] = 376;
        new dynobj@10325()["className"] = "Main";
        new dynobj@10325()["methodName"] = "_main";
        trace("Set pref " + key + " to " + value);
      }
    }
    mpman.net.$SteamService.PACKETS_CACHE_DATA = 1048576;
    mpman.net.$SteamService.PACKETS_WINDOW = 262144;
    // initConnect@14203
    initConnect(null);
    // getSysArg@14207
    var takeover = getSysArg("takeover", null);
    if (takeover != null) {
      if (takeover != null) {
        // charAt@2
        // indexOf@5
        if (0 > mpman._UserID.$UserID_Impl_.PF_CHARS.indexOf(takeover.charAt(0), null)) {
          // __add__@21
          // __add__@21
          // __add__@21
          // __add__@21
          // thrown@23
          throw thrown("Invalid identifier " + takeover + " (not in " + mpman._UserID.$UserID_Impl_.PF_CHARS + ")")
        }
      }
      // setTakeOver@14256
      $Main.CNX.setTakeOver(takeover);
    }
    var file = "res";
    var pak = new hxd.fmt.pak.FileSystem@10589();
    // __add__@21
    // loadPak@16463
    pak.loadPak(file + ".pak");
    var i = 1;
    while (exists(file + i + ".pak")) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // exists@16486
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // loadPak@16463
      pak.loadPak(file + reg13 + ".pak");
      reg13++;
    }
    if (pak == null) {
    } else {
      if (pak. == null) {
      }
    }
    // set_loader@16487
    // hasSysArg@14208
    if (hasSysArg("cdb")) {
      // closure : <none>@16488
      $Main.getCdb = () -> {
        // getSysArg@14207
        // getContent@15798
        return getContent(getSysArg("cdb", null));
      };
    }
    var prev = hxd.$System.reportError;
    // closure : <none>@16513
    hxd.$System.reportError = (e: Dynamic) -> {
      // string@388
      new dynobj@10325()["skipStack"] = 2;
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + string(e));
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
      shiro.online.$Log.maxErrorCount = 10;
      if (null == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), string(e), false, new dynobj@10325(), null, new dynobj@10325());
    };
    // langInit@14211
    langInit(null);
    // loadCache@11798
    // closure : <none>@16514
    get_loader().loadCache("data.cdb", hxd.res.$Resource).entry(() -> {
      // lockServer@14204
      lockServer(true);
      // langInit@14211
      langInit(true);
      if ($Game._inst != null) {
        // onCdbReload@4936
        $Game._inst.onCdbReload();
      }
      // lockServer@14204
      lockServer(false);
    });
    var logLock = new sys.thread.Lock@315();
    $Main.tag = _hx_new();
    // set_value@14402
    // release@2860
    logLock.release();
    // closure : <none>@16515
    haxe.$Log.trace = logLock.<none>;
    // initMpMan@14259
    $Main.CNX.initMpMan(null);
    // hasSysArg@14208
    if (!hasSysArg("noclient")) {
      startClient();
    }
  }

  dynamic function getLocalAdmin(): <none> {
    if ($Main._LC == null) {
      // alloc_array@333
      // compilerDecrypt@395
      // __add__@21
      // encode@403
      alloc_array([missing expr], 1)[0] = encode(getUser().id + compilerDecrypt("UxNqaACoUEYRVozClACozQCzGwCRjhhMzAjoUhhMlxCINqCzxgXqGQCGPMToVQhPWMMqaazwlYYjnEhlgFCojYTmzgNoR"));
      // <none>@334
      $Main._LC = <none>(alloc_array([missing expr], 1));
    }
    if ($Main._LC.length <= 0) {
    }
    return $Main._LC.array[0];
  }

  dynamic function getCdb(): <none> {
    // loadCache@11798
    // getText@3419
    return get_loader().loadCache("data.cdb", hxd.res.$Resource).entry.getText();
  }

  dynamic function main() {
    try {
      _main();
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
    // thrown@23
    throw thrown(caught([missing expr]).__exceptionMessage())
    var loop = get_main();
    while (loop.hasEvents(null)) {
      // hasEvents@2849
      try {
        // loop@2837
        loop.loop();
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
        trace("[ERROR] " + string(caught(caught([missing expr]).__exceptionMessage()).__exceptionMessage()));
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
      logError("spacecraft", getVersion(), string(caught(caught([missing expr]).__exceptionMessage()).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
      if (!true) {
        shiro.online.$Log.errorCount--;
        shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
      }
      if (false) {
        // thrown@23
        throw thrown(caught(caught([missing expr]).__exceptionMessage()).__exceptionMessage())
      }
    }
  }

  dynamic function getSysArg(defval: <none>): <none> {
    var args = args();
    // __add__@21
    // indexOf@75
    var idx = args.indexOf("--" + name, null);
    if (0 > idx) {
      return defval;
    }
    var next = if (args.length <= idx + 1) {
      null;
    } else {
      args.array[idx + 1];
    };
    if (next != null) {
      // indexOf@5
    }
    if (next.indexOf("--", null) == 0) {
      return "";
    }
    return next;
  }

  dynamic function get_hasAdmin(): Bool {
    // get_value@405
    if (get()._permission.get_value() == "admin") {
    }
    return false;
  }

  dynamic function startClient() {
    // init@16522
    init("monitoring.shirogames.com", 2003, "spacecraft.client", null);
    var allocator = new hxd.impl.FIFOBufferAllocator@10595();
    // set_maxKeepFrame@16523
    // set@4514
    set(allocator);
    set();
    // closure : setupTextureFlags@14205
    hxd.res.$Image.setupTextureFlags = (t: h3d.mat.Texture) -> {
      // toLowerCase@1
      var lowerCase = t.name.toLowerCase();
      // startsWith@15800
      if (startsWith(lowerCase, "assets/Biomes/")) {
        t.flags = t.flags || 4096;
      }
      if ($Game._inst != null) {
      }
      if (!$Game._inst.preloading) {
        t.flags = t.flags || 8192;
      }
      // startsWith@15800
      if (startsWith(t.name, "assets/Materials_Library")) {
        // toLowerCase@1
        // indexOf@5
        if (t.name.toLowerCase().indexOf("normal", null) == -1) {
          // indexOf@5
          if (t.name.indexOf("MaterialLibrary_Buildings", null) != -1) {
            // set_lodBias@2597
          }
          // indexOf@5
          if (t.name.indexOf("MaterialLibrary_Enviro", null) != -1) {
            // set_lodBias@2597
          }
          // indexOf@5
          if (t.name.indexOf("MaterialLibrary_Vehicule", null) != -1) {
            // set_lodBias@2597
          }
          // indexOf@5
          if (t.name.indexOf("MaterialLibrary_TrimSheets", null) != -1) {
            // set_lodBias@2597
          }
        }
      }
    };
    // closure : getMipMapMaxSize@14206
    hxd.res.$Image.getMipMapMaxSize = (i: hxd.res.Image) -> {
      // startsWith@15800
      if (!startsWith(i.entry.<field10>(), "assets/Procedural")) {
        // startsWith@15800
      }
      if (startsWith(i.entry.<field10>(), "assets/Materials_Library/MaterialLibrary_Enviro/Grass")) {
        return 0;
      }
      return hxd.res.$Image.MIPMAP_MAX_SIZE;
    };
    if (new hxd.impl.ThreadAsyncLoader@10596() == null) {
    } else {
      if (new hxd.impl.ThreadAsyncLoader@10596(). == null) {
        new hxd.impl.ThreadAsyncLoader@10596(). = new hxd.impl.ThreadAsyncLoader@10596();
      }
    }
    hxd.res.$Image.ASYNC_LOADER = new hxd.impl.ThreadAsyncLoader@10596();
    // enableTrackAlloc@2872
    enableTrackAlloc($Main.PREFS.trackGpuAlloc);
    shiro.db.$DatabaseFile.DELAY_TIME = 0;
    // alloc_array@333
    alloc_array([missing expr], 10)[0] = {label: "MenuCharacter", win: ui.win.menu.$PlayerInfo};
    alloc_array([missing expr], 10)[1] = {label: "MenuKnowledges", win: ui.win.menu.$Permits};
    alloc_array([missing expr], 10)[2] = {label: "MenuInventory", win: ui.win.menu.$PlayerInventory};
    alloc_array([missing expr], 10)[3] = {label: "MenuShip", win: ui.win.menu.$ShipView};
    alloc_array([missing expr], 10)[4] = {label: "MenuMissions", win: ui.win.menu.$PlayerMissions};
    alloc_array([missing expr], 10)[5] = {label: "MenuEncyclopedia", win: ui.win.menu.$Encyclopedia};
    alloc_array([missing expr], 10)[6] = {label: "MenuGalaxyMap", win: ui.win.menu.galaxy.$Galaxy};
    alloc_array([missing expr], 10)[7] = {label: "MenuCorpo", win: ui.win.menu.$CorpoInfo};
    alloc_array([missing expr], 10)[8] = {label: "MenuShop", win: ui.win.menu.$SoftShop};
    alloc_array([missing expr], 10)[9] = {label: "MenuSetup", win: ui.win.menu.$MainMenu};
    // <none>@334
    ui.win.menu.$MenuWindow.CONFIG = <none>(alloc_array([missing expr], 10));
    h3d.impl.$DX12Driver.DEFAULT_DEPTH_FORMAT = [unknown enum variant];
    h3d.impl.$DX12Driver.DEFAULT_DEPTH_VALUE = 0;
    if ($Main.PREFS.dx12debug) {
      h3d.impl.$DX12Driver.DEBUG = true;
      // alloc_bytes@14396
      alloc_bytes(4)[0 << 2] = 821;
      0++;
      // allocI32@53
      h3d.impl.$DX12Driver.SUPPRESSED_MESSAGE_IDS = allocI32(alloc_bytes(4), 1);
    }
    // setShaderCache@2870
    setShaderCache(new h3d.impl.ShaderCache@310("cache.dx12", "cache_local.dx12", 1));
    if ($Main.PREFS.preload) {
      var file = new hxsl.CacheFile2@3398("shaders.cache2", true, "shaders_local.cache2");
      // set@3587
      set(file);
    }
    fmod.$Api.MAX_CHANNELS = $Const.FmodMaxChannels;
    new dynobj@10325()["liveUpdate"] = $Main.PREFS.soundLiveUpdate;
    // init@16633
    init(new dynobj@10325());
    // play@16634
    shiro.audio.$Audio.AMBIENT = play("Play_Ambient", null, null);
    // play@16634
    shiro.audio.$Audio.MUSIC = play("Play_Music", null, null);
    setVolumes();
    if (!$Main.PREFS.useMenu) {
      // hasSysArg@14208
    }
    if (hasSysArg("menu")) {
      // hasSysArg@14208
    }
    if (!hasSysArg("nomenu")) {
    } else {
      // autoConnect@14273
      $Main.CNX.autoConnect(null, null);
    }
  }

  dynamic function savePrefs() {
    try {
      // save@15981
    }
    // caught@2493
    // isOfType@387
    if (!isOfType(caught([missing expr]).__exceptionMessage(), $SysError)) {
      throw [missing expr]
    }
  }

  dynamic function setVolumes() {
    var maxValue = $Const.MaxAudioVolume;
    var vol = $Main.PREFS.volume;
    // setVcaVolume@16426
    setVcaVolume("vca:/MASTER", vol.global * maxValue);
    // setVcaVolume@16426
    setVcaVolume("vca:/Music", vol.music * maxValue);
    // setVcaVolume@16426
    setVcaVolume("vca:/Ambient", vol.ambient * maxValue);
    // setVcaVolume@16426
    setVcaVolume("vca:/Voice", vol.voice * maxValue);
    // setVcaVolume@16426
    setVcaVolume("vca:/Sfx", vol.sfx * maxValue);
  }

  dynamic function getLang(): <none> {
    if ($Main.PREFS.lang != null) {
      return $Main.PREFS.lang;
    }
    var lang = get_lang();
    while (getLangs().length > 0) {
      if (getLangs().length <= 0) {
        var l = null;
      }
      l = getLangs().array[0];
      0++;
      if (l.code == lang) {
        return lang;
      }
    }
    return "en";
  }

  dynamic function initConnect() {
    forceOffline = if (forceOffline == null) {
      false;
    } else {
      forceOffline;
    };
    if ($Main.PREFS.region != "off") {
    }
    var offline = if (!forceOffline) {
      false;
    } else {
      true;
    };
    var wasInit = if ($Main.CNX != null) {
      true;
    } else {
      false;
    };
    if (offline) {
      $Main.CNX = new lib.ConnectOffline@10579();
    } else {
      $Main.CNX = new lib.Connect@2631();
    }
    if (wasInit) {
      // initMpMan@14259
      $Main.CNX.initMpMan(null);
    }
  }

  dynamic function getMipMapMaxSize(): Int {
    // startsWith@15800
    if (!startsWith(i.entry.<field10>(), "assets/Procedural")) {
      // startsWith@15800
    }
    if (startsWith(i.entry.<field10>(), "assets/Materials_Library/MaterialLibrary_Enviro/Grass")) {
      return 0;
    }
    return hxd.res.$Image.MIPMAP_MAX_SIZE;
  }

  dynamic function hasSysArg(): Bool {
    // getSysArg@14207
    if (getSysArg(name, null) != null) {
    }
    return false;
  }

  dynamic function langInit() {
    reload = if (reload == null) {
      false;
    } else {
      reload;
    };
    // load@589
    load($Main.getCdb(), reload);
    var lang = getLang();
    if (lang != "en") {
      var storage = new cdb.Lang@10317($Data.root);
      if (!$Main.PREFS.listMissingLang) {
        // closure : <none>@16427
        storage.onMissing = (_: <none>) -> {
        };
      }
      // __add__@21
      // __add__@21
      // load@14468
      // getText@3419
      // apply@2430
      // closure : <none>@16428
      hrt.prefab.$Resource.onPrefabLoaded = storage.<none>;
    } else {
      // closure : <none>@16429
      hrt.prefab.$Resource.onPrefabLoaded = (p: hrt.prefab.Prefab) -> {
      };
    }
    if (reg6) {
      hrt.prefab.$Resource.CACHE_VERSION++;
      hrt.prefab.$Resource.CACHE_VERSION = hrt.prefab.$Resource.CACHE_VERSION;
      clearCache();
    }
    reload();
    reload();
    // closure : <none>@16430
    $Data.resource.getDefault = () -> {
      // get@532
      return $Data.resource.byId.get("Unknown");
    };
    // closure : <none>@16431
    $Data.item.getDefault = () -> {
      // get@532
      return $Data.item.byId.get("Deprecated");
    };
    // closure : <none>@16432
    $Data.mission.getDefault = () -> {
      // get@532
      return $Data.mission.byId.get("Deprecated");
    };
    // closure : <none>@16433
    $Data.permit.getDefault = () -> {
      // get@532
      return $Data.permit.byId.get("Deprecated");
    };
    // closure : <none>@16434
    $Data.contract.getDefault = () -> {
      // get@532
      return $Data.contract.byId.get("Deprecated");
    };
    // closure : <none>@16435
    $Data.farm.getDefault = () -> {
      // get@532
      return $Data.farm.byId.get("Unknown");
    };
    // closure : <none>@16436
    $Data.craft.getDefault = () -> {
      // get@532
      return $Data.craft.byId.get("Deprecated");
    };
    while ($Data.resource.all.length > 0) {
      reg21++;
      if ($Data.resource.all.length <= 0) {
        var r = null;
      }
      r = $Data.resource.all.array[0];
      if (r.props.category == null) {
        continue;
      }
      // get@532
      var cat = $Data.resource.byId.get(r.props.category);
      // fields@15986
      while (fields(cat.props).length > 0) {
        if (fields(cat.props).length <= 0) {
          var p = null;
        }
        p = fields(cat.props).array[0];
        0++;
        // field@15987
        if (field(r.props, p) == null) {
          // field@15987
          // setField@15989
          setField(r.props, p, field(cat.props, p));
        }
      }
    }
    if (ui.$BaseUI.current != null) {
      // setLang@13693
      ui.$BaseUI.current.setLang();
    }
  }

  dynamic function initPrefs(): other {
    // alloc_bytes@14396
    // allocI32@53
    var prefs = {activePanelBits: 0, admin: null, allowTpRadar: false, analytics: true, baseBatching: true, batteryInfoActive: false, bypassOuterSpaceEffects: false, camShakes: true, centerScenePos: true, chatMute: false, clientNetworkLog: false, collisionHmdProps: false, collisionModeProps: true, debugBuilding: false, debugCombat: false, debugDrone: false, debugEditor: false, debugFarmSpeed: 1, debugResources: false, demo: false, dlssEnable: true, dumpBaseInfos: false, dx12debug: false, envBaking: true, farmPlantReq: false, forceChangeServer: false, forceLiquid: false, forceShowHelmet: false, fov: null, freeCamPosLag: 0.25, freeCamRotLag: 0.07, freeCamSens: 0.15, freeCamSpeedX: 1, freeCamSpeedY: 1, freeCamSpeedZ: 1, freezeCam: false, galaxyDebugLine: false, hidePlayer: false, hudsVisible: false, inputMap: {keys: new haxe.ds.StringMap@137()}, intro: true, invertYPersona: false, invertYShip: false, keepCrosshair: false, keepTips: false, lang: null, lastBlueprint: "", lastChangelogHash: null, listMissingLang: false, logOver: false, minimizedChat: false, networkLog: false, personaCameraBob: true, personaDefaultRun: true, planetBiplanar: true, planetDebugBiomeMaskNoise: false, planetDebugProps: false, planetErosion: true, planetGradient: true, planetGrass: true, planetHeightLerp: true, planetParallax: true, planetPoleFactor: true, planetSlope: true, preload: true, propsVisible: true, publicInstances: false, qualityPrefs: null, rayCollisionScan: false, region: null, reservedMem: 0, reverseDepth: true, scaleUI: null, screenPrefs: getDefaultScreenPrefs(), sensitivityPersona: 1, sensitivityShip: 1, serverDBUpdateTimer: null, serverLog: false, shadows: true, shapeGroups: allocI32(alloc_bytes(0), 0), shipBatching: true, showBounds: false, showCulling: false, showFPS: false, showPhysics: false, showVertexDensity: false, slowDown: false, soundDebug: false, soundLiveUpdate: false, trackGpuAlloc: false, trailerPerf: false, useMenu: true, volume: {ambient: 1, global: 1, music: 1, sfx: 1, voice: 1}};
    // getEnv@457
    // __add__@21
    // setStoragePath@16308
    setStoragePath(getEnv("APPDATA") + "/SpaceCraft/");
    // exists@407
    if (exists("prefs.sav")) {
      // exists@16311
      if (!exists("prefs.sav", [unknown enum variant])) {
        // getBytes@15993
        // write@16312
        write("prefs.sav", getBytes("prefs.sav"), [unknown enum variant], null);
        // deleteFile@447
        deleteFile("prefs.sav");
      }
    }
    // load@15977
    prefs = load(prefs, "prefs", true);
    if (prefs["scaleUI"] != null) {
      if (prefs["scaleUI"] == 0) {
        prefs.scaleUI = null;
      }
    }
    // isOfType@387
    if (isOfType(prefs["admin"], hl.BaseType)) {
      prefs.admin = null;
    }
    prefs.admin = null;
    return prefs;
  }

  dynamic function lockServer() {}

  dynamic function getLangs(): hl.types.ArrayObj {
    var LANGS_TXT = "en=English|de=Deutsch|fr=Français|ru=Русский|zh=简体中文|pt-BR=Português|pl=Polski|es=Español";
    // alloc_array@333
    // <none>@334
    // split@7
    while (LANGS_TXT.split("|").length > 0) {
      if (LANGS_TXT.split("|").length <= 0) {
        var l = null;
      }
      l = LANGS_TXT.split("|").array[0];
      0++;
      // split@7
      l = l.split("=");
      if (l.length <= 0) {
      }
      // __add__@21
      // __add__@21
      // exists@11796
      if (!get_loader().exists("extra/lang/export_" + l.array[0] + ".xml")) {
        if (l.length <= 0) {
        }
      }
      if (l.array[0] == "en") {
        if (l.length <= 0) {
        }
        if (l.length <= 1) {
        }
        // push@64
      }
    }
    return <none>(alloc_array([missing expr], 0));
  }

  dynamic function startServer(serverId: <none>, onReady: Function): Server {
    // string@388
    // __add__@21
    // __add__@21
    // set_value@14402
    var server = new Server@2193(params);
    // closure capture
    <construct0>().0 = onReady;
    // closure capture
    <construct0>().1 = server;
    // closure : <none>@16521
    // init@12712
    server.init((_: other) -> {
      if (reg0.0 != null) {
        reg0.0(reg0.1);
      }
      // closure : mainLoop@12698
      // run@2844
    }, serverId);
    return server;
  }

  dynamic function setupTextureFlags() {
    // toLowerCase@1
    var lowerCase = t.name.toLowerCase();
    // startsWith@15800
    if (startsWith(lowerCase, "assets/Biomes/")) {
      t.flags = t.flags || 4096;
    }
    if ($Game._inst != null) {
    }
    if (!$Game._inst.preloading) {
      t.flags = t.flags || 8192;
    }
    // startsWith@15800
    if (startsWith(t.name, "assets/Materials_Library")) {
      // toLowerCase@1
      // indexOf@5
      if (t.name.toLowerCase().indexOf("normal", null) == -1) {
        // indexOf@5
        if (t.name.indexOf("MaterialLibrary_Buildings", null) != -1) {
          // set_lodBias@2597
        }
        // indexOf@5
        if (t.name.indexOf("MaterialLibrary_Enviro", null) != -1) {
          // set_lodBias@2597
        }
        // indexOf@5
        if (t.name.indexOf("MaterialLibrary_Vehicule", null) != -1) {
          // set_lodBias@2597
        }
        // indexOf@5
        if (t.name.indexOf("MaterialLibrary_TrimSheets", null) != -1) {
          // set_lodBias@2597
        }
      }
    }
  }
}

class $DatabaseFile extends hl.Class {

  dynamic function __constructor__(expirableFile: <none>, _: <none>) {
    // __constructor__@14254
    __constructor__(this, file, expirableFile);
  }
}

class DatabaseFile extends shiro.db.DatabaseFile {

  static function __constructor__(file: DatabaseFile, expirableFile: <none>, _: <none>) {
    // __constructor__@14254
    __constructor__(this, file, expirableFile);
  }

  function loadFile(_: <none>): haxe.io.Bytes {
    // exists@16311
    if (!exists(file, [unknown enum variant])) {
      return null;
    }
    // read@16309
    return read(file, [unknown enum variant]);
  }

  function saveFile(bytes: <none>, _: haxe.io.Bytes) {
    // write@16312
    write(file, bytes, [unknown enum variant], null);
  }
}

static function <none>(_: <none>) {}

static function <none>(p: cdb.Lang, _: hrt.prefab.Prefab) {
  // applyPrefab@2432
  p.applyPrefab(reg1);
}

static function <none>(p: hrt.prefab.Prefab) {}

static function <none>(): other {
  // get@532
  return $Data.resource.byId.get("Unknown");
}

static function <none>(): other {
  // get@532
  return $Data.item.byId.get("Deprecated");
}

static function <none>(): other {
  // get@532
  return $Data.mission.byId.get("Deprecated");
}

static function <none>(): other {
  // get@532
  return $Data.permit.byId.get("Deprecated");
}

static function <none>(): other {
  // get@532
  return $Data.contract.byId.get("Deprecated");
}

static function <none>(): other {
  // get@532
  return $Data.farm.byId.get("Unknown");
}

static function <none>(): other {
  // get@532
  return $Data.craft.byId.get("Deprecated");
}

static function <none>(): <none> {
  // getSysArg@14207
  // getContent@15798
  return getContent(getSysArg("cdb", null));
}

static function <none>(e: Dynamic) {
  // string@388
  new dynobj@10325()["skipStack"] = 2;
  // __add__@21
  new dynobj@10325()["fileName"] = "src/lib/Error.hx";
  new dynobj@10325()["lineNumber"] = 101;
  new dynobj@10325()["className"] = "lib.Error";
  new dynobj@10325()["methodName"] = "logError";
  trace("[ERROR] " + string(e));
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
  shiro.online.$Log.maxErrorCount = 10;
  if (null == null) {
  }
  // fillExtra@14389
  fillExtra(new dynobj@10325());
  // aggregate@14390
  aggregate("stats.errors.sum", 1);
  // logError@14303
  logError("spacecraft", getVersion(), string(e), false, new dynobj@10325(), null, new dynobj@10325());
}

static function <none>() {
  // lockServer@14204
  lockServer(true);
  // langInit@14211
  langInit(true);
  if ($Game._inst != null) {
    // onCdbReload@4936
    $Game._inst.onCdbReload();
  }
  // lockServer@14204
  lockServer(false);
}

static function <none>(obj: sys.thread.Lock, pos: Dynamic, _: other) {
  // wait@2859
  // toString@427
  // __add__@21
  // __add__@21
  // get_value@15807
  if (get_value($Main.tag) != null) {
  }
  // __add__@21
  // formatOutput@14284
  // __add__@21
  // println@454
  println("[" + now().toString() + "] " + "" + formatOutput(pos, reg2));
  // logTrace@16516
  logTrace(pos);
  // release@2860
  obj.release();
}

static function <none>(from: hxbit.NetworkClient, msg: other) {
  if (msg.constructorIndex == 5) {
    var ok = msg.0;
    if (ok) {
    }
    // sys_exit@402
    sys_exit(1);
  }
}

static function <none>(ok: mpman.net.Host, _: Bool) {
  if (!reg1) {
    new dynobj@10325()["fileName"] = "src/Main.hx";
    new dynobj@10325()["lineNumber"] = 475;
    new dynobj@10325()["className"] = "Main";
    new dynobj@10325()["methodName"] = "checkAlive";
    trace("Failed to connect to server");
    // sys_exit@402
    sys_exit(1);
  }
  // sendMessage@5259
  ok.sendMessage([unknown enum variant], null);
  // closure : <none>@16519
  if ((from: hxbit.NetworkClient, msg: other) -> {
    if (msg.constructorIndex == 5) {
      var ok = msg.0;
      if (ok) {
      }
      // sys_exit@402
      sys_exit(1);
    }
  } == null) {
  } else {
    // closure : <none>@14807
  }
  ok.onMessage = (from: hxbit.NetworkClient, msg: other) -> {
    if (msg.constructorIndex == 5) {
      var ok = msg.0;
      if (ok) {
      }
      // sys_exit@402
      sys_exit(1);
    }
  }.<none>;
}

static function <none>() {
  // sys_exit@402
  sys_exit(2);
}

static function <none>(_: other) {
  if (reg0.0 != null) {
    reg0.0(reg0.1);
  }
  // closure : mainLoop@12698
  // run@2844
}

static function <none>(msg: <none>) {
  // __add__@21
  new dynobj@10325()["fileName"] = "src/lib/Error.hx";
  new dynobj@10325()["lineNumber"] = 101;
  new dynobj@10325()["className"] = "lib.Error";
  new dynobj@10325()["methodName"] = "logError";
  trace("[ERROR] " + msg);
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
  logError("spacecraft", getVersion(), msg, false, new dynobj@10325(), null, null);
  // println@454
  println("*** DB FATAL ERROR, EXIT SERVER ***");
  // sys_sleep@486
  sys_sleep(5);
  // sys_exit@402
  sys_exit(1);
}

