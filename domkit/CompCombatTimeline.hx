// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCombatTimeline extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCombatTimeline;

  static function __constructor__(_: domkit.CompCombatTimeline) {
    // closure : <none>@20669
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.CombatTimeline@12912(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@20670
    }
    // __constructor__@3837
    __constructor__(this, "combat-timeline", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.CombatTimeline@12912(args.array(0), parent);
    }.<none>, domkit.$CompBaseElement.inst);
    this.classValue = ui.win.ship.$CombatTimeline;
    this.parser = domkit.$CompBaseElement.inst.parser;
  }
}

