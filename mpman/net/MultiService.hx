// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.net.$MultiService extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    this.waiting = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    // <none>@334
    this.subs = <none>(alloc_array([missing expr], 0));
    // __constructor__@12753
    __constructor__(this, null);
  }
}

class mpman.net.$ServiceSelector extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    this.ids = ids;
    // __constructor__@12753
    __constructor__(this, null);
    // tryNextService@38038
    this.tryNextService();
  }
}

class mpman.net.MultiService extends mpman.net.Service {
  var subs: hl.types.ArrayObj;
  var waiting: hl.types.ArrayObj;

  static function __constructor__(_: mpman.net.MultiService) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = null;
    // <none>@334
    this.waiting = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    // <none>@334
    this.subs = <none>(alloc_array([missing expr], 0));
    // __constructor__@12753
    __constructor__(this, null);
  }

  function add(_: mpman.net.Service) {
    // push@64
    // push@64
    // closure capture
    <construct0>().0 = s;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@38058
    s.onConnect = (client: other, _: mpman.net.Service) -> {
      if (reg1 == client.0) {
        // remove@74
        // check@38015
        client.1.check();
        return;
      }
      if (client.1.waiting != null) {
        // thrown@23
        throw thrown("assert")
      }
      client.1.onConnect(reg1);
    };
    s.onData = this.onData;
    // closure : <none>@38059
    s.onStop = this.<none>;
    if (s.user != null) {
      s.onConnect(s);
    }
  }

  function done() {
    // remove@74
    // check@38015
    this.check();
  }

  function check() {
    if (this.waiting.length > 0) {
      return;
    }
    this.waiting = null;
    while (this.subs.length > 0) {
      if (this.subs.length <= 0) {
        var s = null;
      }
      s = this.subs.array[0];
      0++;
      if (s.user == null) {
        this.onConnect(this);
        return;
      }
    }
    // alloc_array@333
    // <none>@334
    while (this.subs.length > 0) {
      if (this.subs.length <= 0) {
        s = null;
      }
      s = this.subs.array[0];
      0++;
      // push@64
    }
    // fromPlatform@16247
    // make@12750
    this.user = make(fromPlatform(MultiID(<none>(alloc_array([missing expr], 0)))), "#multi");
    this.onConnect(this);
  }

  function getPacketHeaderSize(): Int {
    var max = 0;
    while (this.subs.length > 0) {
      if (this.subs.length <= 0) {
        var s = null;
      }
      s = this.subs.array[0];
      0++;
      var k = s.user();
      if (k > max) {
        max = k;
      }
    }
    return max;
  }

  function send(_: haxe.io.Bytes) {
    while (this.subs.length > 0) {
      if (this.subs.length <= 0) {
        var s = null;
      }
      s = this.subs.array[0];
      0++;
      s.onConnect(data);
    }
  }

  function stop() {
    while (this.subs.length > 0) {
      if (this.subs.length <= 0) {
        var s = null;
      }
      s = this.subs.array[0];
      0++;
      s.onStop();
    }
    // alloc_array@333
    // <none>@334
    this.subs = <none>(alloc_array([missing expr], 0));
  }
}

class mpman.net.ServiceSelector extends mpman.net.Service {
  var ids: hl.types.ArrayObj;
  var selected: mpman.net.Service;

  static function __constructor__(ids: mpman.net.ServiceSelector, _: hl.types.ArrayObj) {
    this.ids = ids;
    // __constructor__@12753
    __constructor__(this, null);
    // tryNextService@38038
    this.tryNextService();
  }

  function tryNextService() {
    if (this.ids.length == 0) {
      // closure : <none>@38060
      // delay@2867
      return;
    }
    // shift@66
    // makeClientService@13067
    this.selected = makeClientService(this.ids.shift(), null);
    if (this.selected == null) {
      // tryNextService@38038
      this.tryNextService();
      return;
    }
    // closure : <none>@38061
    this.selected.onConnect = this.<none>;
    // closure : <none>@38062
    this.selected.onStop = this.<none>;
    // closure : <none>@38063
    this.selected.onData = this.<none>;
    // closure : <none>@38064
    this.selected.onAuthChange = this.<none>;
  }

  function getPacketHeaderSize(): Int {
    if (this.selected != null) {
      return this.selected.user();
    }
    return null;
  }

  function send(_: haxe.io.Bytes) {
    if (this.selected != null) {
      this.selected.onConnect(data);
    }
  }

  function stop() {
    // alloc_array@333
    // <none>@334
    this.ids = <none>(alloc_array([missing expr], 0));
    if (this.selected != null) {
      this.selected.onStop();
    }
  }
}

static function <none>(client: other, _: mpman.net.Service) {
  if (reg1 == client.0) {
    // remove@74
    // check@38015
    client.1.check();
    return;
  }
  if (client.1.waiting != null) {
    // thrown@23
    throw thrown("assert")
  }
  client.1.onConnect(reg1);
}

static function <none>(_: mpman.net.MultiService) {
  // stop@38018
  reg0.stop();
  reg0.onStop();
}

static function <none>(_: mpman.net.ServiceSelector) {
  reg0.onConnect(null);
}

static function <none>(serv: mpman.net.ServiceSelector, _: mpman.net.Service) {
  if (reg1 == null) {
    serv.selected.onStop();
    serv.selected = null;
    // tryNextService@38038
    serv.tryNextService();
    return;
  }
  serv.onConnect(serv);
}

static function <none>(_: mpman.net.ServiceSelector) {
  reg0.onStop();
}

static function <none>(data: mpman.net.ServiceSelector, pos: haxe.io.Bytes, len: Int, _: Int) {
  data.onData(pos, len, reg3);
}

static function <none>(b: mpman.net.ServiceSelector, clients: Bool, _: hl.types.ArrayObj) {
  b.onAuthChange(clients, reg2);
}

