// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompStationHud extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompStationHud;

  static function __constructor__(_: domkit.CompStationHud) {
    // closure : <none>@27379
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.StationHud@13329(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@27380
    }
    // __constructor__@3837
    __constructor__(this, "station-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.StationHud@13329(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompSpaceObjectHud.inst);
    this.classValue = ui.comp.hud.$StationHud;
    this.parser = domkit.$CompSpaceObjectHud.inst.parser;
  }
}

