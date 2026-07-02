// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompWarningElement extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompWarningElement;

  static function __constructor__(_: domkit.CompWarningElement) {
    // closure : <none>@27602
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.WarningElement@1097(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@27603
    }
    // __constructor__@3837
    __constructor__(this, "warning-element", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.WarningElement@1097(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.$WarningElement;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

