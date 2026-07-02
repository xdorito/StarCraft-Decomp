// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSpaceRouteConfigDialog extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSpaceRouteConfigDialog;

  static function __constructor__(_: domkit.CompSpaceRouteConfigDialog) {
    // closure : <none>@27295
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSpaceRouteConfigDialog cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@27296
    }
    // __constructor__@3837
    __constructor__(this, "space-route-config-dialog", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompSpaceRouteConfigDialog cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.b.$SpaceRouteConfigDialog;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

