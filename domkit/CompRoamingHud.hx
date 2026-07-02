// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompRoamingHud extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompRoamingHud;

  static function __constructor__(_: domkit.CompRoamingHud) {
    // closure : <none>@26313
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ent.RoamingHud@18181(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26314
    }
    // __constructor__@3837
    __constructor__(this, "roaming-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ent.RoamingHud@18181(args.array(0), parent);
    }.<none>, domkit.$CompSpaceObjectHud.inst);
    this.classValue = ent.$RoamingHud;
    this.parser = domkit.$CompSpaceObjectHud.inst.parser;
  }
}

