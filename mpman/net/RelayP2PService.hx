// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.net.$RelayHost extends hl.Class {

  dynamic function __constructor__(_: mpman.net.WSConnection) {
    this.services = new haxe.ds.IntMap@344();
    // __constructor__@12753
    __constructor__(this, null);
    this.cnx = cnx;
    // closure : <none>@38068
    cnx.onBinaryData = this.<none>;
    // closure : <none>@38070
    cnx.onClosed = this.<none>;
    // closure : <none>@38071
    cnx.onError = this.<none>;
  }

  dynamic function connectTo(port: Int, ssl: Bool, user: mpman.User): mpman.net.RelayHost {
    var s = new mpman.net.RelayHost@7182(new mpman.net.WSConnection@7183());
    // connect@37993
    connect(s, host, port, ssl, user, null);
    return s;
  }
}

class mpman.net.RelayHost extends mpman.net.Service {
  var services: haxe.ds.IntMap;
  var cnx: mpman.net.WSConnection;

  static function __constructor__(cnx: mpman.net.RelayHost, _: mpman.net.WSConnection) {
    this.services = new haxe.ds.IntMap@344();
    // __constructor__@12753
    __constructor__(this, null);
    this.cnx = cnx;
    // closure : <none>@38068
    cnx.onBinaryData = this.<none>;
    // closure : <none>@38070
    cnx.onClosed = this.<none>;
    // closure : <none>@38071
    cnx.onError = this.<none>;
  }

  static function connectTo(host: <none>, port: Int, ssl: Bool, user: mpman.User): mpman.net.RelayHost {
    var s = new mpman.net.RelayHost@7182(new mpman.net.WSConnection@7183());
    // connect@37993
    connect(s, host, port, ssl, user, null);
    return s;
  }

  function sendTo(data: Int, _: haxe.io.Bytes) {
    // alloc@350
    var b = alloc(data.length + 2);
    // setInt32@363
    b.setInt32(0, uid);
    // blit@353
    blit(b, 2, data, 0, data.length);
    // sendMessage@37829
    this.cnx.sendMessage(2, b);
  }

  function stop() {
    // stop@12741
    this.stop();
    if (this.cnx != null) {
      // close@37833
      this.cnx.close();
    }
    // iterator@2584
    var s = this.services.iterator();
    while (s.hasNext()) {
      s = s.next();
      s.onStop();
    }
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
    <construct0>().3 = "WSHOST";
    // closure capture
    <construct0>().4 = this;
    // closure : <none>@38072
    var onLogin = (loginStr: other, _: <none>) -> {
      var prevError = loginStr.4.cnx.onError;
      // setAuth@16144
      loginStr.4.cnx.setAuth(reg1, loginStr.3);
      // closure : <none>@38073
      loginStr.4.cnx.onError = (e: other, _: Dynamic) -> {
        mpman.$Api.logError(reg1);
        // stop@37992
        e.4.stop();
        e.4.onConnect(null);
      };
      // closure capture
      <construct0>().0 = loginStr.4;
      // closure capture
      <construct0>().1 = prevError;
      // closure : <none>@38074
      // connect@16155
      connect(loginStr.4.cnx, loginStr.0, loginStr.1, loginStr.2, (_: other) -> {
        reg0.0.cnx.onError = reg0.1;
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
      onLogin("@:" + user.array[0].id + ":" + user.array[0].name);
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
    // closure : <none>@38075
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
      // __add__@21
      if (ok.0.length <= 0) {
      }
      // __add__@21
      // __add__@21
      if (ok.0.length <= 0) {
      }
      // __add__@21
      ok.1("@" + sid + ":" + ok.0.array[0].id + ":" + ok.0.array[0].name);
    }, null);
  }
}

class mpman.net.$SimpleRelay extends hl.Class {

  dynamic function __constructor__(uid: mpman.net.RelayHost, _: Int) {
    this.running = false;
    // __constructor__@12753
    __constructor__(this, null);
    this.uid = uid;
    this.relay = relay;
    this.running = true;
  }
}

class mpman.net.$RelayServer extends hl.Class {
  var SConnect: Int;
  var SDisconnect: Int;
  var SData: Int;
  var HSIZE: Int;

  dynamic function __constructor__(hostpw: mpman.net.WSConnection, slavepw: <none>, _: <none>) {
    if (hostpw == null) {
    }
    if (slavepw == null) {
    }
    this.hostCid = 0;
    this.services = new haxe.ds.IntMap@344();
    this.lastHostReceive = -1;
    this.lastHostSend = -1;
    // __constructor__@12753
    __constructor__(this, null);
    this.cnx = cnx;
    this.hostpw = "WSHOST";
    this.slavepw = "WSLOGIN";
    // startDeadhostDelay@38078
    this.startDeadhostDelay();
  }
}

class mpman.net.$RelayP2PService extends hl.Class {
  var hostpw: <none>;
  var slavepw: <none>;
  var deadhostDelayMs: Int;
  var server: mpman.net.RelayServer;

  dynamic function __constructor__(_: mpman.net.WSConnection) {
    this.isHost = false;
    // alloc_array@333
    // <none>@334
    this.clients = <none>(alloc_array([missing expr], 0));
    this.host = null;
    // __constructor__@12753
    __constructor__(this, null);
    this.cnx = cnx;
    // closure : <none>@38098
    cnx.onBinaryData = this.<none>;
    // closure : <none>@38099
    cnx.onClosed = this.<none>;
    // closure : <none>@38100
    cnx.onError = this.<none>;
  }

  dynamic function connectTo(port: Int, ssl: Bool, user: mpman.User, hostpw: <none>): mpman.net.RelayHost {
    var s = new mpman.net.RelayHost@7182(new mpman.net.WSConnection@7183());
    // connect@37993
    connect(s, host, port, ssl, user, hostpw);
    return s;
  }

  dynamic function startP2PServer(port: Int, ssl: other, onReady: Function): mpman.net.RelayServer {
    if (mpman.net.$RelayP2PService.server != null) {
      // stop@38081
      mpman.net.$RelayP2PService.server.stop();
    }
    var cnx = new mpman.net.WSConnection@7183();
    mpman.net.$RelayP2PService.server = new mpman.net.RelayServer@7213(cnx, mpman.net.$RelayP2PService.hostpw, mpman.net.$RelayP2PService.slavepw);
    if (ssl != null) {
      // setSSL@16145
      cnx.setSSL(ssl.key, ssl.cert);
    }
    // closure : <none>@38093
    if ((cnx: mpman.net.WSConnection) -> {
      // onClient@38083
      mpman.net.$RelayP2PService.server.onClient(cnx);
    } == null) {
    } else {
      // closure : <none>@38094
    }
    // startServer@37823
    cnx.startServer(host, port, (cnx: mpman.net.WSConnection) -> {
      // onClient@38083
      mpman.net.$RelayP2PService.server.onClient(cnx);
    }.<none>);
    // closure : <none>@38095
    mpman.net.$RelayP2PService.server.onConnect = (serv: mpman.net.Service) -> {
      // closure : <none>@38096
      serv.onData = serv.<none>;
    };
    onReady();
    return mpman.net.$RelayP2PService.server;
  }
}

class mpman.net.RelayServer extends mpman.net.Service {
  var cnx: mpman.net.WSConnection;
  var lastHostSend: Float;
  var lastHostReceive: Float;
  var services: haxe.ds.IntMap;
  var hostCid: Int;
  var hostpw: <none>;
  var slavepw: <none>;
  var deadhostTimer: haxe.Timer;
  static var SConnect: Int;
  static var SDisconnect: Int;
  static var SData: Int;
  static var HSIZE: Int;

  static function __constructor__(cnx: mpman.net.RelayServer, hostpw: mpman.net.WSConnection, slavepw: <none>, _: <none>) {
    if (hostpw == null) {
    }
    if (slavepw == null) {
    }
    this.hostCid = 0;
    this.services = new haxe.ds.IntMap@344();
    this.lastHostReceive = -1;
    this.lastHostSend = -1;
    // __constructor__@12753
    __constructor__(this, null);
    this.cnx = cnx;
    this.hostpw = "WSHOST";
    this.slavepw = "WSLOGIN";
    // startDeadhostDelay@38078
    this.startDeadhostDelay();
  }

  function genCid(): Int {
    while (this.services.get(cid) != null) {
      // random@386
      var cid = random(32768) + 1;
      // get@2580
    }
    return cid;
  }

  function sendToHost(from: Int, datasize: Int, fillData: other, _: Function) {
    datasize = if (datasize == null) {
      0;
    } else {
      datasize;
    };
    // get@2580
    var to = this.services.get(this.hostCid);
    if (to == null) {
      return;
    }
    // alloc@350
    var bytes = alloc(mpman.net.$RelayServer.HSIZE + datasize);
    // set@352
    bytes.set(0, type);
    if (bytes.length <= 2) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    if (fillData != null) {
      fillData(bytes, mpman.net.$RelayServer.HSIZE, datasize);
    }
    try {
      // sendMessage@37829
      to.sendMessage(2, bytes);
      // getTime@418
      this.lastHostReceive = now().getTime();
    }
    // caught@2493
    var e = caught(thrown([unknown enum variant])).__exceptionMessage();
    // string@388
    // __add__@21
    mpman.$Api.logError("Can't send to host : " + string(e));
    // stop@38081
    this.stop();
  }

  function startDeadhostDelay() {
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    mpman.$Api.log("No host detected. The server will be closed in " + mpman.net.$RelayP2PService.deadhostDelayMs / 1000 + " seconds");
    // closure : <none>@38086
    // delay@2867
    this.deadhostTimer = delay(this.<none>, mpman.net.$RelayP2PService.deadhostDelayMs);
  }

  function isRunning(): Bool {
    // get_connected@37822
    return this.cnx.get_connected();
  }

  function getClientsCount(): Int {
    // isRunning@38079
    if (!this.isRunning()) {
      return 0;
    }
    var c = 0;
    // iterator@2584
    var k = this.services.iterator();
    while (k.hasNext()) {
      k = k.next();
      c++;
    }
    return c;
  }

  function stop() {
    mpman.$Api.log("Closing the P2P Relay");
    if (this.services == null) {
    } else {
      if (this.services. == null) {
        this.services. = this.services;
      }
    }
    while (reg7.keys().hasNext()) {
      var cid = reg7.keys().next();
      var s = this.services.get(cid);
      // close@37833
      s.close();
    }
    this.services = new haxe.ds.IntMap@344();
    this.hostCid = 0;
    // close@37833
    this.cnx.close();
  }

  function closeClient(_: Int) {
    if (cid == 0) {
      return;
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    mpman.$Api.log("Close client " + cid);
    // get@2580
    var cnx = this.services.get(reg3);
    if (cnx == null) {
      return;
    }
    // sendToHost@38077
    sendToHost(this, 2, reg3, null, null);
    // get_connected@37822
    if (cnx.get_connected()) {
      // close@37833
      cnx.close();
    }
    // remove@2582
  }

  function onClient(_: mpman.net.WSConnection) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = false;
    // <none>@334
    var isHost = <none>(alloc_array([missing expr], 1));
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    var cid = allocI32(alloc_bytes(4), 1);
    // closure : <none>@38087
    cnx.onError = cid.<none>;
    // closure capture
    <construct0>().0 = cnx;
    // closure capture
    <construct0>().1 = isHost;
    // closure capture
    <construct0>().2 = cid;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@38088
    cnx.onBinaryData = (data: other, pos: haxe.io.Bytes, len: Int, _: Int) -> {
      if (mpman.net.$RelayServer.HSIZE > reg3) {
        return;
      }
      if (data.1.length <= 0) {
      }
      if (data.1.array[0]) {
        var cid = if (pos.length <= len + 1) {
          0;
        } else {
          cid;
        };
        // get@2580
        var to = data.3.services.get(cid);
        try {
          if (to != null) {
            // sub@355
            // sendMessage@37829
            to.sendMessage(2, pos.sub(len + 2, reg3 - 2));
            // getTime@418
            data.3.lastHostSend = now().getTime();
          }
        }
        // caught@2493
        var e = caught(data.3.services.get(cid)).__exceptionMessage();
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // string@388
        // __add__@21
        mpman.$Api.logError("Error with client " + cid + " : " + string(e));
        // closeClient@38082
        data.3.closeClient(reg6);
      } else {
        if (data.3.hostCid == 0) {
          // close@37833
          data.0.close();
        }
        if (data.2.length <= 0) {
        }
        // closure capture
        <construct0>().0 = pos;
        // closure capture
        <construct0>().1 = len;
        // closure capture
        <construct0>().2 = reg17;
        // closure : <none>@38089
        // sendToHost@38077
        sendToHost(data.3, 3, data.2.bytes[0 << 2], reg3, (d: other, p: haxe.io.Bytes, l: Int, _: Int) -> {
          // blit@353
          blit(p, l, d.0, d.1, d.2);
        });
      }
    };
    // closure capture
    <construct0>().0 = cnx;
    // closure capture
    <construct0>().1 = isHost;
    // closure capture
    <construct0>().2 = cid;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@38090
    cnx.onAuth = (ident: other, _: <none>) -> {
      try {
        // genCid@38076
        if (ident.2.length <= 0) {
          // __expand@332
          ident.2.__expand(0);
        }
        ident.2.bytes[0 << 2] = ident.3.genCid();
        if (ident.2.length <= 0) {
        }
        // set@2579
        ident.3.services.set(ident.2.bytes[0 << 2], ident.0);
        // indexOf@5
        if (reg1.indexOf("@", null) == 0) {
          if (ident.1.length <= 0) {
            // __expand@84
            ident.1.__expand(0);
          }
          ident.1.array[0] = true;
          if (ident.2.length <= 0) {
          }
          ident.3.hostCid = ident.2.bytes[0 << 2];
          // itos@24
          // __alloc__@16
          // __add__@21
          mpman.$Api.log("Connecting host : " + ident.3.hostCid);
          if (ident.3.deadhostTimer != null) {
            // stop@2829
            ident.3.deadhostTimer.stop();
            ident.3.deadhostTimer = null;
          }
          return ident.3.hostpw;
        }
        if (ident.3.hostCid == 0) {
          mpman.$Api.logError("No host connected, slave connection refused");
          return null;
        }
        // ofString@368
        var bstr = ofString(reg1, null);
        if (ident.2.length <= 0) {
        }
        // closure : <none>@38091
        // sendToHost@38077
        sendToHost(ident.3, 1, ident.2.bytes[0 << 2], bstr.length + 2, bstr.<none>);
        if (ident.2.length <= 0) {
        }
        // itos@24
        // __alloc__@16
        // __add__@21
        mpman.$Api.log("Connecting slave : " + ident.2.bytes[0 << 2]);
        return ident.3.slavepw;
      }
      // caught@2493
      var e = caught(true).__exceptionMessage();
      // string@388
      // __add__@21
      // __add__@21
      // __add__@21
      mpman.$Api.logError(string(e) + " (" + reg1 + ")");
      return null;
    };
    // closure capture
    <construct0>().0 = isHost;
    // closure capture
    <construct0>().1 = cid;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@38092
    cnx.onClosed = (_: other) -> {
      if (reg0.0.length <= 0) {
      }
      if (reg0.0.array[0]) {
        mpman.$Api.log("Disconnected host");
        if (reg0.2.services == null) {
        } else {
          if (reg0.2.services. == null) {
            reg0.2.services. = reg0.2.services;
          }
        }
        while (reg14.keys().hasNext()) {
          var cid = reg14.keys().next();
          var s = reg0.2.services.get(cid);
          // close@37833
          s.close();
        }
        reg0.2.services = new haxe.ds.IntMap@344();
        reg0.2.hostCid = 0;
        // startDeadhostDelay@38078
        reg0.2.startDeadhostDelay();
      } else {
        if (reg0.1.length <= 0) {
        }
        // closeClient@38082
        reg0.2.closeClient(reg0.1.bytes[0 << 2]);
      }
    };
  }
}

class mpman.net.SimpleRelay extends mpman.net.Service {
  var uid: Int;
  var running: Bool;
  var relay: mpman.net.RelayHost;

  static function __constructor__(relay: mpman.net.SimpleRelay, uid: mpman.net.RelayHost, _: Int) {
    this.running = false;
    // __constructor__@12753
    __constructor__(this, null);
    this.uid = uid;
    this.relay = relay;
    this.running = true;
  }

  function send(_: haxe.io.Bytes) {
    // sendTo@37991
    this.relay.sendTo(this.uid, bytes);
  }

  function stop() {
    if (!this.running) {
      return;
    }
    this.onStop();
    this.running = false;
  }
}

class mpman.net.RelayP2PService extends mpman.net.Service {
  var cnx: mpman.net.WSConnection;
  var host: other;
  var clients: hl.types.ArrayObj;
  var isHost: Bool;
  static var hostpw: <none>;
  static var slavepw: <none>;
  static var deadhostDelayMs: Int;
  static var server: mpman.net.RelayServer;

  static function __constructor__(cnx: mpman.net.RelayP2PService, _: mpman.net.WSConnection) {
    this.isHost = false;
    // alloc_array@333
    // <none>@334
    this.clients = <none>(alloc_array([missing expr], 0));
    this.host = null;
    // __constructor__@12753
    __constructor__(this, null);
    this.cnx = cnx;
    // closure : <none>@38098
    cnx.onBinaryData = this.<none>;
    // closure : <none>@38099
    cnx.onClosed = this.<none>;
    // closure : <none>@38100
    cnx.onError = this.<none>;
  }

  static function connectTo(host: <none>, port: Int, ssl: Bool, user: mpman.User, hostpw: <none>): mpman.net.RelayHost {
    var s = new mpman.net.RelayHost@7182(new mpman.net.WSConnection@7183());
    // connect@37993
    connect(s, host, port, ssl, user, hostpw);
    return s;
  }

  static function startP2PServer(host: <none>, port: Int, ssl: other, onReady: Function): mpman.net.RelayServer {
    if (mpman.net.$RelayP2PService.server != null) {
      // stop@38081
      mpman.net.$RelayP2PService.server.stop();
    }
    var cnx = new mpman.net.WSConnection@7183();
    mpman.net.$RelayP2PService.server = new mpman.net.RelayServer@7213(cnx, mpman.net.$RelayP2PService.hostpw, mpman.net.$RelayP2PService.slavepw);
    if (ssl != null) {
      // setSSL@16145
      cnx.setSSL(ssl.key, ssl.cert);
    }
    // closure : <none>@38093
    if ((cnx: mpman.net.WSConnection) -> {
      // onClient@38083
      mpman.net.$RelayP2PService.server.onClient(cnx);
    } == null) {
    } else {
      // closure : <none>@38094
    }
    // startServer@37823
    cnx.startServer(host, port, (cnx: mpman.net.WSConnection) -> {
      // onClient@38083
      mpman.net.$RelayP2PService.server.onClient(cnx);
    }.<none>);
    // closure : <none>@38095
    mpman.net.$RelayP2PService.server.onConnect = (serv: mpman.net.Service) -> {
      // closure : <none>@38096
      serv.onData = serv.<none>;
    };
    onReady();
    return mpman.net.$RelayP2PService.server;
  }

  function send(_: haxe.io.Bytes) {
    // sendMessage@37829
    this.cnx.sendMessage(2, data);
  }
}

static function <none>(data: mpman.net.RelayHost, pos: haxe.io.Bytes, len: Int, _: Int) {
  if (mpman.net.$RelayServer.HSIZE > reg3) {
    return;
  }
  // get@351
  var type = pos.get(len);
  var cid = if (pos.length <= len + 1 + 1) {
    0;
  } else {
    cid;
  };
  switch (type) {
    case 1:
      var s = new mpman.net.SimpleRelay@32933(data, cid);
      // set@2579
      data.services.set(cid, s);
      var l = if (pos.length <= len + mpman.net.$RelayServer.HSIZE + 1) {
        0;
      } else {
        l;
      };
      // getString@364
      var ident = pos.getString(len + mpman.net.$RelayServer.HSIZE + 2, l, null);
      // split@7
      var parts = ident.split(":");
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
      var uid = parts.shift();
      if (uid != null) {
        // charAt@2
        // indexOf@5
        if (0 > mpman._UserID.$UserID_Impl_.PF_CHARS.indexOf(uid.charAt(0), null)) {
          // __add__@21
          // __add__@21
          // __add__@21
          // __add__@21
          // thrown@23
          throw thrown("Invalid identifier " + uid + " (not in " + mpman._UserID.$UserID_Impl_.PF_CHARS + ")")
        }
      }
      // join@61
      var uname = parts.join(":");
      // make@12750
      s.user = make(uid, uname);
      data.onConnect(s);
    case 2:
      // get@2580
      s = data.services.get(cid);
      if (s == null) {
        // itos@24
        // __alloc__@16
        // __add__@21
        mpman.$Api.logError("Disconnect : User not found " + cid);
        return;
      }
      s.onStop();
      // remove@2582
    case 3:
      // get@2580
      s = data.services.get(reg10);
      if (s == null) {
        // itos@24
        // __alloc__@16
        // __add__@21
        mpman.$Api.logError("Data : User not found " + reg10);
        return;
      }
      s.onData(pos, len + mpman.net.$RelayServer.HSIZE, reg3 - mpman.net.$RelayServer.HSIZE);
  }
}

static function <none>(_: mpman.net.RelayHost) {
  // stop@37992
  reg0.stop();
  reg0.onStop();
}

static function <none>(e: mpman.net.RelayHost, _: Dynamic) {
  mpman.$Api.logError(reg1);
  // stop@37992
  e.stop();
  e.onStop();
}

static function <none>(e: other, _: Dynamic) {
  mpman.$Api.logError(reg1);
  // stop@37992
  e.4.stop();
  e.4.onConnect(null);
}

static function <none>(_: other) {
  reg0.0.cnx.onError = reg0.1;
}

static function <none>(loginStr: other, _: <none>) {
  var prevError = loginStr.4.cnx.onError;
  // setAuth@16144
  loginStr.4.cnx.setAuth(reg1, loginStr.3);
  // closure : <none>@38073
  loginStr.4.cnx.onError = (e: other, _: Dynamic) -> {
    mpman.$Api.logError(reg1);
    // stop@37992
    e.4.stop();
    e.4.onConnect(null);
  };
  // closure capture
  <construct0>().0 = loginStr.4;
  // closure capture
  <construct0>().1 = prevError;
  // closure : <none>@38074
  // connect@16155
  connect(loginStr.4.cnx, loginStr.0, loginStr.1, loginStr.2, (_: other) -> {
    reg0.0.cnx.onError = reg0.1;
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
  // __add__@21
  if (ok.0.length <= 0) {
  }
  // __add__@21
  // __add__@21
  if (ok.0.length <= 0) {
  }
  // __add__@21
  ok.1("@" + sid + ":" + ok.0.array[0].id + ":" + ok.0.array[0].name);
}

static function <none>(_: mpman.net.RelayServer) {
  // stop@38081
  reg0.stop();
}

static function <none>(e: hl.types.ArrayBytes_Int, _: Dynamic) {
  if (e.length <= 0) {
  }
  // itos@24
  // __alloc__@16
  // __add__@21
  // __add__@21
  // string@388
  // __add__@21
  mpman.$Api.logError("Error from connection " + e.bytes[0 << 2] + " : " + string(reg1));
}

static function <none>(d: other, p: haxe.io.Bytes, l: Int, _: Int) {
  // blit@353
  blit(p, l, d.0, d.1, d.2);
}

static function <none>(data: other, pos: haxe.io.Bytes, len: Int, _: Int) {
  if (mpman.net.$RelayServer.HSIZE > reg3) {
    return;
  }
  if (data.1.length <= 0) {
  }
  if (data.1.array[0]) {
    var cid = if (pos.length <= len + 1) {
      0;
    } else {
      cid;
    };
    // get@2580
    var to = data.3.services.get(cid);
    try {
      if (to != null) {
        // sub@355
        // sendMessage@37829
        to.sendMessage(2, pos.sub(len + 2, reg3 - 2));
        // getTime@418
        data.3.lastHostSend = now().getTime();
      }
    }
    // caught@2493
    var e = caught(data.3.services.get(cid)).__exceptionMessage();
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    mpman.$Api.logError("Error with client " + cid + " : " + string(e));
    // closeClient@38082
    data.3.closeClient(reg6);
  } else {
    if (data.3.hostCid == 0) {
      // close@37833
      data.0.close();
    }
    if (data.2.length <= 0) {
    }
    // closure capture
    <construct0>().0 = pos;
    // closure capture
    <construct0>().1 = len;
    // closure capture
    <construct0>().2 = reg17;
    // closure : <none>@38089
    // sendToHost@38077
    sendToHost(data.3, 3, data.2.bytes[0 << 2], reg3, (d: other, p: haxe.io.Bytes, l: Int, _: Int) -> {
      // blit@353
      blit(p, l, d.0, d.1, d.2);
    });
  }
}

static function <none>(d: haxe.io.Bytes, p: haxe.io.Bytes, l: Int, _: Int) {
  if (p.length <= l + 1) {
    // thrown@23
    throw thrown([unknown enum variant])
  }
  // blit@353
  blit(p, l + 2, d, 0, d.length);
}

static function <none>(ident: other, _: <none>): <none> {
  try {
    // genCid@38076
    if (ident.2.length <= 0) {
      // __expand@332
      ident.2.__expand(0);
    }
    ident.2.bytes[0 << 2] = ident.3.genCid();
    if (ident.2.length <= 0) {
    }
    // set@2579
    ident.3.services.set(ident.2.bytes[0 << 2], ident.0);
    // indexOf@5
    if (reg1.indexOf("@", null) == 0) {
      if (ident.1.length <= 0) {
        // __expand@84
        ident.1.__expand(0);
      }
      ident.1.array[0] = true;
      if (ident.2.length <= 0) {
      }
      ident.3.hostCid = ident.2.bytes[0 << 2];
      // itos@24
      // __alloc__@16
      // __add__@21
      mpman.$Api.log("Connecting host : " + ident.3.hostCid);
      if (ident.3.deadhostTimer != null) {
        // stop@2829
        ident.3.deadhostTimer.stop();
        ident.3.deadhostTimer = null;
      }
      return ident.3.hostpw;
    }
    if (ident.3.hostCid == 0) {
      mpman.$Api.logError("No host connected, slave connection refused");
      return null;
    }
    // ofString@368
    var bstr = ofString(reg1, null);
    if (ident.2.length <= 0) {
    }
    // closure : <none>@38091
    // sendToHost@38077
    sendToHost(ident.3, 1, ident.2.bytes[0 << 2], bstr.length + 2, bstr.<none>);
    if (ident.2.length <= 0) {
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    mpman.$Api.log("Connecting slave : " + ident.2.bytes[0 << 2]);
    return ident.3.slavepw;
  }
  // caught@2493
  var e = caught(true).__exceptionMessage();
  // string@388
  // __add__@21
  // __add__@21
  // __add__@21
  mpman.$Api.logError(string(e) + " (" + reg1 + ")");
  return null;
}

static function <none>(_: other) {
  if (reg0.0.length <= 0) {
  }
  if (reg0.0.array[0]) {
    mpman.$Api.log("Disconnected host");
    if (reg0.2.services == null) {
    } else {
      if (reg0.2.services. == null) {
        reg0.2.services. = reg0.2.services;
      }
    }
    while (reg14.keys().hasNext()) {
      var cid = reg14.keys().next();
      var s = reg0.2.services.get(cid);
      // close@37833
      s.close();
    }
    reg0.2.services = new haxe.ds.IntMap@344();
    reg0.2.hostCid = 0;
    // startDeadhostDelay@38078
    reg0.2.startDeadhostDelay();
  } else {
    if (reg0.1.length <= 0) {
    }
    // closeClient@38082
    reg0.2.closeClient(reg0.1.bytes[0 << 2]);
  }
}

static function <none>(cnx: mpman.net.WSConnection) {
  // onClient@38083
  mpman.net.$RelayP2PService.server.onClient(cnx);
}

static function <none>(_: Function, _: mpman.net.Connection) {
  reg0(reg1);
}

static function <none>(data: mpman.net.Service, pos: haxe.io.Bytes, len: Int, _: Int) {
  // getString@364
  var str = pos.getString(len, reg3, null);
  // ofString@368
  data.onConnect(ofString(str, null));
}

static function <none>(serv: mpman.net.Service) {
  // closure : <none>@38096
  serv.onData = serv.<none>;
}

static function <none>(d: mpman.net.RelayP2PService, p: haxe.io.Bytes, l: Int, _: Int) {
  d.onData(p, l, reg3);
}

static function <none>(_: mpman.net.RelayP2PService) {
  // stop@12741
  reg0.stop();
  reg0.onStop();
}

static function <none>(e: mpman.net.RelayP2PService, _: Dynamic) {
  mpman.$Api.logError(reg1);
  // stop@12741
  e.stop();
  e.onStop();
}

