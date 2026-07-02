// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.net.$SocketGroup extends hl.Class {
  var ALL: hl.types.ArrayObj;
  var LOCK: other;

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.waitWrite = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.waitConnect = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.activeSockets = <none>(alloc_array([missing expr], 0));
    // alloc@350
    this.tmpBuf = alloc(65536);
    this.timeout = 0;
    // closure capture
    <construct0>().0 = null;
    // closure capture
    <construct0>().1 = null;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@37981
    // add@2842
    this.event = get_current().add((_: other) -> {
      // check@16874
      reg0.2.check(reg0.0, reg0.1);
    }, null);
    this.event.isBlocking = false;
    // mutex_acquire@19305
    mutex_acquire(mpman.net.$SocketGroup.LOCK);
    // push@64
    // mutex_release@19306
    mutex_release(mpman.net.$SocketGroup.LOCK);
  }
}

class mpman.net.$AsyncSocket extends hl.Class {
  var __GROUP: other;

  dynamic function get_SOCKET_WAIT_TIMEOUT(): Float {
    // get_value@15807
    if (get_value(mpman.net.$AsyncSocket.__GROUP) != null) {
    }
    if (null != null) {
      return null;
    }
    return 0;
  }

  dynamic function set_SOCKET_WAIT_TIMEOUT(): Float {
    // get_value@15807
    var g = get_value(mpman.net.$AsyncSocket.__GROUP);
    if (g == null) {
      g = new mpman.net.SocketGroup@3454();
      // set_value@14402
    }
    g.timeout = v;
    return v;
  }

  dynamic function closeAll() {
    // get_value@15807
    if (get_value(mpman.net.$AsyncSocket.__GROUP) != null) {
      // closeAll@16871
      get_value(mpman.net.$AsyncSocket.__GROUP).closeAll();
    }
  }

  dynamic function __constructor__() {
    if (this.onData == null) {
      // closure : onData@16845
      this.onData = this.onData;
    }
    if (this.onError == null) {
      // closure : onError@16846
      this.onError = this.onError;
    }
    if (this.onClose == null) {
      // closure : onClose@16847
      this.onClose = this.onClose;
    }
    // get_value@15807
    this.group = get_value(mpman.net.$AsyncSocket.__GROUP);
    if (this.group == null) {
      this.group = new mpman.net.SocketGroup@3454();
      // set_value@14402
    }
  }

  dynamic function set_GROUP(): mpman.net.SocketGroup {
    // set_value@14402
    return set_value(mpman.net.$AsyncSocket.__GROUP, g);
  }

  dynamic function get_GROUP(): mpman.net.SocketGroup {
    // get_value@15807
    return get_value(mpman.net.$AsyncSocket.__GROUP);
  }
}

class mpman.net.SocketGroup {
  var event: haxe.Event;
  var tmpBuf: haxe.io.Bytes;
  var activeSockets: hl.types.ArrayObj;
  var waitConnect: hl.types.ArrayObj;
  var waitWrite: hl.types.ArrayObj;
  var timeout: Float;
  static var ALL: hl.types.ArrayObj;
  static var LOCK: other;

  static function __constructor__(_: mpman.net.SocketGroup) {
    // alloc_array@333
    // <none>@334
    this.waitWrite = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.waitConnect = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.activeSockets = <none>(alloc_array([missing expr], 0));
    // alloc@350
    this.tmpBuf = alloc(65536);
    this.timeout = 0;
    // closure capture
    <construct0>().0 = null;
    // closure capture
    <construct0>().1 = null;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@37981
    // add@2842
    this.event = get_current().add((_: other) -> {
      // check@16874
      reg0.2.check(reg0.0, reg0.1);
    }, null);
    this.event.isBlocking = false;
    // mutex_acquire@19305
    mutex_acquire(mpman.net.$SocketGroup.LOCK);
    // push@64
    // mutex_release@19306
    mutex_release(mpman.net.$SocketGroup.LOCK);
  }

  function closeAll() {
    // copy@78
    while (this.activeSockets.copy().length > 0) {
      if (this.activeSockets.copy().length <= 0) {
        var s = null;
      }
      s = this.activeSockets.copy().array[0];
      0++;
      s = s.custom;
      // close@16848
      s.close();
      s.onClose();
    }
    // set_value@14402
    // stop@2832
    this.event.stop();
    // mutex_acquire@19305
    mutex_acquire(mpman.net.$SocketGroup.LOCK);
    // remove@74
    // mutex_release@19306
    mutex_release(mpman.net.$SocketGroup.LOCK);
  }

  function remove(_: sys.net.Socket) {
    // remove@74
    // remove@74
    // remove@74
    // sync@16873
    this.sync();
  }

  function sync() {
    if (this.activeSockets.length <= 0) {
      if (this.waitConnect.length <= 0) {
      }
    }
    if (this.waitWrite.length <= 0) {
    }
    this.event.isBlocking = true;
    if (this.event.isBlocking) {
    }
    // delay@2831
    this.event.delay(1000000000, null);
  }

  function check(customTimeout: sys.net.Socket, _: other) {
    // get_value@15807
    if (get_value(mpman.net.$AsyncSocket.__GROUP) != this) {
      // thrown@23
      throw thrown("assert")
    }
    if (!this.event.isBlocking) {
      return;
    }
    var read = this.activeSockets;
    var write = if (this.waitWrite.length == 0) {
      this.waitConnect;
    } else {
      if (this.waitConnect.length == 0) {
        this.waitWrite;
      } else {
        // concat@60
        this.waitConnect.concat(this.waitWrite);
      };
    };
    var connect = this.waitConnect;
    if (singleSocket != null) {
      // alloc_array@333
      // <none>@334
      while (read.length > 0) {
        if (read.length <= 0) {
          var r = null;
        }
        r = read.array[0];
        0++;
        if (r == singleSocket) {
          // push@64
        }
      }
      read = <none>(alloc_array([missing expr], 0));
      // alloc_array@333
      // <none>@334
      while (write.length > 0) {
        if (write.length <= 0) {
          r = null;
        }
        r = write.array[0];
        0++;
        if (r == singleSocket) {
          // push@64
        }
      }
      write = <none>(alloc_array([missing expr], 0));
      // alloc_array@333
      // <none>@334
      while (connect.length > 0) {
        if (connect.length <= 0) {
          r = null;
        }
        r = connect.array[0];
        0++;
        if (r == singleSocket) {
          // push@64
        }
      }
      connect = <none>(alloc_array([missing expr], 0));
    }
    if (customTimeout != null) {
    }
    // select@14352
    var ret = select(read, write, connect, this.timeout);
    while (ret.others.length > 0) {
      if (ret.others.length <= 0) {
        var sock = null;
      }
      sock = ret.others.array[0];
      0++;
      var s = sock.custom;
      // remove@74
      s.onConnectedCallback(false);
    }
    while (ret.write.length > 0) {
      if (ret.write.length <= 0) {
        sock = null;
      }
      sock = ret.write.array[0];
      0++;
      s = sock.custom;
      // remove@74
      if (this.waitConnect.remove(sock)) {
        if (s.ssl != null) {
          // push@64
          try {
            // handshake@16853
            s.ssl.handshake();
            s.waitHandShake = false;
            s.onConnectedCallback(true);
            continue;
          }
          // caught@2493
          // isOfType@387
          if (isOfType(caught(sock.custom).__exceptionMessage(), haxe.io.$Error)) {
            var e = caught(sock.custom).__exceptionMessage();
            if (e == [unknown enum variant]) {
              continue;
            }
          }
          s.onConnectedCallback(false);
        }
        // push@64
        s.onConnectedCallback(true);
      }
      // flushOutput@16850
      if (s.flushOutput()) {
        // remove@74
      }
    }
    while (ret.read.length > 0) {
      if (ret.read.length <= 0) {
        sock = null;
      }
      sock = ret.read.array[0];
      0++;
      s = sock.custom;
      if (s.sock == null) {
        continue;
      }
      if (s.isServer) {
        try {
          var newS = s.sock.<field4>();
          break;
        }
        // caught@2493
        // isOfType@387
        if (isOfType(caught(sock.custom).__exceptionMessage(), haxe.io.$Error)) {
          e = caught(sock.custom).__exceptionMessage();
          if (e != [unknown enum variant]) {
            // close@16848
            s.close();
            s.onClose();
          }
          continue;
        }
        // close@16848
        s.close();
        s.onClose();
        continue;
        if (newS != null) {
          s.onConnectedClient(newS);
        }
        continue;
      }
      if (s.waitHandShake) {
        try {
          try {
            // handshake@16853
            s.ssl.handshake();
            s.waitHandShake = false;
            s.onConnectedCallback(true);
            continue;
          }
          // caught@2493
          // isOfType@387
          if (isOfType(caught(sock.custom).__exceptionMessage(), haxe.io.$Error)) {
            e = caught(sock.custom).__exceptionMessage();
            if (e == [unknown enum variant]) {
              continue;
            }
            // string@388
            // __add__@21
            mpman.$Api.logError("Handshake error " + string(e));
          }
          throw sock.custom
        }
        // caught@2493
        e = caught(sock.custom).__exceptionMessage();
        // isOfType@387
        if (!isOfType(e, haxe.io.$Eof)) {
          // string@388
          // __add__@21
          mpman.$Api.logError("Handshake error " + string(e));
        }
        s.onConnectedCallback(false);
        continue;
      }
      while (true) {
        try {
          var len = s.sock.input.<field1>(this.tmpBuf, 0, this.tmpBuf.length);
        }
        // caught@2493
        e = caught(sock.custom).__exceptionMessage();
        if (e == [unknown enum variant]) {
          len = 0;
        }
        len = -1;
        if (len == 0) {
          break;
        }
        if (0 > len) {
          // close@16848
          s.close();
          s.onClose();
          break;
        }
        s.onData(this.tmpBuf, len);
        if (s.sock == null) {
          break;
        }
      }
    }
  }
}

class mpman.net.AsyncSocket {
  var group: mpman.net.SocketGroup;
  var sock: sys.net.Socket;
  var ssl: sys.ssl.Socket;
  var onConnectedCallback: Function;
  var onConnectedClient: Function;
  var outputBuffer: haxe.io.Bytes;
  var outputPos: Int;
  var outputLen: Int;
  var isServer: Bool;
  var waitHandShake: Bool;
  static var __GROUP: other;

  dynamic function onData(len: haxe.io.Bytes, _: Int) {}

  dynamic function onClose() {
    // thrown@23
    throw thrown("Socket closed")
  }

  dynamic function onError(_: Dynamic) {
    // thrown@23
    throw thrown(e)
  }

  static function get_SOCKET_WAIT_TIMEOUT(): Float {
    // get_value@15807
    if (get_value(mpman.net.$AsyncSocket.__GROUP) != null) {
    }
    if (null != null) {
      return null;
    }
    return 0;
  }

  static function set_SOCKET_WAIT_TIMEOUT(v: Float): Float {
    // get_value@15807
    var g = get_value(mpman.net.$AsyncSocket.__GROUP);
    if (g == null) {
      g = new mpman.net.SocketGroup@3454();
      // set_value@14402
    }
    g.timeout = v;
    return v;
  }

  static function closeAll() {
    // get_value@15807
    if (get_value(mpman.net.$AsyncSocket.__GROUP) != null) {
      // closeAll@16871
      get_value(mpman.net.$AsyncSocket.__GROUP).closeAll();
    }
  }

  static function __constructor__(_: mpman.net.AsyncSocket) {
    if (this.onData == null) {
      // closure : onData@16845
      this.onData = this.onData;
    }
    if (this.onError == null) {
      // closure : onError@16846
      this.onError = this.onError;
    }
    if (this.onClose == null) {
      // closure : onClose@16847
      this.onClose = this.onClose;
    }
    // get_value@15807
    this.group = get_value(mpman.net.$AsyncSocket.__GROUP);
    if (this.group == null) {
      this.group = new mpman.net.SocketGroup@3454();
      // set_value@14402
    }
  }

  static function set_GROUP(g: mpman.net.SocketGroup): mpman.net.SocketGroup {
    // set_value@14402
    return set_value(mpman.net.$AsyncSocket.__GROUP, g);
  }

  static function get_GROUP(): mpman.net.SocketGroup {
    // get_value@15807
    return get_value(mpman.net.$AsyncSocket.__GROUP);
  }

  function checkGroup() {
    // get_value@15807
    if (this.group != get_value(mpman.net.$AsyncSocket.__GROUP)) {
      // thrown@23
      throw thrown("Calling a socket function from another thread")
    }
  }

  function connect(port: sys.net.Host, ssl: Int, onConnected: Bool, _: Function) {
    // checkGroup@16838
    this.checkGroup();
    // close@16848
    this.close();
    if (ssl) {
    }
    this.sock = new sys.net.Socket@2662();
    // initConnect@16840
    this.initConnect();
    // closure capture
    <construct0>().0 = onConnected;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@37978
    this.onConnectedCallback = (b: other, _: Bool) -> {
      if (!reg1) {
        // close@16848
        b.1.close();
      }
      b.1.onConnectedCallback = null;
      b.0(reg1);
    };
    this.sock.output(host, port);
  }

  function initConnect() {
    // check@14
    if (sys.ssl.$Socket.check(this.sock)) {
    }
    this.ssl = null;
    this.sock.custom = this;
    this.sock.<field5>(false);
    if (this.ssl != null) {
    }
    this.waitHandShake = false;
    // push@64
    // sync@16873
    this.group.sync();
  }

  function setFastSend(_: Bool) {
    // setFastSend@14333
    this.sock.setFastSend(b);
  }

  function startServer(port: <none>, ssl: Int, onConnection: other, _: Function) {
    // checkGroup@16838
    this.checkGroup();
    // close@16848
    this.close();
    var ip = host;
    // split@7
    var hostIP = ip.split(":");
    if (hostIP.length == 2) {
      if (hostIP.length <= 0) {
      }
      host = hostIP.array[0];
      if (hostIP.length <= 1) {
      }
      ip = hostIP.array[1];
    }
    if (ssl == null) {
      this.sock = new sys.net.Socket@2662();
    } else {
      var ss = new sys.ssl.Socket@7185();
      // setHostname@16855
      ss.setHostname(host);
      ss.verifyCert = false;
      // fromString@16864
      var cert = fromString(ssl.cert);
      // readPEM@16867
      // setCertificate@16856
      ss.setCertificate(cert, readPEM(ssl.key, false, null));
      this.sock = ss;
    }
    this.sock.custom(new sys.net.Host@3957(ip), port);
    this.sock.custom = this;
    // listen@14327
    this.sock.listen(512);
    // push@64
    // sync@16873
    this.group.sync();
    this.sock.<field5>(false);
    this.isServer = true;
    // closure : <none>@37979
    this.onConnectedClient = onConnection.<none>;
  }

  function writeString(_: <none>) {
    // ofString@368
    // write@16844
    this.write(ofString(s, null), null, null);
  }

  function write(pos: haxe.io.Bytes, length: other, _: other) {
    pos = if (pos == null) {
      0;
    } else {
      pos;
    };
    length = if (length == null) {
      -1;
    } else {
      length;
    };
    if (0 > length) {
      length = bytes.length;
    }
    if (this.sock != null) {
    }
    if (length == 0) {
      return;
    }
    // checkGroup@16838
    this.checkGroup();
    if (this.outputBuffer == null) {
      try {
        var len = this.sock.output.<field1>(bytes, pos, length);
        if (len != 0) {
          while (len != 0) {
            pos = pos + len;
            length = length - len;
            if (length <= 0) {
              return;
            }
            len = this.sock.output.<field1>(bytes, pos, length);
          }
        }
      }
      // caught@2493
      // isOfType@387
      if (isOfType(caught([missing expr]).__exceptionMessage(), haxe.io.$Error)) {
        var e = caught([missing expr]).__exceptionMessage();
        if (e != [unknown enum variant]) {
          this.onError(e);
          return;
        }
      } else {
        // isOfType@387
        if (isOfType(caught([missing expr]).__exceptionMessage(), haxe.io.$Eof)) {
          return;
        }
        throw [missing expr]
      }
    }
    if (this.outputBuffer == null) {
      // push@64
      // sub@355
      this.outputBuffer = bytes.sub(pos, length);
      this.outputPos = 0;
      this.outputLen = length;
      return;
    }
    if (this.outputLen + length <= this.outputBuffer.length) {
      if (this.outputPos + this.outputLen + length > this.outputBuffer.length) {
        // blit@353
        blit(this.outputBuffer, 0, this.outputBuffer, this.outputPos, this.outputLen);
        this.outputPos = 0;
      }
    } else {
      len = this.outputBuffer.length * 3 >> 1;
      if (this.outputLen + length > len) {
        len = this.outputLen + length;
      }
      // alloc@350
      var nbuf = alloc(len);
      // blit@353
      blit(nbuf, 0, this.outputBuffer, this.outputPos, this.outputLen);
      this.outputBuffer = nbuf;
      this.outputPos = 0;
    }
    // blit@353
    blit(this.outputBuffer, this.outputPos + this.outputLen, bytes, pos, length);
    this.outputLen = this.outputLen + length;
  }

  function close() {
    if (this.sock != null) {
      // checkGroup@16838
      this.checkGroup();
      // remove@16872
      this.group.remove(this.sock);
      this.sock.input();
      this.onConnectedClient = null;
      this.onConnectedCallback = null;
      this.outputBuffer = null;
      this.sock = null;
      this.isServer = false;
      this.waitHandShake = false;
    }
  }

  function processSync(_: other) {
    timeout = if (timeout == null) {
      0.1;
    } else {
      timeout;
    };
    if (this.sock == null) {
      // thrown@23
      throw thrown("Socket closed")
    }
    // check@16874
    this.group.check(this.sock, timeout);
  }

  function flushOutput(): Bool {
    if (this.outputBuffer == null) {
      return true;
    }
    try {
      var len = this.sock.output.<field1>(this.outputBuffer, this.outputPos, this.outputLen);
      if (len == 0) {
        return false;
      }
      this.outputPos = this.outputPos + len;
      this.outputLen = this.outputLen - len;
      if (this.outputLen == 0) {
        this.outputBuffer = null;
        return true;
      }
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught([missing expr]).__exceptionMessage(), haxe.io.$Error)) {
      var e = caught([missing expr]).__exceptionMessage();
      if (e == [unknown enum variant]) {
        return false;
      }
      // close@16848
      this.close();
      this.onClose();
    } else {
      // isOfType@387
      if (isOfType(caught([missing expr]).__exceptionMessage(), haxe.io.$Eof)) {
        // close@16848
        this.close();
        this.onClose();
      } else {
        throw [missing expr]
      }
    }
    return false;
  }
}

static function <none>(b: other, _: Bool) {
  if (!reg1) {
    // close@16848
    b.1.close();
  }
  b.1.onConnectedCallback = null;
  b.0(reg1);
}

static function <none>(ok: other, _: Bool) {
  ok.1.onConnectedCallback = null;
  if (!reg1) {
    // close@16848
    ok.1.close();
    return;
  }
  ok.0(ok.1);
}

static function <none>(s: Function, _: sys.net.Socket) {
  var a = new mpman.net.AsyncSocket@7184();
  a.sock = reg1;
  // closure capture
  <construct0>().0 = s;
  // closure capture
  <construct0>().1 = a;
  // closure : <none>@37980
  a.onConnectedCallback = (ok: other, _: Bool) -> {
    ok.1.onConnectedCallback = null;
    if (!reg1) {
      // close@16848
      ok.1.close();
      return;
    }
    ok.0(ok.1);
  };
  // initConnect@16840
  a.initConnect();
}

static function <none>(_: other) {
  // check@16874
  reg0.2.check(reg0.0, reg0.1);
}

