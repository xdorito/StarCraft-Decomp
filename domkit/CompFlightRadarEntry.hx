// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompFlightRadarEntry extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompFlightRadarEntry;

  static function __constructor__(_: domkit.CompFlightRadarEntry) {
    // closure : <none>@23337
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.FlightRadarEntry@15047(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@23338
    }
    // __constructor__@3837
    __constructor__(this, "flight-radar-entry", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.FlightRadarEntry@15047(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$FlightRadarEntry;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

