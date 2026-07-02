// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompShipElement extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompShipElement;

  static function __constructor__(_: domkit.CompShipElement) {
    // closure : <none>@26834
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.ShipElement@12902(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26835
    }
    // __constructor__@3837
    __constructor__(this, "ship-element", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.ShipElement@12902(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.ship.$ShipElement;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

