// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompGalaxyBodyHud extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompGalaxyBodyHud;

  static function __constructor__(_: domkit.CompGalaxyBodyHud) {
    // closure : <none>@22615
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.GalaxyBodyHud@11774(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22616
    }
    // __constructor__@3837
    __constructor__(this, "galaxy-body-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.GalaxyBodyHud@11774(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$GalaxyBodyHud;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

