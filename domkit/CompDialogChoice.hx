// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDialogChoice extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDialogChoice;

  static function __constructor__(_: domkit.CompDialogChoice) {
    // closure : <none>@22664
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.DialogChoice@14438(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    } == null) {
    } else {
      // closure : <none>@22665
    }
    // __constructor__@3837
    __constructor__(this, "dialog-choice", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.DialogChoice@14438(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.$DialogChoice;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

