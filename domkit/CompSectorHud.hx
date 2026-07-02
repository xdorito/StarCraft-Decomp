// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSectorHud extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSectorHud;

  static function __constructor__(_: domkit.CompSectorHud) {
    // closure : <none>@26744
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.SectorHud@15591(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@26745
    }
    // __constructor__@3837
    __constructor__(this, "sector-hud", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.SectorHud@15591(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$SectorHud;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

