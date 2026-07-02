// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class sys.ssl.$Socket extends hl.Class {
  var DEFAULT_VERIFY_CERT: other;
  var DEFAULT_CA: sys.ssl.Certificate;

  dynamic function __constructor__() {
    this.isBlocking = true;
    // __constructor__@14353
    __constructor__(this);
  }

  dynamic function getDefaultCA(): sys.ssl.Certificate {
    if (!sys.ssl.$Socket.DEFAULT_VERIFY_CERT) {
      return null;
    }
    if (sys.ssl.$Socket.DEFAULT_CA == null) {
      try {
        sys.ssl.$Socket.DEFAULT_CA = loadDefaults();
      }
    }
    return sys.ssl.$Socket.DEFAULT_CA;
  }
}

class sys.ssl.Socket extends sys.net.Socket {
  var conf: other;
  var ssl: other;
  var verifyCert: other;
  var caCert: sys.ssl.Certificate;
  var hostname: <none>;
  var ownCert: sys.ssl.Certificate;
  var ownKey: sys.ssl.Key;
  var altSNIContexts: hl.types.ArrayObj;
  var sniCallback: Function;
  var handshakeDone: Bool;
  var isBlocking: Bool;
  static var DEFAULT_VERIFY_CERT: other;
  static var DEFAULT_CA: sys.ssl.Certificate;

  static function __constructor__(_: sys.ssl.Socket) {
    this.isBlocking = true;
    // __constructor__@14353
    __constructor__(this);
  }

  static function getDefaultCA(): sys.ssl.Certificate {
    if (!sys.ssl.$Socket.DEFAULT_VERIFY_CERT) {
      return null;
    }
    if (sys.ssl.$Socket.DEFAULT_CA == null) {
      try {
        sys.ssl.$Socket.DEFAULT_CA = loadDefaults();
      }
    }
    return sys.ssl.$Socket.DEFAULT_CA;
  }

  function init() {
    // socket_new@19416
    this.__s = socket_new(false);
    this.input = new sys.ssl._Socket.SocketInput@38086(this);
    this.output = new sys.ssl._Socket.SocketOutput@38091(this);
    this.verifyCert = sys.ssl.$Socket.DEFAULT_VERIFY_CERT;
    this.caCert = getDefaultCA();
  }

  function connect(port: sys.net.Host, _: Int) {
    // buildConfig@16860
    this.conf = this.buildConfig(false);
    // _hx_new@42152
    this.ssl = _hx_new(this.conf);
    // ssl_set_socket@42160
    ssl_set_socket(this.ssl, this.__s);
    this.handshakeDone = false;
    if (this.hostname == null) {
      this.hostname = host.host;
    }
    if (this.hostname != null) {
      // toUtf8@11
      // ssl_set_hostname@42161
      ssl_set_hostname(this.ssl, this.hostname.toUtf8());
    }
    // socket_connect@19418
    if (!socket_connect(this.__s, host.ip, port)) {
      // thrown@23
      throw thrown(new SysError@10314("Failed to connect on "))
    }
    if (this.isBlocking) {
      // handshake@16853
      this.handshake();
    }
  }

  function handshake() {
    if (!this.handshakeDone) {
      // ssl_handshake@42155
      var r = ssl_handshake(this.ssl);
      if (r == 0) {
        this.handshakeDone = true;
      } else {
        if (r == -1) {
          // thrown@23
          throw thrown([unknown enum variant])
        }
        if (r == -2) {
          // thrown@23
          throw thrown(new haxe.io.Eof@10537())
        }
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown(Custom("Handshake Error #" + r))
      }
    }
  }

  function setBlocking(_: Bool) {
    // setBlocking@14332
    this.setBlocking(b);
    this.isBlocking = b;
  }

  function setHostname(_: <none>) {
    this.hostname = name;
  }

  function setCertificate(key: sys.ssl.Certificate, _: sys.ssl.Key) {
    this.ownCert = cert;
    this.ownKey = key;
  }

  function close() {
    if (this.ssl != null) {
      // ssl_close@42154
      ssl_close(this.ssl);
    }
    if (this.conf != null) {
      // conf_close@42166
      conf_close(this.conf);
    }
    if (this.altSNIContexts != null) {
      this.sniCallback = null;
    }
    // socket_close@19417
    socket_close(this.__s);
    var input = this.input;
    var output = this.output;
    output.__s = null;
    input.__s = null;
    // close@42174
    input.close();
    // close@42178
    output.close();
  }

  function bind(port: sys.net.Host, _: Int) {
    // buildConfig@16860
    this.conf = this.buildConfig(true);
    // socket_bind@19420
  }

  function accept(): sys.net.Socket {
    // socket_accept@19421
    var c = socket_accept(this.__s);
    if (c == null) {
      // thrown@23
      throw thrown("Blocking")
    }
    // _hx_new@42152
    var cssl = _hx_new(this.conf);
    // ssl_set_socket@42160
    ssl_set_socket(cssl, c);
    // createEmptyInstance@16346
    var s = createEmptyInstance(sys.ssl.$Socket);
    s.__s = c;
    s.ssl = cssl;
    s.input = new sys.ssl._Socket.SocketInput@38086(s);
    s.output = new sys.ssl._Socket.SocketOutput@38091(s);
    s.handshakeDone = false;
    return s;
  }

  function buildConfig(_: Bool): other {
    // _hx_new@42162
    var conf = _hx_new(server);
    if (this.ownCert != null) {
      if (this.ownKey != null) {
        // conf_set_cert@42164
        conf_set_cert(conf, this.ownCert.__x, this.ownKey.__k);
      }
    }
    if (this.altSNIContexts != null) {
      // closure : <none>@42179
      this.sniCallback = this.<none>;
      // conf_set_servername_callback@42168
      conf_set_servername_callback(conf, this.sniCallback);
    }
    if (this.caCert != null) {
      if (this.caCert == null) {
      }
      // conf_set_ca@42165
      conf_set_ca(conf, this.caCert.__x);
    }
    if (this.verifyCert) {
    } else {
      if (this.verifyCert == null) {
      }
    }
    // conf_set_verify@42167
    conf_set_verify(conf, 0);
    return conf;
  }
}

class sys.ssl._Socket.$SocketInput extends hl.Class {

  dynamic function __constructor__(_: sys.ssl.Socket) {
    this.__s = s;
  }
}

class sys.ssl._Socket.$SocketOutput extends hl.Class {

  dynamic function __constructor__(_: sys.ssl.Socket) {
    this.__s = s;
  }
}

class sys.ssl._Socket.SocketInput extends haxe.io.Input {
  var __s: sys.ssl.Socket;

  static function __constructor__(s: sys.ssl._Socket.SocketInput, _: sys.ssl.Socket) {
    this.__s = s;
  }

  function readByte(): Int {
    // handshake@16853
    this.__s.handshake();
    // ssl_recv_char@42156
    var r = ssl_recv_char(this.__s.ssl);
    if (r == -1) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    if (0 > r) {
      // thrown@23
      throw thrown(new haxe.io.Eof@10537())
    }
    return r;
  }

  function readBytes(pos: haxe.io.Bytes, len: Int, _: Int): Int {
    if (0 <= pos) {
      if (0 <= len) {
      }
    }
    if (pos + len > buf.length) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    // handshake@16853
    this.__s.handshake();
    // ssl_recv@42158
    var r = ssl_recv(this.__s.ssl, buf.b, pos, len);
    if (r == -1) {
      if (this.__s.isBlocking) {
        return 0;
      }
      // thrown@23
      throw thrown([unknown enum variant])
    }
    if (r <= 0) {
      // thrown@23
      throw thrown(new haxe.io.Eof@10537())
    }
    return r;
  }

  function close() {
    // close@14336
    this.close();
    if (this.__s != null) {
      // close@16857
      this.__s.close();
    }
  }
}

class sys.ssl._Socket.SocketOutput extends haxe.io.Output {
  var __s: sys.ssl.Socket;

  static function __constructor__(s: sys.ssl._Socket.SocketOutput, _: sys.ssl.Socket) {
    this.__s = s;
  }

  function writeByte(_: Int) {
    // handshake@16853
    this.__s.handshake();
    // ssl_send_char@42157
    var r = ssl_send_char(this.__s.ssl, c);
    if (r == -1) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    if (0 > r) {
      // thrown@23
      throw thrown(new haxe.io.Eof@10537())
    }
  }

  function writeBytes(pos: haxe.io.Bytes, len: Int, _: Int): Int {
    if (0 <= pos) {
      if (0 <= len) {
      }
    }
    if (pos + len > buf.length) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    // handshake@16853
    this.__s.handshake();
    // ssl_send@42159
    var r = ssl_send(this.__s.ssl, buf.b, pos, len);
    if (r == -1) {
      if (this.__s.isBlocking) {
        return 0;
      }
      // thrown@23
      throw thrown([unknown enum variant])
    }
    if (0 > r) {
      // thrown@23
      throw thrown(new haxe.io.Eof@10537())
    }
    return r;
  }

  function close() {
    // close@464
    this.close();
    if (this.__s != null) {
      // close@16857
      this.__s.close();
    }
  }
}

static function <none>(servername: sys.ssl.Socket, _: hl.Bytes): sys.ssl.SNICbResult {
  // fromUTF8@19
  servername = fromUTF8(reg1);
  while (servername.altSNIContexts.length > 0) {
    if (servername.altSNIContexts.length <= 0) {
      var c = null;
    }
    c = servername.altSNIContexts.array[0];
    0++;
    if (c.match(servername)) {
      return new sys.ssl.SNICbResult@7189(c.cert, c.key);
    }
  }
  if (servername.ownKey != null) {
    if (servername.ownCert != null) {
      return new sys.ssl.SNICbResult@7189(servername.ownCert, servername.ownKey);
    }
  }
  return null;
}

