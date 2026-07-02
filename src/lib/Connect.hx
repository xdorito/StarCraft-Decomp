// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.$Connect extends hl.Class {

  dynamic function __constructor__() {
    this.connecting = false;
  }
}

class lib.Connect {
  var takeover: <none>;
  var connecting: Bool;
  var tmpBytes: haxe.io.Bytes;
  var localServerID: other;
  var knownServers: haxe.ds.StringMap;
  var announceReady: Bool;

  static function __constructor__(_: lib.Connect) {
    this.connecting = false;
  }

  function isDebug(): Bool {
    return false;
  }

  function setTakeOver(_: <none>) {
    this.takeover = user;
  }

  function isOffline(): Bool {
    return false;
  }

  function getMPManConfig(): hl.types.ArrayObj {
    if (this.isOffline()) {
      // alloc_array@333
      // <none>@334
      return <none>(alloc_array([missing expr], 0));
    }
    // compilerDecrypt@395
    var defConfig = {game: $Const.MPMAN_GAME_NAME, host: "master.spacecraft.gg", pass: compilerDecrypt("xENqfqWMmwfoNXzTzFMYRaWmGFYRUaWllgCoGVzmzglITYCalxMoUhhMlxYRUQCzxgmjTQhQlFhofXWIGFMoRazjWwCoVqTT"), port: 60442, ssl: true, user: $Const.MPMAN_GAME_NAME};
    var byRegion = new haxe.ds.StringMap@137();
    // set@533
    byRegion.set("na", null);
    // set@533
    byRegion.set("as", null);
    // compilerDecrypt@395
    // set@533
    byRegion.set("cn", {game: $Const.MPMAN_GAME_NAME, host: "mastercn.spacecraft.gg", pass: compilerDecrypt("xENqfqWMmwfoNXzTzFMYRaWmGFYRUaWllgCoGVzmzglITYCalxMoUhhMlxYRUQCzxgmjTQhQlFhofXWIGFMoRazjWwCoVqTT"), port: 60442, ssl: true, user: $Const.MPMAN_GAME_NAME});
    if ($Main.PREFS.region != null) {
    }
    // get@532
    // alloc_array@333
    if (byRegion.get("eu") != null) {
    }
    alloc_array([missing expr], 1)[0] = defConfig;
    // <none>@334
    return <none>(alloc_array([missing expr], 1));
  }

  function initMpMan(_: hl.types.ArrayObj) {
    if (config == null) {
      // getMPManConfig@14258
      config = this.getMPManConfig();
    }
    // setProtocol@16032
    setProtocol(MPMan(config), null);
    // initMpPlatform@14260
    this.initMpPlatform();
  }

  function initMpPlatform() {
    // set_USE_MULTITHREAD@37065
    // setPlatform@16033
    setPlatform(Steam($Const.STEAM_APP_ID, [unknown enum variant]));
    if (getUser().id == "N") {
      // thrown@23
      throw thrown("Failed to set steam platform")
    }
  }

  function resolveServerAddress(sid: <none>, onAddress: <none>, _: Function) {
    // closure capture
    <construct0>().0 = realm;
    // closure capture
    <construct0>().1 = sid;
    // closure capture
    <construct0>().2 = onAddress;
    // closure : <none>@37066
    // checkNetwork@16043
    checkNetwork((_: other, _: Bool) -> {
      // resolveServerAddress@37067
      resolveServerAddress(_.0, _.1, null, _.2);
    });
  }

  function loadDetails(callb: <none>, _: Function) {
    // closure capture
    <construct0>().0 = realm;
    // closure capture
    <construct0>().1 = callb;
    // closure : <none>@37068
    // checkNetwork@16043
    checkNetwork((_: other, _: Bool) -> {
      // loadRealmDetails@37069
      loadRealmDetails(_.0, _.1);
    });
  }

  function resolveServer(callb: other, _: Function) {
    var realm = user.realm;
    // closure capture
    <construct0>().0 = user;
    // closure capture
    <construct0>().1 = callb;
    // closure capture
    <construct0>().2 = realm;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@37070
    this.loadDetails(realm, (q: other, _: other) -> {
      if (reg1 == null) {
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Could not retreive quadrant details");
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
        if (reg4 == null) {
        }
        // fillExtra@14389
        fillExtra(new dynobj@10325());
        // aggregate@14390
        aggregate("stats.errors.sum", 1);
        // logError@14303
        logError("spacecraft", getVersion(), "Could not retreive quadrant details", false, new dynobj@10325(), null, null);
        q.1(null, null);
        return;
      }
      var layout = new lib.ServerLayout@2210(reg1.layout);
      if (q.0.meta != null) {
      }
      if (q.0.meta.transferData != null) {
        // getSoloId@12756
        var sid = layout.getSoloId();
        if (sid != null) {
        }
        if (!$Main.PREFS.intro) {
          // resolveServerId@12760
          sid = layout.resolveServerId("Sys_Start", "Sec_Tuto");
        }
      } else {
        // resolveUserServer@12759
        sid = layout.resolveUserServer(q.0.meta);
      }
      if (sid == null) {
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Could not resolve server id");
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
        if (reg4 == null) {
        }
        // fillExtra@14389
        fillExtra(new dynobj@10325());
        // aggregate@14390
        aggregate("stats.errors.sum", 1);
        // logError@14303
        logError("spacecraft", getVersion(), "Could not resolve server id", false, new dynobj@10325(), null, null);
        q.1(null, null);
        return;
      }
      // closure capture
      <construct0>().0 = q.1;
      // closure capture
      <construct0>().1 = q.2;
      // closure capture
      <construct0>().2 = sid;
      // closure : <none>@37071
      q.3.connecting(q.2, sid, (addr: other, _: <none>) -> {
        if (reg1 == null) {
          // __add__@21
          // __add__@21
          // __add__@21
          // __add__@21
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 101;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace("[ERROR] " + "Could not resolve server address " + addr.1 + "@" + addr.2);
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
          logError("spacecraft", getVersion(), "Could not resolve server address " + addr.1 + "@" + addr.2, false, new dynobj@10325(), null, null);
        }
        addr.0(addr.2, reg1);
      });
    });
  }

  function selectQuadrant(_: <none>): other {
    return {meta: null, realm: id, zone: $Main.PREFS.region};
  }

  function decodeMetadata(_: haxe.io.Bytes): other {
    // getString@364
    // run@15982
    return run(bytes.getString(0, bytes.length, null));
  }

  function encodeMetadata(_: other): haxe.io.Bytes {
    // run@15990
    // ofString@368
    return ofString(run(u), null);
  }

  function loadUserInfo(who: Function, _: <none>) {
    if (who != null) {
      // closure capture
      <construct0>().0 = callb;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@37072
      // loadUserInfo@17601
      loadUserInfo(who, null, (infs: other, _: hl.types.ArrayObj) -> {
        // alloc_array@333
        // <none>@334
        var inf = <none>(alloc_array([missing expr], 0));
        while (reg1.length > 0) {
          if (reg1.length <= 0) {
            inf = null;
          }
          inf = reg1.array[0];
          0++;
          // decodeMetadata@14265
          // push@64
        }
        infs.0(inf);
      });
      return;
    }
    // closure capture
    <construct0>().0 = callb;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@37073
    // checkNetwork@16043
    checkNetwork((b: other, _: Bool) -> {
      if (!reg1) {
        b.0(null);
        return;
      }
      // getUID@14271
      // closure : <none>@37074
      // loadUserInfo@17601
      loadUserInfo(b.1.getUID(), null, (infs: other, _: hl.types.ArrayObj) -> {
        // alloc_array@333
        // <none>@334
        var inf = <none>(alloc_array([missing expr], 0));
        while (reg1.length > 0) {
          if (reg1.length <= 0) {
            inf = null;
          }
          inf = reg1.array[0];
          0++;
          if (inf.meta == null) {
          }
          // decodeMetadata@14265
          // push@64
        }
        infs.0(inf);
      });
    });
  }

  function loadQuadrantsList(_: Function) {
    // closure : <none>@37075
    // checkNetwork@16043
    checkNetwork(callb.<none>);
  }

  function loadFriends(_: Function) {
    // getPlatform@14801
    if (getPlatform(getUser().id).constructorIndex == 1) {
      var uid = getPlatform(getUser().id).0;
      // alloc_array@333
      // <none>@334
      // getFriends@37077
      while (getFriends(null).length > 0) {
        if (getFriends(null).length <= 0) {
          var u = null;
        }
        u = getFriends(null).array[0];
        0++;
        // makeSteamUser@16049
        // push@64
      }
      callb(<none>(alloc_array([missing expr], 0)));
      return;
    }
    // alloc_array@333
    // <none>@334
    callb(<none>(alloc_array([missing expr], 0)));
  }

  function loadQuadrantsFriends(_: Function) {
    // closure capture
    <construct0>().0 = callb;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@37078
    // checkNetwork@16043
    checkNetwork((b: other, _: Bool) -> {
      if (!reg1) {
        // alloc_array@333
        // <none>@334
        b.0(<none>(alloc_array([missing expr], 0)));
        return;
      }
      // closure : <none>@37079
      // loadFriends@14269
      b.1.loadFriends((fl: other, _: hl.types.ArrayObj) -> {
        if (reg1 != null) {
        }
        if (reg1.length == 0) {
          // alloc_array@333
          // <none>@334
          fl.0(<none>(alloc_array([missing expr], 0)));
          return;
        }
        while (reg1.length > 0) {
          if (reg1.length <= 0) {
            var u = null;
          }
          u = reg1.array[0];
          0++;
          // set@533
          new haxe.ds.StringMap@137().set(u.id, u);
        }
        var users = new haxe.ds.StringMap@137();
        // alloc_array@333
        // <none>@334
        while (reg1.length > 0) {
          if (reg1.length <= 0) {
            var f = null;
          }
          f = reg1.array[0];
          0++;
          // push@64
        }
        // closure capture
        <construct0>().0 = fl.0;
        // closure capture
        <construct0>().1 = users;
        // closure : <none>@37081
        // loadFriendsRealms@37080
        loadFriendsRealms($Main.PREFS.region, <none>(alloc_array([missing expr], 0)), (fl: other, _: hl.types.ArrayObj) -> {
          if (reg1 == null) {
            // alloc_array@333
            // <none>@334
          } else {
            // alloc_array@333
            // <none>@334
            while (reg1.length > 0) {
              if (reg1.length <= 0) {
                var f = null;
              }
              f = reg1.array[0];
              0++;
              // get@532
              // push@64
            }
          }
          fl.0(<none>(alloc_array([missing expr], 0)));
        });
      });
    });
  }

  function getUID(): <none> {
    if (this.takeover != null) {
      return this.takeover;
    }
    return getUser().id;
  }

  function connect(onConnect: other, _: Function) {
    if (this.connecting) {
      return;
    }
    this.connecting = true;
    // closure capture
    <construct0>().0 = user;
    // closure capture
    <construct0>().1 = onConnect;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@37082
    // resolveServer@14263
    this.resolveServer(user, (sid: other, address: <none>, _: <none>) -> {
      sid.2.connecting = false;
      if (reg2 == null) {
        if (sid.1 != null) {
          sid.1(false);
        }
        return;
      }
      if (sid.1 != null) {
        sid.1(true);
      }
      if ($Main.PREFS.region != null) {
      }
      new dynobj@10325()["region"] = "eu";
      new dynobj@10325()["sid"] = address;
      new dynobj@10325()["realmId"] = sid.0.realm;
      new dynobj@10325()["serverId"] = reg2;
      // getUID@14271
      new dynobj@10325()["userId"] = sid.2.getUID();
      var params = new dynobj@10325();
    });
  }

  function autoConnect(onError: <none>, _: Function) {
    // closure : <none>@37083
    var fail = onError.<none>;
    // closure capture
    <construct0>().0 = realm;
    // closure capture
    <construct0>().1 = fail;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@37084
    this.loadUserInfo((inf: other, _: hl.types.ArrayObj) -> {
      if (reg1 == null) {
        inf.1();
        return;
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var sel = <none>(alloc_array([missing expr], 1));
      while (reg1.length > 0) {
        if (reg1.length <= 0) {
          var i = null;
        }
        i = reg1.array[0];
        0++;
        if (inf.0 != null) {
        }
        if (i.realm == inf.0) {
          if (sel.length <= 0) {
            // __expand@84
            sel.__expand(0);
          }
          sel.array[0] = i;
          break;
        }
      }
      if (sel.length <= 0) {
      }
      if (sel.array[0] == null) {
        // closure capture
        <construct0>().0 = inf.0;
        // closure capture
        <construct0>().1 = inf.1;
        // closure capture
        <construct0>().2 = sel;
        // closure capture
        <construct0>().3 = inf.2;
        // closure : <none>@37085
        inf.2.knownServers((ql: other, _: other) -> {
          var q = if (ql.0 != null) {
            ql.0;
          } else {
            if (reg1 != null) {
              if (reg1.realms.length <= 0) {
              }
            }
            if (null != null) {
            }
            null;
          };
          if (q == null) {
            ql.1();
            return;
          }
          // selectQuadrant@14264
          if (ql.2.length <= 0) {
            // __expand@84
            ql.2.__expand(0);
          }
          ql.2.array[0] = ql.3.selectQuadrant(q);
          if (ql.2.length <= 0) {
          }
          // closure : <none>@37086
          // connect@14272
          ql.3.connect(ql.2.array[0], (b: other, _: Bool) -> {
            if (!reg1) {
              b.1();
            }
          });
        });
      } else {
        if (sel.length <= 0) {
        }
        // closure : <none>@37087
        // connect@14272
        inf.2.connect(sel.array[0], (b: other, _: Bool) -> {
          if (!reg1) {
            b.1();
          }
        });
      }
    }, null);
  }

  function serverInit(_: other) {
    // setApi@37088
    setApi(api);
  }

  function serverRegister(address: <none>, api: <none>, _: other) {
    this.serverInit(api);
    this.knownServers = new haxe.ds.StringMap@137();
    this.localServerID = {address: address, sid: sid};
    if (this.announceReady) {
      // serverAnnounce@14276
      this.serverAnnounce(null);
    }
  }

  function serverAnnounce(_: other) {
    regular = if (regular == null) {
      false;
    } else {
      regular;
    };
    this.announceReady = true;
    if (this.localServerID != null) {
      // serverBroadcast@14278
      this.serverBroadcast(ServerRegister(this.localServerID.sid, this.localServerID.address, regular), null);
    }
  }

  function onServerMessage(bytes: Function, _: haxe.io.Bytes) {
    var refId = 0;
    // get@351
    if (bytes.get(0) == 119) {
      // getString@364
      // run@15982
      var msg = run(bytes.getString(0, bytes.length, null));
    } else {
      // get@351
      // createEnumIndex@16371
      msg = createEnumIndex(lib.$BroadcastMessage, bytes.get(0), null);
      // getInt64@362
      refId = bytes.getInt64(1);
    }
    if (msg.constructorIndex == 2) {
      var sid = msg.0;
      var addr = msg.1;
      var answer = msg.2;
      // set@533
      this.knownServers.set(sid, addr);
      if (!answer) {
        // serverBroadcast@14278
        this.serverBroadcast(ServerRegister(this.localServerID.sid, this.localServerID.address, true), null);
      }
    } else {
      onMessage(ServerRegister(this.localServerID.sid, this.localServerID.address, true), refId);
    }
  }

  function serverBroadcast(refId: other, _: other) {
    refId = if (refId == null) {
      0;
    } else {
      refId;
    };
    if (refId != 0) {
      if (this.tmpBytes == null) {
        // alloc@350
        this.tmpBytes = alloc(9);
      }
      // set@352
      this.tmpBytes.set(0, msg.constructorIndex);
      // setInt32@363
      this.tmpBytes.setInt32(5, refId >> 32);
      // setInt32@363
      this.tmpBytes.setInt32(1, refId);
      this.broadcastData(this.tmpBytes);
    } else {
      // run@15990
      // ofString@368
      this.broadcastData(ofString(run(msg), null));
    }
  }

  function broadcastData(_: haxe.io.Bytes) {
    // broadcastMessage@37089
    broadcastMessage(bytes);
  }

  function serverResolveAddress(_: <none>): <none> {
    // get@532
    return this.knownServers.get(sid);
  }
}

class lib.$BroadcastMessage extends hl.Enum {
  var AbandonBase: other;
  var ObjectDeleted: other;
  var ObjectModified: other;
  var PlayerForceDisconnect: other;
  var PlayerNotFlushed: other;

  dynamic function ReloadDB(): other {
    return ReloadDB(reg0);
  }

  dynamic function SyncTime(): other {
    return SyncTime(reg0);
  }

  dynamic function Echo(): other {
    return Echo(reg0);
  }

  dynamic function ServerRegister(_: <none>, _: Bool): other {
    return ServerRegister(reg0, reg1, reg2);
  }

  dynamic function CorpoTransferAsset(_: other, _: other): other {
    return CorpoTransferAsset(reg0, reg1, reg2);
  }

  dynamic function CorpoChatMessage(_: other, _: Float): other {
    return CorpoChatMessage(reg0, reg1, reg2);
  }
}

static function <none>(_: other, _: Bool) {
  // resolveServerAddress@37067
  resolveServerAddress(_.0, _.1, null, _.2);
}

static function <none>(_: other, _: Bool) {
  // loadRealmDetails@37069
  loadRealmDetails(_.0, _.1);
}

static function <none>(addr: other, _: <none>) {
  if (reg1 == null) {
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "Could not resolve server address " + addr.1 + "@" + addr.2);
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
    logError("spacecraft", getVersion(), "Could not resolve server address " + addr.1 + "@" + addr.2, false, new dynobj@10325(), null, null);
  }
  addr.0(addr.2, reg1);
}

static function <none>(q: other, _: other) {
  if (reg1 == null) {
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "Could not retreive quadrant details");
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
    if (reg4 == null) {
    }
    // fillExtra@14389
    fillExtra(new dynobj@10325());
    // aggregate@14390
    aggregate("stats.errors.sum", 1);
    // logError@14303
    logError("spacecraft", getVersion(), "Could not retreive quadrant details", false, new dynobj@10325(), null, null);
    q.1(null, null);
    return;
  }
  var layout = new lib.ServerLayout@2210(reg1.layout);
  if (q.0.meta != null) {
  }
  if (q.0.meta.transferData != null) {
    // getSoloId@12756
    var sid = layout.getSoloId();
    if (sid != null) {
    }
    if (!$Main.PREFS.intro) {
      // resolveServerId@12760
      sid = layout.resolveServerId("Sys_Start", "Sec_Tuto");
    }
  } else {
    // resolveUserServer@12759
    sid = layout.resolveUserServer(q.0.meta);
  }
  if (sid == null) {
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "Could not resolve server id");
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
    if (reg4 == null) {
    }
    // fillExtra@14389
    fillExtra(new dynobj@10325());
    // aggregate@14390
    aggregate("stats.errors.sum", 1);
    // logError@14303
    logError("spacecraft", getVersion(), "Could not resolve server id", false, new dynobj@10325(), null, null);
    q.1(null, null);
    return;
  }
  // closure capture
  <construct0>().0 = q.1;
  // closure capture
  <construct0>().1 = q.2;
  // closure capture
  <construct0>().2 = sid;
  // closure : <none>@37071
  q.3.connecting(q.2, sid, (addr: other, _: <none>) -> {
    if (reg1 == null) {
      // __add__@21
      // __add__@21
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Could not resolve server address " + addr.1 + "@" + addr.2);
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
      logError("spacecraft", getVersion(), "Could not resolve server address " + addr.1 + "@" + addr.2, false, new dynobj@10325(), null, null);
    }
    addr.0(addr.2, reg1);
  });
}

static function <none>(infs: other, _: hl.types.ArrayObj) {
  // alloc_array@333
  // <none>@334
  var inf = <none>(alloc_array([missing expr], 0));
  while (reg1.length > 0) {
    if (reg1.length <= 0) {
      inf = null;
    }
    inf = reg1.array[0];
    0++;
    // decodeMetadata@14265
    // push@64
  }
  infs.0(inf);
}

static function <none>(infs: other, _: hl.types.ArrayObj) {
  // alloc_array@333
  // <none>@334
  var inf = <none>(alloc_array([missing expr], 0));
  while (reg1.length > 0) {
    if (reg1.length <= 0) {
      inf = null;
    }
    inf = reg1.array[0];
    0++;
    if (inf.meta == null) {
    }
    // decodeMetadata@14265
    // push@64
  }
  infs.0(inf);
}

static function <none>(b: other, _: Bool) {
  if (!reg1) {
    b.0(null);
    return;
  }
  // getUID@14271
  // closure : <none>@37074
  // loadUserInfo@17601
  loadUserInfo(b.1.getUID(), null, (infs: other, _: hl.types.ArrayObj) -> {
    // alloc_array@333
    // <none>@334
    var inf = <none>(alloc_array([missing expr], 0));
    while (reg1.length > 0) {
      if (reg1.length <= 0) {
        inf = null;
      }
      inf = reg1.array[0];
      0++;
      if (inf.meta == null) {
      }
      // decodeMetadata@14265
      // push@64
    }
    infs.0(inf);
  });
}

static function <none>(b: Function, _: Bool) {
  if (!reg1) {
    b(null);
    return;
  }
  // loadCurrentRealms@37076
  loadCurrentRealms($Main.PREFS.region, b);
}

static function <none>(fl: other, _: hl.types.ArrayObj) {
  if (reg1 == null) {
    // alloc_array@333
    // <none>@334
  } else {
    // alloc_array@333
    // <none>@334
    while (reg1.length > 0) {
      if (reg1.length <= 0) {
        var f = null;
      }
      f = reg1.array[0];
      0++;
      // get@532
      // push@64
    }
  }
  fl.0(<none>(alloc_array([missing expr], 0)));
}

static function <none>(fl: other, _: hl.types.ArrayObj) {
  if (reg1 != null) {
  }
  if (reg1.length == 0) {
    // alloc_array@333
    // <none>@334
    fl.0(<none>(alloc_array([missing expr], 0)));
    return;
  }
  while (reg1.length > 0) {
    if (reg1.length <= 0) {
      var u = null;
    }
    u = reg1.array[0];
    0++;
    // set@533
    new haxe.ds.StringMap@137().set(u.id, u);
  }
  var users = new haxe.ds.StringMap@137();
  // alloc_array@333
  // <none>@334
  while (reg1.length > 0) {
    if (reg1.length <= 0) {
      var f = null;
    }
    f = reg1.array[0];
    0++;
    // push@64
  }
  // closure capture
  <construct0>().0 = fl.0;
  // closure capture
  <construct0>().1 = users;
  // closure : <none>@37081
  // loadFriendsRealms@37080
  loadFriendsRealms($Main.PREFS.region, <none>(alloc_array([missing expr], 0)), (fl: other, _: hl.types.ArrayObj) -> {
    if (reg1 == null) {
      // alloc_array@333
      // <none>@334
    } else {
      // alloc_array@333
      // <none>@334
      while (reg1.length > 0) {
        if (reg1.length <= 0) {
          var f = null;
        }
        f = reg1.array[0];
        0++;
        // get@532
        // push@64
      }
    }
    fl.0(<none>(alloc_array([missing expr], 0)));
  });
}

static function <none>(b: other, _: Bool) {
  if (!reg1) {
    // alloc_array@333
    // <none>@334
    b.0(<none>(alloc_array([missing expr], 0)));
    return;
  }
  // closure : <none>@37079
  // loadFriends@14269
  b.1.loadFriends((fl: other, _: hl.types.ArrayObj) -> {
    if (reg1 != null) {
    }
    if (reg1.length == 0) {
      // alloc_array@333
      // <none>@334
      fl.0(<none>(alloc_array([missing expr], 0)));
      return;
    }
    while (reg1.length > 0) {
      if (reg1.length <= 0) {
        var u = null;
      }
      u = reg1.array[0];
      0++;
      // set@533
      new haxe.ds.StringMap@137().set(u.id, u);
    }
    var users = new haxe.ds.StringMap@137();
    // alloc_array@333
    // <none>@334
    while (reg1.length > 0) {
      if (reg1.length <= 0) {
        var f = null;
      }
      f = reg1.array[0];
      0++;
      // push@64
    }
    // closure capture
    <construct0>().0 = fl.0;
    // closure capture
    <construct0>().1 = users;
    // closure : <none>@37081
    // loadFriendsRealms@37080
    loadFriendsRealms($Main.PREFS.region, <none>(alloc_array([missing expr], 0)), (fl: other, _: hl.types.ArrayObj) -> {
      if (reg1 == null) {
        // alloc_array@333
        // <none>@334
      } else {
        // alloc_array@333
        // <none>@334
        while (reg1.length > 0) {
          if (reg1.length <= 0) {
            var f = null;
          }
          f = reg1.array[0];
          0++;
          // get@532
          // push@64
        }
      }
      fl.0(<none>(alloc_array([missing expr], 0)));
    });
  });
}

static function <none>(sid: other, address: <none>, _: <none>) {
  sid.2.connecting = false;
  if (reg2 == null) {
    if (sid.1 != null) {
      sid.1(false);
    }
    return;
  }
  if (sid.1 != null) {
    sid.1(true);
  }
  if ($Main.PREFS.region != null) {
  }
  new dynobj@10325()["region"] = "eu";
  new dynobj@10325()["sid"] = address;
  new dynobj@10325()["realmId"] = sid.0.realm;
  new dynobj@10325()["serverId"] = reg2;
  // getUID@14271
  new dynobj@10325()["userId"] = sid.2.getUID();
  var params = new dynobj@10325();
}

static function <none>(_: Function) {
  if (reg0 != null) {
    reg0();
  } else {
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "Failed to autoConnect");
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
    logError("spacecraft", getVersion(), "Failed to autoConnect", false, new dynobj@10325(), null, null);
  }
}

static function <none>(b: other, _: Bool) {
  if (!reg1) {
    b.1();
  }
}

static function <none>(ql: other, _: other) {
  var q = if (ql.0 != null) {
    ql.0;
  } else {
    if (reg1 != null) {
      if (reg1.realms.length <= 0) {
      }
    }
    if (null != null) {
    }
    null;
  };
  if (q == null) {
    ql.1();
    return;
  }
  // selectQuadrant@14264
  if (ql.2.length <= 0) {
    // __expand@84
    ql.2.__expand(0);
  }
  ql.2.array[0] = ql.3.selectQuadrant(q);
  if (ql.2.length <= 0) {
  }
  // closure : <none>@37086
  // connect@14272
  ql.3.connect(ql.2.array[0], (b: other, _: Bool) -> {
    if (!reg1) {
      b.1();
    }
  });
}

static function <none>(b: other, _: Bool) {
  if (!reg1) {
    b.1();
  }
}

static function <none>(inf: other, _: hl.types.ArrayObj) {
  if (reg1 == null) {
    inf.1();
    return;
  }
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = null;
  // <none>@334
  var sel = <none>(alloc_array([missing expr], 1));
  while (reg1.length > 0) {
    if (reg1.length <= 0) {
      var i = null;
    }
    i = reg1.array[0];
    0++;
    if (inf.0 != null) {
    }
    if (i.realm == inf.0) {
      if (sel.length <= 0) {
        // __expand@84
        sel.__expand(0);
      }
      sel.array[0] = i;
      break;
    }
  }
  if (sel.length <= 0) {
  }
  if (sel.array[0] == null) {
    // closure capture
    <construct0>().0 = inf.0;
    // closure capture
    <construct0>().1 = inf.1;
    // closure capture
    <construct0>().2 = sel;
    // closure capture
    <construct0>().3 = inf.2;
    // closure : <none>@37085
    inf.2.knownServers((ql: other, _: other) -> {
      var q = if (ql.0 != null) {
        ql.0;
      } else {
        if (reg1 != null) {
          if (reg1.realms.length <= 0) {
          }
        }
        if (null != null) {
        }
        null;
      };
      if (q == null) {
        ql.1();
        return;
      }
      // selectQuadrant@14264
      if (ql.2.length <= 0) {
        // __expand@84
        ql.2.__expand(0);
      }
      ql.2.array[0] = ql.3.selectQuadrant(q);
      if (ql.2.length <= 0) {
      }
      // closure : <none>@37086
      // connect@14272
      ql.3.connect(ql.2.array[0], (b: other, _: Bool) -> {
        if (!reg1) {
          b.1();
        }
      });
    });
  } else {
    if (sel.length <= 0) {
    }
    // closure : <none>@37087
    // connect@14272
    inf.2.connect(sel.array[0], (b: other, _: Bool) -> {
      if (!reg1) {
        b.1();
      }
    });
  }
}

