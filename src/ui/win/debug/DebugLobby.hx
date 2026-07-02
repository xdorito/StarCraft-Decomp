// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.debug.$DebugLobby extends hl.Class {
  var ref: domkit.CompDebugLobby;

  dynamic function __constructor__() {
    // __constructor__@10257
    __constructor__(this);
    this.timer = new haxe.Timer@311(1000);
    // closure : updateLobbies@22005
    this.timer.run = this.updateLobbies;
    // updateLobbies@22005
    this.updateLobbies();
    // set_enableClose@10232
    // set_enableModal@10234
  }
}

class ui.win.debug.$DebugLobbyEntry extends hl.Class {
  var ref: domkit.CompDebugLobbyEntry;

  dynamic function __constructor__(l: ui.win.debug.DebugLobby, p: mpman.Lobby, _: h2d.Object) {
    this.win = win;
    this.lobby = l;
    // __constructor__@8666
    __constructor__(this, p);
    this.button = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-lobby-entry", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-lobby-entry", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    if (this.lobby.data.serverID == null) {
    }
    // __add__@21
    // set_text@8414
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Join";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "button"});
    this.button = tmp.obj;
    // closure capture
    <construct0>().0 = win;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@22048
    tmp.obj.onClick = (_: other) -> {
      // onJoin@22007
      reg0.0.onJoin(reg0.1.lobby);
    };
  }
}

class ui.win.debug.DebugLobby extends ui.Window {
  var timer: haxe.Timer;
  var lobbiesFlow: h2d.Flow;
  static var ref: domkit.CompDebugLobby;

  static function __constructor__(_: ui.win.debug.DebugLobby) {
    // __constructor__@10257
    __constructor__(this);
    this.timer = new haxe.Timer@311(1000);
    // closure : updateLobbies@22005
    this.timer.run = this.updateLobbies;
    // updateLobbies@22005
    this.updateLobbies();
    // set_enableClose@10232
    // set_enableModal@10234
  }

  function showWaiting() {
    // removeChildren@8328
    this.lobbiesFlow.removeChildren();
    var emptyTxt = new ui.comp.FmtText@1123(null);
    // set_text@8414
    // addChild@3103
    this.lobbiesFlow.addChild(emptyTxt);
  }

  function updateLobbies() {
    // closure : <none>@22033
    // requestList@22024
    requestList(this.<none>, null, null);
  }

  function init() {
    // init@10236
    this.init();
    this.lobbiesFlow = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("debug-lobby", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("debug-lobby", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "lobbiesFlow"});
    this.lobbiesFlow = tmp.obj;
    // showWaiting@22004
    this.showWaiting();
  }

  function onJoin(_: mpman.Lobby) {
    // showWaiting@22004
    this.showWaiting();
    // stop@2829
    this.timer.stop();
    // closure : <none>@22036
    new dynobj@10325()["onLobbyDataUpdated"] = () -> {
    };
    // closure : <none>@22037
    new dynobj@10325()["onUserDataUpdated"] = (u: mpman.User) -> {
    };
    // closure : <none>@22038
    new dynobj@10325()["onUserJoined"] = (u: mpman.User) -> {
    };
    // closure : <none>@22039
    new dynobj@10325()["onUserLeft"] = (u: mpman.User) -> {
    };
    // closure : <none>@22040
    if (lobby.<none> == null) {
    } else {
      // closure : <none>@22043
    }
    new dynobj@10325()["onMessage"] = lobby.<none>.<none>;
    // closure : <none>@22044
    new dynobj@10325()["onOwnerChanged"] = () -> {
    };
    lobby.id(new dynobj@10325());
    // closure : <none>@22045
    lobby.data(new dynobj@10325(), (b: Bool) -> {
    });
  }
}

static function <none>(lobbies: ui.win.debug.DebugLobby, _: hl.types.ArrayObj) {
  // removeChildren@8328
  lobbies.lobbiesFlow.removeChildren();
  if (reg1.length == 0) {
    var emptyTxt = new ui.comp.FmtText@1123(null);
    // set_text@8414
    // addChild@3103
    lobbies.lobbiesFlow.addChild(emptyTxt);
  } else {
    while (reg1.length > 0) {
      if (reg1.length <= 0) {
        var l = null;
      }
      l = reg1.array[0];
      0++;
      // addChild@3103
      lobbies.lobbiesFlow.addChild(new ui.win.debug.DebugLobbyEntry@13947(lobbies, l, null));
    }
  }
}

static function <none>() {}

static function <none>(u: mpman.User) {}

static function <none>(u: mpman.User) {}

static function <none>(u: mpman.User) {}

static function <none>(u: mpman.Lobby, c: mpman.User, _: other) {
  // createDirectory@444
  createDirectory(".networkData");
  var cdbTmpFilename = ".networkData/data.cdb";
  var hlTmpFilename = ".networkData/spacecraft.hl";
  var cdb = reg2.cdb;
  var hl = reg2.hl;
  // saveContent@15991
  saveContent(cdbTmpFilename, cdb);
  if (hl != null) {
    // saveBytes@15995
    saveBytes(hlTmpFilename, hl);
  }
  // getPlatform@14801
  if (getPlatform(u.data.serverID).constructorIndex == 9) {
    var host = getPlatform(u.data.serverID).0;
    var port = getPlatform(u.data.serverID).1;
    var ssl = getPlatform(u.data.serverID).2;
    var pw = getPlatform(u.data.serverID).3;
    var args = "hl";
    args = if (hl != null) {
      // __add__@21
      // __add__@21
      args + " " + hlTmpFilename;
    } else {
      // __add__@21
      args + " spacecraft.hl";
    };
    if (cdb != null) {
      // __add__@21
      // __add__@21
      args = args + " --cdb " + cdbTmpFilename;
    }
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // __add__@21
    args = args + " --userid " + getUser().name + " --ip " + host + " --port " + port + " --noserver";
    var proc = new sys.io.Process@13951(args, null, null);
    // sys_exit@402
    sys_exit(0);
  } else {
    // getPlatform@14801
    // string@388
    // __add__@21
    // thrown@23
    throw thrown("Unsupported platform : " + string(getPlatform(u.data.serverID)))
  }
}

static function <none>(_: Function, _: mpman.User, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>() {}

static function <none>(b: Bool) {}

static function <none>(_: other) {
  // onJoin@22007
  reg0.0.onJoin(reg0.1.lobby);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.debug.DebugLobbyEntry {
  return new ui.win.debug.DebugLobbyEntry@13947(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

