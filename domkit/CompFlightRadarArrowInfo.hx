// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompFlightRadarArrowInfo extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompFlightRadarArrowInfo;

  static function __constructor__(_: domkit.CompFlightRadarArrowInfo) {
    // closure : <none>@23318
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.FlightRadarArrowInfo@15063(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@23319
    }
    // __constructor__@3837
    __constructor__(this, "flight-radar-arrow-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.FlightRadarArrowInfo@15063(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.ship.$FlightRadarArrowInfo;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

