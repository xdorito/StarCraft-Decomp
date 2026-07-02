// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.$ConnectOffline extends hl.Class {

  dynamic function __constructor__() {
    // __constructor__@14281
    __constructor__(this);
  }

  dynamic function getRealm(): other {
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "*";
    // <none>@334
    alloc_array([missing expr], 1)[0] = {sectors: <none>(alloc_array([missing expr], 1)), sid: "Server", startParams: {quadrantAuth: true}};
    // <none>@334
    return {id: "offline", layout: <none>(alloc_array([missing expr], 1)), load: "green", meta: new dynobj@10325(), zone: "off"};
  }
}

class lib.$ServerInstance extends hl.Class {
  var inst: lib.ServerInstance;

  dynamic function __constructor__() {
    this.done = false;
    lib.$ServerInstance.inst = this;
    this.pname = "Local";
    // closure : run@37091
    // create@2856
  }
}

class lib.ServerInstance {
  var error: Bool;
  var pname: <none>;
  var uid: <none>;
  var wait: Function;
  var server: Server;
  var done: Bool;
  static var inst: lib.ServerInstance;

  static function __constructor__(_: lib.ServerInstance) {
    this.done = false;
    lib.$ServerInstance.inst = this;
    this.pname = "Local";
    // closure : run@37091
    // create@2856
  }

  function run() {
    // setPlatform@16033
    setPlatform(LocalProcess(this.pname));
    // getServerParams@37092
    // closure : <none>@37097
    // startServer@14215
    // loop@2837
    get_current().loop();
    this.done = true;
  }

  function getServerParams(): other {
    var r = getRealm();
    var save = if ($Main.CNX.currentSave != null) {
      $Main.CNX.currentSave;
    } else {
      "latest";
    };
    new dynobj@10325()["realm"] = r.id;
    new dynobj@10325()["zone"] = r.zone;
    new dynobj@10325()["layout"] = r.layout;
    if (r.layout.length <= 0) {
    }
    new dynobj@10325()["sid"] = r.layout.array[0].sid;
    new dynobj@10325()["hashKey"] = "";
    // __add__@21
    // __add__@21
    new dynobj@10325()["database"] = "file://save/" + save + ".db";
    new dynobj@10325()["quadrantAuth"] = true;
    new dynobj@10325()["startParams"] = new dynobj@10325();
    return new dynobj@10325();
  }

  function getServerInfo(): other {
    // getServerParams@37092
    return {params: this.getServerParams(), protocol: LocalProcess(this.pname)};
  }

  function onReady() {}

  function resolveAddress(_: Function) {
    if (this.error) {
      callb(null);
      return;
    }
    if (this.uid != null) {
      // closure capture
      <construct0>().0 = this.uid;
      // closure capture
      <construct0>().1 = callb;
      // closure : <none>@37099
      // delay@2867
      return;
    }
    this.wait = callb;
  }

  function stop() {
    if (lib.$ServerInstance.inst == this) {
      lib.$ServerInstance.inst = null;
    }
    new dynobj@10325()["fileName"] = "src/lib/ConnectOffline.hx";
    new dynobj@10325()["lineNumber"] = 70;
    new dynobj@10325()["className"] = "lib.ServerInstance";
    new dynobj@10325()["methodName"] = "stop";
    trace("Stopping server...");
    this.server.running = false;
    while (!this.done) {
      // sys_sleep@486
      sys_sleep(0.1);
    }
  }
}

class lib.ConnectOffline extends lib.Connect {
  var currentSave: <none>;

  static function __constructor__(_: lib.ConnectOffline) {
    // __constructor__@14281
    __constructor__(this);
  }

  static function getRealm(): other {
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "*";
    // <none>@334
    alloc_array([missing expr], 1)[0] = {sectors: <none>(alloc_array([missing expr], 1)), sid: "Server", startParams: {quadrantAuth: true}};
    // <none>@334
    return {id: "offline", layout: <none>(alloc_array([missing expr], 1)), load: "green", meta: new dynobj@10325(), zone: "off"};
  }

  function isOffline(): Bool {
    return true;
  }

  function resolveServerAddress(sid: <none>, onAddress: <none>, _: Function) {
    if (lib.$ServerInstance.inst == null) {
    }
    // resolveAddress@37095
    lib.$ServerInstance.inst.resolveAddress(onAddress);
  }

  function loadDetails(callb: <none>, _: Function) {
    // closure : <none>@37100
    // delay@2867
  }

  function broadcastData(_: haxe.io.Bytes) {}

  function serverInit(_: other) {}

  function loadUserInfo(who: Function, _: <none>) {
    // closure : <none>@37101
    // delay@2867
  }

  function loadQuadrantsList(_: Function) {
    // closure : <none>@37102
    // delay@2867
  }

  function loadQuadrantsFriends(_: Function) {
    // closure : <none>@37103
    // delay@2867
  }

  function selectSave(_: <none>) {
    if (lib.$ServerInstance.inst != null) {
      // stop@37096
      lib.$ServerInstance.inst.stop();
    }
    this.currentSave = id;
  }
}

static function <none>(_: other) {
  reg0.1(reg0.0.uid);
}

static function <none>(s: lib.ServerInstance, _: Server) {
  s.server = reg1;
  s.uid = reg1.host.service.user.id;
  var w = s.wait;
  s.wait = null;
  if (w != null) {
    // closure capture
    <construct0>().0 = s;
    // closure capture
    <construct0>().1 = w;
    // closure : <none>@37098
    // run@2844
  }
}

static function <none>(_: other) {
  reg0.1(reg0.0);
}

static function <none>(_: Function) {
  reg0(getRealm());
}

static function <none>(_: Function) {
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = {meta: null, realm: "offline", zone: "off"};
  // <none>@334
  reg0(<none>(alloc_array([missing expr], 1)));
}

static function <none>(_: Function) {
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = getRealm();
  // <none>@334
  new dynobj@10325()["realms"] = <none>(alloc_array([missing expr], 1));
  reg0(new dynobj@10325());
}

static function <none>(_: Function) {
  // alloc_array@333
  // <none>@334
  reg0(<none>(alloc_array([missing expr], 0)));
}

