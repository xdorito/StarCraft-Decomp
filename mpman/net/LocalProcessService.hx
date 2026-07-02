// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.net.$LocalProcessPipe extends hl.Class {

  dynamic function __constructor__(_: Bool) {
    // __constructor__@12753
    __constructor__(this, null);
    this.isClient = isClient;
    this.events = get_current();
  }
}

class mpman.net.$LocalProcessService extends hl.Class {
  var LOC: haxe.ds.StringMap;

  dynamic function __constructor__(_: <none>) {
    // alloc_array@333
    // <none>@334
    this.connected = <none>(alloc_array([missing expr], 0));
    this.events = get_current();
    // exists@534
    if (mpman.net.$LocalProcessService.LOC.exists(name)) {
      // __add__@21
      // thrown@23
      throw thrown("Duplicate " + name)
    }
    this.name = name;
    // __constructor__@12753
    __constructor__(this, null);
    // fromPlatform@16247
    // make@12750
    this.user = make(fromPlatform(LocalProcess(name)), name);
    // alloc_array@333
    // <none>@334
    this.connected = <none>(alloc_array([missing expr], 0));
    // set@533
    mpman.net.$LocalProcessService.LOC.set(name, this);
    // promise@2838
    this.events.promise();
  }

  dynamic function connectTo(): mpman.net.Service {
    var s = new mpman.net.LocalProcessPipe@32905(true);
    // closure capture
    <construct0>().0 = name;
    // closure capture
    <construct0>().1 = s;
    // closure : <none>@38053
    // run@2844
    return s;
  }
}

class mpman.net.LocalProcessService extends mpman.net.Service {
  var events: haxe.EventLoop;
  var name: <none>;
  var connected: hl.types.ArrayObj;
  static var LOC: haxe.ds.StringMap;

  static function __constructor__(name: mpman.net.LocalProcessService, _: <none>) {
    // alloc_array@333
    // <none>@334
    this.connected = <none>(alloc_array([missing expr], 0));
    this.events = get_current();
    // exists@534
    if (mpman.net.$LocalProcessService.LOC.exists(name)) {
      // __add__@21
      // thrown@23
      throw thrown("Duplicate " + name)
    }
    this.name = name;
    // __constructor__@12753
    __constructor__(this, null);
    // fromPlatform@16247
    // make@12750
    this.user = make(fromPlatform(LocalProcess(name)), name);
    // alloc_array@333
    // <none>@334
    this.connected = <none>(alloc_array([missing expr], 0));
    // set@533
    mpman.net.$LocalProcessService.LOC.set(name, this);
    // promise@2838
    this.events.promise();
  }

  static function connectTo(name: <none>): mpman.net.Service {
    var s = new mpman.net.LocalProcessPipe@32905(true);
    // closure capture
    <construct0>().0 = name;
    // closure capture
    <construct0>().1 = s;
    // closure : <none>@38053
    // run@2844
    return s;
  }

  function stop() {
    if (this.name == null) {
      return;
    }
    // remove@535
    // deliver@2839
    this.events.deliver();
    this.name = null;
    while (this.connected.length > 0) {
      if (this.connected.length <= 0) {
        var c = null;
      }
      c = this.connected.array[0];
      0++;
      // closure : <none>@38057
      // run@2844
    }
    // alloc_array@333
    // <none>@334
    this.connected = <none>(alloc_array([missing expr], 0));
  }
}

class mpman.net.LocalProcessPipe extends mpman.net.Service {
  var events: haxe.EventLoop;
  var pair: mpman.net.LocalProcessPipe;
  var serv: mpman.net.LocalProcessService;
  var isClient: Bool;

  static function __constructor__(isClient: mpman.net.LocalProcessPipe, _: Bool) {
    // __constructor__@12753
    __constructor__(this, null);
    this.isClient = isClient;
    this.events = get_current();
  }

  function send(_: haxe.io.Bytes) {
    if (this.serv != null) {
    }
    if (data.length == 0) {
      return;
    }
    // sub@355
    data = data.sub(0, data.length);
    // closure capture
    <construct0>().0 = data;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@38050
    // run@2844
  }

  function stop() {
    if (this.serv == null) {
      return;
    }
    var serv = this.serv;
    this.serv = null;
    this.pair.serv = null;
    if (this.isClient) {
      // closure capture
      <construct0>().0 = serv;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@38051
      // run@2844
      // deliver@2839
      this.events.deliver();
    } else {
      // remove@74
      if (serv.connected.remove(this.pair)) {
        // closure : <none>@38052
        // run@2844
      }
    }
  }

  function finish() {
    // deliver@2839
    this.events.deliver();
    this.onStop();
  }
}

static function <none>(_: other) {
  reg0.1.pair.onData(reg0.0, 0, reg0.0.length);
}

static function <none>(_: other) {
  // remove@74
  if (reg0.0.connected.remove(reg0.1)) {
    reg0.1.pair.onStop();
  }
}

static function <none>(_: mpman.net.LocalProcessPipe) {
  // finish@38023
  reg0.pair.finish();
}

static function <none>(_: other) {
  reg0.1.onConnect(null);
}

static function <none>(_: other) {
  reg0.1.onConnect(reg0.1);
}

static function <none>(_: other) {
  // get@532
  if (mpman.net.$LocalProcessService.LOC.get(reg0.0) != reg0.2) {
    // closure : <none>@38055
    // run@2844
    // deliver@2839
    reg0.1.events.deliver();
    return;
  }
  var t = new mpman.net.LocalProcessPipe@32905(false);
  reg0.1.serv = reg0.2;
  t.serv = reg0.2;
  t.pair = reg0.1;
  reg0.1.pair = t;
  // closure : <none>@38056
  // run@2844
  // push@64
  reg0.2.onConnect(t);
}

static function <none>(_: other) {
  // get@532
  var v = mpman.net.$LocalProcessService.LOC.get(reg0.0);
  if (v == null) {
    reg0.1.onConnect(null);
  } else {
    // promise@2838
    reg0.1.events.promise();
    // closure capture
    <construct0>().0 = reg0.0;
    // closure capture
    <construct0>().1 = reg0.1;
    // closure capture
    <construct0>().2 = v;
    // closure : <none>@38054
    // run@2844
  }
}

static function <none>(_: mpman.net.LocalProcessPipe) {
  if (reg0.serv != null) {
    // finish@38023
    reg0.finish();
  }
}

