// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompColumnHeader extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompColumnHeader;

  static function __constructor__(_: domkit.CompColumnHeader) {
    // closure : <none>@20539
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ColumnHeader@12890(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@20540
    }
    // __constructor__@3837
    __constructor__(this, "column-header", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.ColumnHeader@12890(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$ColumnHeader;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

