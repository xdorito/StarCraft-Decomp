// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompRadarBlip extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompRadarBlip;

  static function __constructor__(_: domkit.CompRadarBlip) {
    // closure : <none>@26151
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.RadarBlip@17964(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@26152
    }
    // __constructor__@3837
    __constructor__(this, "radar-blip", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.RadarBlip@17964(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$RadarBlip;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

