// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompShipStats extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompShipStats;

  static function __constructor__(_: domkit.CompShipStats) {
    // closure : <none>@26843
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.ShipStats@2934(parent);
    } == null) {
    } else {
      // closure : <none>@26844
    }
    // __constructor__@3837
    __constructor__(this, "ship-stats", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.ShipStats@2934(parent);
    }.<none>, domkit.$CompUIElement.inst);
    this.classValue = ui.win.editor.$ShipStats;
    this.parser = domkit.$CompUIElement.inst.parser;
  }
}

