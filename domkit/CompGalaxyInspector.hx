// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompGalaxyInspector extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompGalaxyInspector;

  static function __constructor__(_: domkit.CompGalaxyInspector) {
    // closure : <none>@24144
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.GalaxyInspector@11770(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@24145
    }
    // __constructor__@3837
    __constructor__(this, "galaxy-inspector", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.GalaxyInspector@11770(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$GalaxyInspector;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

