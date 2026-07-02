// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.State extends shiro.db.State {
  var stateFlags: Int;
  static var CURRENT_MODE: other;
  static var __clid: Int;

  static function __constructor__(parentState: st.State, _: shiro.db.State) {
    if (this.hasTransaction()) {
      this.databaseFlags = this.databaseFlags || 4;
      this.databaseFlags = this.databaseFlags || 4096;
    }
    // __constructor__@5055
    __constructor__(this);
    // set_parentState@5027
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      if (this.databaseFlags && 1 == 0) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        } else {
          // thrown@23
          throw thrown("Can't access server on client")
        }
        // delayInsert@13004
        get_value(st.$State.CURRENT_MODE).0.db.delayInsert(this);
      }
    }
  }

  static function transactions(arr: hl.types.ArrayObj, exec: Function, onDone: Function) {
    while (arr.remove(null)) {
      // remove@74
    }
    if (arr.length > 0) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        var server = get_value(st.$State.CURRENT_MODE).0;
      } else {
        // thrown@23
        throw thrown("assert")
      }
      // getRPCPlayer@12687
      var player = server.getRPCPlayer();
      if (player != null) {
        // closure capture
        <construct0>().0 = server;
        // closure capture
        <construct0>().1 = player;
        // closure capture
        <construct0>().2 = exec;
        // closure : <none>@19268
        exec = (_: other) -> {
          reg0.0.tempPlayer = reg0.1;
          reg0.2();
          reg0.0.tempPlayer = reg0.0.tempPlayer;
        };
        if (onDone != null) {
          // closure capture
          <construct0>().0 = server;
          // closure capture
          <construct0>().1 = player;
          // closure capture
          <construct0>().2 = onDone;
          // closure : <none>@19269
          onDone = (_: other) -> {
            reg0.0.tempPlayer = reg0.1;
            reg0.2();
            reg0.0.tempPlayer = reg0.0.tempPlayer;
          };
        }
      }
      // transactions@5052
      transactions(arr, exec, onDone);
    } else {
      exec();
      if (onDone != null) {
        onDone();
      }
    }
  }

  static function initGroup(arr: hl.types.ArrayObj, skipInitData: other, physics: logic.CollisionManager) {
    skipInitData = if (skipInitData == null) {
      false;
    } else {
      skipInitData;
    };
    if (!skipInitData) {
      while (arr.length > 0) {
        if (arr.length <= 0) {
          var o = null;
        }
        o = arr.array[0];
        0++;
        try {
          o.<field27>();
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
          trace("[ERROR] " + string(caught(arr.array[0]).__exceptionMessage()));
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
        logError("spacecraft", getVersion(), string(caught(arr.array[0]).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
        if (!true) {
          shiro.online.$Log.errorCount--;
          shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
        }
        if (false) {
          // thrown@23
          throw thrown(caught(arr.array[0]).__exceptionMessage())
        }
      }
    }
    // get_value@15807
    var isServer = if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      true;
    } else {
      false;
    };
    // alloc_array@333
    // <none>@334
    var patches = <none>(alloc_array([missing expr], 0));
    if (isServer) {
      if (!skipInitData) {
        while (arr.length > 0) {
          if (arr.length <= 0) {
            o = null;
          }
          o = arr.array[0];
          0++;
          try {
            if (o.<field36>()) {
              // closure : push@64
              if (patches.push == null) {
              }
              // closure : <none>@19265
              o.<field35>(patches.push.<none>);
            }
            o.__host = null;
            // closure capture
            <construct0>().0 = patches;
            // closure capture
            <construct0>().1 = o;
            // closure : <none>@19266
            o.<field35>((f: other, _: Function) -> {
              // closure capture
              <construct0>().0 = f.1;
              // closure capture
              <construct0>().1 = reg1;
              // closure : <none>@19267
              // push@64
            });
            o.__host = o.__host;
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
            trace("[ERROR] " + string(caught(arr.array[0]).__exceptionMessage()));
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
          logError("spacecraft", getVersion(), string(caught(arr.array[0]).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
          if (!true) {
            shiro.online.$Log.errorCount--;
            shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
          }
          if (false) {
            // thrown@23
            throw thrown(caught(arr.array[0]).__exceptionMessage())
          }
        }
      }
    }
    if (physics != null) {
      physics.lockReason = "don't use physics in init(), use postInit()";
      while (arr.length > 0) {
        if (arr.length <= 0) {
        }
        0++;
        if (isServer) {
          if (!arr.array[0].<field22>()) {
            if (!arr.array[0].<field36>()) {
              continue;
            }
          }
        }
        try {
          arr.array[0].<field28>();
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
          trace("[ERROR] " + string(caught(arr.array[0]).__exceptionMessage()));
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
        logError("spacecraft", getVersion(), string(caught(arr.array[0]).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
        if (!true) {
          shiro.online.$Log.errorCount--;
          shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
        }
        if (false) {
          // thrown@23
          throw thrown(caught(arr.array[0]).__exceptionMessage())
        }
        arr.array[0].stateFlags = arr.array[0].stateFlags || 2;
      }
      physics.lockReason = physics.lockReason;
    } else {
      while (arr.length > 0) {
        if (arr.length <= 0) {
        }
        0++;
        if (isServer) {
          if (!arr.array[0].<field22>()) {
            if (!arr.array[0].<field36>()) {
              continue;
            }
          }
        }
        try {
          arr.array[0].<field28>();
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
          trace("[ERROR] " + string(caught(arr.array[0]).__exceptionMessage()));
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
        logError("spacecraft", getVersion(), string(caught(arr.array[0]).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
        if (!true) {
          shiro.online.$Log.errorCount--;
          shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
        }
        if (false) {
          // thrown@23
          throw thrown(caught(arr.array[0]).__exceptionMessage())
        }
        arr.array[0].stateFlags = arr.array[0].stateFlags || 2;
      }
    }
    var current = arr;
    var loop = 0;
    while (true) {
      var keep = null;
      while (current.length > 0) {
        if (current.length <= 0) {
          o = null;
        }
        o = current.array[0];
        0++;
        if (isServer) {
          if (!o.<field22>()) {
            if (!o.<field36>()) {
              continue;
            }
          }
        }
        var ret = true;
        try {
          ret = o.<field29>();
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
          trace("[ERROR] " + string(caught(current.array[0]).__exceptionMessage()));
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
        logError("spacecraft", getVersion(), string(caught(current.array[0]).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
        if (!true) {
          shiro.online.$Log.errorCount--;
          shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
        }
        if (false) {
          // thrown@23
          throw thrown(caught(current.array[0]).__exceptionMessage())
        }
        if (!ret) {
          if (keep == null) {
            // alloc_array@333
            // <none>@334
            keep = <none>(alloc_array([missing expr], 0));
          }
          // push@64
        }
      }
      if (keep == null) {
        break;
      }
      current = keep;
      reg7++;
      if (loop > 1000) {
        // alloc_array@333
        // <none>@334
        while (current.length > 0) {
          if (current.length <= 0) {
            var c = null;
          }
          c = current.array[0];
          0++;
          // getClass@15771
          // getClassName@15770
          // push@64
        }
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "postInit infinite loop");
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
        if (reg11 == null) {
        }
        // fillExtra@14389
        fillExtra(new dynobj@10325());
        // aggregate@14390
        aggregate("stats.errors.sum", 1);
        // logError@14303
        logError("spacecraft", getVersion(), "postInit infinite loop", false, new dynobj@10325(), null, null);
        break;
      }
    }
    while (patches.length > 0) {
      if (patches.length <= 0) {
        var f = null;
      }
      f = patches.array[0];
      0++;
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
        trace("[ERROR] " + string(caught(patches.array[0]).__exceptionMessage()));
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
      logError("spacecraft", getVersion(), string(caught(patches.array[0]).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
      if (!true) {
        shiro.online.$Log.errorCount--;
        shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
      }
      if (false) {
        // thrown@23
        throw thrown(caught(patches.array[0]).__exceptionMessage())
      }
    }
    if (isServer) {
      while (current.length > 0) {
        if (current.length <= 0) {
          o = null;
        }
        o = current.array[0];
        0++;
        try {
          o.<field39>();
          // syncServerUpdate@5086
          o.syncServerUpdate();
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
          trace("[ERROR] " + string(caught(current.array[0]).__exceptionMessage()));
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
        logError("spacecraft", getVersion(), string(caught(current.array[0]).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
        if (!true) {
          shiro.online.$Log.errorCount--;
          shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
        }
        if (false) {
          // thrown@23
          throw thrown(caught(current.array[0]).__exceptionMessage())
        }
      }
    }
  }

  function get_isInitDone(): Bool {
    if (this.stateFlags && 2 != 0) {
    }
    return false;
  }

  function get_server(): Server {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      var s = get_value(st.$State.CURRENT_MODE).0;
      return s;
    }
    // thrown@23
    throw thrown("Can't access server on client")
  }

  function get_game(): Game {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      var g = get_value(st.$State.CURRENT_MODE).0;
      return g;
    }
    // thrown@23
    throw thrown("Can't access game on server")
  }

  function get_gameState(): st.GameState {
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
        var s = get_value(st.$State.CURRENT_MODE).0;
        return s.state;
        var g = get_value(st.$State.CURRENT_MODE).0;
        return g.state;
    }
    return null;
  }

  function executeLocalRPC(_: Int): Bool {
    return true;
  }

  function genUID(): other {
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        } else {
          // thrown@23
          throw thrown("Can't access server on client")
        }
        // genUID@13052
        return get_value(st.$State.CURRENT_MODE).0.db.db.genUID();
        return 0;
    }
    return 0;
  }

  function isInWorld(): Bool {
    return true;
  }

  function dispose() {
    this.stateFlags = this.stateFlags && -3;
  }

  function initData() {}

  function init() {}

  function postInit(): Bool {
    return true;
  }

  function onCdbReload() {}

  function isWorldState(): Bool {
    return false;
  }

  function checkAdminAccess() {
    if (this.__host != null) {
      if (this.getPlayer() != null) {
      }
    }
    if (false) {
      // thrown@23
      throw thrown("AccessNotAllowed")
    }
  }

  function evalVisibility(from: other, _: other): Bool {
    return this.playerVisibility(group, from);
  }

  function playerVisibility(from: other, _: st.Player): Bool {
    if (group == [unknown enum variant]) {
      if (from == null) {
      } else {
        if (from. == null) {
          from. = from;
        }
      }
    }
    if (this.networkAllow(2, 0, from)) {
    }
    return false;
  }

  function unserialize(_: hxbit.Serializer) {
    if (this.hasTransaction()) {
      this.databaseFlags = this.databaseFlags || 4;
      this.databaseFlags = this.databaseFlags || 4096;
    }
    // unserialize@5043
    this.unserialize(__ctx);
  }

  function getPlayer(): st.Player {
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
        var s = get_value(st.$State.CURRENT_MODE).0;
        // getRPCPlayer@12687
        return s.getRPCPlayer();
        var g = get_value(st.$State.CURRENT_MODE).0;
        return g.me;
    }
    return null;
  }

  function withPlayer(callb: st.Player, _: Function) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    get_value(st.$State.CURRENT_MODE).0.tempPlayer = p;
    callb();
    get_value(st.$State.CURRENT_MODE).0.tempPlayer = get_value(st.$State.CURRENT_MODE).0.tempPlayer;
  }

  function onRemove() {
    if (this.__host != null) {
    }
    if (null) {
      if (this. == null) {
        this. = this;
      }
      // isPendingRegistration@5281
      if (!this.__host.isPendingRegistration(this)) {
        // dispatchClientsRemove@5098
        this.dispatchClientsRemove();
      }
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      } else {
        // thrown@23
        throw thrown("Can't access game on server")
      }
      // remove@74
    }
  }

  function dispatchClientsRemove__impl() {
    if (!this.executeLocalRPC(0)) {
      return;
    }
    this.onRemove();
  }

  function patch(_: Function) {}

  function remove() {
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
        var server = get_value(st.$State.CURRENT_MODE).0;
        if (this.databaseFlags && 64 != 0) {
          // __add__@21
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 101;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace("[ERROR] " + "Duplicate remove()");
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
          logError("spacecraft", getVersion(), "Duplicate remove()", false, new dynobj@10325(), null, null);
          return;
        }
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = null;
        // <none>@334
        var removeRec = <none>(alloc_array([missing expr], 1));
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = server;
        // closure capture
        <construct0>().2 = removeRec;
        // closure : <none>@19270
        if (removeRec.length <= 0) {
          // __expand@84
          removeRec.__expand(0);
        }
        removeRec.array[0] = (s: other, _: st.State) -> {
          // getChildren@13007
          while (s.1.db.getChildren(reg1).length > 0) {
            if (s.1.db.getChildren(reg1).length <= 0) {
              var c = null;
            }
            c = s.1.db.getChildren(reg1).array[0];
            0++;
            // check@14
            if (st.$State.check(c)) {
              var st = c;
            }
            st = null;
            if (st != null) {
              // remove@5078
              st.remove();
            }
            if (s.2.length <= 0) {
            }
            s.2.array[0](st);
          }
          // remove@74
          // remove@74
          s.0.<field34>();
          // delete@13006
          s.1.db.delete(reg1);
        };
        if (removeRec.length <= 0) {
        }
        removeRec.array[0](this);
        // push@64
      case 1:
        var game = get_value(st.$State.CURRENT_MODE).0;
        if (this.__host != null) {
          // thrown@23
          throw thrown("Can't call remove() if replicated")
        }
        this.onRemove();
    }
  }

  function get_mode(): other {
    // get_value@15807
    return get_value(st.$State.CURRENT_MODE);
  }

  function ifServer(_: Function) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      f();
    }
  }

  function ifClient(_: Function) {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 1) {
      f();
    }
  }

  function transaction(onDone: Function, _: Function) {
    var player = this.getPlayer();
    if (player == null) {
      // transaction@5036
      this.transaction(f, onDone);
      return;
    }
    if (onDone != null) {
      // closure capture
      <construct0>().0 = player;
      // closure capture
      <construct0>().1 = onDone;
      // closure : <none>@19271
      onDone = (_: other) -> {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        } else {
          // thrown@23
          throw thrown("Can't access server on client")
        }
        get_value(st.$State.CURRENT_MODE).0.tempPlayer = reg0.0;
        reg0.1();
        get_value(st.$State.CURRENT_MODE).0.tempPlayer = get_value(st.$State.CURRENT_MODE).0.tempPlayer;
      };
    }
    // closure capture
    <construct0>().0 = f;
    // closure capture
    <construct0>().1 = player;
    // closure : <none>@19272
    // transaction@5036
    this.transaction((_: other) -> {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      } else {
        // thrown@23
        throw thrown("Can't access server on client")
      }
      get_value(st.$State.CURRENT_MODE).0.tempPlayer = reg0.1;
      reg0.0();
      get_value(st.$State.CURRENT_MODE).0.tempPlayer = get_value(st.$State.CURRENT_MODE).0.tempPlayer;
    }, onDone);
  }

  function hasTransaction(): Bool {
    return false;
  }

  function hasServerUpdate(): Bool {
    return false;
  }

  function hasServerRegularUpdate(): Bool {
    return false;
  }

  function syncServerUpdate() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      if (this.<field22>()) {
        if (this.<field37>()) {
        }
      }
      if (this.databaseFlags && 64 != 0) {
        if (this.stateFlags && 8 != 0) {
          this.stateFlags = this.stateFlags && -9;
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
          } else {
            // thrown@23
            throw thrown("Can't access server on client")
          }
          // remove@74
        }
      } else {
        if (this.stateFlags && 8 == 0) {
          this.stateFlags = this.stateFlags || 8;
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
          } else {
            // thrown@23
            throw thrown("Can't access server on client")
          }
          // push@64
        }
      }
    }
  }

  function syncServerRegularUpdate() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      if (this.<field22>()) {
        if (this.<field38>()) {
        }
      }
      if (this.databaseFlags && 64 != 0) {
        if (this.stateFlags && 16 != 0) {
          this.stateFlags = this.stateFlags && -17;
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
          } else {
            // thrown@23
            throw thrown("Can't access server on client")
          }
          // remove@74
        }
      } else {
        if (this.stateFlags && 16 == 0) {
          this.stateFlags = this.stateFlags || 16;
          // get_value@15807
          if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
          } else {
            // thrown@23
            throw thrown("Can't access server on client")
          }
          // push@64
        }
      }
    }
  }

  function serverUpdate(_: Float) {}

  function serverRegularUpdate(_: Float) {}

  function dailyCheck(_: Function) {}

  function alive() {
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
        // thrown@23
        throw thrown("assert")
        var game = get_value(st.$State.CURRENT_MODE).0;
        if (game.toAlive.length == 0) {
          if (game.me != null) {
            // closure : checkWorld@4964
            // push@64
          }
        }
        // push@64
    }
  }

  function afterNew() {
    this.initData();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex != 0) {
    }
    if (this.isInWorld()) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = this;
      // <none>@334
      // initGroup@5332
      initGroup(<none>(alloc_array([missing expr], 1)), true, null);
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      if (this.databaseFlags && 1 == 0) {
        if (!this.<field22>()) {
          if (this.databaseFlags && 4 == 0) {
            // get_value@15807
            if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
            } else {
              // thrown@23
              throw thrown("Can't access server on client")
            }
            // delete@13006
            get_value(st.$State.CURRENT_MODE).0.db.delete(this);
            // string@388
            // __add__@21
            // __add__@21
            // thrown@23
            throw thrown("Can't insert " + string(this) + " which is not owned by current server")
          }
        }
      }
    }
    if (this.databaseFlags && 2 == 0) {
      if (get_current() != null) {
        // set_enableReplication@5001
      }
    }
  }

  function toString(): <none> {
    // hex@16273
    var sn = hex(this.__uid >> 32 ^ this.__uid, null);
    // substr@8
    // substr@8
    // __add__@21
    sn = sn.substr(0, 2) + sn.substr(2, null);
    // getClass@15771
    // getClassName@15770
    // split@7
    // pop@63
    // __add__@21
    // __add__@21
    return getClassName(getClass(this)).split(".").pop() + "#" + sn;
  }

  function logError(_: <none>) {
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + s);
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
    logError("spacecraft", getVersion(), s, false, new dynobj@10325(), null, null);
  }

  function isSynchronizing(): Bool {
    if (this.__host != null) {
    }
    if (this.__host.syncingProperties) {
    }
    return false;
  }

  function syncThrottle(_: Int) {}

  function getCLID(): Int {
    return st.$State.__clid;
  }

  function dispatchClientsRemove() {
    if (this.__host != null) {
      if (this.__host.isAuth) {
        if (this. == null) {
          this. = this;
        }
        // beforeRPC@5262
        this.__host.beforeRPC(this, 0);
        while (this.__host.clients.length > 0) {
          if (this.__host.clients.length <= 0) {
          }
          0++;
          if (this.__host.targetClient != null) {
            if (this.__host.targetClient != this.__host.clients.array[0]) {
              continue;
            }
          }
          if (this. == null) {
            this. = this;
          }
          // beginRPC@5263
          if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 0, null)) {
            continue;
          }
          // endRPC@5264
          this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 0, null));
        }
        return;
      }
    }
    // dispatchClientsRemove__impl@5076
    this.dispatchClientsRemove__impl();
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5047
    this.networkFlush(ctx);
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5048
    this.networkSync(ctx);
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5049
    var mask = this.getVisibilityMask(groups) || 0;
    return mask;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5041
    this.markReferences(mark, from);
    if (from == null) {
    }
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (__id == 0) {
      // get_error@5302
      if (__ctx.get_error()) {
        return false;
      }
      if (this.__host != null) {
        this.__host.sendRate();
      }
      if (this.__host != null) {
        if (this.__host.isAuth) {
          return false;
        }
      }
      // dispatchClientsRemove__impl@5076
      this.dispatchClientsRemove__impl();
    } else {
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown("Unknown RPC identifier " + __id)
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5016
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    return schema;
  }

  function networkGetName(isRPC: Int, _: other): <none> {
    isRPC = if (isRPC == null) {
      false;
    } else {
      isRPC;
    };
    if (isRPC) {
    }
    if (1 > id) {
      // networkGetName@5051
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    if (id == 1) {
      return "dispatchClientsRemove";
    }
    return null;
  }

  function __string(): hl.Bytes {
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class st.$State extends hl.Class {
  var CURRENT_MODE: other;
  var __clid: Int;

  dynamic function __constructor__(_: shiro.db.State) {
    if (this.hasTransaction()) {
      this.databaseFlags = this.databaseFlags || 4;
      this.databaseFlags = this.databaseFlags || 4096;
    }
    // __constructor__@5055
    __constructor__(this);
    // set_parentState@5027
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      if (this.databaseFlags && 1 == 0) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        } else {
          // thrown@23
          throw thrown("Can't access server on client")
        }
        // delayInsert@13004
        get_value(st.$State.CURRENT_MODE).0.db.delayInsert(this);
      }
    }
  }

  dynamic function transactions(exec: Function, onDone: Function) {
    while (arr.remove(null)) {
      // remove@74
    }
    if (arr.length > 0) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
        var server = get_value(st.$State.CURRENT_MODE).0;
      } else {
        // thrown@23
        throw thrown("assert")
      }
      // getRPCPlayer@12687
      var player = server.getRPCPlayer();
      if (player != null) {
        // closure capture
        <construct0>().0 = server;
        // closure capture
        <construct0>().1 = player;
        // closure capture
        <construct0>().2 = exec;
        // closure : <none>@19268
        exec = (_: other) -> {
          reg0.0.tempPlayer = reg0.1;
          reg0.2();
          reg0.0.tempPlayer = reg0.0.tempPlayer;
        };
        if (onDone != null) {
          // closure capture
          <construct0>().0 = server;
          // closure capture
          <construct0>().1 = player;
          // closure capture
          <construct0>().2 = onDone;
          // closure : <none>@19269
          onDone = (_: other) -> {
            reg0.0.tempPlayer = reg0.1;
            reg0.2();
            reg0.0.tempPlayer = reg0.0.tempPlayer;
          };
        }
      }
      // transactions@5052
      transactions(arr, exec, onDone);
    } else {
      exec();
      if (onDone != null) {
        onDone();
      }
    }
  }

  dynamic function initGroup(skipInitData: other, physics: logic.CollisionManager) {
    skipInitData = if (skipInitData == null) {
      false;
    } else {
      skipInitData;
    };
    if (!skipInitData) {
      while (arr.length > 0) {
        if (arr.length <= 0) {
          var o = null;
        }
        o = arr.array[0];
        0++;
        try {
          o.<field27>();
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
          trace("[ERROR] " + string(caught(arr.array[0]).__exceptionMessage()));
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
        logError("spacecraft", getVersion(), string(caught(arr.array[0]).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
        if (!true) {
          shiro.online.$Log.errorCount--;
          shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
        }
        if (false) {
          // thrown@23
          throw thrown(caught(arr.array[0]).__exceptionMessage())
        }
      }
    }
    // get_value@15807
    var isServer = if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      true;
    } else {
      false;
    };
    // alloc_array@333
    // <none>@334
    var patches = <none>(alloc_array([missing expr], 0));
    if (isServer) {
      if (!skipInitData) {
        while (arr.length > 0) {
          if (arr.length <= 0) {
            o = null;
          }
          o = arr.array[0];
          0++;
          try {
            if (o.<field36>()) {
              // closure : push@64
              if (patches.push == null) {
              }
              // closure : <none>@19265
              o.<field35>(patches.push.<none>);
            }
            o.__host = null;
            // closure capture
            <construct0>().0 = patches;
            // closure capture
            <construct0>().1 = o;
            // closure : <none>@19266
            o.<field35>((f: other, _: Function) -> {
              // closure capture
              <construct0>().0 = f.1;
              // closure capture
              <construct0>().1 = reg1;
              // closure : <none>@19267
              // push@64
            });
            o.__host = o.__host;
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
            trace("[ERROR] " + string(caught(arr.array[0]).__exceptionMessage()));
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
          logError("spacecraft", getVersion(), string(caught(arr.array[0]).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
          if (!true) {
            shiro.online.$Log.errorCount--;
            shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
          }
          if (false) {
            // thrown@23
            throw thrown(caught(arr.array[0]).__exceptionMessage())
          }
        }
      }
    }
    if (physics != null) {
      physics.lockReason = "don't use physics in init(), use postInit()";
      while (arr.length > 0) {
        if (arr.length <= 0) {
        }
        0++;
        if (isServer) {
          if (!arr.array[0].<field22>()) {
            if (!arr.array[0].<field36>()) {
              continue;
            }
          }
        }
        try {
          arr.array[0].<field28>();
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
          trace("[ERROR] " + string(caught(arr.array[0]).__exceptionMessage()));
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
        logError("spacecraft", getVersion(), string(caught(arr.array[0]).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
        if (!true) {
          shiro.online.$Log.errorCount--;
          shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
        }
        if (false) {
          // thrown@23
          throw thrown(caught(arr.array[0]).__exceptionMessage())
        }
        arr.array[0].stateFlags = arr.array[0].stateFlags || 2;
      }
      physics.lockReason = physics.lockReason;
    } else {
      while (arr.length > 0) {
        if (arr.length <= 0) {
        }
        0++;
        if (isServer) {
          if (!arr.array[0].<field22>()) {
            if (!arr.array[0].<field36>()) {
              continue;
            }
          }
        }
        try {
          arr.array[0].<field28>();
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
          trace("[ERROR] " + string(caught(arr.array[0]).__exceptionMessage()));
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
        logError("spacecraft", getVersion(), string(caught(arr.array[0]).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
        if (!true) {
          shiro.online.$Log.errorCount--;
          shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
        }
        if (false) {
          // thrown@23
          throw thrown(caught(arr.array[0]).__exceptionMessage())
        }
        arr.array[0].stateFlags = arr.array[0].stateFlags || 2;
      }
    }
    var current = arr;
    var loop = 0;
    while (true) {
      var keep = null;
      while (current.length > 0) {
        if (current.length <= 0) {
          o = null;
        }
        o = current.array[0];
        0++;
        if (isServer) {
          if (!o.<field22>()) {
            if (!o.<field36>()) {
              continue;
            }
          }
        }
        var ret = true;
        try {
          ret = o.<field29>();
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
          trace("[ERROR] " + string(caught(current.array[0]).__exceptionMessage()));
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
        logError("spacecraft", getVersion(), string(caught(current.array[0]).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
        if (!true) {
          shiro.online.$Log.errorCount--;
          shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
        }
        if (false) {
          // thrown@23
          throw thrown(caught(current.array[0]).__exceptionMessage())
        }
        if (!ret) {
          if (keep == null) {
            // alloc_array@333
            // <none>@334
            keep = <none>(alloc_array([missing expr], 0));
          }
          // push@64
        }
      }
      if (keep == null) {
        break;
      }
      current = keep;
      reg7++;
      if (loop > 1000) {
        // alloc_array@333
        // <none>@334
        while (current.length > 0) {
          if (current.length <= 0) {
            var c = null;
          }
          c = current.array[0];
          0++;
          // getClass@15771
          // getClassName@15770
          // push@64
        }
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "postInit infinite loop");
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
        if (reg11 == null) {
        }
        // fillExtra@14389
        fillExtra(new dynobj@10325());
        // aggregate@14390
        aggregate("stats.errors.sum", 1);
        // logError@14303
        logError("spacecraft", getVersion(), "postInit infinite loop", false, new dynobj@10325(), null, null);
        break;
      }
    }
    while (patches.length > 0) {
      if (patches.length <= 0) {
        var f = null;
      }
      f = patches.array[0];
      0++;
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
        trace("[ERROR] " + string(caught(patches.array[0]).__exceptionMessage()));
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
      logError("spacecraft", getVersion(), string(caught(patches.array[0]).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
      if (!true) {
        shiro.online.$Log.errorCount--;
        shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
      }
      if (false) {
        // thrown@23
        throw thrown(caught(patches.array[0]).__exceptionMessage())
      }
    }
    if (isServer) {
      while (current.length > 0) {
        if (current.length <= 0) {
          o = null;
        }
        o = current.array[0];
        0++;
        try {
          o.<field39>();
          // syncServerUpdate@5086
          o.syncServerUpdate();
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
          trace("[ERROR] " + string(caught(current.array[0]).__exceptionMessage()));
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
        logError("spacecraft", getVersion(), string(caught(current.array[0]).__exceptionMessage()), false, new dynobj@10325(), null, new dynobj@10325());
        if (!true) {
          shiro.online.$Log.errorCount--;
          shiro.online.$Log.errorCount = shiro.online.$Log.errorCount;
        }
        if (false) {
          // thrown@23
          throw thrown(caught(current.array[0]).__exceptionMessage())
        }
      }
    }
  }
}

class st.$Mode extends hl.Enum {

  dynamic function Server(): other {
    return Server(reg0);
  }

  dynamic function Game(): other {
    return Game(reg0);
  }
}

static function <none>(_: Function, _: Function) {}

static function <none>(_: other) {
  reg0.0.__host = null;
  reg0.1();
  reg0.0.__host = reg0.0.__host;
}

static function <none>(f: other, _: Function) {
  // closure capture
  <construct0>().0 = f.1;
  // closure capture
  <construct0>().1 = reg1;
  // closure : <none>@19267
  // push@64
}

static function <none>(_: other) {
  reg0.0.tempPlayer = reg0.1;
  reg0.2();
  reg0.0.tempPlayer = reg0.0.tempPlayer;
}

static function <none>(_: other) {
  reg0.0.tempPlayer = reg0.1;
  reg0.2();
  reg0.0.tempPlayer = reg0.0.tempPlayer;
}

static function <none>(s: other, _: st.State) {
  // getChildren@13007
  while (s.1.db.getChildren(reg1).length > 0) {
    if (s.1.db.getChildren(reg1).length <= 0) {
      var c = null;
    }
    c = s.1.db.getChildren(reg1).array[0];
    0++;
    // check@14
    if (st.$State.check(c)) {
      var st = c;
    }
    st = null;
    if (st != null) {
      // remove@5078
      st.remove();
    }
    if (s.2.length <= 0) {
    }
    s.2.array[0](st);
  }
  // remove@74
  // remove@74
  s.0.<field34>();
  // delete@13006
  s.1.db.delete(reg1);
}

static function <none>(_: other) {
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
  } else {
    // thrown@23
    throw thrown("Can't access server on client")
  }
  get_value(st.$State.CURRENT_MODE).0.tempPlayer = reg0.0;
  reg0.1();
  get_value(st.$State.CURRENT_MODE).0.tempPlayer = get_value(st.$State.CURRENT_MODE).0.tempPlayer;
}

static function <none>(_: other) {
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
  } else {
    // thrown@23
    throw thrown("Can't access server on client")
  }
  get_value(st.$State.CURRENT_MODE).0.tempPlayer = reg0.1;
  reg0.0();
  get_value(st.$State.CURRENT_MODE).0.tempPlayer = get_value(st.$State.CURRENT_MODE).0.tempPlayer;
}

