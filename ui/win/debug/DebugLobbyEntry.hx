// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.debug.DebugLobbyEntry extends ui.comp.Element {
  var win: ui.win.debug.DebugLobby;
  var lobby: mpman.Lobby;
  var button: ui.comp.Button;
  static var ref: domkit.CompDebugLobbyEntry;

  static function __constructor__(win: ui.win.debug.DebugLobbyEntry, l: ui.win.debug.DebugLobby, p: mpman.Lobby, _: h2d.Object) {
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

