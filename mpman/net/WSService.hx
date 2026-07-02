// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.net.$WSService extends hl.Class {
  var tokenChecks: hl.types.ArrayBytes_Int;
  var currentGameService: mpman.net.WSService;

  dynamic function connectTo(port: Int, ssl: Bool, user: mpman.User, password: <none>): mpman.net.WSService {
    var ws = new mpman.net.WSService@7193(new mpman.net.WSConnection@7183());
    // closure capture
    <construct0>().0 = host;
    // closure capture
    <construct0>().1 = port;
    // closure capture
    <construct0>().2 = ssl;
    // closure capture
    <construct0>().3 = user;
    // closure capture
    <construct0>().4 = password;
    // closure capture
    <construct0>().5 = ws;
    // closure : <none>@38117
    // delay@2867
    return ws;
  }

  dynamic function stopGameServer() {
    if (mpman.net.$WSService.currentGameService != null) {
      // stop@38001
      mpman.net.$WSService.currentGameService.stop();
      mpman.net.$WSService.currentGameService = null;
    }
  }

  dynamic function __constructor__(_: mpman.net.WSConnection) {
    this.autoCloseTimeout = 0;
    // alloc_array@333
    // <none>@334
    this.clients = <none>(alloc_array([missing expr], 0));
    // __constructor__@12753
    __constructor__(this, null);
    this.cnx = cnx;
    if (cnx == null) {
      return;
    }
    // closure : <none>@38118
    cnx.onBinaryData = this.<none>;
    // closure : <none>@38119
    cnx.onClosed = this.<none>;
    // closure : <none>@38120
    cnx.onError = this.<none>;
  }

  dynamic function startP2PServer(port: Int): mpman.net.WSService {
    var cnx = new mpman.net.WSConnection@7183();
    var service = new mpman.net.WSService@7193(cnx);
    // closure : <none>@38114
    if (service.<none> == null) {
    } else {
      // closure : <none>@38094
    }
    // startServer@37823
    cnx.startServer(host, port, service.<none>.<none>);
    return service;
  }

  dynamic function startGameServer(host: <none>, port: Int, ssl: other, onReady: Function): mpman.net.WSConnection {
    var cnx = new mpman.net.WSConnection@7183();
    if (ssl != null) {
      // setSSL@16145
      cnx.setSSL(ssl.key, ssl.cert);
    }
    // closure : <none>@38115
    if (config.<none> == null) {
    } else {
      // closure : <none>@38094
    }
    // startServer@37823
    cnx.startServer(host, port, config.<none>.<none>);
    // closure : <none>@38116
    cnx.onClosed = () -> {
      mpman.$Api.logError("WS gameserver connection was closed");
      // sys_exit@402
      sys_exit(-1);
    };
    onReady();
    return cnx;
  }

  dynamic function getGameServer(): mpman.net.WSService {
    if (mpman.net.$WSService.currentGameService != null) {
      // thrown@23
      throw thrown("assert")
    }
    var ws = new mpman.net.WSService@7193(null);
    mpman.net.$WSService.currentGameService = ws;
    return ws;
  }
}

class mpman.net.WSService extends mpman.net.Service {
  var cnx: mpman.net.WSConnection;
  var clients: hl.types.ArrayObj;
  var parent: mpman.net.WSService;
  var pingSent: Bool;
  var autoCloseTimeout: Float;
  var autoCloseTimer: haxe.Timer;
  static var tokenChecks: hl.types.ArrayBytes_Int;
  static var currentGameService: mpman.net.WSService;

  static function connectTo(host: <none>, port: Int, ssl: Bool, user: mpman.User, password: <none>): mpman.net.WSService {
    var ws = new mpman.net.WSService@7193(new mpman.net.WSConnection@7183());
    // closure capture
    <construct0>().0 = host;
    // closure capture
    <construct0>().1 = port;
    // closure capture
    <construct0>().2 = ssl;
    // closure capture
    <construct0>().3 = user;
    // closure capture
    <construct0>().4 = password;
    // closure capture
    <construct0>().5 = ws;
    // closure : <none>@38117
    // delay@2867
    return ws;
  }

  static function stopGameServer() {
    if (mpman.net.$WSService.currentGameService != null) {
      // stop@38001
      mpman.net.$WSService.currentGameService.stop();
      mpman.net.$WSService.currentGameService = null;
    }
  }

  static function __constructor__(cnx: mpman.net.WSService, _: mpman.net.WSConnection) {
    this.autoCloseTimeout = 0;
    // alloc_array@333
    // <none>@334
    this.clients = <none>(alloc_array([missing expr], 0));
    // __constructor__@12753
    __constructor__(this, null);
    this.cnx = cnx;
    if (cnx == null) {
      return;
    }
    // closure : <none>@38118
    cnx.onBinaryData = this.<none>;
    // closure : <none>@38119
    cnx.onClosed = this.<none>;
    // closure : <none>@38120
    cnx.onError = this.<none>;
  }

  static function startP2PServer(host: <none>, port: Int): mpman.net.WSService {
    var cnx = new mpman.net.WSConnection@7183();
    var service = new mpman.net.WSService@7193(cnx);
    // closure : <none>@38114
    if (service.<none> == null) {
    } else {
      // closure : <none>@38094
    }
    // startServer@37823
    cnx.startServer(host, port, service.<none>.<none>);
    return service;
  }

  static function startGameServer(config: other, host: <none>, port: Int, ssl: other, onReady: Function): mpman.net.WSConnection {
    var cnx = new mpman.net.WSConnection@7183();
    if (ssl != null) {
      // setSSL@16145
      cnx.setSSL(ssl.key, ssl.cert);
    }
    // closure : <none>@38115
    if (config.<none> == null) {
    } else {
      // closure : <none>@38094
    }
    // startServer@37823
    cnx.startServer(host, port, config.<none>.<none>);
    // closure : <none>@38116
    cnx.onClosed = () -> {
      mpman.$Api.logError("WS gameserver connection was closed");
      // sys_exit@402
      sys_exit(-1);
    };
    onReady();
    return cnx;
  }

  static function getGameServer(): mpman.net.WSService {
    if (mpman.net.$WSService.currentGameService != null) {
      // thrown@23
      throw thrown("assert")
    }
    var ws = new mpman.net.WSService@7193(null);
    mpman.net.$WSService.currentGameService = ws;
    return ws;
  }

  function getPacketHeaderSize(): Int {
    var ip = 20;
    var tcp = 16;
    var ws = 2;
    return ws + tcp + ip;
  }

  function send(_: haxe.io.Bytes) {
    // sendMessage@37829
    this.cnx.sendMessage(2, data);
  }

  function set_autoCloseTimeout(_: Float): Float {
    if (this.autoCloseTimer != null) {
      // stop@2829
      this.autoCloseTimer.stop();
      this.autoCloseTimer = null;
    }
    this.autoCloseTimeout = v;
    this.autoCloseTimer = new haxe.Timer@311(this.autoCloseTimeout * 1000 / 10);
    // closure : checkTimeout@38000
    this.autoCloseTimer.run = this.checkTimeout;
    return v;
  }

  function checkTimeout() {
    var dt = sys_time() - this.cnx.lastReceive;
    // closure : <none>@38121
    // delay@2867
    if (!this.pingSent) {
      this.pingSent = true;
      // sendPing@37832
      this.cnx.sendPing(null);
    }
    this.pingSent = false;
  }

  function stop() {
    if (this.parent != null) {
      // remove@74
    }
    if (this.cnx != null) {
      // close@37833
      this.cnx.close();
      this.cnx = null;
    }
    if (this.autoCloseTimer != null) {
      // stop@2829
      this.autoCloseTimer.stop();
      this.autoCloseTimer = null;
    }
    if (mpman.net.$WSService.currentGameService == this) {
      mpman.net.$WSService.currentGameService = null;
    }
    // copy@78
    while (this.clients.copy().length > 0) {
      if (this.clients.copy().length <= 0) {
        var c = null;
      }
      c = this.clients.copy().array[0];
      0++;
      c.onStop();
    }
  }

  function onClient(cnx: other, _: mpman.net.WSConnection) {
    var service = new mpman.net.WSService@7193(cnx);
    // set_autoCloseTimeout@37999
    service.parent = this;
    // push@64
    // closure capture
    <construct0>().0 = config;
    // closure capture
    <construct0>().1 = service;
    // closure : <none>@38122
    cnx.onAuth = (ident: other, _: <none>) -> {
      try {
        // split@7
        var parts = reg1.split(":");
        // shift@66
        var sid = parts.shift();
        if (sid != null) {
          // charAt@2
          // indexOf@5
          if (0 > mpman._UserID.$UserID_Impl_.PF_CHARS.indexOf(sid.charAt(0), null)) {
            // __add__@21
            // __add__@21
            // __add__@21
            // __add__@21
            // thrown@23
            throw thrown("Invalid identifier " + sid + " (not in " + mpman._UserID.$UserID_Impl_.PF_CHARS + ")")
          }
        }
        // shift@66
        if (parts.shift() != null) {
          // charAt@2
          // indexOf@5
          if (0 > mpman._UserID.$UserID_Impl_.PF_CHARS.indexOf(parts.shift().charAt(0), null)) {
            // __add__@21
            // __add__@21
            // __add__@21
            // __add__@21
            // thrown@23
            throw thrown("Invalid identifier " + parts.shift() + " (not in " + mpman._UserID.$UserID_Impl_.PF_CHARS + ")")
          }
        }
        var uid = parts.shift();
        // join@61
        var uname = parts.join(":");
        if (ident.0 == null) {
          // make@12750
          ident.1.user = make(uid, uname);
          return "WSLOGIN";
        }
        // getPlatform@14801
        if (getPlatform(sid).constructorIndex == 6) {
          var token = getPlatform(sid).0;
          var sign = getPlatform(sid).1;
          // __add__@21
          // makeSession@16460
          if (makeSession(token, ident.0.masterSKey + ident.0.params.game, uid, uname) != sid) {
            // thrown@23
            throw thrown("Invalid user session")
          }
          while (mpman.net.$WSService.tokenChecks.length > 0) {
            if (mpman.net.$WSService.tokenChecks.length <= 0) {
              var delta = 0;
            }
            delta = mpman.net.$WSService.tokenChecks.bytes[0 << 2];
            0++;
            // getCurrentToken@16458
            var currentToken = getCurrentToken(delta);
            if (currentToken == token) {
              // make@12750
              ident.1.user = make(uid, uname);
              // getPlatform@14801
              if (getPlatform(uid).constructorIndex == 14) {
                // set_autoCloseTimeout@37999
              }
              return "WSLOGIN";
            }
          }
          // thrown@23
          throw thrown("User session has expired")
        }
        // thrown@23
        throw thrown("Invalid SID")
      }
      // caught@2493
      var e = caught(thrown("Invalid SID")).__exceptionMessage();
      // string@388
      // __add__@21
      // __add__@21
      // __add__@21
      mpman.$Api.logError(string(e) + " (" + reg1 + ")");
      return null;
    };
    this.onConnect(service);
  }

  function connect(port: <none>, ssl: Int, user: Bool, password: mpman.User, _: <none>) {
    if (password == null) {
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = user;
    // <none>@334
    user = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = host;
    // closure capture
    <construct0>().1 = port;
    // closure capture
    <construct0>().2 = ssl;
    // closure capture
    <construct0>().3 = user;
    // closure capture
    <construct0>().4 = "WSLOGIN";
    // closure capture
    <construct0>().5 = this;
    // closure : <none>@38123
    var onLogin = (loginStr: other, _: <none>) -> {
      if (loginStr.5.cnx == null) {
        loginStr.5.onConnect(null);
        return;
      }
      var prevError = loginStr.5.cnx.onError;
      // setAuth@16144
      loginStr.5.cnx.setAuth(reg1, loginStr.4);
      // closure : <none>@38124
      loginStr.5.cnx.onError = (e: other, _: Dynamic) -> {
        mpman.$Api.logError(reg1);
        // stop@38001
        e.5.stop();
        e.5.onConnect(null);
      };
      // closure capture
      <construct0>().0 = loginStr.3;
      // closure capture
      <construct0>().1 = loginStr.5;
      // closure capture
      <construct0>().2 = prevError;
      // closure : <none>@38125
      // connect@16155
      connect(loginStr.5.cnx, loginStr.0, loginStr.1, loginStr.2, (_: other) -> {
        reg0.1.cnx.onError = reg0.2;
        reg0.1.onConnect(reg0.1);
        if (reg0.0.length <= 0) {
        }
        // getPlatform@14801
        if (getPlatform(reg0.0.array[0].id).constructorIndex == 14) {
          // set_autoCloseTimeout@37999
        }
      });
    };
    if (user.length <= 0) {
    }
    if (user.array[0] != null) {
      if (user.length <= 0) {
      }
      // __add__@21
      // __add__@21
      if (user.length <= 0) {
      }
      // __add__@21
      onLogin(":" + user.array[0].id + ":" + user.array[0].name);
      return;
    }
    var mp = get();
    // closure capture
    <construct0>().0 = user;
    // closure capture
    <construct0>().1 = onLogin;
    // closure capture
    <construct0>().2 = this;
    // closure capture
    <construct0>().3 = mp;
    // closure : <none>@38126
    mp._cnx((ok: other, _: Bool) -> {
      if (!reg1) {
        ok.2.onConnect(null);
        return;
      }
      // getSID@16100
      var sid = ok.3.getSID();
      if (ok.0.length <= 0) {
        // __expand@84
        ok.0.__expand(0);
      }
      ok.0.array[0] = getUser();
      // __add__@21
      if (ok.0.length <= 0) {
      }
      // __add__@21
      // __add__@21
      if (ok.0.length <= 0) {
      }
      // __add__@21
      ok.1(sid + ":" + ok.0.array[0].id + ":" + ok.0.array[0].name);
    }, null);
  }
}

static function <none>(cnx: mpman.net.WSService, _: mpman.net.WSConnection) {
  // onClient@38002
  cnx.onClient(null, reg1);
}

static function <none>(cnx: other, _: mpman.net.WSConnection) {
  if (mpman.net.$WSService.currentGameService == null) {
    // close@37833
    reg1.close();
    return;
  }
  // onClient@38002
  mpman.net.$WSService.currentGameService.onClient(cnx, reg1);
}

static function <none>() {
  mpman.$Api.logError("WS gameserver connection was closed");
  // sys_exit@402
  sys_exit(-1);
}

static function <none>(_: other) {
  // connect@38003
  connect(reg0.5, reg0.0, reg0.1, reg0.2, reg0.3, reg0.4);
}

static function <none>(data: mpman.net.WSService, pos: haxe.io.Bytes, len: Int, _: Int) {
  data.onData(pos, len, reg3);
}

static function <none>(_: mpman.net.WSService) {
  // stop@38001
  reg0.stop();
  reg0.onStop();
}

static function <none>(e: mpman.net.WSService, _: Dynamic) {
  mpman.$Api.logError(reg1);
  // stop@38001
  e.stop();
  e.onStop();
}

static function <none>(_: mpman.net.WSService) {
  if (reg0.cnx != null) {
  }
  if (reg0.cnx.lastReceive == 0) {
    return;
  }
  reg0.cnx.onError("Auto close socket (timeout)");
}

static function <none>(ident: other, _: <none>): <none> {
  try {
    // split@7
    var parts = reg1.split(":");
    // shift@66
    var sid = parts.shift();
    if (sid != null) {
      // charAt@2
      // indexOf@5
      if (0 > mpman._UserID.$UserID_Impl_.PF_CHARS.indexOf(sid.charAt(0), null)) {
        // __add__@21
        // __add__@21
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("Invalid identifier " + sid + " (not in " + mpman._UserID.$UserID_Impl_.PF_CHARS + ")")
      }
    }
    // shift@66
    if (parts.shift() != null) {
      // charAt@2
      // indexOf@5
      if (0 > mpman._UserID.$UserID_Impl_.PF_CHARS.indexOf(parts.shift().charAt(0), null)) {
        // __add__@21
        // __add__@21
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("Invalid identifier " + parts.shift() + " (not in " + mpman._UserID.$UserID_Impl_.PF_CHARS + ")")
      }
    }
    var uid = parts.shift();
    // join@61
    var uname = parts.join(":");
    if (ident.0 == null) {
      // make@12750
      ident.1.user = make(uid, uname);
      return "WSLOGIN";
    }
    // getPlatform@14801
    if (getPlatform(sid).constructorIndex == 6) {
      var token = getPlatform(sid).0;
      var sign = getPlatform(sid).1;
      // __add__@21
      // makeSession@16460
      if (makeSession(token, ident.0.masterSKey + ident.0.params.game, uid, uname) != sid) {
        // thrown@23
        throw thrown("Invalid user session")
      }
      while (mpman.net.$WSService.tokenChecks.length > 0) {
        if (mpman.net.$WSService.tokenChecks.length <= 0) {
          var delta = 0;
        }
        delta = mpman.net.$WSService.tokenChecks.bytes[0 << 2];
        0++;
        // getCurrentToken@16458
        var currentToken = getCurrentToken(delta);
        if (currentToken == token) {
          // make@12750
          ident.1.user = make(uid, uname);
          // getPlatform@14801
          if (getPlatform(uid).constructorIndex == 14) {
            // set_autoCloseTimeout@37999
          }
          return "WSLOGIN";
        }
      }
      // thrown@23
      throw thrown("User session has expired")
    }
    // thrown@23
    throw thrown("Invalid SID")
  }
  // caught@2493
  var e = caught(thrown("Invalid SID")).__exceptionMessage();
  // string@388
  // __add__@21
  // __add__@21
  // __add__@21
  mpman.$Api.logError(string(e) + " (" + reg1 + ")");
  return null;
}

static function <none>(e: other, _: Dynamic) {
  mpman.$Api.logError(reg1);
  // stop@38001
  e.5.stop();
  e.5.onConnect(null);
}

static function <none>(_: other) {
  reg0.1.cnx.onError = reg0.2;
  reg0.1.onConnect(reg0.1);
  if (reg0.0.length <= 0) {
  }
  // getPlatform@14801
  if (getPlatform(reg0.0.array[0].id).constructorIndex == 14) {
    // set_autoCloseTimeout@37999
  }
}

static function <none>(loginStr: other, _: <none>) {
  if (loginStr.5.cnx == null) {
    loginStr.5.onConnect(null);
    return;
  }
  var prevError = loginStr.5.cnx.onError;
  // setAuth@16144
  loginStr.5.cnx.setAuth(reg1, loginStr.4);
  // closure : <none>@38124
  loginStr.5.cnx.onError = (e: other, _: Dynamic) -> {
    mpman.$Api.logError(reg1);
    // stop@38001
    e.5.stop();
    e.5.onConnect(null);
  };
  // closure capture
  <construct0>().0 = loginStr.3;
  // closure capture
  <construct0>().1 = loginStr.5;
  // closure capture
  <construct0>().2 = prevError;
  // closure : <none>@38125
  // connect@16155
  connect(loginStr.5.cnx, loginStr.0, loginStr.1, loginStr.2, (_: other) -> {
    reg0.1.cnx.onError = reg0.2;
    reg0.1.onConnect(reg0.1);
    if (reg0.0.length <= 0) {
    }
    // getPlatform@14801
    if (getPlatform(reg0.0.array[0].id).constructorIndex == 14) {
      // set_autoCloseTimeout@37999
    }
  });
}

static function <none>(ok: other, _: Bool) {
  if (!reg1) {
    ok.2.onConnect(null);
    return;
  }
  // getSID@16100
  var sid = ok.3.getSID();
  if (ok.0.length <= 0) {
    // __expand@84
    ok.0.__expand(0);
  }
  ok.0.array[0] = getUser();
  // __add__@21
  if (ok.0.length <= 0) {
  }
  // __add__@21
  // __add__@21
  if (ok.0.length <= 0) {
  }
  // __add__@21
  ok.1(sid + ":" + ok.0.array[0].id + ":" + ok.0.array[0].name);
}

