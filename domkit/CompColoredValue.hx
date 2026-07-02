// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompColoredValue extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompColoredValue;

  static function __constructor__(_: domkit.CompColoredValue) {
    // closure : <none>@20533
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.ColoredValue@2271(parent);
    } == null) {
    } else {
      // closure : <none>@20534
    }
    // __constructor__@3837
    __constructor__(this, "colored-value", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.ColoredValue@2271(parent);
    }.<none>, domkit.$CompFmtText.inst);
    this.classValue = ui.win.ship.$ColoredValue;
    this.parser = domkit.$CompFmtText.inst.parser;
  }
}

