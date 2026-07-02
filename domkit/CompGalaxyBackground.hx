// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompGalaxyBackground extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompGalaxyBackground;

  static function __constructor__(_: domkit.CompGalaxyBackground) {
    // closure : <none>@23839
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.GalaxyBackground@15536(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@23840
    }
    // __constructor__@3837
    __constructor__(this, "galaxy-background", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.GalaxyBackground@15536(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.menu.galaxy.$GalaxyBackground;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

