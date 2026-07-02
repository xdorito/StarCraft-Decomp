// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugLobby extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugLobby;

  static function __constructor__(_: domkit.CompDebugLobby) {
    // closure : <none>@22046
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugLobby cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22047
    }
    // __constructor__@3837
    __constructor__(this, "debug-lobby", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugLobby cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugLobby;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

