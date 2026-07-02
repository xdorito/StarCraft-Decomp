// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPowerStorageView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPowerStorageView;

  static function __constructor__(_: domkit.CompPowerStorageView) {
    // closure : <none>@26010
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPowerStorageView cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@26011
    }
    // __constructor__@3837
    __constructor__(this, "power-storage-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPowerStorageView cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.b.$PowerStorageView;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

