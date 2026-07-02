// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompLoadBlueprint extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompLoadBlueprint;

  static function __constructor__(_: domkit.CompLoadBlueprint) {
    // closure : <none>@24463
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompLoadBlueprint cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24464
    }
    // __constructor__@3837
    __constructor__(this, "load-blueprint", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompLoadBlueprint cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.editor.$LoadBlueprint;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

