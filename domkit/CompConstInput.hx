// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompConstInput extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompConstInput;

  static function __constructor__(_: domkit.CompConstInput) {
    // closure : <none>@20681
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.ConstInput@13017(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@20682
    }
    // __constructor__@3837
    __constructor__(this, "const-input", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.ConstInput@13017(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.debug.$ConstInput;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

