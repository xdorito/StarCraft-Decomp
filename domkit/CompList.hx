// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompList extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompList;

  static function __constructor__(_: domkit.CompList) {
    // closure : <none>@24449
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.List@11782(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24450
    }
    // __constructor__@3837
    __constructor__(this, "list", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.List@11782(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$List;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

