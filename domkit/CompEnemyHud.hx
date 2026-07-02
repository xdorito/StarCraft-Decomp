// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompEnemyHud extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompEnemyHud;

  static function __constructor__(_: domkit.CompEnemyHud) {
    // closure : <none>@23074
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.EnemyHud@14914(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@23075
    }
    // __constructor__@3837
    __constructor__(this, "enemy-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.EnemyHud@14914(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompSpaceObjectHud.inst);
    this.classValue = ui.comp.hud.$EnemyHud;
    this.parser = domkit.$CompSpaceObjectHud.inst.parser;
  }
}

