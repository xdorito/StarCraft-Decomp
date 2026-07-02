// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDemoEnd extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDemoEnd;

  static function __constructor__(_: domkit.CompDemoEnd) {
    // closure : <none>@22407
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDemoEnd cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@22408
    }
    // __constructor__@3837
    __constructor__(this, "demo-end", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompDemoEnd cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.menu.$DemoEnd;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

