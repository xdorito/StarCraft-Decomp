// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.net.$SteamService extends hl.Class {
  var onUserData_FORCE_DISCONNECT: haxe.io.Bytes;
  var SPing: Int;
  var SPong: Int;
  var SRequestSession: Int;
  var SSessionAnswer: Int;
  var SSessionData: Int;
  var SBigPacket: Int;
  var SBigPacketData: Int;
  var SForceDisconnect: Int;
  var SRequestResend: Int;
  var HSIZE: Int;
  var PACKETS_WINDOW: Int;
  var PACKETS_CACHE_DATA: Int;
  var MAX_PACKET_SIZE: Int;
  var MAX_PAYLOAD_SIZE: Int;
  var users: haxe.ds.StringMap;
  var currentGameServer: mpman.net.SteamService;
  var initDone: Bool;

  dynamic function init() {
    if (mpman.net.$SteamService.initDone) {
      return;
    }
    mpman.net.$SteamService.initDone = true;
    // closure : onUserData@16439
    new dynobj@10325()["onData"] = (u: steam.User, data: haxe.io.Bytes) -> {
      if (7 > data.length) {
        // itos@24
        // __alloc__@16
        // __add__@21
        mpman.$Api.logError("[STEAM] Ignored too small packet " + data.length);
        return;
      }
      // get@351
      var code = data.get(0);
      var pid = if (data.length <= 2) {
        0;
      } else {
        1;
      };
      // getInt32@361
      var sid = data.getInt32(3);
      // makeSteamUser@16049
      var user = makeSteamUser(u);
      // get@532
      var s = mpman.net.$SteamService.users.get(user.id);
      if (code == 3) {
        var cur = mpman.net.$SteamService.currentGameServer;
        if (s != null) {
          // stop@16451
          s.stop();
          s.onStop();
        }
        if (cur != null) {
          s = new mpman.net.SteamService@3300(user, u, sid);
          s.connected = true;
          // set@533
          mpman.net.$SteamService.users.set(user.id, s);
          s.parent = cur;
          // push@64
          cur.onConnect(s);
        }
      }
      if (s == null) {
        var msg = mpman.net.$SteamService.onUserData_FORCE_DISCONNECT;
        // set@352
        msg.set(0, 8);
        if (msg.length <= 2) {
          // thrown@23
          throw thrown([unknown enum variant])
        }
        // setInt32@363
        msg.setInt32(3, sid);
        // sendP2P@38101
        // closeSession@38102
        closeSession(u);
        return;
      }
      if (s.sid != sid) {
        mpman.$Api.logError("[STEAM] Ignored invalid session packet");
        return;
      }
      if (pid != s.recvPid) {
        if (code != 8) {
          if (s.waitRange == null) {
            // alloc@350
            var b = alloc(4);
            s.waitRange = {end: pid - 1 && 65535, start: s.recvPid};
            if (b.length <= 1) {
              // thrown@23
              throw thrown([unknown enum variant])
            }
            if (b.length <= 3) {
              // thrown@23
              throw thrown([unknown enum variant])
            }
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
            mpman.$Api.logError("[STEAM] Waiting " + s.waitRange.end - s.waitRange.start && 65535 + " packets");
            // sendMessage@16449
            sendMessage(s, 9, b, null, null);
          }
          // sub@355
          // push@64
          return;
        }
      }
      s.recvPid++;
      s.recvPid = s.recvPid;
      s.recvPid = s.recvPid && 65535;
      // onMessage@16450
      s.onMessage(code, data);
      if (s.waitRange != null) {
        if (pid != s.waitRange.start) {
          // thrown@23
          throw thrown("assert")
        }
        s.waitRange.start++;
        s.waitRange.start = s.waitRange.start;
        if (pid == s.waitRange.end) {
          mpman.$Api.logError("[STEAM] Missing packets received");
          s.waitRange = null;
          var pk = s.waitPackets;
          // alloc_array@333
          // <none>@334
          s.waitPackets = <none>(alloc_array([missing expr], 0));
          while (pk.length > 0) {
            if (pk.length <= 0) {
              var p = null;
            }
            p = pk.array[0];
            0++;
            // onUserData@16439
            onUserData(u, p);
          }
        }
      }
    };
    // closure : <none>@38104
    new dynobj@10325()["onConnectionRequest"] = (_: steam.User) -> {
      return true;
    };
    // closure : onUserClose@16438
    new dynobj@10325()["onConnectionError"] = (u: steam.User, errorCode: Int) -> {
      if (errorCode == 4) {
        mpman.$Api.logError("[STEAM] Timeout");
      } else {
        // itos@24
        // __alloc__@16
        // __add__@21
        mpman.$Api.logError("[STEAM] Network error " + errorCode);
      }
      // makeSteamUser@16049
      var uid = makeSteamUser(u).id;
      // get@532
      var s = mpman.net.$SteamService.users.get(uid);
      if (s != null) {
        // stop@16451
        s.stop();
        if (s.connected) {
          s.onStop();
        } else {
          s.onConnect(null);
        }
      }
    };
    // startP2P@38103
    startP2P(new dynobj@10325());
  }

  dynamic function onUserData(data: haxe.io.Bytes) {
    if (7 > data.length) {
      // itos@24
      // __alloc__@16
      // __add__@21
      mpman.$Api.logError("[STEAM] Ignored too small packet " + data.length);
      return;
    }
    // get@351
    var code = data.get(0);
    var pid = if (data.length <= 2) {
      0;
    } else {
      1;
    };
    // getInt32@361
    var sid = data.getInt32(3);
    // makeSteamUser@16049
    var user = makeSteamUser(u);
    // get@532
    var s = mpman.net.$SteamService.users.get(user.id);
    if (code == 3) {
      var cur = mpman.net.$SteamService.currentGameServer;
      if (s != null) {
        // stop@16451
        s.stop();
        s.onStop();
      }
      if (cur != null) {
        s = new mpman.net.SteamService@3300(user, u, sid);
        s.connected = true;
        // set@533
        mpman.net.$SteamService.users.set(user.id, s);
        s.parent = cur;
        // push@64
        cur.onConnect(s);
      }
    }
    if (s == null) {
      var msg = mpman.net.$SteamService.onUserData_FORCE_DISCONNECT;
      // set@352
      msg.set(0, 8);
      if (msg.length <= 2) {
        // thrown@23
        throw thrown([unknown enum variant])
      }
      // setInt32@363
      msg.setInt32(3, sid);
      // sendP2P@38101
      // closeSession@38102
      closeSession(u);
      return;
    }
    if (s.sid != sid) {
      mpman.$Api.logError("[STEAM] Ignored invalid session packet");
      return;
    }
    if (pid != s.recvPid) {
      if (code != 8) {
        if (s.waitRange == null) {
          // alloc@350
          var b = alloc(4);
          s.waitRange = {end: pid - 1 && 65535, start: s.recvPid};
          if (b.length <= 1) {
            // thrown@23
            throw thrown([unknown enum variant])
          }
          if (b.length <= 3) {
            // thrown@23
            throw thrown([unknown enum variant])
          }
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          mpman.$Api.logError("[STEAM] Waiting " + s.waitRange.end - s.waitRange.start && 65535 + " packets");
          // sendMessage@16449
          sendMessage(s, 9, b, null, null);
        }
        // sub@355
        // push@64
        return;
      }
    }
    s.recvPid++;
    s.recvPid = s.recvPid;
    s.recvPid = s.recvPid && 65535;
    // onMessage@16450
    s.onMessage(code, data);
    if (s.waitRange != null) {
      if (pid != s.waitRange.start) {
        // thrown@23
        throw thrown("assert")
      }
      s.waitRange.start++;
      s.waitRange.start = s.waitRange.start;
      if (pid == s.waitRange.end) {
        mpman.$Api.logError("[STEAM] Missing packets received");
        s.waitRange = null;
        var pk = s.waitPackets;
        // alloc_array@333
        // <none>@334
        s.waitPackets = <none>(alloc_array([missing expr], 0));
        while (pk.length > 0) {
          if (pk.length <= 0) {
            var p = null;
          }
          p = pk.array[0];
          0++;
          // onUserData@16439
          onUserData(u, p);
        }
      }
    }
  }

  dynamic function startGameServer(onReady: Function) {
    if (config.localPorts.length <= 0) {
    }
    if (config.localPorts.length <= 1) {
    }
    if (config.localPorts.length <= 2) {
    }
    // init@19504
    if (!init(new sys.net.Host@3957(config.localHost), config.localPorts.bytes[0 << 2], config.localPorts.bytes[0 << 2], config.localPorts.bytes[0 << 2], 2, "1.0.0")) {
      // string@388
      // __add__@21
      // thrown@23
      throw thrown("Failed to initialize steam.GameServer " + string(config))
    }
    // setConfig@19505
    setConfig(config.params.game, config.params.game, "");
    // setInfo@19506
    setInfo(32, false, config.params.game, 0, "");
    // closure : <none>@38105
    // logonAnonymous@19509
    logonAnonymous(onReady.<none>, null);
  }

  dynamic function onUserClose(errorCode: Int) {
    if (errorCode == 4) {
      mpman.$Api.logError("[STEAM] Timeout");
    } else {
      // itos@24
      // __alloc__@16
      // __add__@21
      mpman.$Api.logError("[STEAM] Network error " + errorCode);
    }
    // makeSteamUser@16049
    var uid = makeSteamUser(u).id;
    // get@532
    var s = mpman.net.$SteamService.users.get(uid);
    if (s != null) {
      // stop@16451
      s.stop();
      if (s.connected) {
        s.onStop();
      } else {
        s.onConnect(null);
      }
    }
  }

  dynamic function connectTo(): mpman.net.SteamService {
    init();
    // get@532
    var s = mpman.net.$SteamService.users.get(server);
    if (s != null) {
      // stop@16451
      s.stop();
      s.onStop();
    }
    // getTime@418
    var d = now().getTime() / 1000;
    // random@386
    var sid = d % 2147483647 ^ random(32768) << 16;
    s = new mpman.net.SteamService@3300([missing expr], [missing expr], sid);
    // sendMessage@16449
    sendMessage(s, 3, null, null, null);
    // set@533
    mpman.net.$SteamService.users.set(server, s);
    return s;
  }

  dynamic function stopGameServer() {
    gameserver_shutdown();
  }

  dynamic function getGameServer(): mpman.net.SteamService {
    if (mpman.net.$SteamService.currentGameServer != null) {
      // thrown@23
      throw thrown("assert")
    }
    init();
    var s = new mpman.net.SteamService@3300(null, null, 0);
    s.user = getUser();
    mpman.net.$SteamService.currentGameServer = s;
    return s;
  }

  dynamic function __constructor__(u: mpman.User, sid: steam.User, _: Int) {
    // alloc_array@333
    // <none>@334
    this.waitPackets = <none>(alloc_array([missing expr], 0));
    this.connected = false;
    this.inSendMessage = false;
    this.packetsDataPos = 0;
    // alloc@350
    this.packetsData = alloc(mpman.net.$SteamService.PACKETS_CACHE_DATA);
    // alloc_bytes@14396
    // allocI32@53
    this.prevPacketsOffsets = allocI32(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocI32@53
    this.logInvalidPackets = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.clients = <none>(alloc_array([missing expr], 0));
    // __constructor__@12753
    __constructor__(this, user);
    this.steamUser = u;
    this.sid = sid;
    this.sendPid = sid && 65535;
    this.recvPid = sid && 65535;
  }
}

class mpman.net.SteamService extends mpman.net.Service {
  var sid: Int;
  var steamUser: steam.User;
  var sendPid: Int;
  var recvPid: Int;
  var bigPacket: haxe.io.Bytes;
  var bigPacketPosition: Int;
  var parent: mpman.net.SteamService;
  var clients: hl.types.ArrayObj;
  var logInvalidPackets: hl.types.ArrayBytes_Int;
  var prevPacketsOffsets: hl.types.ArrayBytes_Int;
  var packetsData: haxe.io.Bytes;
  var packetsDataPos: Int;
  var inSendMessage: Bool;
  var connected: Bool;
  var waitPackets: hl.types.ArrayObj;
  var waitRange: other;
  static var onUserData_FORCE_DISCONNECT: haxe.io.Bytes;
  static var SPing: Int;
  static var SPong: Int;
  static var SRequestSession: Int;
  static var SSessionAnswer: Int;
  static var SSessionData: Int;
  static var SBigPacket: Int;
  static var SBigPacketData: Int;
  static var SForceDisconnect: Int;
  static var SRequestResend: Int;
  static var HSIZE: Int;
  static var PACKETS_WINDOW: Int;
  static var PACKETS_CACHE_DATA: Int;
  static var MAX_PACKET_SIZE: Int;
  static var MAX_PAYLOAD_SIZE: Int;
  static var users: haxe.ds.StringMap;
  static var currentGameServer: mpman.net.SteamService;
  static var initDone: Bool;

  static function init() {
    if (mpman.net.$SteamService.initDone) {
      return;
    }
    mpman.net.$SteamService.initDone = true;
    // closure : onUserData@16439
    new dynobj@10325()["onData"] = (u: steam.User, data: haxe.io.Bytes) -> {
      if (7 > data.length) {
        // itos@24
        // __alloc__@16
        // __add__@21
        mpman.$Api.logError("[STEAM] Ignored too small packet " + data.length);
        return;
      }
      // get@351
      var code = data.get(0);
      var pid = if (data.length <= 2) {
        0;
      } else {
        1;
      };
      // getInt32@361
      var sid = data.getInt32(3);
      // makeSteamUser@16049
      var user = makeSteamUser(u);
      // get@532
      var s = mpman.net.$SteamService.users.get(user.id);
      if (code == 3) {
        var cur = mpman.net.$SteamService.currentGameServer;
        if (s != null) {
          // stop@16451
          s.stop();
          s.onStop();
        }
        if (cur != null) {
          s = new mpman.net.SteamService@3300(user, u, sid);
          s.connected = true;
          // set@533
          mpman.net.$SteamService.users.set(user.id, s);
          s.parent = cur;
          // push@64
          cur.onConnect(s);
        }
      }
      if (s == null) {
        var msg = mpman.net.$SteamService.onUserData_FORCE_DISCONNECT;
        // set@352
        msg.set(0, 8);
        if (msg.length <= 2) {
          // thrown@23
          throw thrown([unknown enum variant])
        }
        // setInt32@363
        msg.setInt32(3, sid);
        // sendP2P@38101
        // closeSession@38102
        closeSession(u);
        return;
      }
      if (s.sid != sid) {
        mpman.$Api.logError("[STEAM] Ignored invalid session packet");
        return;
      }
      if (pid != s.recvPid) {
        if (code != 8) {
          if (s.waitRange == null) {
            // alloc@350
            var b = alloc(4);
            s.waitRange = {end: pid - 1 && 65535, start: s.recvPid};
            if (b.length <= 1) {
              // thrown@23
              throw thrown([unknown enum variant])
            }
            if (b.length <= 3) {
              // thrown@23
              throw thrown([unknown enum variant])
            }
            // itos@24
            // __alloc__@16
            // __add__@21
            // __add__@21
            mpman.$Api.logError("[STEAM] Waiting " + s.waitRange.end - s.waitRange.start && 65535 + " packets");
            // sendMessage@16449
            sendMessage(s, 9, b, null, null);
          }
          // sub@355
          // push@64
          return;
        }
      }
      s.recvPid++;
      s.recvPid = s.recvPid;
      s.recvPid = s.recvPid && 65535;
      // onMessage@16450
      s.onMessage(code, data);
      if (s.waitRange != null) {
        if (pid != s.waitRange.start) {
          // thrown@23
          throw thrown("assert")
        }
        s.waitRange.start++;
        s.waitRange.start = s.waitRange.start;
        if (pid == s.waitRange.end) {
          mpman.$Api.logError("[STEAM] Missing packets received");
          s.waitRange = null;
          var pk = s.waitPackets;
          // alloc_array@333
          // <none>@334
          s.waitPackets = <none>(alloc_array([missing expr], 0));
          while (pk.length > 0) {
            if (pk.length <= 0) {
              var p = null;
            }
            p = pk.array[0];
            0++;
            // onUserData@16439
            onUserData(u, p);
          }
        }
      }
    };
    // closure : <none>@38104
    new dynobj@10325()["onConnectionRequest"] = (_: steam.User) -> {
      return true;
    };
    // closure : onUserClose@16438
    new dynobj@10325()["onConnectionError"] = (u: steam.User, errorCode: Int) -> {
      if (errorCode == 4) {
        mpman.$Api.logError("[STEAM] Timeout");
      } else {
        // itos@24
        // __alloc__@16
        // __add__@21
        mpman.$Api.logError("[STEAM] Network error " + errorCode);
      }
      // makeSteamUser@16049
      var uid = makeSteamUser(u).id;
      // get@532
      var s = mpman.net.$SteamService.users.get(uid);
      if (s != null) {
        // stop@16451
        s.stop();
        if (s.connected) {
          s.onStop();
        } else {
          s.onConnect(null);
        }
      }
    };
    // startP2P@38103
    startP2P(new dynobj@10325());
  }

  static function onUserData(u: steam.User, data: haxe.io.Bytes) {
    if (7 > data.length) {
      // itos@24
      // __alloc__@16
      // __add__@21
      mpman.$Api.logError("[STEAM] Ignored too small packet " + data.length);
      return;
    }
    // get@351
    var code = data.get(0);
    var pid = if (data.length <= 2) {
      0;
    } else {
      1;
    };
    // getInt32@361
    var sid = data.getInt32(3);
    // makeSteamUser@16049
    var user = makeSteamUser(u);
    // get@532
    var s = mpman.net.$SteamService.users.get(user.id);
    if (code == 3) {
      var cur = mpman.net.$SteamService.currentGameServer;
      if (s != null) {
        // stop@16451
        s.stop();
        s.onStop();
      }
      if (cur != null) {
        s = new mpman.net.SteamService@3300(user, u, sid);
        s.connected = true;
        // set@533
        mpman.net.$SteamService.users.set(user.id, s);
        s.parent = cur;
        // push@64
        cur.onConnect(s);
      }
    }
    if (s == null) {
      var msg = mpman.net.$SteamService.onUserData_FORCE_DISCONNECT;
      // set@352
      msg.set(0, 8);
      if (msg.length <= 2) {
        // thrown@23
        throw thrown([unknown enum variant])
      }
      // setInt32@363
      msg.setInt32(3, sid);
      // sendP2P@38101
      // closeSession@38102
      closeSession(u);
      return;
    }
    if (s.sid != sid) {
      mpman.$Api.logError("[STEAM] Ignored invalid session packet");
      return;
    }
    if (pid != s.recvPid) {
      if (code != 8) {
        if (s.waitRange == null) {
          // alloc@350
          var b = alloc(4);
          s.waitRange = {end: pid - 1 && 65535, start: s.recvPid};
          if (b.length <= 1) {
            // thrown@23
            throw thrown([unknown enum variant])
          }
          if (b.length <= 3) {
            // thrown@23
            throw thrown([unknown enum variant])
          }
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          mpman.$Api.logError("[STEAM] Waiting " + s.waitRange.end - s.waitRange.start && 65535 + " packets");
          // sendMessage@16449
          sendMessage(s, 9, b, null, null);
        }
        // sub@355
        // push@64
        return;
      }
    }
    s.recvPid++;
    s.recvPid = s.recvPid;
    s.recvPid = s.recvPid && 65535;
    // onMessage@16450
    s.onMessage(code, data);
    if (s.waitRange != null) {
      if (pid != s.waitRange.start) {
        // thrown@23
        throw thrown("assert")
      }
      s.waitRange.start++;
      s.waitRange.start = s.waitRange.start;
      if (pid == s.waitRange.end) {
        mpman.$Api.logError("[STEAM] Missing packets received");
        s.waitRange = null;
        var pk = s.waitPackets;
        // alloc_array@333
        // <none>@334
        s.waitPackets = <none>(alloc_array([missing expr], 0));
        while (pk.length > 0) {
          if (pk.length <= 0) {
            var p = null;
          }
          p = pk.array[0];
          0++;
          // onUserData@16439
          onUserData(u, p);
        }
      }
    }
  }

  static function startGameServer(config: other, onReady: Function) {
    if (config.localPorts.length <= 0) {
    }
    if (config.localPorts.length <= 1) {
    }
    if (config.localPorts.length <= 2) {
    }
    // init@19504
    if (!init(new sys.net.Host@3957(config.localHost), config.localPorts.bytes[0 << 2], config.localPorts.bytes[0 << 2], config.localPorts.bytes[0 << 2], 2, "1.0.0")) {
      // string@388
      // __add__@21
      // thrown@23
      throw thrown("Failed to initialize steam.GameServer " + string(config))
    }
    // setConfig@19505
    setConfig(config.params.game, config.params.game, "");
    // setInfo@19506
    setInfo(32, false, config.params.game, 0, "");
    // closure : <none>@38105
    // logonAnonymous@19509
    logonAnonymous(onReady.<none>, null);
  }

  static function onUserClose(u: steam.User, errorCode: Int) {
    if (errorCode == 4) {
      mpman.$Api.logError("[STEAM] Timeout");
    } else {
      // itos@24
      // __alloc__@16
      // __add__@21
      mpman.$Api.logError("[STEAM] Network error " + errorCode);
    }
    // makeSteamUser@16049
    var uid = makeSteamUser(u).id;
    // get@532
    var s = mpman.net.$SteamService.users.get(uid);
    if (s != null) {
      // stop@16451
      s.stop();
      if (s.connected) {
        s.onStop();
      } else {
        s.onConnect(null);
      }
    }
  }

  static function connectTo(server: <none>): mpman.net.SteamService {
    init();
    // get@532
    var s = mpman.net.$SteamService.users.get(server);
    if (s != null) {
      // stop@16451
      s.stop();
      s.onStop();
    }
    // getTime@418
    var d = now().getTime() / 1000;
    // random@386
    var sid = d % 2147483647 ^ random(32768) << 16;
    s = new mpman.net.SteamService@3300([missing expr], [missing expr], sid);
    // sendMessage@16449
    sendMessage(s, 3, null, null, null);
    // set@533
    mpman.net.$SteamService.users.set(server, s);
    return s;
  }

  static function stopGameServer() {
    gameserver_shutdown();
  }

  static function getGameServer(): mpman.net.SteamService {
    if (mpman.net.$SteamService.currentGameServer != null) {
      // thrown@23
      throw thrown("assert")
    }
    init();
    var s = new mpman.net.SteamService@3300(null, null, 0);
    s.user = getUser();
    mpman.net.$SteamService.currentGameServer = s;
    return s;
  }

  static function __constructor__(user: mpman.net.SteamService, u: mpman.User, sid: steam.User, _: Int) {
    // alloc_array@333
    // <none>@334
    this.waitPackets = <none>(alloc_array([missing expr], 0));
    this.connected = false;
    this.inSendMessage = false;
    this.packetsDataPos = 0;
    // alloc@350
    this.packetsData = alloc(mpman.net.$SteamService.PACKETS_CACHE_DATA);
    // alloc_bytes@14396
    // allocI32@53
    this.prevPacketsOffsets = allocI32(alloc_bytes(0), 0);
    // alloc_bytes@14396
    // allocI32@53
    this.logInvalidPackets = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.clients = <none>(alloc_array([missing expr], 0));
    // __constructor__@12753
    __constructor__(this, user);
    this.steamUser = u;
    this.sid = sid;
    this.sendPid = sid && 65535;
    this.recvPid = sid && 65535;
  }

  function send(_: haxe.io.Bytes) {
    if (data.length > mpman.net.$SteamService.MAX_PACKET_SIZE) {
      // alloc@350
      var bsize = alloc(4);
      // setInt32@363
      bsize.setInt32(0, data.length);
      // sendMessage@16449
      sendMessage(this, 6, bsize, null, null);
      var split = data.length / mpman.net.$SteamService.MAX_PAYLOAD_SIZE;
      while (split > 0) {
        var i = 0;
        i++;
        // sendMessage@16449
        sendMessage(this, 7, data, i * mpman.net.$SteamService.MAX_PAYLOAD_SIZE, mpman.net.$SteamService.MAX_PAYLOAD_SIZE);
      }
      var fsize = data.length - reg11 * mpman.net.$SteamService.MAX_PAYLOAD_SIZE;
      if (fsize > 0) {
        // sendMessage@16449
        sendMessage(this, 7, data, reg11 * mpman.net.$SteamService.MAX_PAYLOAD_SIZE, fsize);
      }
      return;
    }
    // sendMessage@16449
    sendMessage(this, 5, data, null, null);
  }

  function getPacketHeaderSize(): Int {
    var ip = 20;
    var udp = 8;
    var steam = 8;
    var service = 7;
    return ip + udp + steam + service;
  }

  function slidePacketData() {
    var pcount = 0;
    var totSize = 0;
    while (mpman.net.$SteamService.PACKETS_WINDOW > totSize) {
      if (this.prevPacketsOffsets.length <= pcount) {
        // thrown@23
        throw thrown("assert")
      }
      reg5++;
      if (this.prevPacketsOffsets.length <= pcount) {
      }
      totSize = totSize + this.prevPacketsOffsets.bytes[0 << 2];
    }
    // splice@308
    // blit@353
    blit(this.packetsData, 0, this.packetsData, totSize, this.packetsDataPos - totSize);
    this.packetsDataPos = this.packetsDataPos - totSize;
  }

  function sendMessage(payload: Int, payloadStart: haxe.io.Bytes, payloadSize: other, _: other) {
    payloadStart = if (payloadStart == null) {
      0;
    } else {
      payloadStart;
    };
    payloadSize = if (payloadSize == null) {
      -1;
    } else {
      payloadSize;
    };
    if (this.steamUser == null) {
      return;
    }
    if (this.inSendMessage) {
      // thrown@23
      throw thrown("Mulithreaded call is not allowed")
    }
    this.inSendMessage = true;
    if (0 > payloadSize) {
      if (payload == null) {
      }
      payloadSize = payload.length - payloadStart;
    }
    if (this.packetsDataPos + 7 + payloadSize > this.packetsData.length) {
      // slidePacketData@16448
      this.slidePacketData();
    }
    var pos = this.packetsDataPos;
    var size = 7 + payloadSize;
    var data = this.packetsData;
    // set@352
    data.set(pos, msgId);
    reg17++;
    this.sendPid = reg17;
    if (data.length <= pos + 1 + 1) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    this.sendPid = this.sendPid && 65535;
    // setInt32@363
    data.setInt32(pos + 3, this.sid);
    if (payloadSize > 0) {
      // blit@353
      blit(data, pos + 7, payload, payloadStart, payloadSize);
    }
    // sendP2P@38101
    // push@302
    this.packetsDataPos = this.packetsDataPos + reg17;
    this.inSendMessage = false;
    // getInt32@361
    if (data.getInt32(reg16 + 3) != this.sid) {
      // thrown@23
      throw thrown("SID was modified")
    }
  }

  function onMessage(data: Int, _: haxe.io.Bytes) {
    switch (code) {
      case 3:
        // sendMessage@16449
        sendMessage(this, 4, null, null, null);
      case 4:
        this.connected = true;
        this.onConnect(this);
      case 5:
        this.onData(data, 7, data.length - 7);
      case 6:
        // getInt32@361
        var size = data.getInt32(7);
        // alloc@350
        this.bigPacket = alloc(size);
        this.bigPacketPosition = 0;
      case 7:
        // blit@353
        blit(this.bigPacket, this.bigPacketPosition, data, 7, data.length - 7);
        this.bigPacketPosition = this.bigPacketPosition + data.length - 7;
        if (this.bigPacketPosition == this.bigPacket.length) {
          data = this.bigPacket;
          this.bigPacket = null;
          this.onData(data, 0, data.length);
        }
      case 8:
        // stop@16451
        this.stop();
        this.onStop();
      case 9:
        var start = if (data.length <= 8) {
          0;
        } else {
          7;
        };
        if (data.length <= 10) {
          var end = 0;
        }
        var count = 9 - start + 1;
        if (0 > count) {
          count = count + 65536;
        }
        var delta = this.sendPid - start;
        if (0 > delta) {
          delta = delta + 65536;
        }
        if (delta > this.prevPacketsOffsets.length) {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          mpman.$Api.logError("[STEAM] Could not resend " + delta + " packets");
          this.sendPid = start;
          // sendMessage@16449
          sendMessage(this, 8, null, null, null);
        } else {
          // itos@24
          // __alloc__@16
          // __add__@21
          // __add__@21
          mpman.$Api.logError("[STEAM] Resending " + count + " packets");
          var deltaSize = 0;
          var packetStart = this.prevPacketsOffsets.length - reg17;
          while (reg17 > 0) {
            var i = 0;
            i++;
            if (this.prevPacketsOffsets.length <= packetStart + i) {
            }
            deltaSize = deltaSize + this.prevPacketsOffsets.bytes[0 << 2];
          }
          var dataPos = this.packetsDataPos - deltaSize;
          while (reg17 > 0) {
            i = 0;
            i++;
            if (this.prevPacketsOffsets.length <= packetStart + i) {
              size = 0;
            }
            size = this.prevPacketsOffsets.bytes[size << 2];
            // sendP2P@38101
            dataPos = reg31 + reg32;
          }
        }
    }
  }

  function stop() {
    // stop@12741
    this.stop();
    if (this.steamUser != null) {
      // remove@535
      // sendMessage@16449
      sendMessage(this, 8, null, null, null);
      // closeSession@38102
      closeSession(this.steamUser);
      this.steamUser = null;
    }
    this.sid = -1;
    if (mpman.net.$SteamService.currentGameServer == this) {
      mpman.net.$SteamService.currentGameServer = null;
    }
    if (this.parent != null) {
      // remove@74
    }
    // copy@78
    while (this.clients.copy().length > 0) {
      if (this.clients.copy().length <= 0) {
        var c = null;
      }
      c = this.clients.copy().array[0];
      0++;
      // stop@16451
      c.stop();
    }
  }
}

static function <none>(_: steam.User): Bool {
  return true;
}

static function <none>(ok: Function, _: Bool) {
  if (!reg1) {
    mpman.$Api.logError("Failed to login on steam");
    // sys_exit@402
    sys_exit(2);
    return;
  }
  init();
  ok();
}

