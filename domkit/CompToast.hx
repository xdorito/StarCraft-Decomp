// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompToast extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompToast;

  static function __constructor__(_: domkit.CompToast) {
    // closure : <none>@27424
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.Toast@16174(args.array(0), args.array(1), args.array(2), args.array(3), args.array(4), args.array(5), args.array(6), args.array(7), parent);
    } == null) {
    } else {
      // closure : <none>@27425
    }
    // __constructor__@3837
    __constructor__(this, "toast", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.Toast@16174(args.array(0), args.array(1), args.array(2), args.array(3), args.array(4), args.array(5), args.array(6), args.array(7), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$Toast;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

