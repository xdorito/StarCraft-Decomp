// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSystemInspector extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSystemInspector;

  static function __constructor__(_: domkit.CompSystemInspector) {
    // closure : <none>@27401
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.SystemInspector@11768(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@27402
    }
    // __constructor__@3837
    __constructor__(this, "system-inspector", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.SystemInspector@11768(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$SystemInspector;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

