// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompGlobalHuds extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompGlobalHuds;

  static function __constructor__(_: domkit.CompGlobalHuds) {
    // closure : <none>@24235
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGlobalHuds cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24236
    }
    // __constructor__@3837
    __constructor__(this, "global-huds", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompGlobalHuds cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.$GlobalHuds;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

