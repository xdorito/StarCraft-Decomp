// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class steam.$GameServer extends hl.Class {
  var initDone: Bool;
  var globalEvents: haxe.ds.IntMap;

  dynamic function setConfig(product: <none>, desc: <none>) {
    // toUtf8@11
    // toUtf8@11
    // toUtf8@11
    // gameserver_config@19515
    gameserver_config(modDir.toUtf8(), product.toUtf8(), desc.toUtf8());
  }

  dynamic function runGameServer() {
    gameserver_runcallbacks();
  }

  dynamic function setInfo(password: Bool, serverName: <none>, botCount: Int, mapName: <none>) {
    // toUtf8@11
    // toUtf8@11
    // gameserver_info@19516
    gameserver_info(maxPlayers, password, serverName.toUtf8(), botCount, mapName.toUtf8());
  }

  dynamic function logonAnonymous(retries: other) {
    retries = if (retries == null) {
      3;
    } else {
      retries;
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onLogin;
    // <none>@334
    onLogin = <none>(alloc_array([missing expr], 1));
    var ucb = 100;
    // closure capture
    <construct0>().0 = onLogin;
    // closure capture
    <construct0>().1 = ucb;
    // closure : <none>@19519
    // registerGlobalEvent@19503
    registerGlobalEvent(ucb + 1, (_: other, _: Dynamic) -> {
      if (_.0.length <= 0) {
      }
      if (_.0.array[0] == null) {
        return;
      }
      // closure : onDisconnected@19510
      // registerGlobalEvent@19503
      registerGlobalEvent(_.1 + 3, (_: Dynamic) -> {
        steam.$GameServer.customTrace("Gameserver disconnected, retrying...");
        // closure : <none>@19523
        // logonAnonymous@19509
        logonAnonymous((b: Bool) -> {
          if (b) {
            // getBytes@16245
            // toHex@366
            // __add__@21
            steam.$GameServer.customTrace("Gameserver reconnected as " + getBytes(gameserver_get_steam_id()).toHex());
            return;
          }
          // closure : <none>@19524
          // delay@2867
        }, null);
      });
      if (_.0.length <= 0) {
      }
      _.0.array[0](true);
      if (_.0.length <= 0) {
        // __expand@84
        _.0.__expand(0);
      }
      _.0.array[0] = null;
    });
    // closure capture
    <construct0>().0 = onLogin;
    // closure capture
    <construct0>().1 = retries;
    // closure : <none>@19520
    var failure = (r: other, _: Dynamic) -> {
      // string@388
      // __add__@21
      steam.$GameServer.customTrace("CONNECT FAILURE " + string(reg1));
      if (r.1 > 0) {
        if (r.0.length <= 0) {
        }
        // logonAnonymous@19509
        logonAnonymous(r.0.array[0], r.1 - 1);
      } else {
        if (r.0.length <= 0) {
        }
        if (r.0.array[0] == null) {
          return;
        }
        if (r.0.length <= 0) {
        }
        r.0.array[0](false);
      }
      if (r.0.length <= 0) {
        // __expand@84
        r.0.__expand(0);
      }
      r.0.array[0] = null;
    };
    // registerGlobalEvent@19503
    registerGlobalEvent(ucb + 2, failure);
    // registerGlobalEvent@19503
    registerGlobalEvent(ucb + 3, failure);
    // closure : <none>@19521
    // registerGlobalEvent@19503
    registerGlobalEvent(ucb + 15, (_: Dynamic) -> {
    });
    gameserver_logon_anonymous();
  }

  dynamic function init(port: Int, gameport: Int, queryPort: Int, serverMode: Int, version: <none>): Bool {
    ip = ip.ip;
    var convIP = ip >> 24 || ip >> 8 && 65280 || ip << 8 && 16711680 || ip << 24;
    // toUtf8@11
    // gameserver_init@19513
    if (!gameserver_init(convIP, port, gameport, queryPort, serverMode, version.toUtf8())) {
      return false;
    }
    if (steam.$GameServer.initDone) {
      return true;
    }
    // closure : runGameServer@19511
    // add@16267
    // closure : onGlobalEvent@19507
    // gameserver_setup@19514
    gameserver_setup((event: Int, data: Dynamic) -> {
      // get@2580
      var callb = steam.$GameServer.globalEvents.get(event);
      if (callb == null) {
        // get@2580
        callb = steam.$Api.globalEvents.get(event);
      }
      if (callb != null) {
        callb(data);
      } else {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // string@388
        // __add__@21
        // __add__@21
        steam.$GameServer.customTrace("Unhandled server event #" + event + " (" + string(data) + ")");
      }
    });
    return true;
  }

  dynamic function onGlobalEvent(data: Dynamic) {
    // get@2580
    var callb = steam.$GameServer.globalEvents.get(event);
    if (callb == null) {
      // get@2580
      callb = steam.$Api.globalEvents.get(event);
    }
    if (callb != null) {
      callb(data);
    } else {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      // __add__@21
      steam.$GameServer.customTrace("Unhandled server event #" + event + " (" + string(data) + ")");
    }
  }

  dynamic function requestInternetServerList(filters: Dynamic, onResults: Function) {
    var fields = if (filters == null) {
      // alloc_array@333
      // <none>@334
      <none>(alloc_array([missing expr], 0));
    } else {
      // fields@15986
      fields(filters);
    };
    // alloc_array@333
    var n = alloc_array([missing expr], fields.length * 2);
    var p = 0;
    while (fields.length > 0) {
      if (fields.length <= 0) {
        var f = null;
      }
      f = fields.array[0];
      0++;
      reg14++;
      // toUtf8@11
      n[p] = f.toUtf8();
      reg14++;
      // field@15987
      // string@388
      // toUtf8@11
      n[reg14] = string(field(filters, f)).toUtf8();
    }
    // alloc_array@333
    // <none>@334
    var results = <none>(alloc_array([missing expr], 0));
    // closure capture
    <construct0>().0 = onResults;
    // closure capture
    <construct0>().1 = results;
    // closure : <none>@19528
    if ((r: other, _: other) -> {
      if (reg1 != null) {
        // push@64
      } else {
        r.0(r.1);
      }
    } == null) {
    } else {
      // closure : <none>@19529
    }
    // request_internet_server_list@19527
    request_internet_server_list(appId, n, (r: other, _: other) -> {
      if (reg1 != null) {
        // push@64
      } else {
        r.0(r.1);
      }
    }.<none>);
  }

  dynamic function onDisconnected() {
    steam.$GameServer.customTrace("Gameserver disconnected, retrying...");
    // closure : <none>@19523
    // logonAnonymous@19509
    logonAnonymous((b: Bool) -> {
      if (b) {
        // getBytes@16245
        // toHex@366
        // __add__@21
        steam.$GameServer.customTrace("Gameserver reconnected as " + getBytes(gameserver_get_steam_id()).toHex());
        return;
      }
      // closure : <none>@19524
      // delay@2867
    }, null);
  }

  dynamic function registerGlobalEvent(callb: Function) {
    // set@2579
    steam.$GameServer.globalEvents.set(event, callb);
  }

  dynamic function customTrace() {
    // println@454
    println(str);
  }
}

class steam.GameServer {
  static var initDone: Bool;
  static var globalEvents: haxe.ds.IntMap;

  static function setConfig(modDir: <none>, product: <none>, desc: <none>) {
    // toUtf8@11
    // toUtf8@11
    // toUtf8@11
    // gameserver_config@19515
    gameserver_config(modDir.toUtf8(), product.toUtf8(), desc.toUtf8());
  }

  static function runGameServer() {
    gameserver_runcallbacks();
  }

  static function setInfo(maxPlayers: Int, password: Bool, serverName: <none>, botCount: Int, mapName: <none>) {
    // toUtf8@11
    // toUtf8@11
    // gameserver_info@19516
    gameserver_info(maxPlayers, password, serverName.toUtf8(), botCount, mapName.toUtf8());
  }

  static function logonAnonymous(onLogin: Function, retries: other) {
    retries = if (retries == null) {
      3;
    } else {
      retries;
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onLogin;
    // <none>@334
    onLogin = <none>(alloc_array([missing expr], 1));
    var ucb = 100;
    // closure capture
    <construct0>().0 = onLogin;
    // closure capture
    <construct0>().1 = ucb;
    // closure : <none>@19519
    // registerGlobalEvent@19503
    registerGlobalEvent(ucb + 1, (_: other, _: Dynamic) -> {
      if (_.0.length <= 0) {
      }
      if (_.0.array[0] == null) {
        return;
      }
      // closure : onDisconnected@19510
      // registerGlobalEvent@19503
      registerGlobalEvent(_.1 + 3, (_: Dynamic) -> {
        steam.$GameServer.customTrace("Gameserver disconnected, retrying...");
        // closure : <none>@19523
        // logonAnonymous@19509
        logonAnonymous((b: Bool) -> {
          if (b) {
            // getBytes@16245
            // toHex@366
            // __add__@21
            steam.$GameServer.customTrace("Gameserver reconnected as " + getBytes(gameserver_get_steam_id()).toHex());
            return;
          }
          // closure : <none>@19524
          // delay@2867
        }, null);
      });
      if (_.0.length <= 0) {
      }
      _.0.array[0](true);
      if (_.0.length <= 0) {
        // __expand@84
        _.0.__expand(0);
      }
      _.0.array[0] = null;
    });
    // closure capture
    <construct0>().0 = onLogin;
    // closure capture
    <construct0>().1 = retries;
    // closure : <none>@19520
    var failure = (r: other, _: Dynamic) -> {
      // string@388
      // __add__@21
      steam.$GameServer.customTrace("CONNECT FAILURE " + string(reg1));
      if (r.1 > 0) {
        if (r.0.length <= 0) {
        }
        // logonAnonymous@19509
        logonAnonymous(r.0.array[0], r.1 - 1);
      } else {
        if (r.0.length <= 0) {
        }
        if (r.0.array[0] == null) {
          return;
        }
        if (r.0.length <= 0) {
        }
        r.0.array[0](false);
      }
      if (r.0.length <= 0) {
        // __expand@84
        r.0.__expand(0);
      }
      r.0.array[0] = null;
    };
    // registerGlobalEvent@19503
    registerGlobalEvent(ucb + 2, failure);
    // registerGlobalEvent@19503
    registerGlobalEvent(ucb + 3, failure);
    // closure : <none>@19521
    // registerGlobalEvent@19503
    registerGlobalEvent(ucb + 15, (_: Dynamic) -> {
    });
    gameserver_logon_anonymous();
  }

  static function init(ip: sys.net.Host, port: Int, gameport: Int, queryPort: Int, serverMode: Int, version: <none>): Bool {
    ip = ip.ip;
    var convIP = ip >> 24 || ip >> 8 && 65280 || ip << 8 && 16711680 || ip << 24;
    // toUtf8@11
    // gameserver_init@19513
    if (!gameserver_init(convIP, port, gameport, queryPort, serverMode, version.toUtf8())) {
      return false;
    }
    if (steam.$GameServer.initDone) {
      return true;
    }
    // closure : runGameServer@19511
    // add@16267
    // closure : onGlobalEvent@19507
    // gameserver_setup@19514
    gameserver_setup((event: Int, data: Dynamic) -> {
      // get@2580
      var callb = steam.$GameServer.globalEvents.get(event);
      if (callb == null) {
        // get@2580
        callb = steam.$Api.globalEvents.get(event);
      }
      if (callb != null) {
        callb(data);
      } else {
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // string@388
        // __add__@21
        // __add__@21
        steam.$GameServer.customTrace("Unhandled server event #" + event + " (" + string(data) + ")");
      }
    });
    return true;
  }

  static function onGlobalEvent(event: Int, data: Dynamic) {
    // get@2580
    var callb = steam.$GameServer.globalEvents.get(event);
    if (callb == null) {
      // get@2580
      callb = steam.$Api.globalEvents.get(event);
    }
    if (callb != null) {
      callb(data);
    } else {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      // __add__@21
      steam.$GameServer.customTrace("Unhandled server event #" + event + " (" + string(data) + ")");
    }
  }

  static function requestInternetServerList(appId: Int, filters: Dynamic, onResults: Function) {
    var fields = if (filters == null) {
      // alloc_array@333
      // <none>@334
      <none>(alloc_array([missing expr], 0));
    } else {
      // fields@15986
      fields(filters);
    };
    // alloc_array@333
    var n = alloc_array([missing expr], fields.length * 2);
    var p = 0;
    while (fields.length > 0) {
      if (fields.length <= 0) {
        var f = null;
      }
      f = fields.array[0];
      0++;
      reg14++;
      // toUtf8@11
      n[p] = f.toUtf8();
      reg14++;
      // field@15987
      // string@388
      // toUtf8@11
      n[reg14] = string(field(filters, f)).toUtf8();
    }
    // alloc_array@333
    // <none>@334
    var results = <none>(alloc_array([missing expr], 0));
    // closure capture
    <construct0>().0 = onResults;
    // closure capture
    <construct0>().1 = results;
    // closure : <none>@19528
    if ((r: other, _: other) -> {
      if (reg1 != null) {
        // push@64
      } else {
        r.0(r.1);
      }
    } == null) {
    } else {
      // closure : <none>@19529
    }
    // request_internet_server_list@19527
    request_internet_server_list(appId, n, (r: other, _: other) -> {
      if (reg1 != null) {
        // push@64
      } else {
        r.0(r.1);
      }
    }.<none>);
  }

  static function onDisconnected(_: Dynamic) {
    steam.$GameServer.customTrace("Gameserver disconnected, retrying...");
    // closure : <none>@19523
    // logonAnonymous@19509
    logonAnonymous((b: Bool) -> {
      if (b) {
        // getBytes@16245
        // toHex@366
        // __add__@21
        steam.$GameServer.customTrace("Gameserver reconnected as " + getBytes(gameserver_get_steam_id()).toHex());
        return;
      }
      // closure : <none>@19524
      // delay@2867
    }, null);
  }

  static function registerGlobalEvent(event: Int, callb: Function) {
    // set@2579
    steam.$GameServer.globalEvents.set(event, callb);
  }

  static function customTrace(str: <none>) {
    // println@454
    println(str);
  }
}

static function <none>(_: other, _: Dynamic) {
  if (_.0.length <= 0) {
  }
  if (_.0.array[0] == null) {
    return;
  }
  // closure : onDisconnected@19510
  // registerGlobalEvent@19503
  registerGlobalEvent(_.1 + 3, (_: Dynamic) -> {
    steam.$GameServer.customTrace("Gameserver disconnected, retrying...");
    // closure : <none>@19523
    // logonAnonymous@19509
    logonAnonymous((b: Bool) -> {
      if (b) {
        // getBytes@16245
        // toHex@366
        // __add__@21
        steam.$GameServer.customTrace("Gameserver reconnected as " + getBytes(gameserver_get_steam_id()).toHex());
        return;
      }
      // closure : <none>@19524
      // delay@2867
    }, null);
  });
  if (_.0.length <= 0) {
  }
  _.0.array[0](true);
  if (_.0.length <= 0) {
    // __expand@84
    _.0.__expand(0);
  }
  _.0.array[0] = null;
}

static function <none>(r: other, _: Dynamic) {
  // string@388
  // __add__@21
  steam.$GameServer.customTrace("CONNECT FAILURE " + string(reg1));
  if (r.1 > 0) {
    if (r.0.length <= 0) {
    }
    // logonAnonymous@19509
    logonAnonymous(r.0.array[0], r.1 - 1);
  } else {
    if (r.0.length <= 0) {
    }
    if (r.0.array[0] == null) {
      return;
    }
    if (r.0.length <= 0) {
    }
    r.0.array[0](false);
  }
  if (r.0.length <= 0) {
    // __expand@84
    r.0.__expand(0);
  }
  r.0.array[0] = null;
}

static function <none>(_: Dynamic) {}

static function <none>(_: Dynamic) {
  // onDisconnected@19510
  onDisconnected(reg0);
}

static function <none>(b: Bool) {
  if (b) {
    // getBytes@16245
    // toHex@366
    // __add__@21
    steam.$GameServer.customTrace("Gameserver reconnected as " + getBytes(gameserver_get_steam_id()).toHex());
    return;
  }
  // closure : <none>@19524
  // delay@2867
}

static function <none>(r: other, _: other) {
  if (reg1 != null) {
    // push@64
  } else {
    r.0(r.1);
  }
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

