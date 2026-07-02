// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPlayerInfo extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPlayerInfo;

  static function __constructor__(_: domkit.CompPlayerInfo) {
    // closure : <none>@25902
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPlayerInfo cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25903
    }
    // __constructor__@3837
    __constructor__(this, "player-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPlayerInfo cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.$PlayerInfo;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

