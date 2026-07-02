// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPlayerHud extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPlayerHud;

  static function __constructor__(_: domkit.CompPlayerHud) {
    // closure : <none>@25797
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.PlayerHud@15433(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@25798
    }
    // __constructor__@3837
    __constructor__(this, "player-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.PlayerHud@15433(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompSpaceObjectHud.inst);
    this.classValue = ui.comp.hud.$PlayerHud;
    this.parser = domkit.$CompSpaceObjectHud.inst.parser;
  }
}

