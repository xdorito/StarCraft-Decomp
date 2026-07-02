// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSingleSelection extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSingleSelection;

  static function __constructor__(_: domkit.CompSingleSelection) {
    // closure : <none>@26999
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.SingleSelection@2914(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@27000
    }
    // __constructor__@3837
    __constructor__(this, "single-selection", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.SingleSelection@2914(args.array(0), parent);
    }.<none>, domkit.$CompUIElement.inst);
    this.classValue = ui.win.editor.$SingleSelection;
    this.parser = domkit.$CompUIElement.inst.parser;
  }
}

