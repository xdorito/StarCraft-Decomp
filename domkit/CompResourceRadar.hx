// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompResourceRadar extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompResourceRadar;

  static function __constructor__(_: domkit.CompResourceRadar) {
    // closure : <none>@26284
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompResourceRadar cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26285
    }
    // __constructor__@3837
    __constructor__(this, "resource-radar", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompResourceRadar cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.ship.$ResourceRadar;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

