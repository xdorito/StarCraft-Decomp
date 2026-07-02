// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugPlanetSpaceBases extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugPlanetSpaceBases;

  static function __constructor__(_: domkit.CompDebugPlanetSpaceBases) {
    // closure : <none>@22228
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugPlanetSpaceBases@14025(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22229
    }
    // __constructor__@3837
    __constructor__(this, "debug-planet-space-bases", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugPlanetSpaceBases@14025(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.debug.$DebugPlanetSpaceBases;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

