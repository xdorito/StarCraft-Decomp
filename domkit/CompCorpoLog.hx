// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCorpoLog extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCorpoLog;

  static function __constructor__(_: domkit.CompCorpoLog) {
    // closure : <none>@21135
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.CorpoLog@13436(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21136
    }
    // __constructor__@3837
    __constructor__(this, "corpo-log", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.CorpoLog@13436(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$CorpoLog;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

