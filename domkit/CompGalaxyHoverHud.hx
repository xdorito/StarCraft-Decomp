// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompGalaxyHoverHud extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompGalaxyHoverHud;

  static function __constructor__(_: domkit.CompGalaxyHoverHud) {
    // closure : <none>@24142
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGalaxyHoverHud cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24143
    }
    // __constructor__@3837
    __constructor__(this, "galaxy-hover-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGalaxyHoverHud cannot be constructed")
    }.<none>, domkit.$CompHud.inst);
    this.classValue = ui.win.menu.galaxy.$GalaxyHoverHud;
    this.parser = domkit.$CompHud.inst.parser;
  }
}

