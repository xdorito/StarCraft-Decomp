// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSystemHud extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSystemHud;

  static function __constructor__(_: domkit.CompSystemHud) {
    // closure : <none>@27399
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.SystemHud@14391(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27400
    }
    // __constructor__@3837
    __constructor__(this, "system-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.hud.SystemHud@14391(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompSpaceObjectHud.inst);
    this.classValue = ui.comp.hud.$SystemHud;
    this.parser = domkit.$CompSpaceObjectHud.inst.parser;
  }
}

