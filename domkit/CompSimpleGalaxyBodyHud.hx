// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSimpleGalaxyBodyHud extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSimpleGalaxyBodyHud;

  static function __constructor__(_: domkit.CompSimpleGalaxyBodyHud) {
    // closure : <none>@26989
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.SimpleGalaxyBodyHud@15800(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26990
    }
    // __constructor__@3837
    __constructor__(this, "simple-galaxy-body-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.SimpleGalaxyBodyHud@15800(args.array(0), parent);
    }.<none>, domkit.$CompGalaxyBodyHud.inst);
    this.classValue = ui.win.menu.galaxy.$SimpleGalaxyBodyHud;
    this.parser = domkit.$CompGalaxyBodyHud.inst.parser;
  }
}

