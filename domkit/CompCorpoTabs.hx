// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCorpoTabs extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCorpoTabs;

  static function __constructor__(_: domkit.CompCorpoTabs) {
    // closure : <none>@21412
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.CorpoTabs@13561(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21413
    }
    // __constructor__@3837
    __constructor__(this, "corpo-tabs", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.CorpoTabs@13561(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$CorpoTabs;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

