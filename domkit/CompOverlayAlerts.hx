// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompOverlayAlerts extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompOverlayAlerts;

  static function __constructor__(_: domkit.CompOverlayAlerts) {
    // closure : <none>@25216
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompOverlayAlerts cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25217
    }
    // __constructor__@3837
    __constructor__(this, "overlay-alerts", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompOverlayAlerts cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$OverlayAlerts;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

