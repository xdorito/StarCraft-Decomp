// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSolarSystemOverlay extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSolarSystemOverlay;

  static function __constructor__(_: domkit.CompSolarSystemOverlay) {
    // closure : <none>@27162
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.SolarSystemOverlay@11767(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27163
    }
    // __constructor__@3837
    __constructor__(this, "solar-system-overlay", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.SolarSystemOverlay@11767(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$SolarSystemOverlay;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

