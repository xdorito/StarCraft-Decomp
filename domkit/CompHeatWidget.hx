// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompHeatWidget extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompHeatWidget;

  static function __constructor__(_: domkit.CompHeatWidget) {
    // closure : <none>@24272
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.HeatWidget@2241(parent);
    } == null) {
    } else {
      // closure : <none>@24273
    }
    // __constructor__@3837
    __constructor__(this, "heat-widget", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.HeatWidget@2241(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$HeatWidget;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

