// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompKeybindComp extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompKeybindComp;

  static function __constructor__(_: domkit.CompKeybindComp) {
    // closure : <none>@24404
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.KeybindComp@16122(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24405
    }
    // __constructor__@3837
    __constructor__(this, "keybind-comp", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.KeybindComp@16122(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.$KeybindComp;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

