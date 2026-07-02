// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompGalaxyOverlay extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompGalaxyOverlay;

  static function __constructor__(_: domkit.CompGalaxyOverlay) {
    // closure : <none>@24153
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.GalaxyOverlay@11769(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24154
    }
    // __constructor__@3837
    __constructor__(this, "galaxy-overlay", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.GalaxyOverlay@11769(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$GalaxyOverlay;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

