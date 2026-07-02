// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCorpoAssets extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCorpoAssets;

  static function __constructor__(_: domkit.CompCorpoAssets) {
    // closure : <none>@21044
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.CorpoAssets@13081(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21045
    }
    // __constructor__@3837
    __constructor__(this, "corpo-assets", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.CorpoAssets@13081(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$CorpoAssets;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

