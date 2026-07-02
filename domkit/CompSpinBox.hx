// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSpinBox extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSpinBox;

  static function __constructor__(_: domkit.CompSpinBox) {
    // closure : <none>@27316
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.SpinBox@13967(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@27317
    }
    // __constructor__@3837
    __constructor__(this, "spin-box", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.SpinBox@13967(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.debug.$SpinBox;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

