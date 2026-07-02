// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompFarmConfig extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompFarmConfig;

  static function __constructor__(_: domkit.CompFarmConfig) {
    // closure : <none>@23275
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFarmConfig cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@23276
    }
    // __constructor__@3837
    __constructor__(this, "farm-config", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompFarmConfig cannot be constructed")
    }.<none>, domkit.$CompFarmView.inst);
    this.classValue = ui.win.b.$FarmConfig;
    this.parser = domkit.$CompFarmView.inst.parser;
  }
}

