// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSelectSpaceRouteDestinationDialog extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSelectSpaceRouteDestinationDialog;

  static function __constructor__(_: domkit.CompSelectSpaceRouteDestinationDialog) {
    // closure : <none>@26805
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectSpaceRouteDestinationDialog cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26806
    }
    // __constructor__@3837
    __constructor__(this, "select-space-route-destination-dialog", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSelectSpaceRouteDestinationDialog cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.b.$SelectSpaceRouteDestinationDialog;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

