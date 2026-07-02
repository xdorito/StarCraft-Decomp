// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompFlightRadarGroupHud extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompFlightRadarGroupHud;

  static function __constructor__(_: domkit.CompFlightRadarGroupHud) {
    // closure : <none>@23342
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.FlightRadarGroupHud@15052(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@23343
    }
    // __constructor__@3837
    __constructor__(this, "flight-radar-group-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.FlightRadarGroupHud@15052(args.array(0), parent);
    }.<none>, domkit.$CompFlightRadarUnitHud.inst);
    this.classValue = ui.win.ship.$FlightRadarGroupHud;
    this.parser = domkit.$CompFlightRadarUnitHud.inst.parser;
  }
}

