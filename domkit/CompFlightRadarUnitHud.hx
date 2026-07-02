// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompFlightRadarUnitHud extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompFlightRadarUnitHud;

  static function __constructor__(_: domkit.CompFlightRadarUnitHud) {
    // closure : <none>@23340
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.FlightRadarUnitHud@15051(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@23341
    }
    // __constructor__@3837
    __constructor__(this, "flight-radar-unit-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.FlightRadarUnitHud@15051(args.array(0), parent);
    }.<none>, domkit.$CompSpaceObjectHud.inst);
    this.classValue = ui.win.ship.$FlightRadarUnitHud;
    this.parser = domkit.$CompSpaceObjectHud.inst.parser;
  }
}

