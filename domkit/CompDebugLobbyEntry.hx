// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugLobbyEntry extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugLobbyEntry;

  static function __constructor__(_: domkit.CompDebugLobbyEntry) {
    // closure : <none>@22049
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugLobbyEntry@13947(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@22050
    }
    // __constructor__@3837
    __constructor__(this, "debug-lobby-entry", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugLobbyEntry@13947(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.debug.$DebugLobbyEntry;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

