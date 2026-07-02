// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPersonaHealthBar extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPersonaHealthBar;

  static function __constructor__(_: domkit.CompPersonaHealthBar) {
    // closure : <none>@25792
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPersonaHealthBar cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@25793
    }
    // __constructor__@3837
    __constructor__(this, "persona-health-bar", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompPersonaHealthBar cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.persona.$PersonaHealthBar;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

