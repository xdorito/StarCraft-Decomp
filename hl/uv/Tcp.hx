// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hl.uv.$Tcp extends hl.Class {

  dynamic function __constructor__(_: other) {
    if (loop == null) {
      loop = getCurrent();
    }
    // tcp_init_wrap@31313
    // __constructor__@31309
    __constructor__(this, tcp_init_wrap(loop));
  }
}

class hl.uv.Tcp extends hl.uv.Stream {

  static function __constructor__(loop: hl.uv.Tcp, _: other) {
    if (loop == null) {
      loop = getCurrent();
    }
    // tcp_init_wrap@31313
    // __constructor__@31309
    __constructor__(this, tcp_init_wrap(loop));
  }

  function connect(port: sys.net.Host, onConnected: Int, _: Function) {
    // tcp_connect_wrap@31314
    var h = tcp_connect_wrap(this.handle, host.ip, port, onConnected);
    if (h == null) {
      // string@388
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown(Custom("Failed to connect to " + string(host) + ":" + port))
    }
  }

  function bind(port: sys.net.Host, _: Int) {
    // tcp_bind_wrap@31315
    if (!tcp_bind_wrap(this.handle, host.ip, port)) {
      // string@388
      // __add__@21
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // thrown@23
      throw thrown(Custom("Failed to bind socket to " + string(host) + ":" + port))
    }
  }

  function accept(): hl.uv.Stream {
    var client = if (this.handle == null) {
      null;
    } else {
      // tcp_accept_wrap@31316
      tcp_accept_wrap(this.handle);
    };
    if (client == null) {
      // thrown@23
      throw thrown(new haxe.io.Eof@10537())
    }
    return new hl.uv.Stream@6373(client);
  }
}

