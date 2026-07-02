// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDebugCombatView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDebugCombatView;

  static function __constructor__(_: domkit.CompDebugCombatView) {
    // closure : <none>@21769
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugCombatView@13866(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21770
    }
    // __constructor__@3837
    __constructor__(this, "debug-combat-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.debug.DebugCombatView@13866(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.debug.$DebugCombatView;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

