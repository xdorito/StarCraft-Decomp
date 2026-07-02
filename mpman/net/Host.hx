// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.net.Host extends hxbit.NetworkHost {
  var service: mpman.net.Service;
  var serviceConnected: Bool;

  dynamic function isPlayingOnline(): Bool {
    return false;
  }

  static function makeClientService(sid: <none>, skipLogin: other): mpman.net.Service {
    skipLogin = if (skipLogin == null) {
      false;
    } else {
      skipLogin;
    };
    // getPlatform@14801
    switch (getPlatform(sid).constructorIndex) {
      case 1:
        // connectTo@16444
        return connectTo(sid);
        // connectTo@38036
        return connectTo(sid);
        var host = getPlatform(sid).0;
        var port = getPlatform(sid).1;
        var ssl = getPlatform(sid).2;
        var pw = getPlatform(sid).3;
        if (skipLogin) {
        }
        // connectTo@38008
        return connectTo(host, port, ssl, null, pw);
        host = getPlatform(sid).0;
        port = getPlatform(sid).1;
        ssl = getPlatform(sid).2;
        pw = getPlatform(sid).3;
        if (skipLogin) {
        }
        // connectTo@38008
        return connectTo(host, port, ssl, null, pw);
        var ids = getPlatform(sid).0;
        return new mpman.net.ServiceSelector@32873([missing expr]);
        var name = getPlatform(sid).0;
        // connectTo@38025
        return connectTo(name);
    }
    return null;
  }

  static function __constructor__(_: mpman.net.Host) {
    if (this.isPlayingOnline == null) {
      // closure : isPlayingOnline@13058
      this.isPlayingOnline = this.isPlayingOnline;
    }
    // __constructor__@5331
    __constructor__(this);
    this.isAuth = false;
    this.self = new mpman.net.Client@10684(this, new mpman.net.Service@2195(getUser()));
  }

  static function makeService(platform: other, localServerID: <none>, onReady: Function): mpman.net.Service {
    if (localServerID != null) {
      // getPlatform@14801
      if (getPlatform(localServerID).constructorIndex == 10) {
        var host = getPlatform(localServerID).0;
        var port = getPlatform(localServerID).1;
        var ssl = getPlatform(localServerID).2;
        var pw = getPlatform(localServerID).3;
        // fromPlatform@16247
        var uid = fromPlatform(RelayP2P(host, port, ssl, pw));
        // make@12750
        var user = make(uid, uid);
        // connectTo@37996
        var service = connectTo(host, port, ssl, user, pw);
        service.user = user;
        service.onConnect(service);
        return service;
      }
    }
    switch (platform.constructorIndex) {
      case 1:
        return getGameServer();
        return getGameServer();
        // alloc_array@333
        // <none>@334
        var ip = <none>(alloc_array([missing expr], 0));
        if (localServerID == null) {
          if (ip.length <= 0) {
            // __expand@84
            ip.__expand(0);
          }
          ip.array[0] = "0.0.0.0";
          // random@386
          port = 64000 + random(1000);
          ssl = false;
          if (ip.length <= 0) {
          }
          // startP2PServer@38006
          service = startP2PServer(ip.array[0], port);
        } else {
          // getPlatform@14801
          switch (getPlatform(localServerID).constructorIndex) {
            default:
              if (ip.length <= 0) {
                // __expand@84
                ip.__expand(0);
              }
              ip.array[0] = "0.0.0.0";
              // random@386
              port = 64000 + random(1000);
              ssl = false;
              if (ip.length <= 0) {
              }
              // startP2PServer@38006
              service = startP2PServer(ip.array[0], port);
              localServerID = null;
            case 9:
              var whost = getPlatform(localServerID).0;
              var wport = getPlatform(localServerID).1;
              var wssl = getPlatform(localServerID).2;
              if (ip.length <= 0) {
                // __expand@84
                ip.__expand(0);
              }
              ip.array[0] = whost;
              port = wport;
              if (ip.length <= 0) {
              }
              // startP2PServer@38006
              service = startP2PServer(ip.array[0], port);
            case 10:
              whost = getPlatform(localServerID).0;
              wport = getPlatform(localServerID).1;
              wssl = getPlatform(localServerID).2;
              pw = getPlatform(localServerID).3;
              if (ip.length <= 0) {
                // __expand@84
                ip.__expand(0);
              }
              ip.array[0] = whost;
              port = wport;
              // fromPlatform@16247
              uid = fromPlatform(RelayP2P(whost, port, wssl, pw));
              // make@12750
              user = make(uid, uid);
              if (ip.length <= 0) {
              }
              // connectTo@37996
              service = connectTo(ip.array[0], port, wssl, user, pw);
              service.user = user;
          }
        }
        // closure capture
        <construct0>().0 = ip;
        // closure capture
        <construct0>().1 = port;
        // closure capture
        <construct0>().2 = wssl;
        // closure capture
        <construct0>().3 = service;
        // closure : <none>@38010
        var done = (_: other) -> {
          if (reg0.3.user == null) {
            if (reg0.0.length <= 0) {
            }
            // fromPlatform@16247
            // __add__@21
            // itos@24
            // __alloc__@16
            // __add__@21
            // make@12750
            reg0.3.user = make(fromPlatform(WServer(reg0.0.array[0], reg0.1, reg0.2, null)), getUser().name + ":" + reg0.1);
          }
          reg0.3.onConnect(reg0.3);
        };
        if (localServerID != null) {
          // delay@2867
        } else {
          // closure capture
          <construct0>().0 = ip;
          // closure capture
          <construct0>().1 = service;
          // closure capture
          <construct0>().2 = done;
          // closure : <none>@38011
          if ((localIP: other, _: <none>) -> {
            if (localIP.1 == null) {
              return;
            }
            // startsWith@15800
            if (!startsWith(reg1, "192.")) {
              // startsWith@15800
            }
            if (startsWith(reg1, "169.254.")) {
              if (localIP.0.length <= 0) {
                // __expand@84
                localIP.0.__expand(0);
              }
              localIP.0.array[0] = reg1;
            } else {
              if (localIP.0.length <= 0) {
                // __expand@84
                localIP.0.__expand(0);
              }
              localIP.0.array[0] = localhost();
            }
            localIP.2();
          } == null) {
          } else {
            // closure : <none>@21642
          }
          // handle@16124
          // closure : <none>@38012
          // handleError@16125
        }
        return service;
        host = platform.0;
        port = platform.1;
        ssl = platform.2;
        service = getGameServer();
        if (ssl != null) {
        }
        // fromPlatform@16247
        uid = fromPlatform(WServer(host, port, false, null));
        // make@12750
        service.user = make(uid, uid);
        return service;
      case 13:
        var pl = platform.0;
        service = new mpman.net.MultiService@32871();
        while (pl.length > 0) {
          if (pl.length <= 0) {
            var p = null;
          }
          p = pl.array[0];
          0++;
          // makeService@13066
          var sub = makeService(p, null, null);
          if (sub == null) {
            continue;
          }
          // add@38013
          service.add(sub);
        }
        // done@38014
        service.done();
        return service;
        host = platform.0;
        port = platform.1;
        ssl = platform.2;
        pw = platform.3;
        if (ssl != null) {
        }
        // fromPlatform@16247
        uid = fromPlatform(RelayP2P(host, port, false, pw));
        // make@12750
        user = make(uid, uid);
        if (ssl != null) {
        }
        // connectTo@37996
        service = connectTo(host, port, false, user, pw);
        return service;
        var id = platform.0;
        return new mpman.net.LocalProcessService@32872(id);
    }
    return null;
  }

  function startOffline() {
    // close@13065
    this.close();
    this.isAuth = true;
  }

  function makeAlive() {
    // makeAlive@5270
    this.makeAlive();
  }

  function startServer(localServerID: Function, _: <none>) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onServerID;
    // <none>@334
    onServerID = <none>(alloc_array([missing expr], 1));
    // close@13065
    this.close();
    this.isAuth = true;
    // get_value@15807
    if (get_value(mpman.$Api.__platform) == null) {
    }
    // makeService@13066
    this.service = makeService(MPMan(null), localServerID, null);
    if (this.service == null) {
      // get_value@15807
      if (get_value(mpman.$Api.__platform) == null) {
      }
      // enumConstructor@16378
      // __add__@21
      // thrown@23
      throw thrown("Don't know how to start a server on platform " + enumConstructor(MPMan(null)))
    }
    // closure capture
    <construct0>().0 = onServerID;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@38043
    this.service.onConnect = (s: other, _: mpman.net.Service) -> {
      if (reg1 == s.1.service) {
        if (s.0.length <= 0) {
        }
        if (s.0.array[0] != null) {
          if (s.0.length <= 0) {
          }
          s.0.array[0](reg1.user);
          if (s.0.length <= 0) {
            // __expand@84
            s.0.__expand(0);
          }
          s.0.array[0] = null;
        }
        if (reg1.user != null) {
        }
        // set_serviceConnected@13064
        return;
      }
      var c = new mpman.net.Client@10684(s.1, reg1);
      // push@64
    };
    this.perPacketBytes = this.service.user();
    if (this.service.user != null) {
      // closure : <none>@38044
      // delay@2867
    }
  }

  function connect(onConnected: <none>, skipLogin: Function, _: other) {
    skipLogin = if (skipLogin == null) {
      false;
    } else {
      skipLogin;
    };
    // close@13065
    this.close();
    this.isAuth = false;
    // makeClientService@13067
    this.service = makeClientService(serverID, skipLogin);
    if (this.service == null) {
      // getPlatform@14801
      // enumConstructor@16378
      // __add__@21
      // thrown@23
      throw thrown("Don't know how to create service for " + enumConstructor(getPlatform(serverID)))
    }
    // make@12750
    this.service.user = make(serverID, "");
    this.perPacketBytes = this.service.user();
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = new mpman.net.Client@10684(this, this.service);
    // <none>@334
    this.clients = <none>(alloc_array([missing expr], 1));
    // closure : <none>@38045
    this.service.onAuthChange = this.<none>;
    // closure capture
    <construct0>().0 = onConnected;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@38046
    this.service.onConnect = (s: other, _: mpman.net.Service) -> {
      if (s.1.isAuth) {
        if (reg1 != s.1.service) {
          var c = new mpman.net.Client@10684(s.1, reg1);
          // push@64
          return;
        }
      }
      if (reg1 != null) {
      }
      // set_serviceConnected@13064
      if (reg1 != null) {
      }
      s.0(false);
    };
    // closure capture
    <construct0>().0 = onConnected;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@38047
    this.service.onStop = (_: other) -> {
      if (reg0.1.clients.length <= 0) {
      }
      if (reg0.1.clients.array[0] != null) {
        reg0.1.clients.array[0].processID();
      }
      // close@13065
      reg0.1.close();
      reg0.0(false);
    };
  }

  function getClient(_: mpman.net.Service): mpman.net.Client {
    while (this.clients.length > 0) {
      if (this.clients.length <= 0) {
        var c = null;
      }
      c = this.clients.array[0];
      0++;
      // check@14
      if (mpman.net.$Client.check(c)) {
        c = c;
      }
      c = null;
      if (c.service == s) {
        return c;
      }
    }
    while (this.pendingClients.length > 0) {
      if (this.pendingClients.length <= 0) {
        c = null;
      }
      c = this.pendingClients.array[0];
      0++;
      // check@14
      if (mpman.net.$Client.check(c)) {
        c = c;
      }
      c = null;
      if (c.service == s) {
        return c;
      }
    }
    c = new mpman.net.Client@10684(this, s);
    // push@64
    return c;
  }

  function dispose() {
    // dispose@5239
    this.dispose();
    // close@13065
    this.close();
  }

  function set_serviceConnected(_: Bool): Bool {
    if (this.serviceConnected == b) {
      return b;
    }
    this.serviceConnected = b;
    return b;
  }

  function close() {
    if (this.service != null) {
      this.service.onStop();
      this.service = null;
    }
    // set_serviceConnected@13064
    // concat@60
    while (this.clients.concat(this.pendingClients).length > 0) {
      if (this.clients.concat(this.pendingClients).length <= 0) {
        var c = null;
      }
      c = this.clients.concat(this.pendingClients).array[0];
      0++;
      c.processID();
    }
  }
}

class mpman.net.$Host extends hl.Class {

  dynamic function makeClientService(skipLogin: other): mpman.net.Service {
    skipLogin = if (skipLogin == null) {
      false;
    } else {
      skipLogin;
    };
    // getPlatform@14801
    switch (getPlatform(sid).constructorIndex) {
      case 1:
        // connectTo@16444
        return connectTo(sid);
        // connectTo@38036
        return connectTo(sid);
        var host = getPlatform(sid).0;
        var port = getPlatform(sid).1;
        var ssl = getPlatform(sid).2;
        var pw = getPlatform(sid).3;
        if (skipLogin) {
        }
        // connectTo@38008
        return connectTo(host, port, ssl, null, pw);
        host = getPlatform(sid).0;
        port = getPlatform(sid).1;
        ssl = getPlatform(sid).2;
        pw = getPlatform(sid).3;
        if (skipLogin) {
        }
        // connectTo@38008
        return connectTo(host, port, ssl, null, pw);
        var ids = getPlatform(sid).0;
        return new mpman.net.ServiceSelector@32873([missing expr]);
        var name = getPlatform(sid).0;
        // connectTo@38025
        return connectTo(name);
    }
    return null;
  }

  dynamic function __constructor__() {
    if (this.isPlayingOnline == null) {
      // closure : isPlayingOnline@13058
      this.isPlayingOnline = this.isPlayingOnline;
    }
    // __constructor__@5331
    __constructor__(this);
    this.isAuth = false;
    this.self = new mpman.net.Client@10684(this, new mpman.net.Service@2195(getUser()));
  }

  dynamic function makeService(localServerID: <none>, onReady: Function): mpman.net.Service {
    if (localServerID != null) {
      // getPlatform@14801
      if (getPlatform(localServerID).constructorIndex == 10) {
        var host = getPlatform(localServerID).0;
        var port = getPlatform(localServerID).1;
        var ssl = getPlatform(localServerID).2;
        var pw = getPlatform(localServerID).3;
        // fromPlatform@16247
        var uid = fromPlatform(RelayP2P(host, port, ssl, pw));
        // make@12750
        var user = make(uid, uid);
        // connectTo@37996
        var service = connectTo(host, port, ssl, user, pw);
        service.user = user;
        service.onConnect(service);
        return service;
      }
    }
    switch (platform.constructorIndex) {
      case 1:
        return getGameServer();
        return getGameServer();
        // alloc_array@333
        // <none>@334
        var ip = <none>(alloc_array([missing expr], 0));
        if (localServerID == null) {
          if (ip.length <= 0) {
            // __expand@84
            ip.__expand(0);
          }
          ip.array[0] = "0.0.0.0";
          // random@386
          port = 64000 + random(1000);
          ssl = false;
          if (ip.length <= 0) {
          }
          // startP2PServer@38006
          service = startP2PServer(ip.array[0], port);
        } else {
          // getPlatform@14801
          switch (getPlatform(localServerID).constructorIndex) {
            default:
              if (ip.length <= 0) {
                // __expand@84
                ip.__expand(0);
              }
              ip.array[0] = "0.0.0.0";
              // random@386
              port = 64000 + random(1000);
              ssl = false;
              if (ip.length <= 0) {
              }
              // startP2PServer@38006
              service = startP2PServer(ip.array[0], port);
              localServerID = null;
            case 9:
              var whost = getPlatform(localServerID).0;
              var wport = getPlatform(localServerID).1;
              var wssl = getPlatform(localServerID).2;
              if (ip.length <= 0) {
                // __expand@84
                ip.__expand(0);
              }
              ip.array[0] = whost;
              port = wport;
              if (ip.length <= 0) {
              }
              // startP2PServer@38006
              service = startP2PServer(ip.array[0], port);
            case 10:
              whost = getPlatform(localServerID).0;
              wport = getPlatform(localServerID).1;
              wssl = getPlatform(localServerID).2;
              pw = getPlatform(localServerID).3;
              if (ip.length <= 0) {
                // __expand@84
                ip.__expand(0);
              }
              ip.array[0] = whost;
              port = wport;
              // fromPlatform@16247
              uid = fromPlatform(RelayP2P(whost, port, wssl, pw));
              // make@12750
              user = make(uid, uid);
              if (ip.length <= 0) {
              }
              // connectTo@37996
              service = connectTo(ip.array[0], port, wssl, user, pw);
              service.user = user;
          }
        }
        // closure capture
        <construct0>().0 = ip;
        // closure capture
        <construct0>().1 = port;
        // closure capture
        <construct0>().2 = wssl;
        // closure capture
        <construct0>().3 = service;
        // closure : <none>@38010
        var done = (_: other) -> {
          if (reg0.3.user == null) {
            if (reg0.0.length <= 0) {
            }
            // fromPlatform@16247
            // __add__@21
            // itos@24
            // __alloc__@16
            // __add__@21
            // make@12750
            reg0.3.user = make(fromPlatform(WServer(reg0.0.array[0], reg0.1, reg0.2, null)), getUser().name + ":" + reg0.1);
          }
          reg0.3.onConnect(reg0.3);
        };
        if (localServerID != null) {
          // delay@2867
        } else {
          // closure capture
          <construct0>().0 = ip;
          // closure capture
          <construct0>().1 = service;
          // closure capture
          <construct0>().2 = done;
          // closure : <none>@38011
          if ((localIP: other, _: <none>) -> {
            if (localIP.1 == null) {
              return;
            }
            // startsWith@15800
            if (!startsWith(reg1, "192.")) {
              // startsWith@15800
            }
            if (startsWith(reg1, "169.254.")) {
              if (localIP.0.length <= 0) {
                // __expand@84
                localIP.0.__expand(0);
              }
              localIP.0.array[0] = reg1;
            } else {
              if (localIP.0.length <= 0) {
                // __expand@84
                localIP.0.__expand(0);
              }
              localIP.0.array[0] = localhost();
            }
            localIP.2();
          } == null) {
          } else {
            // closure : <none>@21642
          }
          // handle@16124
          // closure : <none>@38012
          // handleError@16125
        }
        return service;
        host = platform.0;
        port = platform.1;
        ssl = platform.2;
        service = getGameServer();
        if (ssl != null) {
        }
        // fromPlatform@16247
        uid = fromPlatform(WServer(host, port, false, null));
        // make@12750
        service.user = make(uid, uid);
        return service;
      case 13:
        var pl = platform.0;
        service = new mpman.net.MultiService@32871();
        while (pl.length > 0) {
          if (pl.length <= 0) {
            var p = null;
          }
          p = pl.array[0];
          0++;
          // makeService@13066
          var sub = makeService(p, null, null);
          if (sub == null) {
            continue;
          }
          // add@38013
          service.add(sub);
        }
        // done@38014
        service.done();
        return service;
        host = platform.0;
        port = platform.1;
        ssl = platform.2;
        pw = platform.3;
        if (ssl != null) {
        }
        // fromPlatform@16247
        uid = fromPlatform(RelayP2P(host, port, false, pw));
        // make@12750
        user = make(uid, uid);
        if (ssl != null) {
        }
        // connectTo@37996
        service = connectTo(host, port, false, user, pw);
        return service;
        var id = platform.0;
        return new mpman.net.LocalProcessService@32872(id);
    }
    return null;
  }
}

static function <none>(_: other) {
  if (reg0.3.user == null) {
    if (reg0.0.length <= 0) {
    }
    // fromPlatform@16247
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // make@12750
    reg0.3.user = make(fromPlatform(WServer(reg0.0.array[0], reg0.1, reg0.2, null)), getUser().name + ":" + reg0.1);
  }
  reg0.3.onConnect(reg0.3);
}

static function <none>(localIP: other, _: <none>) {
  if (localIP.1 == null) {
    return;
  }
  // startsWith@15800
  if (!startsWith(reg1, "192.")) {
    // startsWith@15800
  }
  if (startsWith(reg1, "169.254.")) {
    if (localIP.0.length <= 0) {
      // __expand@84
      localIP.0.__expand(0);
    }
    localIP.0.array[0] = reg1;
  } else {
    if (localIP.0.length <= 0) {
      // __expand@84
      localIP.0.__expand(0);
    }
    localIP.0.array[0] = localhost();
  }
  localIP.2();
}

static function <none>(_: mpman.net.Service, _: Dynamic) {
  if (_ == null) {
    return;
  }
  _.onConnect(_);
}

static function <none>(s: other, _: mpman.net.Service) {
  if (reg1 == s.1.service) {
    if (s.0.length <= 0) {
    }
    if (s.0.array[0] != null) {
      if (s.0.length <= 0) {
      }
      s.0.array[0](reg1.user);
      if (s.0.length <= 0) {
        // __expand@84
        s.0.__expand(0);
      }
      s.0.array[0] = null;
    }
    if (reg1.user != null) {
    }
    // set_serviceConnected@13064
    return;
  }
  var c = new mpman.net.Client@10684(s.1, reg1);
  // push@64
}

static function <none>(_: mpman.net.Host) {
  if (reg0.service != null) {
    reg0.service.onConnect(reg0.service);
  }
}

static function <none>(b: mpman.net.Host, newUsers: Bool, _: hl.types.ArrayObj) {
  b.isAuth = newUsers;
  // alloc_array@333
  // <none>@334
  b.pendingClients = <none>(alloc_array([missing expr], 0));
  // alloc_array@333
  if (b.clients.length <= 0) {
  }
  alloc_array([missing expr], 1)[0] = b.clients.array[0];
  // <none>@334
  b.clients = <none>(alloc_array([missing expr], 1));
  if (newUsers) {
    while (reg2.length > 0) {
      if (reg2.length <= 0) {
        var u = null;
      }
      u = reg2.array[0];
      0++;
      var c = new mpman.net.Client@10684(b, u);
      c.wasSync = true;
      // push@64
    }
  }
}

static function <none>(s: other, _: mpman.net.Service) {
  if (s.1.isAuth) {
    if (reg1 != s.1.service) {
      var c = new mpman.net.Client@10684(s.1, reg1);
      // push@64
      return;
    }
  }
  if (reg1 != null) {
  }
  // set_serviceConnected@13064
  if (reg1 != null) {
  }
  s.0(false);
}

static function <none>(_: other) {
  if (reg0.1.clients.length <= 0) {
  }
  if (reg0.1.clients.array[0] != null) {
    reg0.1.clients.array[0].processID();
  }
  // close@13065
  reg0.1.close();
  reg0.0(false);
}

