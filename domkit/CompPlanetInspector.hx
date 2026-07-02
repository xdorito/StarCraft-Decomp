// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPlanetInspector extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPlanetInspector;

  static function __constructor__(_: domkit.CompPlanetInspector) {
    // closure : <none>@25820
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.PlanetInspector@11781(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@25821
    }
    // __constructor__@3837
    __constructor__(this, "planet-inspector", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.PlanetInspector@11781(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$PlanetInspector;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

