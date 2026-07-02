// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompGalaxyBodyDetail extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompGalaxyBodyDetail;

  static function __constructor__(_: domkit.CompGalaxyBodyDetail) {
    // closure : <none>@24135
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.GalaxyBodyDetail@15603(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@24136
    }
    // __constructor__@3837
    __constructor__(this, "galaxy-body-detail", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.GalaxyBodyDetail@15603(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$GalaxyBodyDetail;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

