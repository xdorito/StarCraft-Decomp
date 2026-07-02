// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPlayerInventory extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPlayerInventory;

  static function __constructor__(_: domkit.CompPlayerInventory) {
    // closure : <none>@25928
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPlayerInventory cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25929
    }
    // __constructor__@3837
    __constructor__(this, "player-inventory", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPlayerInventory cannot be constructed")
    }.<none>, domkit.$CompMenuWindow.inst);
    this.classValue = ui.win.menu.$PlayerInventory;
    this.parser = domkit.$CompMenuWindow.inst.parser;
  }
}

