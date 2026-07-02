// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDetailedGalaxyBodyHud extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDetailedGalaxyBodyHud;

  static function __constructor__(_: domkit.CompDetailedGalaxyBodyHud) {
    // closure : <none>@22617
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.DetailedGalaxyBodyHud@14285(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22618
    }
    // __constructor__@3837
    __constructor__(this, "detailed-galaxy-body-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.DetailedGalaxyBodyHud@14285(args.array(0), parent);
    }.<none>, domkit.$CompGalaxyBodyHud.inst);
    this.classValue = ui.win.menu.galaxy.$DetailedGalaxyBodyHud;
    this.parser = domkit.$CompGalaxyBodyHud.inst.parser;
  }
}

