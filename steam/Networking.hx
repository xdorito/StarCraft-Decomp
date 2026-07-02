// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class steam.$Networking extends hl.Class {
  var checkP2PMain_tmpBytes: haxe.io.Bytes;
  var initDone: Bool;
  var api: other;
  var connections: haxe.ds.StringMap;
  var buffer: hl.Bytes;
  var bufferSize: Int;
  var USE_MULTITHREAD: Bool;

  dynamic function threadLoop() {
    try {
      var len = 0;
      var pos = 0;
      while (true) {
        if (steam.$Networking.api != null) {
          while (true) {
            // is_p2p_packet_available@42116
            var result = is_p2p_packet_available(len, 0);
            if (!result) {
              break;
            }
            if (len + pos > steam.$Networking.bufferSize) {
              steam.$Networking.bufferSize = len + pos;
              // alloc_bytes@25
              var newBuf = alloc_bytes(steam.$Networking.bufferSize);
              // bytes_blit@28
              bytes_blit(newBuf, 0, steam.$Networking.buffer, 0, pos);
              steam.$Networking.buffer = newBuf;
            }
            // bytes_offset@344
            // read_p2p_packet@42117
            var uid = read_p2p_packet(bytes_offset(steam.$Networking.buffer, pos), steam.$Networking.bufferSize - pos, len, 0);
            if (uid == null) {
              continue;
            }
            pos = pos + len;
            // mutex_acquire@19305
            mutex_acquire(t.lock);
            if (t.disposed > 0) {
              // bytes_blit@28
              bytes_blit(steam.$Networking.buffer, 0, steam.$Networking.buffer, t.disposed, pos - t.disposed);
              pos = pos - t.disposed;
              t.consumed = t.consumed - t.disposed;
              t.disposed = 0;
            }
            // push@302
            // push@64
            // mutex_release@19306
            mutex_release(t.lock);
          }
        }
        // sys_sleep@486
        sys_sleep(0.03333333333333333);
      }
    }
    // caught@2493
    var e = caught(uid).__exceptionMessage();
    var flags = 0;
    flags = flags || 2;
    // string@388
    // __add__@21
    // __add__@21
    // dialog@19285
    // sys_exit@402
    sys_exit(1);
  }

  dynamic function startP2P() {
    steam.$Networking.api = napi;
    if (steam.$Networking.initDone) {
      return;
    }
    steam.$Networking.initDone = true;
    // closure : <none>@42109
    if ((data: other) -> {
      if (steam.$Networking.api == null) {
        return;
      }
      // fromUID@16088
      var user = fromUID(data.uid);
      if (steam.$Networking.api.onConnectionRequest(user)) {
        // accept_p2p_session@42110
        if (!accept_p2p_session(data.uid)) {
          // thrown@23
          throw thrown("fail to accept p2p session")
        }
        if (!user.p2pcnx) {
          user.p2pcnx = true;
          // toString@19497
          // set@533
          steam.$Networking.connections.set(toString(user.uid), user.uid);
        }
      }
    } == null) {
    } else {
      // closure : <none>@42111
    }
    // registerGlobalEvent@16167
    registerGlobalEvent(1202, (data: other) -> {
      if (steam.$Networking.api == null) {
        return;
      }
      // fromUID@16088
      var user = fromUID(data.uid);
      if (steam.$Networking.api.onConnectionRequest(user)) {
        // accept_p2p_session@42110
        if (!accept_p2p_session(data.uid)) {
          // thrown@23
          throw thrown("fail to accept p2p session")
        }
        if (!user.p2pcnx) {
          user.p2pcnx = true;
          // toString@19497
          // set@533
          steam.$Networking.connections.set(toString(user.uid), user.uid);
        }
      }
    }.<none>);
    // closure : <none>@42112
    if ((data: other) -> {
      if (steam.$Networking.api != null) {
        // fromUID@16088
      }
    } == null) {
    } else {
      // closure : <none>@42113
    }
    // registerGlobalEvent@16167
    registerGlobalEvent(1203, (data: other) -> {
      if (steam.$Networking.api != null) {
        // fromUID@16088
      }
    }.<none>);
    if (steam.$Networking.USE_MULTITHREAD) {
      // alloc_array@333
      // <none>@334
      // alloc_bytes@14396
      // allocI32@53
      var t = {consumed: 0, disposed: 0, length: allocI32(alloc_bytes(0), 0), lock: _hx_new(), users: <none>(alloc_array([missing expr], 0))};
      // closure : <none>@42114
      // add@16267
      // closure : <none>@42115
      // create@2856
    } else {
      // closure : checkP2PMessage@42103
      // add@16267
    }
  }

  dynamic function closeP2P() {
    steam.$Networking.api = null;
    var cnx = steam.$Networking.connections;
    steam.$Networking.connections = new haxe.ds.StringMap@137();
    // iterator@537
    var c = cnx.iterator();
    while (c.hasNext()) {
      c = c.next();
      // fromUID@16088
      // closeSession@38102
      closeSession(fromUID(c));
    }
  }

  dynamic function closeSession() {
    if (!user.p2pcnx) {
      return;
    }
    user.p2pcnx = false;
    // closure : <none>@42119
    // delay@2867
    // toString@19497
    // remove@535
  }

  dynamic function addConnection() {
    if (!user.p2pcnx) {
      user.p2pcnx = true;
      // toString@19497
      // set@533
      steam.$Networking.connections.set(toString(user.uid), user.uid);
    }
  }

  dynamic function getSessionData(): other {
    // get_p2p_session_data@42121
    return get_p2p_session_data(user.uid);
  }

  dynamic function checkP2PMain() {
    if (steam.$Networking.api == null) {
      return;
    }
    while (t.users.length > 0) {
      // mutex_acquire@19305
      mutex_acquire(t.lock);
      // shift@66
      var u = t.users.shift();
      // shift@304
      var len = t.length.shift();
      var buffer = steam.$Networking.buffer;
      // bytes_offset@344
      steam.$Networking.checkP2PMain_tmpBytes.b = bytes_offset(buffer, t.consumed);
      steam.$Networking.checkP2PMain_tmpBytes.length = len;
      t.disposed = 0;
      t.consumed = t.consumed + len;
      // mutex_release@19306
      mutex_release(t.lock);
      // fromUID@16088
    }
    if (t.consumed > 0) {
      if (t.disposed != t.consumed) {
        // mutex_acquire@19305
        mutex_acquire(t.lock);
        t.disposed = t.consumed;
        // mutex_release@19306
        mutex_release(t.lock);
      }
    }
  }

  dynamic function set_USE_MULTITHREAD(): Bool {
    if (steam.$Networking.USE_MULTITHREAD == b) {
      return b;
    }
    if (steam.$Networking.initDone) {
      // thrown@23
      throw thrown("You cannot change Mulithread after init")
    }
    steam.$Networking.USE_MULTITHREAD = b;
    return b;
  }

  dynamic function checkP2PMessage() {
    if (steam.$Networking.api == null) {
      return;
    }
    var len = 0;
    while (true) {
      try {
        // is_p2p_packet_available@42116
        var result = is_p2p_packet_available(len, 0);
      }
      // caught@2493
      var e = caught([missing expr]).__exceptionMessage();
      var flags = 0;
      flags = flags || 2;
      // string@388
      // __add__@21
      // __add__@21
      // dialog@19285
      // sys_exit@402
      sys_exit(1);
      return;
      if (!dialog("Error", "An error occured in network layer, Steam can no longer be reached.
(" + string(e) + ")", flags)) {
        break;
      }
      if (len > steam.$Networking.bufferSize) {
        steam.$Networking.bufferSize = len;
        // alloc_bytes@25
        steam.$Networking.buffer = alloc_bytes(steam.$Networking.bufferSize);
      }
      // read_p2p_packet@42117
      var uid = read_p2p_packet(steam.$Networking.buffer, steam.$Networking.bufferSize, len, 0);
      if (uid == null) {
        continue;
      }
      // fromUID@16088
    }
  }

  dynamic function sendP2P(data: haxe.io.Bytes, type: Int, pos: other, len: other): Bool {
    pos = if (pos == null) {
      0;
    } else {
      pos;
    };
    len = if (len == null) {
      -1;
    } else {
      len;
    };
    if (0 > len) {
      len = data.length;
    }
    // bytes_offset@344
    // send_p2p_packet@42118
    if (!send_p2p_packet(user.uid, bytes_offset(data.b, pos), len, type, 0)) {
      return false;
    }
    if (!user.p2pcnx) {
      user.p2pcnx = true;
      // toString@19497
      // set@533
      steam.$Networking.connections.set(toString(user.uid), user.uid);
    }
    return true;
  }
}

class steam.Networking {
  static var checkP2PMain_tmpBytes: haxe.io.Bytes;
  static var initDone: Bool;
  static var api: other;
  static var connections: haxe.ds.StringMap;
  static var buffer: hl.Bytes;
  static var bufferSize: Int;
  static var USE_MULTITHREAD: Bool;

  static function threadLoop(t: other) {
    try {
      var len = 0;
      var pos = 0;
      while (true) {
        if (steam.$Networking.api != null) {
          while (true) {
            // is_p2p_packet_available@42116
            var result = is_p2p_packet_available(len, 0);
            if (!result) {
              break;
            }
            if (len + pos > steam.$Networking.bufferSize) {
              steam.$Networking.bufferSize = len + pos;
              // alloc_bytes@25
              var newBuf = alloc_bytes(steam.$Networking.bufferSize);
              // bytes_blit@28
              bytes_blit(newBuf, 0, steam.$Networking.buffer, 0, pos);
              steam.$Networking.buffer = newBuf;
            }
            // bytes_offset@344
            // read_p2p_packet@42117
            var uid = read_p2p_packet(bytes_offset(steam.$Networking.buffer, pos), steam.$Networking.bufferSize - pos, len, 0);
            if (uid == null) {
              continue;
            }
            pos = pos + len;
            // mutex_acquire@19305
            mutex_acquire(t.lock);
            if (t.disposed > 0) {
              // bytes_blit@28
              bytes_blit(steam.$Networking.buffer, 0, steam.$Networking.buffer, t.disposed, pos - t.disposed);
              pos = pos - t.disposed;
              t.consumed = t.consumed - t.disposed;
              t.disposed = 0;
            }
            // push@302
            // push@64
            // mutex_release@19306
            mutex_release(t.lock);
          }
        }
        // sys_sleep@486
        sys_sleep(0.03333333333333333);
      }
    }
    // caught@2493
    var e = caught(uid).__exceptionMessage();
    var flags = 0;
    flags = flags || 2;
    // string@388
    // __add__@21
    // __add__@21
    // dialog@19285
    // sys_exit@402
    sys_exit(1);
  }

  static function startP2P(napi: other) {
    steam.$Networking.api = napi;
    if (steam.$Networking.initDone) {
      return;
    }
    steam.$Networking.initDone = true;
    // closure : <none>@42109
    if ((data: other) -> {
      if (steam.$Networking.api == null) {
        return;
      }
      // fromUID@16088
      var user = fromUID(data.uid);
      if (steam.$Networking.api.onConnectionRequest(user)) {
        // accept_p2p_session@42110
        if (!accept_p2p_session(data.uid)) {
          // thrown@23
          throw thrown("fail to accept p2p session")
        }
        if (!user.p2pcnx) {
          user.p2pcnx = true;
          // toString@19497
          // set@533
          steam.$Networking.connections.set(toString(user.uid), user.uid);
        }
      }
    } == null) {
    } else {
      // closure : <none>@42111
    }
    // registerGlobalEvent@16167
    registerGlobalEvent(1202, (data: other) -> {
      if (steam.$Networking.api == null) {
        return;
      }
      // fromUID@16088
      var user = fromUID(data.uid);
      if (steam.$Networking.api.onConnectionRequest(user)) {
        // accept_p2p_session@42110
        if (!accept_p2p_session(data.uid)) {
          // thrown@23
          throw thrown("fail to accept p2p session")
        }
        if (!user.p2pcnx) {
          user.p2pcnx = true;
          // toString@19497
          // set@533
          steam.$Networking.connections.set(toString(user.uid), user.uid);
        }
      }
    }.<none>);
    // closure : <none>@42112
    if ((data: other) -> {
      if (steam.$Networking.api != null) {
        // fromUID@16088
      }
    } == null) {
    } else {
      // closure : <none>@42113
    }
    // registerGlobalEvent@16167
    registerGlobalEvent(1203, (data: other) -> {
      if (steam.$Networking.api != null) {
        // fromUID@16088
      }
    }.<none>);
    if (steam.$Networking.USE_MULTITHREAD) {
      // alloc_array@333
      // <none>@334
      // alloc_bytes@14396
      // allocI32@53
      var t = {consumed: 0, disposed: 0, length: allocI32(alloc_bytes(0), 0), lock: _hx_new(), users: <none>(alloc_array([missing expr], 0))};
      // closure : <none>@42114
      // add@16267
      // closure : <none>@42115
      // create@2856
    } else {
      // closure : checkP2PMessage@42103
      // add@16267
    }
  }

  static function closeP2P() {
    steam.$Networking.api = null;
    var cnx = steam.$Networking.connections;
    steam.$Networking.connections = new haxe.ds.StringMap@137();
    // iterator@537
    var c = cnx.iterator();
    while (c.hasNext()) {
      c = c.next();
      // fromUID@16088
      // closeSession@38102
      closeSession(fromUID(c));
    }
  }

  static function closeSession(user: steam.User) {
    if (!user.p2pcnx) {
      return;
    }
    user.p2pcnx = false;
    // closure : <none>@42119
    // delay@2867
    // toString@19497
    // remove@535
  }

  static function addConnection(user: steam.User) {
    if (!user.p2pcnx) {
      user.p2pcnx = true;
      // toString@19497
      // set@533
      steam.$Networking.connections.set(toString(user.uid), user.uid);
    }
  }

  static function getSessionData(user: steam.User): other {
    // get_p2p_session_data@42121
    return get_p2p_session_data(user.uid);
  }

  static function checkP2PMain(t: other) {
    if (steam.$Networking.api == null) {
      return;
    }
    while (t.users.length > 0) {
      // mutex_acquire@19305
      mutex_acquire(t.lock);
      // shift@66
      var u = t.users.shift();
      // shift@304
      var len = t.length.shift();
      var buffer = steam.$Networking.buffer;
      // bytes_offset@344
      steam.$Networking.checkP2PMain_tmpBytes.b = bytes_offset(buffer, t.consumed);
      steam.$Networking.checkP2PMain_tmpBytes.length = len;
      t.disposed = 0;
      t.consumed = t.consumed + len;
      // mutex_release@19306
      mutex_release(t.lock);
      // fromUID@16088
    }
    if (t.consumed > 0) {
      if (t.disposed != t.consumed) {
        // mutex_acquire@19305
        mutex_acquire(t.lock);
        t.disposed = t.consumed;
        // mutex_release@19306
        mutex_release(t.lock);
      }
    }
  }

  static function set_USE_MULTITHREAD(b: Bool): Bool {
    if (steam.$Networking.USE_MULTITHREAD == b) {
      return b;
    }
    if (steam.$Networking.initDone) {
      // thrown@23
      throw thrown("You cannot change Mulithread after init")
    }
    steam.$Networking.USE_MULTITHREAD = b;
    return b;
  }

  static function checkP2PMessage() {
    if (steam.$Networking.api == null) {
      return;
    }
    var len = 0;
    while (true) {
      try {
        // is_p2p_packet_available@42116
        var result = is_p2p_packet_available(len, 0);
      }
      // caught@2493
      var e = caught([missing expr]).__exceptionMessage();
      var flags = 0;
      flags = flags || 2;
      // string@388
      // __add__@21
      // __add__@21
      // dialog@19285
      // sys_exit@402
      sys_exit(1);
      return;
      if (!dialog("Error", "An error occured in network layer, Steam can no longer be reached.
(" + string(e) + ")", flags)) {
        break;
      }
      if (len > steam.$Networking.bufferSize) {
        steam.$Networking.bufferSize = len;
        // alloc_bytes@25
        steam.$Networking.buffer = alloc_bytes(steam.$Networking.bufferSize);
      }
      // read_p2p_packet@42117
      var uid = read_p2p_packet(steam.$Networking.buffer, steam.$Networking.bufferSize, len, 0);
      if (uid == null) {
        continue;
      }
      // fromUID@16088
    }
  }

  static function sendP2P(user: steam.User, data: haxe.io.Bytes, type: Int, pos: other, len: other): Bool {
    pos = if (pos == null) {
      0;
    } else {
      pos;
    };
    len = if (len == null) {
      -1;
    } else {
      len;
    };
    if (0 > len) {
      len = data.length;
    }
    // bytes_offset@344
    // send_p2p_packet@42118
    if (!send_p2p_packet(user.uid, bytes_offset(data.b, pos), len, type, 0)) {
      return false;
    }
    if (!user.p2pcnx) {
      user.p2pcnx = true;
      // toString@19497
      // set@533
      steam.$Networking.connections.set(toString(user.uid), user.uid);
    }
    return true;
  }
}

static function <none>(data: other) {
  if (steam.$Networking.api == null) {
    return;
  }
  // fromUID@16088
  var user = fromUID(data.uid);
  if (steam.$Networking.api.onConnectionRequest(user)) {
    // accept_p2p_session@42110
    if (!accept_p2p_session(data.uid)) {
      // thrown@23
      throw thrown("fail to accept p2p session")
    }
    if (!user.p2pcnx) {
      user.p2pcnx = true;
      // toString@19497
      // set@533
      steam.$Networking.connections.set(toString(user.uid), user.uid);
    }
  }
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(data: other) {
  if (steam.$Networking.api != null) {
    // fromUID@16088
  }
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(_: other) {
  // checkP2PMain@42105
  checkP2PMain(reg0);
}

static function <none>(_: other) {
  // threadLoop@42104
  threadLoop(reg0);
}

static function <none>(_: steam.User) {
  if (!reg0.p2pcnx) {
    // close_p2p_session@42120
  }
}

