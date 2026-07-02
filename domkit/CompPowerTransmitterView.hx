// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPowerTransmitterView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPowerTransmitterView;

  static function __constructor__(_: domkit.CompPowerTransmitterView) {
    // closure : <none>@26073
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPowerTransmitterView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26074
    }
    // __constructor__@3837
    __constructor__(this, "power-transmitter-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPowerTransmitterView cannot be constructed")
    }.<none>, domkit.$CompBuildingWindow.inst);
    this.classValue = ui.win.b.$PowerTransmitterView;
    this.parser = domkit.$CompBuildingWindow.inst.parser;
  }
}

