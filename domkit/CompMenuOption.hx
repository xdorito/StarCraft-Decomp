// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompMenuOption extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompMenuOption;

  static function __constructor__(_: domkit.CompMenuOption) {
    // closure : <none>@25013
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.MenuOption@16291(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@25014
    }
    // __constructor__@3837
    __constructor__(this, "menu-option", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.MenuOption@16291(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.menu.$MenuOption;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

