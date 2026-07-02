// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.Error {
  static var traceHistory: hl.types.ArrayObj;
  static var lastTrace: <none>;
  static var APP_START_TIME: Float;

  static function getVersion(): <none> {
    var version = $Const.VERSION;
    if ($Const.VERSION_SUFFIX != null) {
      // string@388
      // __add__@21
      // __add__@21
      version = version + "-" + string($Const.VERSION_SUFFIX);
    }
    return version;
  }

  static function fillExtra(extra: Dynamic) {
    try {
      var mode = if (st.$State.CURRENT_MODE != null) {
        // get_value@15807
        get_value(st.$State.CURRENT_MODE);
      } else {
        null;
      };
      if (mode == null) {
        return;
      }
      extra["appTime"] = sys_time() - lib.$Error.APP_START_TIME / 60;
      extra["lang"] = getLang();
      switch (mode.constructorIndex) {
        case 0:
          var s = mode.0;
          if (s.params != null) {
            extra["zone"] = s.params.zone;
            // __add__@21
            // __add__@21
            extra["realmSid"] = s.params.realm + "@" + s.params.sid;
          } else {
            // getRPCPlayer@12687
            var p = s.getRPCPlayer();
            if (p != null) {
              extra["rpcPlayerUid"] = p.uid;
              // getName@6895
              extra["rpcPlayerUname"] = p.getName();
            }
          }
        case 1:
          var g = mode.0;
          // driverName@2528
          reg1["gpu"] = g.engine.driverName(true);
          switch (g.me.persona.location.constructorIndex) {
            case 0:
              if (g.me.currentShip.cinematicSystem != null) {
              }
              // getName@5534
              // __add__@21
            case 1:
              var st = g.me.persona.location.0;
              // getName@5656
              // __add__@21
            case 2:
              p = g.me.persona.location.0;
              // __add__@21
            case 3:
              var b = g.me.persona.location.0;
              // get_instance@9585
              if (b.get_instance().id == null) {
              }
              // __add__@21
          }
          reg1["where"] = "instance:" + b.get_instance().id;
          if (g.params != null) {
            // __add__@21
            // __add__@21
            reg1["server"] = {identifier: g.params.serverId, region: $Main.PREFS.region, sid: g.params.realmId + "@" + g.params.sid};
          }
      }
      reg1["traceHistory"] = lib.$Error.traceHistory;
    }
  }

  static function initLog() {
    shiro.online.$Log.maxErrorCount = 10;
  }

  static function shield(f: Function, rethrow: other) {
    rethrow = if (rethrow == null) {
      false;
    } else {
      rethrow;
    };
    try {
      f();
    }
    // caught@2493
    var e = caught([missing expr]).__exceptionMessage();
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
    }
    shiro.online.$Log.maxErrorCount = 10;
    if (new dynobj@10325() == null) {
    }
    // fillExtra@14389
    fillExtra(new dynobj@10325());
    // aggregate@14390
    aggregate("stats.errors.sum", 1);
    // logError@14303
    logError("spacecraft", getVersion(), string(e), false, new dynobj@10325(), null, new dynobj@10325());
    if (!true) {
      shiro.online.$Log.errorCount--;
      shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
    }
    if (rethrow) {
      // thrown@23
      throw thrown(e)
    }
  }

  static function logException(e: Dynamic) {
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
    }
    shiro.online.$Log.maxErrorCount = 10;
    if (new dynobj@10325() == null) {
    }
    // fillExtra@14389
    fillExtra(new dynobj@10325());
    // aggregate@14390
    aggregate("stats.errors.sum", 1);
    // logError@14303
    logError("spacecraft", getVersion(), string(e), false, new dynobj@10325(), null, new dynobj@10325());
    if (!true) {
      shiro.online.$Log.errorCount--;
      shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
    }
  }

  static function logError(message: <none>, extra: Dynamic, print: other, saveData: other, opts: other) {
    if (print == null) {
    }
    if (true) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + message);
      if (opts != null) {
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
    if (extra == null) {
      extra = new dynobj@10325();
    }
    // fillExtra@14389
    fillExtra(extra);
    // aggregate@14390
    aggregate("stats.errors.sum", 1);
    // logError@14303
    logError("spacecraft", getVersion(), message, false, extra, saveData, opts);
    if (!true) {
      shiro.online.$Log.errorCount--;
      shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
    }
  }

  static function logTrace(msg: Dynamic) {
    // string@388
    msg = string(msg);
    if (lib.$Error.lastTrace != msg) {
      lib.$Error.lastTrace = msg;
      // push@64
      if (lib.$Error.traceHistory.length > 100) {
        // shift@66
      }
    }
  }
}

