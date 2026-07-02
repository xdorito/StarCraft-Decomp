// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPlayerMissions extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPlayerMissions;

  static function __constructor__(_: domkit.CompPlayerMissions) {
    // closure : <none>@25963
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPlayerMissions cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25964
    }
    // __constructor__@3837
    __constructor__(this, "player-missions", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPlayerMissions cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.$PlayerMissions;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

