// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompHazardWidget extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompHazardWidget;

  static function __constructor__(_: domkit.CompHazardWidget) {
    // closure : <none>@24261
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.HazardWidget@2236(parent);
    } == null) {
    } else {
      // closure : <none>@24262
    }
    // __constructor__@3837
    __constructor__(this, "hazard-widget", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.HazardWidget@2236(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$HazardWidget;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

