// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompBatteryInfo extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompBatteryInfo;

  static function __constructor__(_: domkit.CompBatteryInfo) {
    // closure : <none>@19027
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBatteryInfo cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@19028
    }
    // __constructor__@3837
    __constructor__(this, "battery-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompBatteryInfo cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.ship.$BatteryInfo;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

