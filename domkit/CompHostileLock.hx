// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompHostileLock extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompHostileLock;

  static function __constructor__(_: domkit.CompHostileLock) {
    // closure : <none>@24274
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompHostileLock cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24275
    }
    // __constructor__@3837
    __constructor__(this, "hostile-lock", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompHostileLock cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.ship.$HostileLock;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

