// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCorpoPage extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCorpoPage;

  static function __constructor__(_: domkit.CompCorpoPage) {
    // closure : <none>@21220
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.CorpoPage@13451(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21221
    }
    // __constructor__@3837
    __constructor__(this, "corpo-page", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.CorpoPage@13451(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$CorpoPage;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

