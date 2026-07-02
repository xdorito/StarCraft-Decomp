// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.client.$MPApi extends hl.Class {
  var BAN_ON_AUTH: Bool;

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    if (this.onUpdateQueue == null) {
      // closure : onUpdateQueue@16102
      this.onUpdateQueue = this.onUpdateQueue;
    }
    this.connectivityChecked = false;
    this.serverTimeshift = null;
    this._permission = new shiro.mem.ProtectedString@3245("");
    // alloc_array@333
    // <none>@334
    // alloc@626
    this.waiting = alloc(<none>(alloc_array([missing expr], 0)), true);
    // alloc_array@333
    // <none>@334
    this.pendingAttempts = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.pendingConnections = <none>(alloc_array([missing expr], 0));
    this.configs = configs;
    this.services = new haxe.ds.StringMap@137();
  }

  dynamic function defaultOnError() {
    mpman.$Api.logError(e);
    // thrown@23
    throw thrown(e)
  }

  dynamic function getPlatformToken(onToken: Function) {
    if (!mpman.$Api.platformReady) {
      onToken(null);
      return;
    }
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    switch (MPMan(null).constructorIndex) {
      default:
        // get_value@15807
        if (get_value(mpman.$Api.__platform) == null) {
        }
        // string@388
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("No auth token available for this platform (" + string(MPMan(null)) + ")")
        var appid = MPMan(null).0;
        var tokenType = MPMan(null).1;
        if (tokenType == null) {
          tokenType = [unknown enum variant];
        }
        switch (tokenType.constructorIndex) {
          case 0:
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = null;
            // <none>@334
            var ticket = <none>(alloc_array([missing expr], 1));
            // closure capture
            <construct0>().0 = onToken;
            // closure capture
            <construct0>().1 = appid;
            // closure capture
            <construct0>().2 = ticket;
            // closure : <none>@37807
            // getAuthTicket@16200
            if (ticket.length <= 0) {
              // __expand@84
              ticket.__expand(0);
            }
            ticket.array[0] = getAuthTicket((ready: other, _: Bool) -> {
              if (!reg1) {
                ready.0(null);
              } else {
                // itos@24
                // __alloc__@16
                // __add__@21
                if (ready.2.length <= 0) {
                }
                // encode@17828
                // __add__@21
                ready.0(ready.1 + "@" + encode(ready.2.array[0], null));
              }
            });
          case 1:
            // closure capture
            <construct0>().0 = onToken;
            // closure capture
            <construct0>().1 = appid;
            // closure : <none>@37808
            // getEncryptedAppTicket@16201
            getEncryptedAppTicket(null, (ticket: other, _: haxe.io.Bytes) -> {
              if (reg1 != null) {
                // itos@24
                // __alloc__@16
                // __add__@21
                // encode@17828
                // __add__@21
                ticket.0(ticket.1 + "#" + encode(reg1, null));
              } else {
                ticket.0(null);
              }
            });
        }
      case 2:
        var appId = MPMan(null).0;
        var clientId = MPMan(null).1;
        var dlcs = MPMan(null).2;
        var achievementCode = MPMan(null).3;
      case 3:
      case 7:
        var token = MPMan(null).1;
        if (token != null) {
        }
        onToken("");
      case 9:
      case 10:
      case 11:
        var p = MPMan(null).0;
      case 12:
        var mp = MPMan(null).0;
    }
  }

  dynamic function defaultOnClosed() {
    mpman.$Api.logError("Connection closed");
  }
}

class mpman.client.MPApi {
  var uid: <none>;
  var sid: <none>;
  var _cnx: mpman.net.Connection;
  var pendingConnections: hl.types.ArrayObj;
  var pendingAttempts: hl.types.ArrayObj;
  var configs: hl.types.ArrayObj;
  var game: <none>;
  var loginInProgress: hl.types.ArrayObj;
  var services: haxe.ds.StringMap;
  var waiting: hl.types.ArrayDyn;
  var waitTimer: haxe.Timer;
  var ban: other;
  var _permission: shiro.mem.ProtectedString;
  var permission: <none>;
  var serverTimeshift: other;
  var lastError: <none>;
  var connectivityChecked: Bool;
  static var BAN_ON_AUTH: Bool;

  dynamic function onUpdateQueue(size: Int, _: Int) {}

  static function __constructor__(configs: mpman.client.MPApi, _: hl.types.ArrayObj) {
    if (this.onUpdateQueue == null) {
      // closure : onUpdateQueue@16102
      this.onUpdateQueue = this.onUpdateQueue;
    }
    this.connectivityChecked = false;
    this.serverTimeshift = null;
    this._permission = new shiro.mem.ProtectedString@3245("");
    // alloc_array@333
    // <none>@334
    // alloc@626
    this.waiting = alloc(<none>(alloc_array([missing expr], 0)), true);
    // alloc_array@333
    // <none>@334
    this.pendingAttempts = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.pendingConnections = <none>(alloc_array([missing expr], 0));
    this.configs = configs;
    this.services = new haxe.ds.StringMap@137();
  }

  static function defaultOnError(e: Dynamic) {
    mpman.$Api.logError(e);
    // thrown@23
    throw thrown(e)
  }

  static function getPlatformToken(user: mpman.User, onToken: Function) {
    if (!mpman.$Api.platformReady) {
      onToken(null);
      return;
    }
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    switch (MPMan(null).constructorIndex) {
      default:
        // get_value@15807
        if (get_value(mpman.$Api.__platform) == null) {
        }
        // string@388
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("No auth token available for this platform (" + string(MPMan(null)) + ")")
        var appid = MPMan(null).0;
        var tokenType = MPMan(null).1;
        if (tokenType == null) {
          tokenType = [unknown enum variant];
        }
        switch (tokenType.constructorIndex) {
          case 0:
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = null;
            // <none>@334
            var ticket = <none>(alloc_array([missing expr], 1));
            // closure capture
            <construct0>().0 = onToken;
            // closure capture
            <construct0>().1 = appid;
            // closure capture
            <construct0>().2 = ticket;
            // closure : <none>@37807
            // getAuthTicket@16200
            if (ticket.length <= 0) {
              // __expand@84
              ticket.__expand(0);
            }
            ticket.array[0] = getAuthTicket((ready: other, _: Bool) -> {
              if (!reg1) {
                ready.0(null);
              } else {
                // itos@24
                // __alloc__@16
                // __add__@21
                if (ready.2.length <= 0) {
                }
                // encode@17828
                // __add__@21
                ready.0(ready.1 + "@" + encode(ready.2.array[0], null));
              }
            });
          case 1:
            // closure capture
            <construct0>().0 = onToken;
            // closure capture
            <construct0>().1 = appid;
            // closure : <none>@37808
            // getEncryptedAppTicket@16201
            getEncryptedAppTicket(null, (ticket: other, _: haxe.io.Bytes) -> {
              if (reg1 != null) {
                // itos@24
                // __alloc__@16
                // __add__@21
                // encode@17828
                // __add__@21
                ticket.0(ticket.1 + "#" + encode(reg1, null));
              } else {
                ticket.0(null);
              }
            });
        }
      case 2:
        var appId = MPMan(null).0;
        var clientId = MPMan(null).1;
        var dlcs = MPMan(null).2;
        var achievementCode = MPMan(null).3;
      case 3:
      case 7:
        var token = MPMan(null).1;
        if (token != null) {
        }
        onToken("");
      case 9:
      case 10:
      case 11:
        var p = MPMan(null).0;
      case 12:
        var mp = MPMan(null).0;
    }
  }

  static function defaultOnClosed() {
    mpman.$Api.logError("Connection closed");
  }

  function get_permission(): <none> {
    // get_value@405
    return this._permission.get_value();
  }

  function get_isConnected(): Bool {
    if (this._cnx != null) {
    }
    return false;
  }

  function get_serverTimestamp(): other {
    if (this.serverTimeshift == null) {
      return null;
    }
    return sys_time() + this.serverTimeshift;
  }

  function isBanned(): Bool {
    // get_serverTimestamp@16093
    if (this.get_serverTimestamp() == null) {
      return false;
    }
    if (this.ban != null) {
      if (!mpman.client.$MPApi.BAN_ON_AUTH) {
        if (this.ban.until != null) {
        }
      }
      if (this.ban.until != null) {
        // get_serverTimestamp@16093
      }
    }
    if (this.get_serverTimestamp() != null) {
    }
    return false;
  }

  function getBanUntil(): other {
    if (this.ban != null) {
      return this.ban.until;
    }
    return null;
  }

  function getBanReason(): <none> {
    if (this.ban != null) {
      return this.ban.reason;
    }
    return null;
  }

  function addService(callb: <none>, _: Function) {
    // set@533
    this.services.set(name, callb);
  }

  function waitFor(_: Dynamic) {
    // push@559
  }

  function unwait(_: Dynamic) {
    // remove@570
  }

  function getSID(): <none> {
    return this.sid;
  }

  function stop() {
    if (this.waitTimer != null) {
      // stop@2829
      this.waitTimer.stop();
      this.waitTimer = null;
    }
    while (this.pendingConnections.length > 0) {
      if (this.pendingConnections.length <= 0) {
        var cnx = null;
      }
      cnx = this.pendingConnections.array[0];
      0++;
      cnx.ssl();
    }
    // alloc_array@333
    // <none>@334
    this.pendingConnections = <none>(alloc_array([missing expr], 0));
    if (this._cnx != null) {
      this._cnx.ssl();
      this._cnx = null;
    }
    this.sid = null;
    this.uid = null;
    // alloc_array@333
    // <none>@334
    // alloc@626
    this.waiting = alloc(<none>(alloc_array([missing expr], 0)), true);
    // iterator@537
    var s = this.services.iterator();
    while (s.hasNext()) {
      s = s.next();
    }
    if (this.loginInProgress != null) {
      mpman.$Api.logError("Connexion closed by client");
      var l = this.loginInProgress;
      this.loginInProgress = null;
      while (l.length > 0) {
        if (l.length <= 0) {
          var f = null;
        }
        f = l.array[0];
        0++;
        f(false);
      }
    }
    this.connectivityChecked = false;
  }

  function command(args: <none>, _: Dynamic): mpman.Promise {
    if (args == null) {
      args = new dynobj@10325();
    }
    // getCnx@16107
    // closure capture
    <construct0>().0 = cmd;
    // closure capture
    <construct0>().1 = args;
    // closure : <none>@37809
    if ((cnx: other, _: mpman.net.Connection) -> {
      // command@16150
      return reg1.command(cnx.0, cnx.1);
    } == null) {
    } else {
      // closure : <none>@37810
    }
    // then@16126
    return this.getCnx().then((cnx: other, _: mpman.net.Connection) -> {
      // command@16150
      return reg1.command(cnx.0, cnx.1);
    }.<none>);
  }

  function onLogged(perm: other, _: <none>) {
    var a = this.loginInProgress;
    if (a == null) {
      return;
    }
    this.loginInProgress = null;
    if (r != [unknown enum variant]) {
      if (r.constructorIndex == 4) {
        var msg = r.0;
        // enumConstructor@16378
        // __add__@21
        // __add__@21
        mpman.$Api.logError(enumConstructor(r) + " : " + msg);
      } else {
        // enumConstructor@16378
        mpman.$Api.logError(enumConstructor(r));
      }
    }
    // set_value@404
    while (a.length > 0) {
      if (a.length <= 0) {
        var f = null;
      }
      f = a.array[0];
      0++;
      if (r == [unknown enum variant]) {
      }
      f(false);
    }
  }

  function login(forceSID: Function, _: other) {
    // initConnectivity@16120
    this.initConnectivity();
    if (this.loginInProgress != null) {
      // push@64
      return;
    }
    if (this.sid != null) {
      // getPlatform@14801
      if (getPlatform(this.sid).constructorIndex == 6) {
        var tk = getPlatform(this.sid).0;
        // getCurrentToken@16458
        if (tk != getCurrentToken(null)) {
          this.sid = null;
          // setUserData@16320
          setUserData("$SID", null);
        }
      } else {
        this.sid = null;
        // setUserData@16320
        setUserData("$SID", null);
      }
    }
    if (this.sid != null) {
      // closure capture
      <construct0>().0 = callb;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@37812
      // delay@2867
      return;
    }
    var me = getUser();
    if (me.id == "N") {
      mpman.$Api.logError("Failed to login : Null user");
      // closure : <none>@37813
      // delay@2867
      return;
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = callb;
    // <none>@334
    this.loginInProgress = <none>(alloc_array([missing expr], 1));
    // startLogin@16106
    this.startLogin(me);
  }

  function startLogin(_: mpman.User) {
    this.uid = me.id;
    // getUserData@16319
    this.sid = getUserData("$SID", null);
    if (this.sid != null) {
      // getPlatform@14801
      if (getPlatform(this.sid).constructorIndex == 6) {
        var tk = getPlatform(this.sid).0;
        // getCurrentToken@16458
        if (tk != getCurrentToken(null)) {
          this.sid = null;
        }
      } else {
        this.sid = null;
      }
    }
    if (this.sid != null) {
      // closure : <none>@37814
      var cancelSID = this.<none>;
      // closure capture
      <construct0>().0 = me;
      // closure capture
      <construct0>().1 = cancelSID;
      // closure capture
      <construct0>().2 = this;
      // closure : <none>@37815
      // handle@16124
      // closure capture
      <construct0>().0 = cancelSID;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@37816
      // handleError@16125
      // timeout@16122
      return;
    }
    // closure capture
    <construct0>().0 = me;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@37817
    // getPlatformToken@16164
    getPlatformToken(me, (token: other, _: Dynamic) -> {
      if (reg1 == null) {
        token.1.connectivityChecked = false;
        token.1.lastError = "Cannot get platform token";
        // onLogged@16104
        token.1.onLogged([unknown enum variant], null);
        return;
      }
      token.1.uid = token.0.id;
      token.1.ban = null;
      // closure : <none>@37818
      if ((r: other, _: other) -> {
        // hasField@15988
        var version = if (hasField(reg1, "version")) {
          reg1.version;
        } else {
          1;
        };
        if (reg1.sid == null) {
          r.1.lastError = "Login Failure";
          // onLogged@16104
          r.1.onLogged([unknown enum variant], null);
          return;
        }
        r.1.sid = reg1.sid;
        // setUserData@16320
        setUserData("$SID", r.1.sid);
        if (version > 1) {
          r.1.serverTimeshift = reg1.time - sys_time();
          if (reg1.ban != null) {
            if (reg1.ban.until != 0) {
            }
            r.1.ban = {reason: reg1.ban.reason, until: null};
            if (mpman.client.$MPApi.BAN_ON_AUTH) {
              // onLogged@16104
              r.1.onLogged([unknown enum variant], null);
              return;
            }
          }
        }
        // onLogged@16104
        r.1.onLogged([unknown enum variant], reg1.perm);
      } == null) {
      } else {
        // closure : <none>@37819
      }
      // handle@16124
      // closure : <none>@37820
      // handleError@16125
      // timeout@16122
    });
  }

  function getCnx(): mpman.Promise {
    if (this._cnx != null) {
      // value@16134
      return value(this._cnx);
    }
    var p = new mpman.Promise@3220();
    // push@64
    // closure : <none>@37821
    var connect = reg1.<none>;
    if (this.pendingConnections.length == 0) {
      // alloc_bytes@14396
      alloc_bytes(4)[0 << 2] = 0;
      0++;
      // allocI32@53
      var count = allocI32(alloc_bytes(4), 1);
      while (this.configs.length > 0) {
        if (this.configs.length <= 0) {
          var config = null;
        }
        config = this.configs.array[0];
        var i = 0;
        i++;
        // __add__@21
        mpman.$Api.log("Connecting to " + config.host);
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = count;
        // closure capture
        <construct0>().2 = config;
        // closure : <none>@37842
        if ((cnx: other, _: mpman.net.Connection) -> {
          if (cnx.1.length <= 0) {
            // __expand@332
            cnx.1.__expand(0);
          }
          cnx.1.bytes[0 << 2]++;
          cnx.1.bytes[0 << 2] = cnx.1.bytes[0 << 2];
          if (reg1.identKey()) {
            if (cnx.0._cnx != null) {
              // __add__@21
              mpman.$Api.log("Already connected. Dropping the connection to " + cnx.2.host);
              reg1.ssl();
              return;
            }
            // __add__@21
            mpman.$Api.log("Connected to " + cnx.2.host);
            cnx.0._cnx = reg1;
            while (cnx.0.pendingAttempts.length > 0) {
              if (cnx.0.pendingAttempts.length <= 0) {
                var p = null;
              }
              p = cnx.0.pendingAttempts.array[0];
              0++;
              // onResult@16131
            }
            // alloc_array@333
            // <none>@334
            cnx.0.pendingAttempts = <none>(alloc_array([missing expr], 0));
          } else {
            // __add__@21
            // __add__@21
            mpman.$Api.log("Failed to connect to " + cnx.2.host + " : <failed>");
            reg1.ssl();
            if (cnx.1.length <= 0) {
            }
            if (cnx.1.bytes[0 << 2] == cnx.0.configs.length) {
              if (cnx.0._cnx == null) {
                while (cnx.0.pendingAttempts.length > 0) {
                  if (cnx.0.pendingAttempts.length <= 0) {
                    p = null;
                  }
                  p = cnx.0.pendingAttempts.array[0];
                  0++;
                  // onError@16130
                  p.onError("failed");
                }
                // alloc_array@333
                // <none>@334
                cnx.0.pendingAttempts = <none>(alloc_array([missing expr], 0));
              }
            }
          }
        } == null) {
        }
        // closure : <none>@37843
        // handle@16124
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = count;
        // closure capture
        <construct0>().2 = config;
        // closure : <none>@37844
        // handleError@16125
      }
      if (this.waitTimer != null) {
        this.waitTimer = new haxe.Timer@311(1000);
        // closure : checkClose@16108
        this.waitTimer.run = reg1.checkClose;
      }
    }
    return p;
  }

  function checkClose() {
    if (this._cnx != null) {
    }
    // hasPendingCommand@16142
    if (this._cnx.hasPendingCommand()) {
      return;
    }
    // get_length@552
    if (this.waiting.get_length() > 0) {
      return;
    }
    // stop@16101
    this.stop();
  }

  function sendInsightEvent(lang: <none>, _: <none>) {
    var identifiers = {language: lang};
    // closure : <none>@37845
    // handleError@16125
  }

  function updateServerTimestamp(_: Function) {
    // closure capture
    <construct0>().0 = onReady;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@37846
    if ((f: other, _: Float) -> {
      f.1.serverTimeshift = reg1 - sys_time();
      if (f.0 != null) {
        // get_serverTimestamp@16093
        f.0(f.1.get_serverTimestamp());
      }
    } == null) {
    } else {
      // closure : <none>@37847
    }
    // handle@16124
    // closure : <none>@37848
    // handleError@16125
  }

  function redeemCode(version: <none>, onResult: <none>, _: Function) {
    // alloc_array@333
    // <none>@334
    var result = <none>(alloc_array([missing expr], 0));
    // closure : <none>@37849
    if (result.<none> == null) {
    } else {
      // closure : <none>@37798
    }
    // then@16126
    // closure capture
    <construct0>().0 = onResult;
    // closure capture
    <construct0>().1 = result;
    // closure : <none>@37850
    if ((f: other, _: other) -> {
      if (f.0 != null) {
        if (f.1.length <= 0) {
        }
        if (f.1.array[0].changed != null) {
          // alloc_array@333
          // <none>@334
          if (f.1.length <= 0) {
          }
          while (f.1.array[0].changed.length > 0) {
            if (f.1.array[0].changed.length <= 0) {
            }
            0++;
            // push@64
          }
        }
        f.0(reg1.code, null);
      }
    } == null) {
    } else {
      // closure : <none>@37795
    }
    // handle@16124
    // closure : <none>@37851
    // handleError@16125
  }

  function onCommand(args: <none>, _: Dynamic): mpman.Promise {
    if (mpman.net.$Connection.LOG) {
      // __add__@21
      // __add__@21
      // string@388
      // __add__@21
      mpman.$Api.log("COMMAND< " + cmd + " " + string(args));
    }
    // split@7
    var parts = cmd.split("/");
    if (parts.length <= 0) {
    }
    if (parts.array[0] != null) {
      if (parts.array[0].length == 3) {
        // string_compare@2484
      }
    }
    if (string_compare(parts.array[0].bytes, "log", parts.array[0].length) != 0) {
      if (parts.array[0] != null) {
        if (parts.array[0].length == 5) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(parts.array[0].bytes, "login", parts.array[0].length) != 0) {
      if (parts.array[0] != null) {
        if (parts.array[0].length == 4) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(parts.array[0].bytes, "ping", parts.array[0].length) != 0) {
      if (parts.array[0] != null) {
        if (parts.array[0].length == 4) {
          // string_compare@2484
        }
      }
    }
    if (string_compare(parts.array[0].bytes, "wait", parts.array[0].length) != 0) {
      if (parts.length <= 0) {
      }
      // get@532
      var s = this.services.get(parts.array[0]);
      if (s != null) {
        var p = s(cmd, args);
        if (p != null) {
          return p;
        }
      }
    } else {
      mpman.$Api.log(args);
      // value@16134
      return value(null);
      if (parts.length <= 1) {
      }
      if (parts.array[1] == "queue") {
        this.onUpdateQueue(args["idx"], args["size"]);
        // value@16134
        return value(true);
      }
      if (parts.length <= 0) {
      }
      // get@532
      s = this.services.get(parts.array[0]);
      if (s != null) {
        p = s(cmd, args);
        if (p != null) {
          return p;
        }
      }
      // value@16134
      return value(args);
      // value@16134
      return value(true);
    }
    // __add__@21
    mpman.$Api.logError("Unknown command " + cmd);
    return null;
  }

  function send(params: <none>, error: Dynamic, _: Function): mpman.Promise {
    // timeout@16122
    // closure capture
    <construct0>().0 = msg;
    // closure capture
    <construct0>().1 = error;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@37852
    // handleError@16125
    return this.command(msg, params).timeout(20).handleError((e: other, _: Dynamic) -> {
      // __add__@21
      // string@388
      // __add__@21
      // __add__@21
      e.2.lastError = e.0 + "(" + string(reg1) + ")";
      mpman.$Api.logError(reg1);
      if (e.1 != null) {
        e.1();
      }
    });
  }

  function checkNetworkPrivileges(showPopup: other, callback: other, _: Function) {
    requireCrossPlatform = if (requireCrossPlatform == null) {
      true;
    } else {
      requireCrossPlatform;
    };
    showPopup = if (showPopup == null) {
      true;
    } else {
      showPopup;
    };
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    if (MPMan(null).constructorIndex == 5) {
    }
    callback(0);
  }

  function checkChatPrivilege(_: Function) {
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    callback(true);
  }

  function checkChatPrivilegeWithUser(callback: <none>, _: Function) {
    if (uid == getUser().id) {
      callback(true);
      return;
    }
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    callback(true);
  }

  function checkUGCPrivilege(_: Function) {
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    callback(true);
  }

  function isTargetUserInfoAvailable(_: <none>): Bool {
    var res = false;
    return res;
  }

  function showTargetUserInfo(onDone: <none>, _: Function) {
    // closure : <none>@37853
    var callback = onDone.<none>;
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    callback(false);
  }

  function initConnectivity() {
    if (this.connectivityChecked) {
      return;
    }
    this.connectivityChecked = true;
  }
}

class mpman.client.$LoginResult extends hl.Enum {
  var Ban: other;
  var CannotGetToken: other;
  var LoginFailure: other;
  var NotLogged: other;
  var Ok: other;

  dynamic function Error(): other {
    return Error(reg0);
  }
}

static function <none>(ready: other, _: Bool) {
  if (!reg1) {
    ready.0(null);
  } else {
    // itos@24
    // __alloc__@16
    // __add__@21
    if (ready.2.length <= 0) {
    }
    // encode@17828
    // __add__@21
    ready.0(ready.1 + "@" + encode(ready.2.array[0], null));
  }
}

static function <none>(ticket: other, _: haxe.io.Bytes) {
  if (reg1 != null) {
    // itos@24
    // __alloc__@16
    // __add__@21
    // encode@17828
    // __add__@21
    ticket.0(ticket.1 + "#" + encode(reg1, null));
  } else {
    ticket.0(null);
  }
}

static function <none>(cnx: other, _: mpman.net.Connection): mpman.Promise {
  // command@16150
  return reg1.command(cnx.0, cnx.1);
}

static function <none>(_: Function, _: Dynamic): mpman.Promise {
  return reg0(reg1);
}

static function <none>(_: other) {
  if (mpman.client.$MPApi.BAN_ON_AUTH) {
    // isBanned@16094
  }
  if (reg0.1.isBanned()) {
  }
  reg0.0(true);
}

static function <none>(_: Function) {
  reg0(false);
}

static function <none>(_: mpman.client.MPApi) {
  reg0.sid = null;
  // setUserData@16320
  setUserData("$SID", null);
}

static function <none>(r: other, _: Dynamic) {
  var nban = null;
  // isOfType@387
  if (isOfType(reg1, hl.BaseType)) {
    var version = 1;
    var accept = reg1;
  } else {
    version = reg1["version"];
    accept = reg1["accept"];
    nban = reg1["ban"];
  }
  if (accept) {
    if (version > 1) {
      r.2.serverTimeshift = reg1["time"] - sys_time();
    }
    // onLogged@16104
    r.2.onLogged([unknown enum variant], reg1["perm"]);
    return;
  }
  if (nban != null) {
    if (nban["until"] != 0) {
    }
    r.2.ban = {reason: nban["reason"], until: null};
    if (mpman.client.$MPApi.BAN_ON_AUTH) {
      // onLogged@16104
      r.2.onLogged([unknown enum variant], null);
      return;
    }
  }
  r.1();
  // startLogin@16106
  r.2.startLogin(r.0);
}

static function <none>(e: other, _: Dynamic) {
  // string@388
  // __add__@21
  // __add__@21
  e.1.lastError = "session(" + string(reg1) + ")";
  e.0();
  // string@388
  // onLogged@16104
  e.1.onLogged(Error(string(reg1)), null);
}

static function <none>(r: other, _: other) {
  // hasField@15988
  var version = if (hasField(reg1, "version")) {
    reg1.version;
  } else {
    1;
  };
  if (reg1.sid == null) {
    r.1.lastError = "Login Failure";
    // onLogged@16104
    r.1.onLogged([unknown enum variant], null);
    return;
  }
  r.1.sid = reg1.sid;
  // setUserData@16320
  setUserData("$SID", r.1.sid);
  if (version > 1) {
    r.1.serverTimeshift = reg1.time - sys_time();
    if (reg1.ban != null) {
      if (reg1.ban.until != 0) {
      }
      r.1.ban = {reason: reg1.ban.reason, until: null};
      if (mpman.client.$MPApi.BAN_ON_AUTH) {
        // onLogged@16104
        r.1.onLogged([unknown enum variant], null);
        return;
      }
    }
  }
  // onLogged@16104
  r.1.onLogged([unknown enum variant], reg1.perm);
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(e: other, _: Dynamic) {
  // string@388
  // __add__@21
  // __add__@21
  e.1.lastError = "login(" + string(reg1) + ")";
  // string@388
  // onLogged@16104
  e.1.onLogged(Error(string(reg1)), null);
}

static function <none>(token: other, _: Dynamic) {
  if (reg1 == null) {
    token.1.connectivityChecked = false;
    token.1.lastError = "Cannot get platform token";
    // onLogged@16104
    token.1.onLogged([unknown enum variant], null);
    return;
  }
  token.1.uid = token.0.id;
  token.1.ban = null;
  // closure : <none>@37818
  if ((r: other, _: other) -> {
    // hasField@15988
    var version = if (hasField(reg1, "version")) {
      reg1.version;
    } else {
      1;
    };
    if (reg1.sid == null) {
      r.1.lastError = "Login Failure";
      // onLogged@16104
      r.1.onLogged([unknown enum variant], null);
      return;
    }
    r.1.sid = reg1.sid;
    // setUserData@16320
    setUserData("$SID", r.1.sid);
    if (version > 1) {
      r.1.serverTimeshift = reg1.time - sys_time();
      if (reg1.ban != null) {
        if (reg1.ban.until != 0) {
        }
        r.1.ban = {reason: reg1.ban.reason, until: null};
        if (mpman.client.$MPApi.BAN_ON_AUTH) {
          // onLogged@16104
          r.1.onLogged([unknown enum variant], null);
          return;
        }
      }
    }
    // onLogged@16104
    r.1.onLogged([unknown enum variant], reg1.perm);
  } == null) {
  } else {
    // closure : <none>@37819
  }
  // handle@16124
  // closure : <none>@37820
  // handleError@16125
  // timeout@16122
}

static function <none>(e: other, _: Dynamic) {
  // remove@74
  if (e.2 == e.0._cnx) {
    // stop@16101
    e.0.stop();
  } else {
    // close@37833
    e.2.close();
  }
  // lateError@16121
}

static function <none>(_: other) {
  // remove@74
  reg0.3.onError = mpman.client.$MPApi.defaultOnError;
  reg0.0.game = reg0.1.game;
  // onResult@16131
}

static function <none>(_: other) {
  // remove@74
  // stop@16101
  reg0.0.stop();
  mpman.client.$MPApi.defaultOnClosed();
}

static function <none>(idx: mpman.client.MPApi, _: Int): mpman.Promise {
  var config = if (idx.configs.length <= reg1) {
    null;
  } else {
    idx.configs.array[reg1];
  };
  var p = new mpman.Promise@3220();
  var cnx = new mpman.net.WSConnection@7183();
  // push@64
  // closure : onCommand@16112
  cnx.onCommand = idx.onCommand;
  // closure capture
  <construct0>().0 = idx;
  // closure capture
  <construct0>().1 = p;
  // closure capture
  <construct0>().2 = cnx;
  // closure : <none>@37839
  cnx.onError = (e: other, _: Dynamic) -> {
    // remove@74
    if (e.2 == e.0._cnx) {
      // stop@16101
      e.0.stop();
    } else {
      // close@37833
      e.2.close();
    }
    // lateError@16121
  };
  // setAuth@16144
  cnx.setAuth(config.user, config.pass);
  // closure capture
  <construct0>().0 = idx;
  // closure capture
  <construct0>().1 = config;
  // closure capture
  <construct0>().2 = p;
  // closure capture
  <construct0>().3 = cnx;
  // closure : <none>@37840
  // connect@16155
  connect(cnx, config.host, config.port, config.ssl, (_: other) -> {
    // remove@74
    reg0.3.onError = mpman.client.$MPApi.defaultOnError;
    reg0.0.game = reg0.1.game;
    // onResult@16131
  });
  // closure capture
  <construct0>().0 = idx;
  // closure capture
  <construct0>().1 = cnx;
  // closure : <none>@37841
  cnx.onClosed = (_: other) -> {
    // remove@74
    // stop@16101
    reg0.0.stop();
    mpman.client.$MPApi.defaultOnClosed();
  };
  return p;
}

static function <none>(cnx: other, _: mpman.net.Connection) {
  if (cnx.1.length <= 0) {
    // __expand@332
    cnx.1.__expand(0);
  }
  cnx.1.bytes[0 << 2]++;
  cnx.1.bytes[0 << 2] = cnx.1.bytes[0 << 2];
  if (reg1.identKey()) {
    if (cnx.0._cnx != null) {
      // __add__@21
      mpman.$Api.log("Already connected. Dropping the connection to " + cnx.2.host);
      reg1.ssl();
      return;
    }
    // __add__@21
    mpman.$Api.log("Connected to " + cnx.2.host);
    cnx.0._cnx = reg1;
    while (cnx.0.pendingAttempts.length > 0) {
      if (cnx.0.pendingAttempts.length <= 0) {
        var p = null;
      }
      p = cnx.0.pendingAttempts.array[0];
      0++;
      // onResult@16131
    }
    // alloc_array@333
    // <none>@334
    cnx.0.pendingAttempts = <none>(alloc_array([missing expr], 0));
  } else {
    // __add__@21
    // __add__@21
    mpman.$Api.log("Failed to connect to " + cnx.2.host + " : <failed>");
    reg1.ssl();
    if (cnx.1.length <= 0) {
    }
    if (cnx.1.bytes[0 << 2] == cnx.0.configs.length) {
      if (cnx.0._cnx == null) {
        while (cnx.0.pendingAttempts.length > 0) {
          if (cnx.0.pendingAttempts.length <= 0) {
            p = null;
          }
          p = cnx.0.pendingAttempts.array[0];
          0++;
          // onError@16130
          p.onError("failed");
        }
        // alloc_array@333
        // <none>@334
        cnx.0.pendingAttempts = <none>(alloc_array([missing expr], 0));
      }
    }
  }
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(e: other, _: Dynamic) {
  if (e.1.length <= 0) {
    // __expand@332
    e.1.__expand(0);
  }
  e.1.bytes[0 << 2]++;
  e.1.bytes[0 << 2] = e.1.bytes[0 << 2];
  // __add__@21
  // __add__@21
  // string@388
  // __add__@21
  mpman.$Api.log("Failed to connect to " + e.2.host + " : " + string(reg1));
  if (e.1.length <= 0) {
  }
  if (e.1.bytes[0 << 2] == e.0.configs.length) {
    if (e.0._cnx == null) {
      while (e.0.pendingAttempts.length > 0) {
        if (e.0.pendingAttempts.length <= 0) {
          var p = null;
        }
        p = e.0.pendingAttempts.array[0];
        0++;
        // onError@16130
        p.onError("failed");
      }
      // alloc_array@333
      // <none>@334
      e.0.pendingAttempts = <none>(alloc_array([missing expr], 0));
    }
  }
}

static function <none>(e: Dynamic) {
  // string@388
  // __add__@21
  mpman.$Api.logError("Failed to send an event to insight " + string(e));
}

static function <none>(f: other, _: Float) {
  f.1.serverTimeshift = reg1 - sys_time();
  if (f.0 != null) {
    // get_serverTimestamp@16093
    f.0(f.1.get_serverTimestamp());
  }
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(e: Function, _: Dynamic) {
  // string@388
  // __add__@21
  mpman.$Api.logError("Failed to update timestamp " + string(reg1));
  if (e != null) {
    e(null);
  }
}

static function <none>(f: hl.types.ArrayObj, _: other): mpman.Promise {
  if (f.length <= 0) {
    // __expand@84
    f.__expand(0);
  }
  f.array[0] = reg1;
  // importCommandResult@37786
  return get().importCommandResult(reg1, null);
}

static function <none>(f: other, _: other) {
  if (f.0 != null) {
    if (f.1.length <= 0) {
    }
    if (f.1.array[0].changed != null) {
      // alloc_array@333
      // <none>@334
      if (f.1.length <= 0) {
      }
      while (f.1.array[0].changed.length > 0) {
        if (f.1.array[0].changed.length <= 0) {
        }
        0++;
        // push@64
      }
    }
    f.0(reg1.code, null);
  }
}

static function <none>(e: Function, _: Dynamic) {
  // string@388
  // __add__@21
  mpman.$Api.logError("Failed to redeem code : " + string(reg1));
  if (e != null) {
    e(9, null);
  }
}

static function <none>(e: other, _: Dynamic) {
  // __add__@21
  // string@388
  // __add__@21
  // __add__@21
  e.2.lastError = e.0 + "(" + string(reg1) + ")";
  mpman.$Api.logError(reg1);
  if (e.1 != null) {
    e.1();
  }
}

static function <none>(b: Function, _: Bool) {
  if (b != null) {
    b(reg1);
  }
}

