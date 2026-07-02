// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugPlanet extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugPlanet;

  static function __constructor__(_: domkit.CompDebugPlanet) {
    // closure : <none>@22207
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugPlanet cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22208
    }
    // __constructor__@3837
    __constructor__(this, "debug-planet", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDebugPlanet cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.debug.$DebugPlanet;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

