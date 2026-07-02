// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class sys.net.$Socket extends hl.Class {
  var TMP: other;

  dynamic function makeArray(): other {
    if (a == null) {
      return null;
    }
    // alloc_array@333
    var arr = alloc_array([missing expr], a.length);
    while (a.length > 0) {
      var i = 0;
      i++;
      if (a.length <= i) {
      }
      arr[i] = a.array[i].__s;
    }
    return arr;
  }

  dynamic function __constructor__() {
    this.init();
  }

  dynamic function outArray(original: hl.types.ArrayObj): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var out = <none>(alloc_array([missing expr], 0));
    if (a == null) {
      return out;
    }
    var i = 0;
    var p = 0;
    var max = original.length;
    while (max > i) {
      reg10++;
      var sh = a[i];
      if (sh == null) {
        break;
      }
      while (original.array[p].__s != sh) {
        if (original.length <= p) {
        }
        p++;
      }
      reg11++;
      if (original.length <= p) {
      }
      // push@64
    }
    return out;
  }

  dynamic function select(write: hl.types.ArrayObj, others: hl.types.ArrayObj, timeout: other): other {
    // makeArray@14350
    var sread = makeArray(read);
    // makeArray@14350
    var swrite = makeArray(write);
    // makeArray@14350
    var sothers = makeArray(others);
    var tmpSize = 0;
    if (sread != null) {
      // socket_fd_size@19413
      tmpSize = tmpSize + socket_fd_size(sread.length);
    }
    if (swrite != null) {
      // socket_fd_size@19413
      tmpSize = tmpSize + socket_fd_size(swrite.length);
    }
    if (sothers != null) {
      // socket_fd_size@19413
      tmpSize = tmpSize + socket_fd_size(sothers.length);
    }
    // get_value@15807
    var cur = get_value(sys.net.$Socket.TMP);
    if (cur != null) {
    }
    if (tmpSize > cur.length) {
      // alloc@350
      cur = alloc(tmpSize);
      // set_value@14402
    }
    if (timeout == null) {
    }
    // socket_select@19414
    if (!socket_select(sread, swrite, sothers, cur.b, cur.length, timeout)) {
      // thrown@23
      throw thrown("Error while waiting on socket")
    }
    // outArray@14351
    // outArray@14351
    // outArray@14351
    return {others: outArray(sothers, others), read: outArray(sread, read), write: outArray(swrite, write)};
  }
}

class sys.net.Socket {
  var __s: other;
  var input: haxe.io.Input;
  var output: haxe.io.Output;
  var custom: Dynamic;
  static var TMP: other;

  static function makeArray(a: hl.types.ArrayObj): other {
    if (a == null) {
      return null;
    }
    // alloc_array@333
    var arr = alloc_array([missing expr], a.length);
    while (a.length > 0) {
      var i = 0;
      i++;
      if (a.length <= i) {
      }
      arr[i] = a.array[i].__s;
    }
    return arr;
  }

  static function __constructor__(_: sys.net.Socket) {
    this.init();
  }

  static function outArray(a: other, original: hl.types.ArrayObj): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var out = <none>(alloc_array([missing expr], 0));
    if (a == null) {
      return out;
    }
    var i = 0;
    var p = 0;
    var max = original.length;
    while (max > i) {
      reg10++;
      var sh = a[i];
      if (sh == null) {
        break;
      }
      while (original.array[p].__s != sh) {
        if (original.length <= p) {
        }
        p++;
      }
      reg11++;
      if (original.length <= p) {
      }
      // push@64
    }
    return out;
  }

  static function select(read: hl.types.ArrayObj, write: hl.types.ArrayObj, others: hl.types.ArrayObj, timeout: other): other {
    // makeArray@14350
    var sread = makeArray(read);
    // makeArray@14350
    var swrite = makeArray(write);
    // makeArray@14350
    var sothers = makeArray(others);
    var tmpSize = 0;
    if (sread != null) {
      // socket_fd_size@19413
      tmpSize = tmpSize + socket_fd_size(sread.length);
    }
    if (swrite != null) {
      // socket_fd_size@19413
      tmpSize = tmpSize + socket_fd_size(swrite.length);
    }
    if (sothers != null) {
      // socket_fd_size@19413
      tmpSize = tmpSize + socket_fd_size(sothers.length);
    }
    // get_value@15807
    var cur = get_value(sys.net.$Socket.TMP);
    if (cur != null) {
    }
    if (tmpSize > cur.length) {
      // alloc@350
      cur = alloc(tmpSize);
      // set_value@14402
    }
    if (timeout == null) {
    }
    // socket_select@19414
    if (!socket_select(sread, swrite, sothers, cur.b, cur.length, timeout)) {
      // thrown@23
      throw thrown("Error while waiting on socket")
    }
    // outArray@14351
    // outArray@14351
    // outArray@14351
    return {others: outArray(sothers, others), read: outArray(sread, read), write: outArray(swrite, write)};
  }

  function init() {
    if (this.__s == null) {
      // socket_new@19416
      this.__s = socket_new(false);
    }
    this.input = new sys.net._Socket.SocketInput@12040(this);
    this.output = new sys.net._Socket.SocketOutput@12041(this);
  }

  function close() {
    if (this.__s != null) {
      // socket_close@19417
      socket_close(this.__s);
      this.__s = null;
    }
  }

  function write(_: <none>) {
    // writeString@476
    this.output.writeString(content, null);
  }

  function connect(port: sys.net.Host, _: Int) {
    // socket_connect@19418
    if (!socket_connect(this.__s, host.ip, port)) {
      // thrown@23
      throw thrown(new SysError@10314("Failed to connect on "))
    }
  }

  function listen(_: Int) {
    // socket_listen@19419
    if (!socket_listen(this.__s, connections)) {
      // thrown@23
      throw thrown(new SysError@10314("listen() failure"))
    }
  }

  function shutdown(write: Bool, _: Bool) {
    // socket_shutdown@19423
    if (!socket_shutdown(this.__s, read, write)) {
      // thrown@23
      throw thrown(new SysError@10314("shutdown() failure"))
    }
  }

  function bind(port: sys.net.Host, _: Int) {
    // socket_bind@19420
    if (!socket_bind(this.__s, host.ip, port)) {
      // thrown@23
      throw thrown(new SysError@10314("Cannot bind socket on "))
    }
  }

  function accept(): sys.net.Socket {
    // socket_accept@19421
    var c = socket_accept(this.__s);
    if (c == null) {
      return null;
    }
    return null;
  }

  function setTimeout(_: Float) {
    // socket_set_timeout@19422
    if (!socket_set_timeout(this.__s, timeout)) {
      // thrown@23
      throw thrown(new SysError@10314("setTimeout() failure"))
    }
  }

  function setBlocking(_: Bool) {
    // socket_set_blocking@19424
    if (!socket_set_blocking(this.__s, b)) {
      // thrown@23
      throw thrown(new SysError@10314("setBlocking() failure"))
    }
  }

  function setFastSend(_: Bool) {
    // socket_set_fast_send@19425
    if (!socket_set_fast_send(this.__s, b)) {
      // thrown@23
      throw thrown(new SysError@10314("setFastSend() failure"))
    }
  }
}

class sys.net._Socket.$SocketInput extends hl.Class {

  dynamic function __constructor__(_: sys.net.Socket) {
    this.sock = s;
  }
}

class sys.net._Socket.$SocketOutput extends hl.Class {

  dynamic function __constructor__(_: sys.net.Socket) {
    this.sock = s;
  }
}

class sys.net._Socket.SocketInput extends haxe.io.Input {
  var sock: sys.net.Socket;

  static function __constructor__(s: sys.net._Socket.SocketInput, _: sys.net.Socket) {
    this.sock = s;
  }

  function readByte(): Int {
    // socket_recv_char@42147
    var c = socket_recv_char(this.sock.__s);
    if (0 > c) {
      if (c == -1) {
        // thrown@23
        throw thrown([unknown enum variant])
      }
      // thrown@23
      throw thrown(new haxe.io.Eof@10537())
    }
    return c;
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
    // socket_recv@42146
    var r = socket_recv(this.sock.__s, new haxe.io.BytesDataImpl@54(buf.b, buf.length).bytes, pos, len);
    if (r <= 0) {
      if (r == -1) {
        // thrown@23
        throw thrown([unknown enum variant])
      }
      // thrown@23
      throw thrown(new haxe.io.Eof@10537())
    }
    return r;
  }

  function close() {
    this.sock.input();
  }
}

class sys.net._Socket.SocketOutput extends haxe.io.Output {
  var sock: sys.net.Socket;

  static function __constructor__(s: sys.net._Socket.SocketOutput, _: sys.net.Socket) {
    this.sock = s;
  }

  function writeByte(_: Int) {
    // socket_send_char@42144
    var k = socket_send_char(this.sock.__s, c);
    if (0 > k) {
      if (k == -1) {
        // thrown@23
        throw thrown([unknown enum variant])
      }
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
    // socket_send@42145
    var n = socket_send(this.sock.__s, new haxe.io.BytesDataImpl@54(buf.b, buf.length).bytes, pos, len);
    if (0 > n) {
      if (n == -1) {
        // thrown@23
        throw thrown([unknown enum variant])
      }
      // thrown@23
      throw thrown(new haxe.io.Eof@10537())
    }
    return n;
  }

  function close() {
    this.sock.input();
  }
}

