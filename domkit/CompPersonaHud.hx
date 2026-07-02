// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPersonaHud extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPersonaHud;

  static function __constructor__(_: domkit.CompPersonaHud) {
    // closure : <none>@25799
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.PersonaHud@17302(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@25800
    }
    // __constructor__@3837
    __constructor__(this, "persona-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.PersonaHud@17302(args.array(0), parent);
    }.<none>, domkit.$CompPlayerHud.inst);
    this.classValue = ui.comp.hud.$PersonaHud;
    this.parser = domkit.$CompPlayerHud.inst.parser;
  }
}

