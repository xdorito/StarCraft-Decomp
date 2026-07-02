// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompMenuButton extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompMenuButton;

  static function __constructor__(_: domkit.CompMenuButton) {
    // closure : <none>@25010
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.MenuButton@16288(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@25011
    }
    // __constructor__@3837
    __constructor__(this, "menu-button", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.MenuButton@16288(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.menu.$MenuButton;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

