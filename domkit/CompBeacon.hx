// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompBeacon extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompBeacon;

  static function __constructor__(_: domkit.CompBeacon) {
    // closure : <none>@19532
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.Beacon@11766(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    } == null) {
    } else {
      // closure : <none>@19533
    }
    // __constructor__@3837
    __constructor__(this, "beacon", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.Beacon@11766(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$Beacon;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

