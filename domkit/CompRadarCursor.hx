// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompRadarCursor extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompRadarCursor;

  static function __constructor__(_: domkit.CompRadarCursor) {
    // closure : <none>@26153
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.RadarCursor@17971(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    } == null) {
    } else {
      // closure : <none>@26154
    }
    // __constructor__@3837
    __constructor__(this, "radar-cursor", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.RadarCursor@17971(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$RadarCursor;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

