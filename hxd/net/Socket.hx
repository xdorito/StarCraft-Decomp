// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.net._Socket.$SocketOutput extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.net.$Socket extends hl.Class {
  var openedSocks: hl.types.ArrayObj;
  var ALLOW_BIND: Bool;

  dynamic function __constructor__() {
    if (this.onError == null) {
      // closure : onError@31485
      this.onError = this.onError;
    }
    if (this.onData == null) {
      // closure : onData@31486
      this.onData = this.onData;
    }
    this.out = new hxd.net._Socket.SocketOutput@6374();
  }
}

class hxd.net.Socket {
  var s: hl.uv.Stream;
  var out: hxd.net._Socket.SocketOutput;
  var input: hxd.net._Socket.SocketInput;
  var timeout: other;
  static var openedSocks: hl.types.ArrayObj;
  static var ALLOW_BIND: Bool;

  dynamic function onData() {}

  dynamic function onError(_: <none>) {
    // __add__@21
    // thrown@23
    throw thrown("Socket Error " + msg)
  }

  static function __constructor__(_: hxd.net.Socket) {
    if (this.onError == null) {
      // closure : onError@31485
      this.onError = this.onError;
    }
    if (this.onData == null) {
      // closure : onData@31486
      this.onData = this.onData;
    }
    this.out = new hxd.net._Socket.SocketOutput@6374();
  }

  function set_timeout(_: other): other {
    this.timeout = t;
    return t;
  }

  function connect(port: <none>, onConnect: Int, _: Function) {
    // close@31484
    this.close();
    // push@64
    var tcp = new hl.uv.Tcp@25411(null);
    this.s = tcp;
    // closure capture
    <construct0>().0 = onConnect;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@36665
    // connect@31318
    tcp.connect(new sys.net.Host@3957(host), port, (b: other, _: Bool) -> {
      if (!reg1) {
        // close@31484
        b.1.close();
        b.1.onError("Failed to connect");
        return;
      }
      b.1.out = new hxd.net.HLSocketOutput@31129(b.1);
      b.1.input = new hxd.net.HLSocketInput@31130(b.1);
      b.0();
    });
  }

  function bind(port: <none>, onConnect: Int, listenCount: Function, _: other) {
    listenCount = if (listenCount == null) {
      5;
    } else {
      listenCount;
    };
    // close@31484
    this.close();
    // push@64
    var tcp = new hl.uv.Tcp@25411(null);
    this.s = tcp;
    try {
      // bind@31319
      tcp.bind(new sys.net.Host@3957(host), port);
      // closure capture
      <construct0>().0 = onConnect;
      // closure capture
      <construct0>().1 = tcp;
      // closure : <none>@36675
      // listen@31312
      tcp.listen(10, (_: other) -> {
        // accept@31320
        var sock = reg0.1.accept();
        var s = new hxd.net.Socket@6370();
        s.s = sock;
        s.out = new hxd.net.HLSocketOutput@31129(s);
        s.input = new hxd.net.HLSocketInput@31130(s);
        // push@64
        reg0.0(s);
      });
    }
    // caught@2493
    var e = caught([missing expr]).__exceptionMessage();
    // close@31484
    this.close();
    // thrown@23
    throw thrown(e)
  }

  function close() {
    // remove@74
    if (this.s != null) {
      try {
        // close@27224
        this.s.close(null);
      }
      this.out = new hxd.net._Socket.SocketOutput@6374();
      this.s = null;
    }
  }
}

class hxd.net._Socket.SocketOutput extends haxe.io.Output {

  static function __constructor__(_: hxd.net._Socket.SocketOutput) {}

  function wait() {}

  function writeByte(_: Int) {}

  function writeBytes(pos: haxe.io.Bytes, len: Int, _: Int): Int {
    return len;
  }
}

class hxd.net._Socket.SocketInput extends haxe.io.Input {

  function get_available(): Int {
    return 0;
  }
}

class hxd.net.$HLSocketOutput extends hl.Class {

  dynamic function __constructor__(_: hxd.net.Socket) {
    // __constructor__@31491
    __constructor__(this);
    this.s = s;
    // closure : writeResult@36666
    this.onWriteResult = this.writeResult;
  }
}

class hxd.net.$HLSocketInput extends hl.Class {

  dynamic function __constructor__(_: hxd.net.Socket) {
    this.s = sock;
    // closure : onData@36670
    // readStartRaw@31311
    this.s.s.readStartRaw(this.onData);
  }
}

class hxd.net.HLSocketOutput extends hxd.net._Socket.SocketOutput {
  var tmpBuf: haxe.io.Bytes;
  var s: hxd.net.Socket;
  var onWriteResult: Function;

  static function __constructor__(s: hxd.net.HLSocketOutput, _: hxd.net.Socket) {
    // __constructor__@31491
    __constructor__(this);
    this.s = s;
    // closure : writeResult@36666
    this.onWriteResult = this.writeResult;
  }

  function writeResult(_: Bool) {
    if (!b) {
      // close@31484
      this.s.close();
      this.s.onError("Failed to write data");
    }
  }

  function writeByte(_: Int) {
    if (this.tmpBuf == null) {
      // alloc@350
      this.tmpBuf = alloc(1);
    }
    // set@352
    this.tmpBuf.set(0, c);
    // write@31310
    write(this.s.s, this.tmpBuf, this.onWriteResult, null, null);
  }

  function writeBytes(pos: haxe.io.Bytes, len: Int, _: Int): Int {
    // write@31310
    write(this.s.s, buf, this.onWriteResult, pos, len);
    return reg10;
  }
}

class hxd.net.HLSocketInput extends hxd.net._Socket.SocketInput {
  var s: hxd.net.Socket;
  var data: hl.Bytes;
  var pos: Int;
  var len: Int;
  var size: Int;

  static function __constructor__(sock: hxd.net.HLSocketInput, _: hxd.net.Socket) {
    this.s = sock;
    // closure : onData@36670
    // readStartRaw@31311
    this.s.s.readStartRaw(this.onData);
  }

  function onData(recv: hl.Bytes, _: Int) {
    if (0 > recv) {
      // close@31484
      this.s.close();
      this.s.onError("Connection closed");
      return;
    }
    var req = this.pos + this.len + recv;
    if (req > this.size) {
      if (this.size >> 1 <= this.pos) {
        // bytes_blit@28
        bytes_blit(this.data, 0, this.data, this.pos, this.len);
        this.pos = 0;
        req = req - this.pos;
      }
    }
    if (req > this.size) {
      var nsize = if (this.size == 0) {
        1024;
      } else {
        this.size;
      };
      while (req > nsize) {
        nsize = nsize * 3 >> 1;
      }
      // alloc_bytes@25
      var ndata = alloc_bytes(nsize);
      // bytes_blit@28
      bytes_blit(ndata, 0, this.data, this.pos, this.len);
      this.data = ndata;
      this.size = nsize;
      this.pos = 0;
    }
    // bytes_blit@28
    bytes_blit(this.data, this.pos + this.len, recvData, 0, recv);
    this.len = this.len + recv;
    this.s.onData();
  }

  function get_available(): Int {
    return this.len;
  }

  function readByte(): Int {
    if (this.len == 0) {
      // thrown@23
      throw thrown(new haxe.io.Eof@10537())
    }
    reg3++;
    this.pos = reg3;
    this.len--;
    this.len = this.len;
    return this.pos;
  }

  function readBytes(pos: haxe.io.Bytes, len: Int, _: Int): Int {
    if (0 <= pos) {
      if (0 <= len) {
      }
    }
    if (pos + len > s.length) {
      // thrown@23
      throw thrown([unknown enum variant])
    }
    var max = if (this.len > len) {
      len;
    } else {
      this.len;
    };
    // bytes_blit@28
    bytes_blit(s.b, pos, this.data, this.pos, max);
    this.pos = this.pos + max;
    this.len = this.len - max;
    return max;
  }
}

static function <none>(b: other, _: Bool) {
  if (!reg1) {
    // close@31484
    b.1.close();
    b.1.onError("Failed to connect");
    return;
  }
  b.1.out = new hxd.net.HLSocketOutput@31129(b.1);
  b.1.input = new hxd.net.HLSocketInput@31130(b.1);
  b.0();
}

static function <none>(_: other) {
  // accept@31320
  var sock = reg0.1.accept();
  var s = new hxd.net.Socket@6370();
  s.s = sock;
  s.out = new hxd.net.HLSocketOutput@31129(s);
  s.input = new hxd.net.HLSocketInput@31130(s);
  // push@64
  reg0.0(s);
}

