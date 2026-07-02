// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugPlanetResources extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugPlanetResources;

  static function __constructor__(_: domkit.CompDebugPlanetResources) {
    // closure : <none>@22219
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugPlanetResources@14026(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22220
    }
    // __constructor__@3837
    __constructor__(this, "debug-planet-resources", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugPlanetResources@14026(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.debug.$DebugPlanetResources;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

