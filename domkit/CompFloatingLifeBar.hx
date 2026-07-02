// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompFloatingLifeBar extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompFloatingLifeBar;

  static function __constructor__(_: domkit.CompFloatingLifeBar) {
    // closure : <none>@23482
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.input.FloatingLifeBar@15132(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@23483
    }
    // __constructor__@3837
    __constructor__(this, "floating-life-bar", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.input.FloatingLifeBar@15132(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.input.$FloatingLifeBar;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

