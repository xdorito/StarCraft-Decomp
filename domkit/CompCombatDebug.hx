// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCombatDebug extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCombatDebug;

  static function __constructor__(_: domkit.CompCombatDebug) {
    // closure : <none>@20555
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCombatDebug cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@20556
    }
    // __constructor__@3837
    __constructor__(this, "combat-debug", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompCombatDebug cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.ship.$CombatDebug;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

