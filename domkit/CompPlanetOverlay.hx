// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPlanetOverlay extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPlanetOverlay;

  static function __constructor__(_: domkit.CompPlanetOverlay) {
    // closure : <none>@25888
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.PlanetOverlay@11765(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@25889
    }
    // __constructor__@3837
    __constructor__(this, "planet-overlay", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.PlanetOverlay@11765(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$PlanetOverlay;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

