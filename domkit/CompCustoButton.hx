// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCustoButton extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCustoButton;

  static function __constructor__(_: domkit.CompCustoButton) {
    // closure : <none>@21706
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CustoButton@2274(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21707
    }
    // __constructor__@3837
    __constructor__(this, "custo-button", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CustoButton@2274(args.array(0), parent);
    }.<none>, domkit.$CompButton.inst);
    this.classValue = ui.comp.$CustoButton;
    this.parser = domkit.$CompButton.inst.parser;
  }
}

