// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class $ConnectState extends hl.Class {

  dynamic function __constructor__(client: Server, uid: mpman.net.Client, _: <none>) {
    this.disconnected = false;
    this.checkedAdmin = false;
    this.server = server;
    this.uid = uid;
    this.client = client;
    // closure : onDisconnected@12725
    client.onDisconnected = this.onDisconnected;
  }
}

class $ServerDB extends hl.Class {

  dynamic function __constructor__(db: Server, _: shiro.db.Database) {
    // __constructor__@13013
    __constructor__(this, db);
    this.server = server;
  }
}

class Server {
  var host: shiro.db.ObjectHost;
  var mode: other;
  var localSid: <none>;
  var serverThread: sys.thread.Thread;
  var db: ServerDB;
  var state: st.GameState;
  var world: logic.gen.WorldLoader;
  var layout: lib.ServerLayout;
  var updateStates: hl.types.ArrayObj;
  var regularStates: hl.types.ArrayObj;
  var tempPlayer: st.Player;
  var waitLock: Int;
  var lastSave: Float;
  var params: other;
  var initialized: Bool;
  var currentPlayersMark: Int;
  var avgLoad: Float;
  var lastModeChange: Float;
  var RT: Float;
  var maxTimePerFrame: Float;
  var lastT: Float;
  var nextRT: Float;
  var lastFlushDb: Float;
  var serverFrameTime: Float;
  var flushDbDelay: Float;
  var lastCheckReference: Float;
  var lastCheckReferenceIndex: Int;
  var lastCheckGC: Float;
  var lastCheckDelete: Float;
  var isSolo: Bool;
  var lastCheckedDay: Int;
  var timeInit: Bool;
  var running: Bool;
  var updateAliveCb: hl.types.ArrayObj;
  var disconnectedPlayers: hl.types.ArrayObj;
  var pendingConnect: hl.types.ArrayObj;
  var bannedPlayers: hl.types.ArrayObj;
  static var updateTime_SKIP: Int;
  static var workerThread: sys.thread.Thread;

  dynamic function checkPermission(cb: <none>, _: Function) {
    cb(null);
  }

  dynamic function updatePlayerCount(_: Int) {}

  static function dateFromUTCString(s: <none>): Date {
    // fromString@432
    var localDate = fromString(s);
    // getTime@418
    // getTimezoneOffset@426
    // fromTime@431
    var utc = fromTime(localDate.getTime() - localDate.getTimezoneOffset() * 60 * 1000);
    return utc;
  }

  static function __constructor__(params: Server, _: other) {
    if (this.checkPermission == null) {
      // closure : checkPermission@12717
      this.checkPermission = this.checkPermission;
    }
    if (this.updatePlayerCount == null) {
      // closure : updatePlayerCount@12718
      this.updatePlayerCount = this.updatePlayerCount;
    }
    // alloc_array@333
    // <none>@334
    this.bannedPlayers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.pendingConnect = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.disconnectedPlayers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.updateAliveCb = <none>(alloc_array([missing expr], 0));
    this.running = true;
    this.lastCheckedDay = -1;
    this.isSolo = false;
    this.lastCheckDelete = -1000000000;
    this.lastCheckGC = -1000000000;
    this.lastCheckReferenceIndex = 0;
    this.lastCheckReference = -1000000000;
    this.flushDbDelay = 60;
    this.serverFrameTime = 0.06666666666666667;
    this.maxTimePerFrame = 5;
    this.RT = 0.3;
    this.params = params;
    this.layout = new lib.ServerLayout@2210(params.layout);
    this.lastT = sys_time();
    this.lastSave = this.lastT;
    this.nextRT = this.lastT + this.RT;
  }

  static function workMain() {
    while (true) {
      // readMessage@2854
      var f = readMessage(true);
      if (f == null) {
        break;
      }
      try {
        f.run();
        // closure : <none>@16708
        // run@2844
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
        trace("[ERROR] " + string(caught(readMessage(true)).__exceptionMessage()));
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
      logError("spacecraft", getVersion(), string(caught(readMessage(true)).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
      if (!true) {
        shiro.online.$Log.errorCount--;
        shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
      }
      if (false) {
        // thrown@23
        throw thrown(caught(readMessage(true)).__exceptionMessage())
      }
    }
  }

  function get_isQuadrantAuth(): Bool {
    return this.params.startParams.quadrantAuth;
  }

  function getTime(): Float {
    return this.state.time;
  }

  function log(pos: <none>, _: other) {
    // __add__@21
    trace("[SERVER] " + str);
  }

  function isSoloServer(): Bool {
    return this.isSolo;
  }

  function getRPCPlayer(): st.Player {
    if (this.tempPlayer != null) {
      return this.tempPlayer;
    }
    // get_rpcClient@5249
    if (this.host.get_rpcClient() == null) {
      // thrown@23
      throw thrown("Cannot call getRPCPlayer() outside of RPC")
    }
    // get_rpcClient@5249
    return this.host.get_rpcClient().ownerObject;
  }

  function withPlayer(cb: st.Player, _: Function) {
    var prev = this.tempPlayer;
    this.tempPlayer = p;
    cb();
    this.tempPlayer = prev;
  }

  function checkPurity(_: <none>): other {
    // purify@16709
    var name2 = purify(name, "X");
    if (name == name2) {
    }
    return {isPure: false, purifiedName: name2};
  }

  function searchPlayer(callb: <none>, _: Function) {
    // getKey@11600
    // closure : <none>@16710
    if (callb.<none> == null) {
    } else {
      // closure : <none>@16711
    }
    // search@13005
    search(this.db, st.$PlayerName, getKey(name), callb.<none>.<none>, null);
  }

  function iterStates(_: Function) {
    // hi64values@16680
    while (reg6.length > 0) {
      reg9++;
      var r = hi64values(this.db.objectCache)[0];
      // check@14
      if (st.$State.check(r)) {
        var st = r;
      }
      st = null;
      if (st != null) {
        f(st);
      }
    }
    while (this.db.toInsert.length > 0) {
      if (this.db.toInsert.length <= 0) {
        r = null;
      }
      r = this.db.toInsert.array[0];
      0++;
      // check@14
      if (st.$State.check(r)) {
        st = r;
      }
      st = null;
      if (st != null) {
        f(st);
      }
    }
  }

  function addWorkTask(done: Function, _: Function) {
    if ($Server.workerThread == null) {
      // closure : workMain@13089
      // create@2856
      $Server.workerThread = create("ServerWorker", () -> {
        while (true) {
          // readMessage@2854
          var f = readMessage(true);
          if (f == null) {
            break;
          }
          try {
            f.run();
            // closure : <none>@16708
            // run@2844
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
            trace("[ERROR] " + string(caught(readMessage(true)).__exceptionMessage()));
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
          logError("spacecraft", getVersion(), string(caught(readMessage(true)).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
          if (!true) {
            shiro.online.$Log.errorCount--;
            shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
          }
          if (false) {
            // thrown@23
            throw thrown(caught(readMessage(true)).__exceptionMessage())
          }
        }
      }, null);
      $Server.workerThread.isBlocking = false;
    }
    // sendMessage@2851
    $Server.workerThread.sendMessage({done: done, run: run, who: this.serverThread});
  }

  function flushDB(_: other) {
    waitAsync = if (waitAsync == null) {
      false;
    } else {
      waitAsync;
    };
    if (waitAsync) {
      this.db.db.<field19>();
    }
    // flush@5287
    this.host.flush();
    // flushDB@13070
    if (!this.host.flushDB()) {
      this.lastFlushDb = sys_time() - this.flushDbDelay + 1;
    }
    if (waitAsync) {
      this.db.db.<field19>();
    }
    if (this.disconnectedPlayers.length > 0) {
      // copy@78
      while (this.disconnectedPlayers.copy().length > 0) {
        if (this.disconnectedPlayers.copy().length <= 0) {
          var p = null;
        }
        p = this.disconnectedPlayers.copy().array[0];
        0++;
        if (p.databaseFlags && 256 != 0) {
          continue;
        }
        // remove@74
        p.isDisconnecting = false;
        // afterDisconnect@6916
        p.afterDisconnect();
      }
    }
  }

  function shield(_: Function) {
    try {
      f();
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

  function syncTime(init: Float, _: other) {
    init = if (init == null) {
      false;
    } else {
      init;
    };
    if (!this.timeInit) {
      this.timeInit = true;
      this.state.time = t;
      if (init) {
        t = t + 3;
      }
    } else {
      if (init) {
        return;
      }
      this.state.time = t;
    }
  }

  function updateTime() {
    var globals = this.state.quadrant.globals;
    // isCurrentServer@11704
    if (globals.isCurrentServer()) {
      globals.__host = null;
    }
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "Big delta time");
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
    if (reg14 == null) {
    }
    // fillExtra@14389
    fillExtra(new dynobj@10325());
    // aggregate@14390
    aggregate("stats.errors.sum", 1);
    // logError@14303
    logError("spacecraft", getVersion(), "Big delta time", false, new dynobj@10325(), null, null);
    // set_savedTime@11712
    globals.__host = globals.__host;
    // setDataModified@5032
    globals.setDataModified();
    reg29++;
    $Server.updateTime_SKIP = reg29;
    if ($Server.updateTime_SKIP % 20 == 0) {
      // serverBroadcast@14278
      $Main.CNX.serverBroadcast(SyncTime(this.state.time), null);
    }
    // getDay@12764
    var now = this.state.getDay();
    if (now > this.lastCheckedDay) {
      if (!this.isSolo) {
        this.lastCheckedDay = now;
        // alloc_array@333
        // <none>@334
        var todo = <none>(alloc_array([missing expr], 0));
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = todo;
        // closure : <none>@16718
        // iterStates@12691
        this.iterStates((s: other, _: st.State) -> {
          if (!reg1.<field22>()) {
          }
          if (reg1.<field36>()) {
            // get_isQuadrantAuth@12683
            if (s.0.get_isQuadrantAuth()) {
              try {
                // closure capture
                <construct0>().0 = s.1;
                // closure capture
                <construct0>().1 = reg1;
                // closure : <none>@16719
                reg1.<field42>((f: other, _: Function) -> {
                  // push@64
                });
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
          }
        });
        // processTodo@12697
        this.processTodo(todo);
        // processTodo@12697
        this.processTodo(todo);
        // processTodo@12697
        this.processTodo(todo);
        // processTodo@12697
        this.processTodo(todo);
        // processTodo@12697
        this.processTodo(todo);
      }
    }
  }

  function processTodo(_: hl.types.ArrayObj) {
    if (todo.length == 0) {
      return;
    }
    // random@386
    var st = if (todo.length <= random(todo.length)) {
      null;
    } else {
      todo.array[random(todo.length)];
    };
    // remove@74
    // closure capture
    <construct0>().0 = todo;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@16720
    // transaction@5082
    st.obj.transaction(st.callb, (_: other) -> {
      // processTodo@12697
      reg0.1.processTodo(reg0.0);
    });
  }

  function mainLoop() {
    while (this.running) {
      try {
        // loopOnce@2841
        this.serverThread.events.loopOnce(null);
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
      // __add__@21
      // __add__@21
      // average@16721
      average("mainLoop." + "events" + ".max", sys_time() - sys_time());
      if (this.initialized) {
        try {
          // loop@12701
          this.loop();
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
      try {
        // sleep@12702
        this.sleep(sys_time());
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
      // __add__@21
      // __add__@21
      // average@16721
      average("mainLoop." + "sleep" + ".min", sys_time() - sys_time());
      // __add__@21
      // __add__@21
      // average@16721
      average("mainLoop." + "total" + ".max", sys_time() - sys_time());
      // min@16722
      min("mainLoop.totalmin.min", sys_time() - sys_time());
    }
    new dynobj@10325()["fileName"] = "src/Server.hx";
    new dynobj@10325()["lineNumber"] = 223;
    new dynobj@10325()["className"] = "Server";
    new dynobj@10325()["methodName"] = "mainLoop";
    trace("Server stopped");
    // dispose@12699
    reg1.dispose();
  }

  function dispose() {
    // dispose@13063
    this.host.dispose();
    this.db.db.<field18>();
  }

  function measure(cb: <none>, _: Function) {
    var start = sys_time();
    cb();
    var end = sys_time();
    // __add__@21
    if (name == "sleep") {
    }
    // __add__@21
    // average@16721
    average("mainLoop." + name + ".max", end - start);
    if (name == "total") {
      // min@16722
      min("mainLoop.totalmin.min", end - start);
    }
  }

  function loop() {
    var gameSpeed = if (this.state != null) {
      this.state.gameSpeed;
    } else {
      1;
    };
    var t = sys_time();
    var dt = t - this.lastT;
    dt = this.maxTimePerFrame;
    this.lastT = t;
    if (this.state.quadrant == null) {
      return;
    }
    this.tempPlayer = null;
    while ([no condition]) {
      this.nextRT = this.nextRT + this.RT;
      0++;
    }
    this.state.time = this.state.time + this.RT * 0 * gameSpeed;
    while (0 <= this.regularStates.length - 1) {
      reg17--;
      if (this.regularStates.length <= this.regularStates.length - 1) {
      }
      if (this.regularStates.array[this.regularStates.length - 1] == null) {
        continue;
      }
      this.regularStates.array[this.regularStates.length - 1].<field39>();
      if (this.regularStates.length <= reg17 + 1) {
      }
      if (this.regularStates.array[reg17 + 1] == this.regularStates.array[this.regularStates.length - 1]) {
        try {
          this.regularStates.array[this.regularStates.length - 1].<field41>(this.RT * 0 * gameSpeed);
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
          trace("[ERROR] " + string(caught(this.regularStates.array[reg17 + 1]).__exceptionMessage()));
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
        logError("spacecraft", getVersion(), string(caught(this.regularStates.array[reg17 + 1]).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
        if (!true) {
          shiro.online.$Log.errorCount--;
          shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
        }
        if (false) {
          // thrown@23
          throw thrown(caught(this.regularStates.array[reg17 + 1]).__exceptionMessage())
        }
      }
    }
    // updateTime@12696
    this.updateTime();
    // updatePlayers@12710
    this.updatePlayers();
    // __add__@21
    // __add__@21
    // average@16721
    average("mainLoop." + "regularUpdate" + ".max", sys_time() - sys_time());
    while (0 <= this.updateStates.length - 1) {
      reg14--;
      if (this.updateStates.length <= this.updateStates.length - 1) {
      }
      if (this.updateStates.array[this.updateStates.length - 1] == null) {
        continue;
      }
      // syncServerUpdate@5086
      this.updateStates.array[this.updateStates.length - 1].syncServerUpdate();
      if (this.updateStates.length <= reg14 + 1) {
      }
      if (this.updateStates.array[reg14 + 1] == this.updateStates.array[this.updateStates.length - 1]) {
        try {
          this.updateStates.array[this.updateStates.length - 1].<field40>(dt * gameSpeed);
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
          trace("[ERROR] " + string(caught(this.updateStates.array[reg14 + 1]).__exceptionMessage()));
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
        logError("spacecraft", getVersion(), string(caught(this.updateStates.array[reg14 + 1]).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
        if (!true) {
          shiro.online.$Log.errorCount--;
          shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
        }
        if (false) {
          // thrown@23
          throw thrown(caught(this.updateStates.array[reg14 + 1]).__exceptionMessage())
        }
      }
    }
    // flush@5287
    this.host.flush();
    // __add__@21
    // __add__@21
    // average@16721
    average("mainLoop." + "update" + ".max", sys_time() - sys_time());
    shiro.db.$ObjectDB.ENABLE_LOG = $Main.PREFS.serverLog;
    this.lastFlushDb = t;
    // check@14
    if (shiro.db.$DatabaseMysqlAsync.check(this.db.db)) {
    }
    if (null != null) {
    }
    if (null != null) {
      if (null > 500) {
        if (null == null) {
        } else {
          // string@388
        }
        // __add__@21
        // println@454
        println("Flushing queue = " + string(null));
      }
    }
    // flushDB@12693
    this.flushDB(null);
    // __add__@21
    // __add__@21
    // average@16721
    average("mainLoop." + "flushDb" + ".max", sys_time() - sys_time());
    var autoSaveTime = if ($Main.PREFS.serverDBUpdateTimer != null) {
      $Main.PREFS.serverDBUpdateTimer;
    } else {
      if ($Main.CNX.takeover()) {
        300;
      } else {
        null;
      };
    };
    if (autoSaveTime != null) {
      // createAutoSave@12704
      reg1.createAutoSave();
    }
    if (this.host.clients.length > 1) {
    }
    var checkTime = 10 / 1;
    this.lastCheckReference = t;
    if (this.host.clients.length > 0) {
      reg17++;
      this.lastCheckReferenceIndex = reg17;
      if (this.host.clients.length <= this.lastCheckReferenceIndex % this.host.clients.length) {
      }
      // checkReferences@5288
      this.host.checkReferences(this.host.clients.array[this.lastCheckReferenceIndex % this.host.clients.length]);
    }
    // __add__@21
    // __add__@21
    // average@16721
    average("mainLoop." + "checkReferences" + ".max", sys_time() - sys_time());
    // checkTransactions@12957
    var dtrans = this.db.checkTransactions(5);
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "Slow Transactions");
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
    logError("spacecraft", getVersion(), "Slow Transactions", false, new dynobj@10325(), null, null);
    new dynobj@10325()["fileName"] = "src/Server.hx";
    new dynobj@10325()["lineNumber"] = 316;
    new dynobj@10325()["className"] = "Server";
    new dynobj@10325()["methodName"] = "loop";
    trace("*** STOPPED TRANSACTIONS, EXITING");
    // sys_exit@402
    sys_exit(1);
    this.lastCheckDelete = t;
    // flushClear@13073
    this.host.flushClear();
    // __add__@21
    // __add__@21
    // average@16721
    average("mainLoop." + "deleteReferences" + ".max", sys_time() - sys_time());
    // serverAnnounce@14276
    $Main.CNX.serverAnnounce(true);
    this.lastCheckGC = t;
    gc_major();
    // __add__@21
    // __add__@21
    // average@16721
    average("mainLoop." + "gc" + ".max", sys_time() - sys_time());
    // set@14419
    set("stats.playersCount.sum", this.state.players.array.length);
    while (this.updateAliveCb.length > 0) {
      // pop@63
      this.updateAliveCb.pop()();
    }
    // sampleBaseStats@16885
    sampleBaseStats("avg");
  }

  function sleep(_: Float) {
    var endT = lastTime + this.serverFrameTime;
    var curTime = sys_time();
    // check@14
    var db = if (shiro.db.$DatabaseMysqlAsync.check(this.db.db)) {
      this.db.db;
    } else {
      null;
    };
    while (true) {
      var stamp = sys_time();
      break;
      var dt = endT - stamp;
      dt = 0.001;
      if (db != null) {
        // work@16748
      }
      if (null) {
        continue;
      }
      // sys_sleep@486
      sys_sleep(dt);
    }
    var load = curTime - lastTime / this.serverFrameTime;
    this.avgLoad = this.avgLoad * 0.99 + load * 0.01;
    var throttle = [unknown enum variant];
    throttle = [unknown enum variant];
    throttle = [unknown enum variant];
    if (this.state != null) {
      if (this.state.throttle != throttle) {
        if (this.state.players.array.length > 8) {
          // string@388
          // __add__@21
          new dynobj@10325()["fileName"] = "src/Server.hx";
          new dynobj@10325()["lineNumber"] = 371;
          new dynobj@10325()["className"] = "Server";
          new dynobj@10325()["methodName"] = "sleep";
          trace("Changing mode to " + string(throttle));
          // set_throttle@12824
          switch (throttle.constructorIndex) {
            case 0:
            case 1:
            case 2:
          }
          // set_throttleTime@12827
          this.lastModeChange = curTime;
        }
      }
    }
    // set@14419
    set("mainLoop.load", load * 0.1);
    dt = curTime - lastTime;
    // ftos@618
    // __alloc__@16
    // __add__@21
    // __add__@21
    new dynobj@10325()["fileName"] = "src/Server.hx";
    new dynobj@10325()["lineNumber"] = 386;
    new dynobj@10325()["className"] = "Server";
    new dynobj@10325()["methodName"] = "sleep";
    trace("***** SERVER WAS STALLED FOR " + __alloc__(ftos(dt * 10 / 10, dt * 10), dt * 10) + "s");
    timeoutTick();
  }

  function saveDBFile(_: <none>) {
    // updateTime@12696
    this.updateTime();
    // flushDB@12693
    this.flushDB(true);
    this.lastSave = sys_time();
    // check@14
    var dbFile = if (shiro.db.$DatabaseFile.check(this.db.db)) {
      this.db.db;
    } else {
      null;
    };
    if (dbFile == null) {
      return;
    }
    // save@14228
    dbFile.save(target);
    var output = if (target != null) {
      target;
    } else {
      dbFile.file;
    };
    if ($Main.CNX.takeover()) {
      if (output != "save/latest.db") {
        // save@14228
        dbFile.save("save/latest.db");
      }
    }
  }

  function createAutoSave() {
    var dirName = "save";
    // toString@427
    // replace@614
    var now = new EReg@256("[ :\-]", "g").replace(now().toString(), "_");
    // __add__@21
    // __add__@21
    var fileName = "autosave_" + now + ".db";
    // __add__@21
    // __add__@21
    // __add__@21
    // saveDBFile@12703
    this.saveDBFile("" + dirName + "/" + fileName);
    // cleanAutoSaves@12705
    this.cleanAutoSaves();
  }

  function cleanAutoSaves() {
    // alloc_array@333
    // <none>@334
    var all = <none>(alloc_array([missing expr], 0));
    // listDirectory@16314
    while (listDirectory("save", [unknown enum variant]).length > 0) {
      if (listDirectory("save", [unknown enum variant]).length <= 0) {
        var f = null;
      }
      f = listDirectory("save", [unknown enum variant]).array[0];
      0++;
      // startsWith@15800
      if (startsWith(f, "autosave_")) {
        // substr@8
        // split@7
        var parts = f.substr(0, -3).split("_");
        // shift@66
        if (parts.length == 6) {
          try {
            if (parts.length <= 0) {
            }
            // __add__@21
            if (parts.length <= 1) {
            }
            // __add__@21
            // __add__@21
            if (parts.length <= 2) {
            }
            // __add__@21
            // __add__@21
            if (parts.length <= 3) {
            }
            // __add__@21
            // __add__@21
            if (parts.length <= 4) {
            }
            // __add__@21
            // __add__@21
            if (parts.length <= 5) {
            }
            // __add__@21
            // fromString@432
            var date = fromString(parts.array[0] + "-" + parts.array[1] + "-" + parts.array[2] + " " + parts.array[3] + ":" + parts.array[4] + ":" + parts.array[5]);
          }
          date = null;
          if (date != null) {
            // getTime@418
            // push@64
          }
        }
      }
    }
    if (all.length > 5) {
      // closure : <none>@16886
      if ((f1: other, f2: other) -> {
        // dyn_compare@16406
        return dyn_compare(f1.time, f2.time);
      } == null) {
      } else {
        // closure : <none>@16887
      }
      // sort@68
      all.sort((f1: other, f2: other) -> {
        // dyn_compare@16406
        return dyn_compare(f1.time, f2.time);
      }.<none>);
      while (all.length > 5) {
        if (all.length <= 0) {
        }
        // __add__@21
        // delete@16313
        delete("save/" + all.array[0].name, [unknown enum variant]);
        // shift@66
      }
    }
  }

  function syncPrefs() {
    shiro.db.$ObjectDB.ENABLE_LOG = $Main.PREFS.serverLog;
    if ($Main.PREFS.networkLog) {
      // defaultLogger@5266
      this.host.defaultLogger(null);
    } else {
      // setLogger@5271
      this.host.setLogger(null);
    }
  }

  function initWorld(_: Function) {
    // alloc_array@333
    // <none>@334
    this.updateStates = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.regularStates = <none>(alloc_array([missing expr], 0));
    if (this.params.startParams.worldRefDate != null) {
    }
    // dateFromUTCString@13090
    var worldTimeRef = dateFromUTCString("2026-05-04 00:00:00");
    this.state = new st.GameState@2177(worldTimeRef);
    if ($Main.CNX.takeover()) {
    }
    // set_globalProduceTimeFactor@12836
    // alloc_array@333
    alloc_array([missing expr], 6)[0] = new st.service.ShipPersona@10740();
    alloc_array([missing expr], 6)[1] = new st.service.Deploy@10741();
    alloc_array([missing expr], 6)[2] = new st.service.Teleport@3467();
    alloc_array([missing expr], 6)[3] = new st.service.EnterLeave@3471();
    alloc_array([missing expr], 6)[4] = new st.service.ShipManager@10742();
    alloc_array([missing expr], 6)[5] = new st.service.SpecialAction@10743();
    // <none>@334
    if (<none>(alloc_array([missing expr], 6)) == null) {
    }
    // set_services@12821
    if (this.state == null) {
    } else {
      if (this.state. == null) {
        this.state. = this.state;
      }
    }
    this.host.rootObject = this.state;
    this.world = new logic.gen.WorldLoader@2209(this);
    // closure capture
    <construct0>().0 = done;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@17046
    // init@12671
    this.world.init((_: other) -> {
      // getDay@12764
      reg0.1.lastCheckedDay = reg0.1.state.getDay();
      // initServer@12757
      reg0.1.layout.initServer(reg0.1.state.quadrant, reg0.1.params.sid);
      // getSoloId@12756
      if (reg0.1.layout.getSoloId() == reg0.1.params.sid) {
        // getStartPosition@12672
        var station = reg0.1.world.getStartPosition().station;
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = station;
        // <none>@334
        var states = <none>(alloc_array([missing expr], 1));
        // get_system@5483
        if (station.get_system().planets == null) {
        }
        while (station.get_system().planets.array.length > 0) {
          reg23++;
          if (station.get_system().planets.array.length <= 0) {
            var p = null;
          }
          p = station.get_system().planets.array.array[0];
          // push@64
          // push@64
          var res = p.res.resources;
          if (res != null) {
            // push@64
            if (res.staticChunks == null) {
            }
            while (res.staticChunks.array.length > 0) {
              reg24++;
              if (res.staticChunks.array.length <= 0) {
                var c = null;
              }
              c = res.staticChunks.array.array[0];
              // push@64
            }
            if (res.dynamicChunks == null) {
            }
            while (res.dynamicChunks.array.length > 0) {
              reg24++;
              if (res.dynamicChunks.array.length <= 0) {
                c = null;
              }
              c = res.dynamicChunks.array.array[0];
              // push@64
            }
          }
        }
        reg0.1.isSolo = true;
        while (states.length > 0) {
          if (states.length <= 0) {
            var s = null;
          }
          s = states.array[0];
          0++;
          // markReadOnly@12954
          reg0.1.db.markReadOnly(s);
          s.databaseFlags = s.databaseFlags || 1024;
        }
      }
      // loadFinished@13014
      reg0.1.db.loadFinished();
      // getSoloId@12756
      if (reg0.1.layout.getSoloId() != null) {
        // getStartPosition@12672
        // get_system@5483
        var system = reg0.1.world.getStartPosition().station.get_system();
        // isCurrentServer@5535
        if (system.isCurrentServer()) {
          if (system.planets == null) {
          }
          while (system.planets.array.length > 0) {
            reg23++;
            if (system.planets.array.length <= 0) {
              p = null;
            }
            p = system.planets.array.array[0];
            // closure : <none>@17087
            // generate@8060
          }
        }
      }
      reg0.0();
    });
  }

  function forceDisconnect(hard: st.Player, _: other) {
    hard = if (hard == null) {
      true;
    } else {
      hard;
    };
    if (p != null) {
      // indexOf@75
    }
    if (0 > this.state.players.array.indexOf(p, null)) {
      return;
    }
    // onDisconnect@6915
    p.onDisconnect();
    // flushDB@12693
    this.flushDB(null);
    p.isDisconnecting = true;
    // push@64
    // remove@74
    if (this.state.players.array.remove(p)) {
      if (this.state.players.obj != null) {
      }
    }
    var prev = null;
    while (this.host.clients.length > 0) {
      if (this.host.clients.length <= 0) {
        var c = null;
      }
      c = this.host.clients.array[0];
      0++;
      if (c.ownerObject == p) {
        // check@14
        if (mpman.net.$Client.check(c)) {
        }
        prev = null;
      }
    }
    if (prev != null) {
      if (hard) {
        // stop@12737
        prev.stop();
      } else {
        // set_ownerObject@5293
      }
    }
    // updatePlayers@12710
    this.updatePlayers();
    this.updatePlayerCount(this.state.players.array.length);
    if ($Main.CNX.takeover()) {
      // saveDBFile@12703
      this.saveDBFile(null);
      this.running = false;
    }
  }

  function playerConnect(p: mpman.net.Client, isNew: st.Player, _: other) {
    isNew = if (isNew == null) {
      false;
    } else {
      isNew;
    };
    if ($Main.PREFS.intro) {
    }
    var introInit = if (isNew) {
      true;
    } else {
      false;
    };
    if (introInit) {
      // set_solo@7076
    }
    // getMetadata@6972
    // resolveUserServer@12759
    var sid = this.layout.resolveUserServer(p.getMetadata());
    if (sid != this.params.sid) {
      // syncMetadata@6973
      p.syncMetadata(null);
      // stop@12737
      client.stop();
      if (isNew) {
      }
      if ($Main.PREFS.intro) {
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "User connected to wrong server");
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
        logError("spacecraft", getVersion(), "User connected to wrong server", false, new dynobj@10325(), null, null);
      }
      return;
    }
    // forceDisconnect@12708
    this.forceDisconnect(p, null);
    p.isDisconnecting = false;
    // remove@74
    // push@64
    if (this.state.players.obj != null) {
    }
    this.updatePlayerCount(this.state.players.array.length);
    if (p.currentShip != null) {
    }
    if (p.persona.cinematicSystem != null) {
    }
    if (p.persona.currentSystem.planets == null) {
    }
    while (p.persona.currentSystem.planets.array.length > 0) {
      reg42++;
      if (p.persona.currentSystem.planets.array.length <= 0) {
        var pl = null;
      }
      pl = p.persona.currentSystem.planets.array.array[0];
      if (pl.inf.props.flags && 1 << 0 != 0) {
        // event@6967
        p.event(Discover(pl));
      }
    }
    if (p == null) {
    } else {
      if (p. == null) {
        p. = p;
      }
    }
    // set_ownerObject@5293
    if (introInit) {
      if (p.currentShip != null) {
      }
      if (p.persona.cinematicSystem != null) {
      }
      if (p.persona.currentSystem.buildings.array.length <= 0) {
      }
      var st = p.persona.currentSystem.buildings.array.array[0];
      // event@6967
      p.event(Discover(st));
      // getService@12765
      // playerDock@16898
      playerDock(this.state.getService(st.service.$ShipPersona), p, st, 0, null);
      this.tempPlayer = p;
      // getIntroRoomIndex@9485
      // _hx_new@17116
      // teleportTo@9521
      st.teleportTo(_hx_new(st.getIntroRoomIndex(null), null, null, null), null, null);
      this.tempPlayer = this.tempPlayer;
    }
    if (p.currentShip != null) {
      if (p.currentShip.planet != null) {
        // generate@8060
      }
    }
    // sync@5289
    client.sync();
    // onConnect@6911
    p.onConnect();
    // afterConnect@6912
    p.afterConnect();
    // updatePlayers@12710
    this.updatePlayers();
    if (introInit) {
      // startMission@11399
    }
    // syncMetadata@6973
    p.syncMetadata(null);
    // flushDB@12693
    this.flushDB(null);
  }

  function updatePlayers() {
    this.currentPlayersMark++;
    this.currentPlayersMark = this.currentPlayersMark;
    if (this.state.players == null) {
    }
    while (this.state.players.array.length > 0) {
      reg2++;
      if (this.state.players.array.length <= 0) {
        var p = null;
      }
      p = this.state.players.array.array[0];
      if (p.currentShip != null) {
      }
      if (p.persona.cinematicSystem != null) {
      }
      p.persona.currentSystem.serverPlayersMark = this.currentPlayersMark;
    }
  }

  function onBroadcastMessage(uid: other, _: other) {
    switch (msg.constructorIndex) {
      case 0:
        // recvBroadcastSync@12997
        this.db.recvBroadcastSync(uid, false);
      case 1:
        // hi64get@14398
        var o = hi64get(this.host.globalCtx.refs, uid);
        if (o == null) {
          return;
        }
        // recvBroadcastSync@12997
        this.db.recvBroadcastSync(uid, true);
        // check@14
        var p = if (st.$Player.check(o)) {
          o;
        } else {
          null;
        };
        if (p != null) {
          // forceDisconnect@12708
          this.forceDisconnect(p, null);
        }
        // check@14
        var st = if (st.$State.check(o)) {
          o;
        } else {
          null;
        };
        if (st != null) {
          // push@64
        }
      case 2:
      case 3:
        var v = msg.0;
        // syncTime@12695
        this.syncTime(v, null);
      case 4:
        var text = msg.0;
        var sender = msg.1;
        var time = msg.2;
        // hi64get@14398
        var senderObj = hi64get(this.host.globalCtx.refs, sender);
        if (senderObj == null) {
          return;
        }
        // check@14
        sender = if (st.$Player.check(senderObj)) {
          senderObj;
        } else {
          null;
        };
        if (sender == null) {
          // __add__@21
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 101;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace("[ERROR] " + "Sender is not a player");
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
          logError("spacecraft", getVersion(), "Sender is not a player", false, new dynobj@10325(), null, null);
          return;
        }
        // sendCorpoChatMessageToCurrentServer@6992
        sender.sendCorpoChatMessageToCurrentServer(text, time);
      case 5:
        // hi64get@14398
        // check@14
        p = if (st.$Player.check(hi64get(this.host.globalCtx.refs, uid))) {
          hi64get(this.host.globalCtx.refs, uid);
        } else {
          null;
        };
        if (p == null) {
          return;
        }
        if (p.connected) {
          // string@388
          // __add__@21
          new dynobj@10325()["fileName"] = "src/Server.hx";
          new dynobj@10325()["lineNumber"] = 649;
          new dynobj@10325()["className"] = "Server";
          new dynobj@10325()["methodName"] = "onBroadcastMessage";
          trace("Forcing disconnected of " + string(p));
          // forceDisconnect@12708
          this.forceDisconnect(p, null);
        }
        if (p.databaseFlags && 256 != 0) {
          // closure : <none>@17117
          // delay@2867
        }
      case 6:
        while (this.pendingConnect.length > 0) {
          if (this.pendingConnect.length <= 0) {
            var c = null;
          }
          c = this.pendingConnect.array[0];
          0++;
          // getPlayerID@12721
          if (c.getPlayerID() == uid) {
            // refuse@12722
            c.refuse();
          }
        }
      case 7:
        text = msg.0;
        // string@388
        // __add__@21
        // __add__@21
        new dynobj@10325()["fileName"] = "src/Server.hx";
        new dynobj@10325()["lineNumber"] = 684;
        new dynobj@10325()["className"] = "Server";
        new dynobj@10325()["methodName"] = "onBroadcastMessage";
        trace(string(uid) + " : " + text);
      case 8:
        // hi64get@14398
        // check@14
        var base = if (ent.$SpaceBase.check(hi64get(this.host.globalCtx.refs, uid))) {
          hi64get(this.host.globalCtx.refs, uid);
        } else {
          null;
        };
        if (base != null) {
          // isCurrentServer@17120
          if (base.isCurrentServer()) {
            // doAbandon@17151
            base.doAbandon();
          }
        }
      case 9:
        var assetUID = msg.0;
        var fromUID = msg.1;
        var toUID = msg.2;
        // hi64get@14398
        // check@14
        var assetSt = if (st.$State.check(hi64get(this.host.globalCtx.refs, assetUID))) {
          hi64get(this.host.globalCtx.refs, assetUID);
        } else {
          null;
        };
        if (assetSt != null) {
          if (assetSt.<field22>()) {
            // hi64get@14398
            // check@14
            var from = if (st.$Corpo.check(hi64get(this.host.globalCtx.refs, fromUID))) {
              hi64get(this.host.globalCtx.refs, fromUID);
            } else {
              null;
            };
            // hi64get@14398
            // check@14
            var to = if (st.$Corpo.check(hi64get(this.host.globalCtx.refs, toUID))) {
              hi64get(this.host.globalCtx.refs, toUID);
            } else {
              null;
            };
            if (from != null) {
              if (to != null) {
                // closure : <none>@17582
                // serverTransferAsset@6763
                from.serverTransferAsset(assetSt, to, (b: Bool) -> {
                });
              }
            }
          }
        }
      case 10:
        var db = msg.0;
        // adminReloadDB@12843
        this.state.adminReloadDB(db, true);
    }
  }

  function init(localSid: Function, _: <none>) {
    new dynobj@10325()["fileName"] = "src/Server.hx";
    new dynobj@10325()["lineNumber"] = 692;
    new dynobj@10325()["className"] = "Server";
    new dynobj@10325()["methodName"] = "init";
    trace("init server");
    if (this.params.startParams.versionExt != null) {
      // __add__@21
      $Const.VERSION = $Const.VERSION + this.params.startParams.versionExt;
    }
    this.serverThread = current();
    this.localSid = localSid;
    this.initialized = false;
    this.mode = Server(this);
    // set_value@14402
    this.db = new ServerDB@2208(this, [missing expr]);
    // closure : dumpModifiedStats@12713
    this.db.onCommit = this.dumpModifiedStats;
    // closure : <none>@17583
    this.db.updateObject = this.<none>;
    // closure : <none>@17584
    this.db.broadcastSync = (uid: other, del: Bool) -> {
      if (del) {
      }
      // serverBroadcast@14278
      $Main.CNX.serverBroadcast([unknown enum variant], uid);
    };
    this.host = new shiro.db.ObjectHost@2199(this.db);
    this.host.lateRegistration = true;
    // syncPrefs@12706
    this.syncPrefs();
    // closure capture
    <construct0>().0 = onReady;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@17585
    // startServer@13060
    this.host.startServer((server: other, _: mpman.User) -> {
      if (reg1 == null) {
        // thrown@23
        throw thrown("Could not start server")
      }
      // closure : onBroadcastMessage@12711
      // closure capture
      <construct0>().0 = server.1.onBroadcastMessage;
      // closure capture
      <construct0>().1 = $Main.CNX;
      // closure : <none>@17586
      new dynobj@10325()["onBroadcastMessage"] = (bytes: other, _: haxe.io.Bytes) -> {
        // onServerMessage@14277
        bytes.1.onServerMessage(bytes.0, reg1);
      };
      // closure : <none>@17587
      new dynobj@10325()["onShutdown"] = (duration: other, _: Float, _: Float) -> {
        var map = new haxe.ds.StringMap@137();
        // set@533
        map.set("en", $Texts.ui_global_shutdown);
        if (map == null) {
        } else {
          if (map == null) {
          } else {
            if (map. == null) {
            }
          }
        }
        // set_currentGlobalMessage@12833
      };
      // closure : <none>@17588
      new dynobj@10325()["onGlobalMessage"] = (msgs: other, _: haxe.ds.StringMap) -> {
        if (reg1 == null) {
        } else {
          if (reg1 == null) {
          } else {
            if (reg1. == null) {
            }
          }
        }
        // set_currentGlobalMessage@12833
      };
      // serverRegister@14275
      $Main.CNX.serverRegister(server.1.params.sid, reg1.id, new dynobj@10325());
      // isDebug@14255
      if ($Main.CNX.isDebug()) {
        // serverAnnounce@14276
        $Main.CNX.serverAnnounce(null);
      }
      // closure : <none>@17589
      // initWorld@12707
      server.1.initWorld((_: other) -> {
        new dynobj@10325()["fileName"] = "src/Server.hx";
        new dynobj@10325()["lineNumber"] = 733;
        new dynobj@10325()["className"] = "Server";
        new dynobj@10325()["methodName"] = "init";
        trace("server init done");
        reg0.1.initialized = true;
        reg0.0();
      });
      new dynobj@10325()["fileName"] = "src/Server.hx";
      new dynobj@10325()["lineNumber"] = 737;
      new dynobj@10325()["className"] = "Server";
      new dynobj@10325()["methodName"] = "init";
      trace("server started");
    }, localSid);
    // closure : onClientMessage@12714
    if (this.onClientMessage == null) {
    } else {
      // closure : <none>@14807
    }
    this.host.onMessage = this.onClientMessage.<none>;
  }

  function dumpModifiedStats(_: hl.types.ArrayObj) {
    if (500 > arr.length) {
      return;
    }
    var classes = new haxe.ds.StringMap@137();
    while (arr.length > 0) {
      if (arr.length <= 0) {
        var v = null;
      }
      v = arr.array[0];
      0++;
      // getClass@15771
      // getClassName@15770
      var name = getClassName(getClass(v));
      // get@532
      v = classes.get(name);
      if (v == null) {
        v = {r: 0};
        // set@533
        classes.set(name, v);
      }
      v.r++;
      v.r = v.r;
    }
    // alloc_array@333
    // <none>@334
    if (classes == null) {
    } else {
      if (classes. == null) {
        classes. = classes;
      }
    }
    while (reg20.keys().hasNext()) {
      var k = reg20.keys().next();
      v = classes.get(k);
      // push@64
    }
    var changes = <none>(alloc_array([missing expr], 0));
    // closure : <none>@17590
    if ((c1: other, c2: other) -> {
      return c1.count - c2.count;
    } == null) {
    } else {
      // closure : <none>@17591
    }
    // sort@68
    changes.sort((c1: other, c2: other) -> {
      return c1.count - c2.count;
    }.<none>);
    while (changes.length > 0) {
      if (changes.length <= 0) {
        var c = null;
      }
      c = changes.array[0];
      0++;
      if (c.count > 100) {
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        new dynobj@10325()["fileName"] = "src/Server.hx";
        new dynobj@10325()["lineNumber"] = 759;
        new dynobj@10325()["className"] = "Server";
        new dynobj@10325()["methodName"] = "dumpModifiedStats";
        trace("Changes (" + c.name + ") x" + c.count);
      }
    }
  }

  function onClientMessage(msg: hxbit.NetworkClient, _: other) {
    if (!this.initialized) {
      client.processID();
      return;
    }
    client = client;
    switch (msg.constructorIndex) {
      case 0:
        var uid = msg.0;
        var force = msg.1;
        var realm = msg.2;
        if (realm != null) {
        }
        if (realm == this.params.realm) {
          // indexOf@75
        }
        if (0 <= this.bannedPlayers.indexOf(uid, null)) {
          // stop@12737
          client.stop();
          return;
        }
        // start@12723
        new ConnectState@10683(this, client, uid).start(force);
      case 1:
        // sendMessage@5291
        client.sendMessage(SetTime(this.state.time));
      case 3:
        // get_user@12734
        if (client.get_user().id == null) {
        }
        // __add__@21
        new dynobj@10325()["fileName"] = "src/Server.hx";
        new dynobj@10325()["lineNumber"] = 780;
        new dynobj@10325()["className"] = "Server";
        new dynobj@10325()["methodName"] = "onClientMessage";
        trace("Resetting player " + client.get_user().id);
        // get_user@12734
        // ofString@368
        // closure capture
        <construct0>().0 = client;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@17592
        if ((p: other, _: st.Player) -> {
          if (reg1 == null) {
            // stop@12737
            p.0.stop();
            return;
          }
          reg1.isRemoving = true;
          // forceDisconnect@12708
          p.1.forceDisconnect(reg1, null);
          // closure : <none>@17593
          // asyncRemove@6908
          reg1.asyncRemove((_: other) -> {
            // get_user@12734
            // saveMeta@12715
            saveMeta(reg0.1, reg0.0.get_user().id, null, null, null);
            // stop@12737
            reg0.0.stop();
          });
        } == null) {
        } else {
          // closure : <none>@17594
        }
        // search@13005
        search(this.db, st.$Player, ofString(client.get_user().id, null), (p: other, _: st.Player) -> {
          if (reg1 == null) {
            // stop@12737
            p.0.stop();
            return;
          }
          reg1.isRemoving = true;
          // forceDisconnect@12708
          p.1.forceDisconnect(reg1, null);
          // closure : <none>@17593
          // asyncRemove@6908
          reg1.asyncRemove((_: other) -> {
            // get_user@12734
            // saveMeta@12715
            saveMeta(reg0.1, reg0.0.get_user().id, null, null, null);
            // stop@12737
            reg0.0.stop();
          });
        }.<none>, null);
      case 4:
        // alloc_bytes@14396
        alloc_bytes(4)[0 << 2] = 2;
        0++;
        // allocI32@53
        var c = allocI32(alloc_bytes(4), 1);
        // closure capture
        <construct0>().0 = client;
        // closure capture
        <construct0>().1 = c;
        // closure : <none>@17595
        var gotResult = (ok: other, _: Bool) -> {
          if (!reg1) {
            // sendMessage@5291
            ok.0.sendMessage(Alive(false));
          }
          if (ok.1.length <= 0) {
            // __expand@332
            ok.1.__expand(0);
          }
          ok.1.bytes[0 << 2]--;
          ok.1.bytes[0 << 2] = ok.1.bytes[0 << 2];
          if (ok.1.length <= 0) {
          }
          if (ok.1.bytes[0 << 2] == 0) {
            // sendMessage@5291
            ok.0.sendMessage(Alive(true));
          }
        };
        if ($Data.faction.all.length <= 0) {
        }
        var id = $Data.faction.all.array[0].id;
        // ofString@368
        var key = ofString(id, null);
        // closure capture
        <construct0>().0 = gotResult;
        // closure capture
        <construct0>().1 = id;
        // closure : <none>@17596
        if ((f: other, _: st.Corpo) -> {
          if (reg1 != null) {
          }
          if (reg1.faction == f.1) {
          }
          f.0(false);
        } == null) {
        } else {
          // closure : <none>@17597
        }
        // search@13005
        search(this.db, st.$Corpo, key, (f: other, _: st.Corpo) -> {
          if (reg1 != null) {
          }
          if (reg1.faction == f.1) {
          }
          f.0(false);
        }.<none>, null);
        // closure : <none>@17598
        // push@64
      case 6:
        // sendMessage@5291
        client.sendMessage([unknown enum variant]);
    }
  }

  function saveMeta(meta: <none>, onSaved: haxe.io.Bytes, transferRealm: Function, _: other) {
    // indexOf@75
    if (0 <= this.bannedPlayers.indexOf(uid, null)) {
      return;
    }
    // isDebug@14255
    if (!$Main.CNX.isDebug()) {
    }
    if ($Main.CNX.takeover()) {
      this.db.db.<field16>(uid, meta);
      if (onSaved != null) {
        // closure capture
        <construct0>().0 = true;
        // closure capture
        <construct0>().1 = onSaved;
        // closure : <none>@17599
        // delay@2867
      }
    } else {
      if (transferRealm != null) {
      }
      if (transferRealm != null) {
      }
      if (null != null) {
      }
      if (null != null) {
      }
      // saveUserInfo@17600
      saveUserInfo(uid, {meta: meta, realm: this.params.realm, zone: this.params.zone}, onSaved);
    }
  }

  function loadRawMeta(onMeta: <none>, _: Function) {
    // isDebug@14255
    if (!$Main.CNX.isDebug()) {
    }
    if ($Main.CNX.takeover()) {
      this.db.db.<field17>(uid, onMeta);
    } else {
      // closure capture
      <construct0>().0 = onMeta;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@17602
      // loadUserInfo@17601
      loadUserInfo(uid, null, (inf: other, _: hl.types.ArrayObj) -> {
        while (reg1.length > 0) {
          if (reg1.length <= 0) {
            var i = null;
          }
          i = reg1.array[0];
          0++;
          if (i.realm == inf.1.params.realm) {
            inf.0(i.meta);
            return;
          }
        }
        inf.0(null);
      });
    }
  }

  function checkAdmin(cb: <none>, _: Function) {
    // closure : <none>@17603
    this.checkPermission(uid, cb.<none>);
  }

  function createUser(name: <none>, _: <none>): st.Player {
    // getStartPosition@12672
    var start = this.world.getStartPosition();
    var p = new st.Player@1137(uid, name);
    // get_system@5483
    var system = start.station.get_system();
    // createInit@6893
    p.createInit();
    // event@6967
    p.event(Discover(start.station));
    // set_persona@7017
    var kind = if ($Main.PREFS.intro) {
      "StartShip";
    } else {
      "TestShip";
    };
    // closure : <none>@17606
    var ship = new ent.Ship@1056(Cdb(kind), p, system, p.<none>, null);
    ship = new ent.Ship@1056(new h3d.VectorImpl@664(start.position.x, start.position.y, start.position.z));
    // math_cos@16700
    // math_sin@16701
    // isNearlyZero@17607
    if (isNearlyZero(math_cos(start.direction) - ship.rotateX, 0.0001)) {
      // isNearlyZero@17607
      if (isNearlyZero(math_sin(start.direction) - ship.rotateY, reg34)) {
        // isNearlyZero@17607
        if (isNearlyZero(0 - ship.rotateZ, reg35)) {
          // isNearlyZero@17607
          if (isNearlyZero(0 - ship.rotateUpX, reg36)) {
            // isNearlyZero@17607
            if (isNearlyZero(0 - ship.rotateUpY, reg37)) {
              // isNearlyZero@17607
              if (isNearlyZero(1 - ship.rotateUpZ, reg38)) {
                // isNearlyZero@17607
                if (isNearlyZero(0 - ship.tiltX, reg39)) {
                  // isNearlyZero@17607
                }
              }
            }
          }
        }
      }
    }
    if (!isNearlyZero(0 - ship.tiltY, reg40)) {
      // _orientTo@8810
      _orientTo(ship, ship.locationId, math_cos(start.direction), math_sin(start.direction), 0, 0, 0, 1, 0, 0);
    }
    // onModelChanged@8964
    ship.onModelChanged();
    // rechargeAll@9068
    ship.rechargeAll();
    // fillFTL@10617
    ship.systems.fillFTL();
    // get@532
    while ($Data.shipModel.byId.get(kind).startItems.length > 0) {
      reg56++;
      if ($Data.shipModel.byId.get(kind).startItems.length <= 0) {
        var i = null;
      }
      i = $Data.shipModel.byId.get(kind).startItems.array[0];
      if (i.item == null) {
        var it = null;
      }
      // getCache@17608
      it = getCache(i.item);
      // isType@6650
      if (it.isType("PlayerItem")) {
        if (p.persona.equipmentPreset == null) {
          // alloc_array@333
          // <none>@334
          if (<none>(alloc_array([missing expr], 0)) == null) {
            break;
          }
          while (<none>(alloc_array([missing expr], 0)).length > 0) {
            if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            }
            0++;
            if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
              if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
              }
              if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
                new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
              }
              // bindHost@10497
              <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
            }
          }
          // set_equipmentPreset@10165
        }
        if (it.<field15>().<field22>() != null) {
          if (p.persona.equipmentPreset == null) {
          }
          if (p.persona.equipmentPreset. == null) {
            p.persona.equipmentPreset. = p.persona.equipmentPreset;
          }
          // bindHost@10497
          it.<field15>().<field22>().bindHost(p.persona.equipmentPreset, 0);
        }
        // push@64
        if (p.persona.equipmentPreset.obj != null) {
        }
        // updateSkillPresetFromNewItem@10133
        p.persona.updateSkillPresetFromNewItem(it);
        // onEquipmentModified@10111
        p.persona.onEquipmentModified(null);
      }
      if (i.qty != null) {
      }
      // adminAddItem@7094
      p.adminAddItem(it, 1, null);
    }
    return p;
  }
}

class ServerDB extends shiro.db.ObjectDBLate {
  var server: Server;

  static function __constructor__(server: ServerDB, db: Server, _: shiro.db.Database) {
    // __constructor__@13013
    __constructor__(this, db);
    this.server = server;
  }

  function loadFinished() {
    // loadFinished@12993
    this.loadFinished();
    // flushAlive@13015
    this.flushAlive();
  }

  function flushAlive() {
    while (this.toAlive.length > 0) {
      var prev = this.toAlive;
      // alloc_array@333
      // <none>@334
      this.toAlive = <none>(alloc_array([missing expr], 0));
      // alloc_array@333
      // <none>@334
      var states = <none>(alloc_array([missing expr], 0));
      while (prev.length > 0) {
        if (prev.length <= 0) {
          var o = null;
        }
        o = prev.array[0];
        0++;
        // check@14
        if (st.$State.check(o)) {
          var st = o;
        }
        st = null;
        if (st != null) {
          // push@64
          continue;
        }
        // check@14
        if (hxbit.$NetworkSerializable.check(o)) {
          var ns = o;
        }
        ns = null;
        if (ns != null) {
        }
      }
      // initGroup@5332
      initGroup(states, null, null);
    }
  }
}

class $Server extends hl.Class {
  var updateTime_SKIP: Int;
  var workerThread: sys.thread.Thread;

  dynamic function dateFromUTCString(): Date {
    // fromString@432
    var localDate = fromString(s);
    // getTime@418
    // getTimezoneOffset@426
    // fromTime@431
    var utc = fromTime(localDate.getTime() - localDate.getTimezoneOffset() * 60 * 1000);
    return utc;
  }

  dynamic function __constructor__(_: other) {
    if (this.checkPermission == null) {
      // closure : checkPermission@12717
      this.checkPermission = this.checkPermission;
    }
    if (this.updatePlayerCount == null) {
      // closure : updatePlayerCount@12718
      this.updatePlayerCount = this.updatePlayerCount;
    }
    // alloc_array@333
    // <none>@334
    this.bannedPlayers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.pendingConnect = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.disconnectedPlayers = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.updateAliveCb = <none>(alloc_array([missing expr], 0));
    this.running = true;
    this.lastCheckedDay = -1;
    this.isSolo = false;
    this.lastCheckDelete = -1000000000;
    this.lastCheckGC = -1000000000;
    this.lastCheckReferenceIndex = 0;
    this.lastCheckReference = -1000000000;
    this.flushDbDelay = 60;
    this.serverFrameTime = 0.06666666666666667;
    this.maxTimePerFrame = 5;
    this.RT = 0.3;
    this.params = params;
    this.layout = new lib.ServerLayout@2210(params.layout);
    this.lastT = sys_time();
    this.lastSave = this.lastT;
    this.nextRT = this.lastT + this.RT;
  }

  dynamic function workMain() {
    while (true) {
      // readMessage@2854
      var f = readMessage(true);
      if (f == null) {
        break;
      }
      try {
        f.run();
        // closure : <none>@16708
        // run@2844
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
        trace("[ERROR] " + string(caught(readMessage(true)).__exceptionMessage()));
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
      logError("spacecraft", getVersion(), string(caught(readMessage(true)).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
      if (!true) {
        shiro.online.$Log.errorCount--;
        shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
      }
      if (false) {
        // thrown@23
        throw thrown(caught(readMessage(true)).__exceptionMessage())
      }
    }
  }
}

class ConnectState {
  var server: Server;
  var client: mpman.net.Client;
  var uid: <none>;
  var player: st.Player;
  var checkedAdmin: Bool;
  var disconnected: Bool;

  static function __constructor__(server: ConnectState, client: Server, uid: mpman.net.Client, _: <none>) {
    this.disconnected = false;
    this.checkedAdmin = false;
    this.server = server;
    this.uid = uid;
    this.client = client;
    // closure : onDisconnected@12725
    client.onDisconnected = this.onDisconnected;
  }

  function getPlayerID(): other {
    if (this.player != null) {
      return this.player.__uid;
    }
    return null;
  }

  function refuse() {
    if (this.disconnected) {
      return;
    }
    // sendMessage@5291
    this.client.sendMessage([unknown enum variant]);
    // closure : <none>@17632
    // delay@2867
    this.disconnected = true;
  }

  function start(_: Bool) {
    if (this.server.state.throttle == [unknown enum variant]) {
      if (!this.checkedAdmin) {
        if (force) {
          // closure : <none>@17633
          // checkAdmin@12719
          this.server.checkAdmin(this.uid, this.<none>);
        }
        // refuse@12722
        this.refuse();
        return;
      }
    }
    if ($Main.CNX.takeover()) {
      // fromPlatform@16247
      this.uid = fromPlatform(Dev("USER"));
      // connect@12726
      this.connect();
      return;
    }
    // get_user@12734
    if (this.uid == this.client.get_user().id) {
      // connect@12726
      this.connect();
      return;
    }
    // get_user@12734
    // closure : <none>@17634
    // checkAdmin@12719
    this.server.checkAdmin(this.client.get_user().id, this.<none>);
  }

  function stop(_: <none>) {
    if (msg != null) {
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
    }
    // stop@12737
    this.client.stop();
  }

  function onDisconnected() {
    this.disconnected = true;
    if (this.player == null) {
      return;
    }
    // syncMetadata@6973
    this.player.syncMetadata(null);
    // forceDisconnect@12708
    this.server.forceDisconnect(this.player, null);
  }

  function connect() {
    // ofString@368
    // closure : onPlayer@12728
    if (this.onPlayer == null) {
    } else {
      // closure : <none>@17594
    }
    // search@13005
    search(this.server.db, st.$Player, ofString(this.uid, null), this.onPlayer.<none>, null);
  }

  function createNewPlayer() {
    // getTransferUID@11604
    var tid = getTransferUID(this.uid);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = true;
    // <none>@334
    var isNew = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = tid;
    // closure capture
    <construct0>().1 = isNew;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@17635
    // loadRawMeta@12716
    this.server.loadRawMeta(tid, (transfer: other, _: haxe.io.Bytes) -> {
      // getObjType@12975
      var ot = transfer.2.server.db.getObjType(st.$Player);
      // ofString@368
      var key = ofString(transfer.2.uid, null);
      var start = sys_time();
      if (transfer.2.server.db.db.seed(reg14, key) != null) {
        // stop@12724
        transfer.2.stop("Duplicate user in database");
        return;
      }
      var dt = sys_time() - start;
      // ftos@618
      // __alloc__@16
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/Server.hx";
      new dynobj@10325()["lineNumber"] = 1029;
      new dynobj@10325()["className"] = "ConnectState";
      new dynobj@10325()["methodName"] = "createNewPlayer";
      trace("*** SPENT " + __alloc__(ftos(dt, ot), ot) + " in searchSync");
      // get_user@12734
      // createUser@12720
      transfer.2.player = transfer.2.server.createUser(transfer.2.uid, transfer.2.client.get_user().name);
      transfer.2.player.checkedAdmin = transfer.2.checkedAdmin;
      if (reg1 != null) {
        // loadTransferData@6995
        transfer.2.player.loadTransferData(reg1);
        if (transfer.1.length <= 0) {
          // __expand@84
          transfer.1.__expand(0);
        }
        transfer.1.array[0] = false;
        // closure : <none>@17636
        // saveMeta@12715
        saveMeta(transfer.2.server, transfer.0, null, (b: Bool) -> {
        }, null);
      }
      // syncMetadata@6973
      transfer.2.player.syncMetadata(null);
      if (transfer.1.length <= 0) {
      }
      // playerConnect@12709
      transfer.2.server.playerConnect(transfer.2.client, transfer.2.player, transfer.1.array[0]);
    });
  }

  function onPlayer(_: st.Player) {
    // loadFinished@13014
    this.server.db.loadFinished();
    // forceDisconnect@12708
    this.server.forceDisconnect(p, null);
    if (p == null) {
      if (!this.server.isSolo) {
        // getSoloId@12756
        if (this.server.layout.getSoloId() != null) {
        }
      }
      if (!$Main.PREFS.intro) {
        // createNewPlayer@12727
        this.createNewPlayer();
        return;
      }
      // stop@12724
      this.stop("Cannot create a player if not solo server");
      return;
    }
    if (p.isRemoving) {
      if (this.uid == null) {
      }
      // __add__@21
      // stop@12724
      this.stop("Reconnecting while removing " + this.uid);
      return;
    }
    if (p.nameRef != null) {
      if (p.currentShip != null) {
      }
    }
    if (p.persona != null) {
      if (p.currentShip != null) {
      }
      if (p.persona.cinematicSystem != null) {
      }
      if (p.persona.currentSystem == null) {
      }
    }
    if (true) {
      if (this.uid == null) {
      }
      // __add__@21
      // stop@12724
      this.stop("Invalid data, cannot connect " + this.uid);
      return;
    }
    this.player = p;
    p.checkedAdmin = this.checkedAdmin;
    if (p.connected) {
      // string@388
      // __add__@21
      new dynobj@10325()["fileName"] = "src/Server.hx";
      new dynobj@10325()["lineNumber"] = 1074;
      new dynobj@10325()["className"] = "ConnectState";
      new dynobj@10325()["methodName"] = "onPlayer";
      trace(string(p) + " was connected elsewhere, force disconnect");
      // serverBroadcast@14278
      $Main.CNX.serverBroadcast([unknown enum variant], p.__uid);
      // push@64
      // closure : <none>@17637
      // delay@2867
    } else {
      // refresh@12729
      this.refresh();
    }
  }

  function refresh() {
    if (this.disconnected) {
      return;
    }
    var knownShip = this.player.currentShip;
    // getAllPlayerStates@6913
    var objs = this.player.getAllPlayerStates();
    // closure capture
    <construct0>().0 = objs;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@17638
    // refreshObjects@12970
    this.server.db.refreshObjects(objs, (b: other, _: Bool) -> {
      // onRefresh@12730
      b.1.onRefresh(b.0, reg1);
    });
  }

  function onRefresh(b: hl.types.ArrayObj, _: Bool) {
    if (this.disconnected) {
      return;
    }
    if (!b) {
      // stop@12724
      this.stop("Could not refresh player objects");
      return;
    }
    // getAllPlayerStates@6913
    var newObjs = this.player.getAllPlayerStates();
    while (objs.length > 0) {
      if (objs.length <= 0) {
        var o = null;
      }
      o = objs.array[0];
      0++;
      // remove@74
    }
    if (newObjs.length > 0) {
      while (newObjs.length > 0) {
        if (newObjs.length <= 0) {
          o = null;
        }
        o = newObjs.array[0];
        0++;
        // push@64
      }
      // closure capture
      <construct0>().0 = objs;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@17639
      // refreshObjects@12970
      this.server.db.refreshObjects(newObjs, (b: other, _: Bool) -> {
        // onRefresh@12730
        b.1.onRefresh(b.0, reg1);
      });
      return;
    }
    // playerConnect@12709
    this.server.playerConnect(this.client, this.player, null);
  }
}

static function <none>(_: other) {
  try {
    reg0.done();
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

static function <none>(pn: Function, _: st.PlayerName) {
  if (reg1 == null) {
  }
  pn(reg1.parentState);
}

static function <none>(_: Function, _: shiro.db.State) {
  reg0(reg1);
}

static function <none>(f: other, _: Function) {
  // push@64
}

static function <none>(s: other, _: st.State) {
  if (!reg1.<field22>()) {
  }
  if (reg1.<field36>()) {
    // get_isQuadrantAuth@12683
    if (s.0.get_isQuadrantAuth()) {
      try {
        // closure capture
        <construct0>().0 = s.1;
        // closure capture
        <construct0>().1 = reg1;
        // closure : <none>@16719
        reg1.<field42>((f: other, _: Function) -> {
          // push@64
        });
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
  }
}

static function <none>(_: other) {
  // processTodo@12697
  reg0.1.processTodo(reg0.0);
}

static function <none>(f1: other, f2: other): Int {
  // dyn_compare@16406
  return dyn_compare(f1.time, f2.time);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: ent.Planet) {
  // broadcastSync@5035
  reg0.res.broadcastSync();
}

static function <none>(_: other) {
  // getDay@12764
  reg0.1.lastCheckedDay = reg0.1.state.getDay();
  // initServer@12757
  reg0.1.layout.initServer(reg0.1.state.quadrant, reg0.1.params.sid);
  // getSoloId@12756
  if (reg0.1.layout.getSoloId() == reg0.1.params.sid) {
    // getStartPosition@12672
    var station = reg0.1.world.getStartPosition().station;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = station;
    // <none>@334
    var states = <none>(alloc_array([missing expr], 1));
    // get_system@5483
    if (station.get_system().planets == null) {
    }
    while (station.get_system().planets.array.length > 0) {
      reg23++;
      if (station.get_system().planets.array.length <= 0) {
        var p = null;
      }
      p = station.get_system().planets.array.array[0];
      // push@64
      // push@64
      var res = p.res.resources;
      if (res != null) {
        // push@64
        if (res.staticChunks == null) {
        }
        while (res.staticChunks.array.length > 0) {
          reg24++;
          if (res.staticChunks.array.length <= 0) {
            var c = null;
          }
          c = res.staticChunks.array.array[0];
          // push@64
        }
        if (res.dynamicChunks == null) {
        }
        while (res.dynamicChunks.array.length > 0) {
          reg24++;
          if (res.dynamicChunks.array.length <= 0) {
            c = null;
          }
          c = res.dynamicChunks.array.array[0];
          // push@64
        }
      }
    }
    reg0.1.isSolo = true;
    while (states.length > 0) {
      if (states.length <= 0) {
        var s = null;
      }
      s = states.array[0];
      0++;
      // markReadOnly@12954
      reg0.1.db.markReadOnly(s);
      s.databaseFlags = s.databaseFlags || 1024;
    }
  }
  // loadFinished@13014
  reg0.1.db.loadFinished();
  // getSoloId@12756
  if (reg0.1.layout.getSoloId() != null) {
    // getStartPosition@12672
    // get_system@5483
    var system = reg0.1.world.getStartPosition().station.get_system();
    // isCurrentServer@5535
    if (system.isCurrentServer()) {
      if (system.planets == null) {
      }
      while (system.planets.array.length > 0) {
        reg23++;
        if (system.planets.array.length <= 0) {
          p = null;
        }
        p = system.planets.array.array[0];
        // closure : <none>@17087
        // generate@8060
      }
    }
  }
  reg0.0();
}

static function <none>(_: st.Player) {
  if (reg0.databaseFlags && 256 != 0) {
    // string@388
    // __add__@21
    new dynobj@10325()["fileName"] = "src/Server.hx";
    new dynobj@10325()["lineNumber"] = 655;
    new dynobj@10325()["className"] = "Server";
    new dynobj@10325()["methodName"] = "onBroadcastMessage";
    trace("Not yet flushed " + string(reg0));
    // serverBroadcast@14278
    $Main.CNX.serverBroadcast([unknown enum variant], reg0.__uid);
  }
}

static function <none>(b: Bool) {}

static function <none>(st: Server, _: shiro.db.State) {
  try {
    // update@13008
    st.db.update(reg1);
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

static function <none>(uid: other, del: Bool) {
  if (del) {
  }
  // serverBroadcast@14278
  $Main.CNX.serverBroadcast([unknown enum variant], uid);
}

static function <none>(bytes: other, _: haxe.io.Bytes) {
  // onServerMessage@14277
  bytes.1.onServerMessage(bytes.0, reg1);
}

static function <none>(duration: other, _: Float, _: Float) {
  var map = new haxe.ds.StringMap@137();
  // set@533
  map.set("en", $Texts.ui_global_shutdown);
  if (map == null) {
  } else {
    if (map == null) {
    } else {
      if (map. == null) {
      }
    }
  }
  // set_currentGlobalMessage@12833
}

static function <none>(msgs: other, _: haxe.ds.StringMap) {
  if (reg1 == null) {
  } else {
    if (reg1 == null) {
    } else {
      if (reg1. == null) {
      }
    }
  }
  // set_currentGlobalMessage@12833
}

static function <none>(_: other) {
  new dynobj@10325()["fileName"] = "src/Server.hx";
  new dynobj@10325()["lineNumber"] = 733;
  new dynobj@10325()["className"] = "Server";
  new dynobj@10325()["methodName"] = "init";
  trace("server init done");
  reg0.1.initialized = true;
  reg0.0();
}

static function <none>(server: other, _: mpman.User) {
  if (reg1 == null) {
    // thrown@23
    throw thrown("Could not start server")
  }
  // closure : onBroadcastMessage@12711
  // closure capture
  <construct0>().0 = server.1.onBroadcastMessage;
  // closure capture
  <construct0>().1 = $Main.CNX;
  // closure : <none>@17586
  new dynobj@10325()["onBroadcastMessage"] = (bytes: other, _: haxe.io.Bytes) -> {
    // onServerMessage@14277
    bytes.1.onServerMessage(bytes.0, reg1);
  };
  // closure : <none>@17587
  new dynobj@10325()["onShutdown"] = (duration: other, _: Float, _: Float) -> {
    var map = new haxe.ds.StringMap@137();
    // set@533
    map.set("en", $Texts.ui_global_shutdown);
    if (map == null) {
    } else {
      if (map == null) {
      } else {
        if (map. == null) {
        }
      }
    }
    // set_currentGlobalMessage@12833
  };
  // closure : <none>@17588
  new dynobj@10325()["onGlobalMessage"] = (msgs: other, _: haxe.ds.StringMap) -> {
    if (reg1 == null) {
    } else {
      if (reg1 == null) {
      } else {
        if (reg1. == null) {
        }
      }
    }
    // set_currentGlobalMessage@12833
  };
  // serverRegister@14275
  $Main.CNX.serverRegister(server.1.params.sid, reg1.id, new dynobj@10325());
  // isDebug@14255
  if ($Main.CNX.isDebug()) {
    // serverAnnounce@14276
    $Main.CNX.serverAnnounce(null);
  }
  // closure : <none>@17589
  // initWorld@12707
  server.1.initWorld((_: other) -> {
    new dynobj@10325()["fileName"] = "src/Server.hx";
    new dynobj@10325()["lineNumber"] = 733;
    new dynobj@10325()["className"] = "Server";
    new dynobj@10325()["methodName"] = "init";
    trace("server init done");
    reg0.1.initialized = true;
    reg0.0();
  });
  new dynobj@10325()["fileName"] = "src/Server.hx";
  new dynobj@10325()["lineNumber"] = 737;
  new dynobj@10325()["className"] = "Server";
  new dynobj@10325()["methodName"] = "init";
  trace("server started");
}

static function <none>(c1: other, c2: other): Int {
  return c1.count - c2.count;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: other) {
  // get_user@12734
  // saveMeta@12715
  saveMeta(reg0.1, reg0.0.get_user().id, null, null, null);
  // stop@12737
  reg0.0.stop();
}

static function <none>(p: other, _: st.Player) {
  if (reg1 == null) {
    // stop@12737
    p.0.stop();
    return;
  }
  reg1.isRemoving = true;
  // forceDisconnect@12708
  p.1.forceDisconnect(reg1, null);
  // closure : <none>@17593
  // asyncRemove@6908
  reg1.asyncRemove((_: other) -> {
    // get_user@12734
    // saveMeta@12715
    saveMeta(reg0.1, reg0.0.get_user().id, null, null, null);
    // stop@12737
    reg0.0.stop();
  });
}

static function <none>(_: Function, _: shiro.db.State) {
  reg0(reg1);
}

static function <none>(ok: other, _: Bool) {
  if (!reg1) {
    // sendMessage@5291
    ok.0.sendMessage(Alive(false));
  }
  if (ok.1.length <= 0) {
    // __expand@332
    ok.1.__expand(0);
  }
  ok.1.bytes[0 << 2]--;
  ok.1.bytes[0 << 2] = ok.1.bytes[0 << 2];
  if (ok.1.length <= 0) {
  }
  if (ok.1.bytes[0 << 2] == 0) {
    // sendMessage@5291
    ok.0.sendMessage(Alive(true));
  }
}

static function <none>(f: other, _: st.Corpo) {
  if (reg1 != null) {
  }
  if (reg1.faction == f.1) {
  }
  f.0(false);
}

static function <none>(_: Function, _: shiro.db.State) {
  reg0(reg1);
}

static function <none>(_: Function) {
  reg0(true);
}

static function <none>(_: other) {
  reg0.1(reg0.0);
}

static function <none>(inf: other, _: hl.types.ArrayObj) {
  while (reg1.length > 0) {
    if (reg1.length <= 0) {
      var i = null;
    }
    i = reg1.array[0];
    0++;
    if (i.realm == inf.1.params.realm) {
      inf.0(i.meta);
      return;
    }
  }
  inf.0(null);
}

static function <none>(perm: Function, _: <none>) {
  if (reg1 == "admin") {
  }
  perm(false);
}

static function <none>(s: st.Player, _: ent.Ship) {
  // set_currentShip@7014
  // set_lastShip@7049
}

static function <none>(_: ConnectState) {
  // stop@12737
  reg0.client.stop();
}

static function <none>(b: ConnectState, _: Bool) {
  if (!reg1) {
    // stop@12724
    b.stop(null);
    return;
  }
  b.checkedAdmin = reg1;
  // start@12723
  b.start(true);
}

static function <none>(s: ConnectState, _: Bool) {
  if (!reg1) {
    // stop@12724
    s.stop(null);
    return;
  }
  s.checkedAdmin = true;
  // connect@12726
  s.connect();
}

static function <none>(b: Bool) {}

static function <none>(transfer: other, _: haxe.io.Bytes) {
  // getObjType@12975
  var ot = transfer.2.server.db.getObjType(st.$Player);
  // ofString@368
  var key = ofString(transfer.2.uid, null);
  var start = sys_time();
  if (transfer.2.server.db.db.seed(reg14, key) != null) {
    // stop@12724
    transfer.2.stop("Duplicate user in database");
    return;
  }
  var dt = sys_time() - start;
  // ftos@618
  // __alloc__@16
  // __add__@21
  // __add__@21
  new dynobj@10325()["fileName"] = "src/Server.hx";
  new dynobj@10325()["lineNumber"] = 1029;
  new dynobj@10325()["className"] = "ConnectState";
  new dynobj@10325()["methodName"] = "createNewPlayer";
  trace("*** SPENT " + __alloc__(ftos(dt, ot), ot) + " in searchSync");
  // get_user@12734
  // createUser@12720
  transfer.2.player = transfer.2.server.createUser(transfer.2.uid, transfer.2.client.get_user().name);
  transfer.2.player.checkedAdmin = transfer.2.checkedAdmin;
  if (reg1 != null) {
    // loadTransferData@6995
    transfer.2.player.loadTransferData(reg1);
    if (transfer.1.length <= 0) {
      // __expand@84
      transfer.1.__expand(0);
    }
    transfer.1.array[0] = false;
    // closure : <none>@17636
    // saveMeta@12715
    saveMeta(transfer.2.server, transfer.0, null, (b: Bool) -> {
    }, null);
  }
  // syncMetadata@6973
  transfer.2.player.syncMetadata(null);
  if (transfer.1.length <= 0) {
  }
  // playerConnect@12709
  transfer.2.server.playerConnect(transfer.2.client, transfer.2.player, transfer.1.array[0]);
}

static function <none>(_: ConnectState) {
  // remove@74
  // refresh@12729
  reg0.refresh();
}

static function <none>(b: other, _: Bool) {
  // onRefresh@12730
  b.1.onRefresh(b.0, reg1);
}

static function <none>(b: other, _: Bool) {
  // onRefresh@12730
  b.1.onRefresh(b.0, reg1);
}

