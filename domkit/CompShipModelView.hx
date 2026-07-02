// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompShipModelView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompShipModelView;

  static function __constructor__(_: domkit.CompShipModelView) {
    // closure : <none>@26838
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ShipModelView@15424(parent);
    } == null) {
    } else {
      // closure : <none>@26839
    }
    // __constructor__@3837
    __constructor__(this, "ship-model-view", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ShipModelView@15424(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$ShipModelView;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

