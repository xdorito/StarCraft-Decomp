// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompFlightRadar extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompFlightRadar;

  static function __constructor__(_: domkit.CompFlightRadar) {
    // closure : <none>@23313
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFlightRadar cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@23314
    }
    // __constructor__@3837
    __constructor__(this, "flight-radar", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFlightRadar cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.ship.$FlightRadar;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

