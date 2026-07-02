// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompGalaxyTargetHud extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompGalaxyTargetHud;

  static function __constructor__(_: domkit.CompGalaxyTargetHud) {
    // closure : <none>@24155
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGalaxyTargetHud cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24156
    }
    // __constructor__@3837
    __constructor__(this, "galaxy-target-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGalaxyTargetHud cannot be constructed")
    }.<none>, domkit.$CompHud.inst);
    this.classValue = ui.win.menu.galaxy.$GalaxyTargetHud;
    this.parser = domkit.$CompHud.inst.parser;
  }
}

