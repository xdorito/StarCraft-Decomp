// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompShipView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompShipView;

  static function __constructor__(_: domkit.CompShipView) {
    // closure : <none>@26861
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompShipView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26862
    }
    // __constructor__@3837
    __constructor__(this, "ship-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompShipView cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.$ShipView;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

